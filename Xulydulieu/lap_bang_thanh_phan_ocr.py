"""Create a review queue from the OCR pages and the existing ingredient catalog."""

import argparse
import csv
import json
import re
import unicodedata
from collections import Counter
from pathlib import Path


HEADING = re.compile(r"^[ \t]*(\d{1,3})[.)][ \t]+(\w.{2,})$", re.MULTILINE)
CSV_FIELDS = (
    "TrangPDF", "SoMucOCR", "TieuDeOCR", "ThanhPhanUngVien",
    "MaViThuocUngVien", "DoTinCayOCRTrang", "TrangThai",
)
QUANTITY = re.compile(
    r"(?<![\w/])\d+(?:[.,/]\d+)?\s*(?:kg|mg|gr?|đc|chỉ|lạng|phân|cân|hạt|hột|quả|củ|lá|nắm)\b",
    re.IGNORECASE,
)
INSTRUCTIONS = re.compile(
    r"^\s*[*:–—\-\s]*(?:cách\s+(?:dùng|chế|làm|uống)|liều(?:\s+lượng|\s+dùng)?|"
    r"chủ\s+trị|công\s+dụng|kiêng\s+kỵ|bào\s+chế|bảo\s+quản)(?:\s*:|\s*$)",
    re.IGNORECASE,
)
LEADING_PROCEDURE = re.compile(
    r"^\s*[*:–—\-\s]*(?:dùng|lấy|cho|đem|mỗi|uống|sắc|nấu|tán|đổ|trẻ\s+em|người\s+lớn)\b",
    re.IGNORECASE,
)


def normalize(text):
    return " ".join(unicodedata.normalize("NFC", text).casefold().split())


def read_catalog(csv_path):
    dictionary = {}
    with csv_path.open(encoding="utf-8-sig", newline="") as file:
        for record in csv.DictReader(file):
            name = record["TenViThuoc"].strip()
            for alias in [name, *name.split("/")]:
                key = normalize(alias)
                if len(key) > 2:
                    dictionary.setdefault(key, set()).add(record["MaDungChung"])
    if not dictionary:
        raise ValueError("Danh mục không có tên vị thuốc để đối chiếu.")
    alternatives = "|".join(re.escape(name) for name in sorted(dictionary, key=len, reverse=True))
    return dictionary, re.compile(r"(?<!\w)(?:" + alternatives + r")(?!\w)")


def ingredient_candidates(body, dictionary, catalog_pattern):
    candidates = {}
    for line in body.splitlines():
        if INSTRUCTIONS.match(line):
            break
        if LEADING_PROCEDURE.match(line):
            continue
        # Free-form prose is too ambiguous. Favor list lines and lines with
        # an ingredient-like quantity. Export candidate names only.
        if not line.lstrip().startswith(("-", "–", "•")) and not QUANTITY.search(line):
            continue
        for match in catalog_pattern.finditer(normalize(line)):
            key = match.group()
            candidates.setdefault(key, dictionary[key])
    return candidates


def build_rows(pages, dictionary, catalog_pattern):
    # Join pages with explicit offsets so a body can continue on the next page.
    # A new start still requires a numbered heading. Nested lists remain drafts.
    text_parts = []
    starts = []
    position = 0
    for page in pages:
        starts.append((position, page))
        text_parts.append(page["text"] + "\n")
        position += len(text_parts[-1])
    text = "".join(text_parts)
    headings = list(HEADING.finditer(text))
    page_at = 0
    for index, heading in enumerate(headings):
        while page_at + 1 < len(starts) and starts[page_at + 1][0] <= heading.start():
            page_at += 1
        page = starts[page_at][1]
        body_end = headings[index + 1].start() if index + 1 < len(headings) else len(text)
        # Stop after the immediately following page if OCR missed a heading.
        page_limit = starts[page_at + 2][0] if page_at + 2 < len(starts) else len(text)
        body = text[heading.end():min(body_end, page_limit)]
        found = ingredient_candidates(body, dictionary, catalog_pattern)
        yield {
            "TrangPDF": page["page"],
            "SoMucOCR": heading[1],
            "TieuDeOCR": heading[2].strip(),
            "ThanhPhanUngVien": " | ".join(found),
            "MaViThuocUngVien": " | ".join(
                name + ": " + ", ".join(sorted(codes)) for name, codes in found.items()
            ),
            "DoTinCayOCRTrang": page["confidence"],
            "TrangThai": "Chờ soát trang gốc" if found else "Chưa nhận diện thành phần",
        }


def read_pages(source, first, last):
    if source.is_dir():
        # Per-page outputs from ocr_sach_nguyen_van_huong.py.
        paths = sorted(source.glob("[0-9][0-9][0-9][0-9].json"))
        records = (json.loads(path.read_text(encoding="utf-8-sig")) for path in paths)
    else:
        with source.open(encoding="utf-8-sig") as file:
            records = [json.loads(line) for line in file if line.strip()]
    pages = [record for record in records
             if (first is None or record["page"] >= first)
             and (last is None or record["page"] <= last)]
    if not pages:
        raise ValueError("Không có dữ liệu OCR trong khoảng trang đã chọn.")
    start = first if first is not None else pages[0]["page"]
    end = last if last is not None else pages[-1]["page"]
    if [page["page"] for page in pages] != list(range(start, end + 1)):
        raise ValueError("Khoảng trang OCR phải liên tục, đúng thứ tự và không trùng.")
    return pages


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("ocr", type=Path, help="Tệp JSONL hoặc thư mục JSON do script OCR tạo")
    parser.add_argument("catalog", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--first", type=int, help="Trang PDF đầu tiên cần đọc")
    parser.add_argument("--last", type=int, help="Trang PDF cuối cùng cần đọc")
    args = parser.parse_args()
    if any(page is not None and page < 1 for page in (args.first, args.last)):
        parser.error("Số trang PDF phải lớn hơn 0.")
    if args.first is not None and args.last is not None and args.first > args.last:
        parser.error("Trang đầu phải nhỏ hơn hoặc bằng trang cuối.")
    if args.output.resolve() in (args.ocr.resolve(), args.catalog.resolve()):
        parser.error("Tệp CSV đầu ra phải khác các tệp đầu vào.")
    try:
        pages = read_pages(args.ocr, args.first, args.last)
        dictionary, catalog_pattern = read_catalog(args.catalog)
    except (OSError, ValueError, KeyError, TypeError) as error:
        parser.error(str(error))
    rows = list(build_rows(pages, dictionary, catalog_pattern))
    with args.output.open("w", encoding="utf-8-sig", newline="") as file:
        writer = csv.DictWriter(file, fieldnames=CSV_FIELDS)
        writer.writeheader()
        writer.writerows(rows)
    print(f"{len(rows)} OCR candidates. " + str(dict(Counter(row["TrangThai"] for row in rows))))


if __name__ == "__main__":
    main()
