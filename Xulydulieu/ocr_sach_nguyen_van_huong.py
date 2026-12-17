"""OCR a scanned book locally and index numbered headings for manual review."""

import argparse
import csv
import json
import os
import re
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import pymupdf
from PIL import Image
from tesserocr import OEM, PSM, PyTessBaseAPI


def init_worker(pdf_path, tessdata):
    global document, engine
    document = pymupdf.open(pdf_path)
    # The scan has one text column. AUTO can separate the numbers into a
    # second block, losing the association between a number and its heading.
    engine = PyTessBaseAPI(path=str(tessdata), lang="vie", oem=OEM.LSTM_ONLY, psm=PSM.SINGLE_BLOCK)


def read_page(task):
    page_number, output, dpi = task
    destination = output / f"{page_number:04d}.json"
    if destination.exists():
        return page_number

    page = document[page_number - 1]
    area = page.rect
    crop = pymupdf.Rect(area.x0, area.y0 + area.height * 0.035, area.x1, area.y1 - area.height * 0.027)
    pixels = page.get_pixmap(dpi=dpi, colorspace=pymupdf.csGRAY, clip=crop)
    engine.SetImage(Image.frombytes("L", (pixels.width, pixels.height), pixels.samples))
    engine.SetSourceResolution(dpi)
    result = {"page": page_number, "confidence": engine.MeanTextConf(), "text": engine.GetUTF8Text()}
    temporary = destination.with_suffix(".tmp")
    temporary.write_text(json.dumps(result, ensure_ascii=False), encoding="utf-8")
    temporary.replace(destination)
    return page_number


def write_index(output, pages):
    heading_pattern = re.compile(r"^\s*(\d{1,3})[.)]\s+([\w].{2,})$", re.MULTILINE)
    total = 0
    with (output / "muc-danh-so-ocr.csv").open("w", encoding="utf-8-sig", newline="") as file:
        writer = csv.writer(file)
        writer.writerow(("TrangPDF", "SoMucOCR", "TieuDeOCR", "DoTinCayOCRTrang", "TrangThai"))
        for page_number in pages:
            source = json.loads((output / f"{page_number:04d}.json").read_text(encoding="utf-8"))
            for match in heading_pattern.finditer(source["text"]):
                writer.writerow((page_number, match[1], match[2].strip(), source["confidence"], "Chờ soát trang gốc"))
                total += 1
    print(f"Đã lập chỉ mục {total} dòng có số thứ tự. OCR có thể nhận nhầm bài con hoặc bỏ sót tiêu đề.", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf", type=Path)
    parser.add_argument("tessdata", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--first", type=int, default=1)
    parser.add_argument("--last", type=int)
    parser.add_argument("--dpi", type=int, default=170)
    parser.add_argument("--workers", type=int, default=min(os.cpu_count() or 1, 6))
    args = parser.parse_args()

    with pymupdf.open(args.pdf) as pdf:
        total_pages = len(pdf)
    last = args.last if args.last is not None else total_pages
    if not 1 <= args.first <= last <= total_pages or min(args.dpi, args.workers) < 1:
        parser.error(f"Pages must be within 1–{total_pages}, and DPI and workers must be positive.")

    pages = range(args.first, last + 1)
    args.output.mkdir(parents=True, exist_ok=True)
    print(f"PDF có {total_pages} trang. OCR từ trang {args.first} đến {last}.", flush=True)
    tasks = ((page, args.output, args.dpi) for page in pages)
    with ProcessPoolExecutor(args.workers, initializer=init_worker, initargs=(args.pdf, args.tessdata)) as pool:
        for index, page in enumerate(pool.map(read_page, tasks, chunksize=2), 1):
            if index == 1 or index % 25 == 0 or index == len(pages):
                print(f"Đã xử lý {index}/{len(pages)} trang (trang PDF {page}).", flush=True)
    write_index(args.output, pages)


if __name__ == "__main__":
    main()
