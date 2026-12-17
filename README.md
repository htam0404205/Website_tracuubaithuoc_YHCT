# Website_tracuubaithuoc_YHCT

## Chạy và kiểm thử website

Mở thư mục `WebsiteYHCT/WebsiteYHCT` trong IntelliJ với Java 21. Sao chép
`application.properties.sample` sang `src/main/resources/application.properties`
trên máy chạy rồi cấu hình SQL Server. Đặt mật khẩu Admin và Editor qua các biến
môi trường ghi trong file mẫu. Khởi động `WebsiteYhctApplication`.

Bản thử dùng cổng 8082 và cơ sở dữ liệu `YHCT_ThuSach`. Các gói SQL trong
`duyet-du-lieu` dành cho bản thử, nhiều gói kiểm tra dữ liệu của đợt trước khi chạy.
Để tái hiện đúng dữ liệu demo, dùng bản sao cơ sở dữ liệu thử đã nạp.
`tao-cong-thuc-mau-8082.sql` và `nap-cong-thuc-6-bai-8082.sql` cần các mã bài sách
đã có trên bản thử.

[Bộ test case thủ công](duyet-du-lieu/test-case-website-yhct-8082.md) bao gồm tra
cứu, phân quyền, đề xuất, nhật ký và các thao tác quản trị.

## Xử lý dữ liệu Quyết định 3080 của Bộ Y tế

Chạy các lệnh PowerShell từ thư mục gốc của dự án. Các CSV đang dùng là `csdl_yhct/bai_thuoc.csv`, `csdl_yhct/vi_thuoc.csv` và `csdl_yhct/mapping.csv`. Cài thư viện với `python -m pip install pandas`.

### Kiểm tra và sinh SQL từ các CSV đã có

```powershell
python ./Xulydulieu/validate_mapping_FINAL.py
python ./Xulydulieu/check_duplicate_mapping.py
python ./Xulydulieu/build_seed.py
```

Báo cáo liên kết trùng nằm trong `csdl_yhct/qd3080/processed/mapping_duplicate_check.csv`. SQL và báo cáo làm sạch nằm trong `csdl_yhct/qd3080/seed/`. Để nạp dữ liệu từ đầu, tạo cơ sở dữ liệu `YHCT` trên SQL Server, chạy `csdl_yhct/01_schema_v3.sql`, rồi chạy `csdl_yhct/qd3080/seed/02_seed_data.sql`. Chạy thêm `csdl_yhct/03_fulltext.sql` nếu cần tìm kiếm toàn văn.

### Tạo lại bảng liên kết từ CSV bài thuốc và vị thuốc

```powershell
python ./Xulydulieu/bai_thuoc_byt_qd3080_cleanup.py
python ./Xulydulieu/remap_bai_thuoc_vi_thuoc_FINAL.py
python ./Xulydulieu/review_apply_V5_fix.py
$processed = './csdl_yhct/qd3080/processed'
$mapping = "$processed/bai_thuoc_vi_thuoc_FINAL_v5_mapping.csv"
python ./Xulydulieu/validate_mapping_FINAL.py $mapping
python ./Xulydulieu/check_duplicate_mapping.py $mapping
```

Rà soát kết quả kiểm tra và các dòng cần duyệt trong thư mục `processed`. Để sinh SQL từ bản vừa tạo, dùng cùng CSV bài thuốc đã làm sạch và bảng liên kết đã rà soát.

```powershell
python ./Xulydulieu/build_seed.py --bai-thuoc "$processed/bai_thuoc_clean.csv" --mapping $mapping
```

### Trích xuất lại từ PDF Bộ Y tế khi cần đối chiếu nguồn

```powershell
python -m pip install requests pdfplumber
python ./Xulydulieu/extract_yhct_byt_qd3080_FINAL.py
python ./Xulydulieu/parse_phu_luc_VI_v3.py
```

Bước đầu tải PDF Phụ lục V và VI vào `csdl_yhct/qd3080/raw/` và ghi các bảng CSV vào `csdl_yhct/qd3080/processed/`. Bước sau dùng `phu_luc_VI_tables_raw.csv` để tạo `bai_thuoc_byt_qd3080_v3.csv` và báo cáo dòng phân trang. Các bản trích xuất dùng để đối chiếu nguồn. Giữ bộ CSV đã chuẩn hóa trong `csdl_yhct/` làm đầu vào sinh SQL vì bản trích xuất PDF chưa có đầy đủ các cột của bộ này.

## Trích xuất dữ liệu từ sách Toa thuốc Đông y cổ truyền Việt Nam

Chạy các lệnh từ thư mục gốc của dự án. Với dữ liệu OCR trang PDF 57–621 đã có, chỉ cần Python 3 để xuất bảng CSV.

```powershell
python ./Xulydulieu/lap_bang_thanh_phan_ocr.py ./duyet-du-lieu/ocr-nguyen-van-huong-trang-057-621.jsonl ./csdl_yhct/vi_thuoc.csv ./duyet-du-lieu/toa-thuoc-co-truyen-ung-vien.csv
```

Thêm `--first 107 --last 110` để giới hạn khoảng trang PDF. CSV ghi số trang, số mục, tiêu đề OCR, tên và mã vị thuốc ứng viên. Đối chiếu các dòng ứng viên với trang gốc trước khi nhập vào cơ sở dữ liệu.

Để OCR lại PDF, cài `pymupdf`, `Pillow` và `tesserocr` trong môi trường Python có Tesseract. Chỉ định thư mục `tessdata` chứa `vie.traineddata`.

```powershell
$pdf = Get-ChildItem -Recurse -Filter 'toa-thuoc-dong-y-co-truyen-viet-nam.pdf' | Select-Object -First 1
python ./Xulydulieu/ocr_sach_nguyen_van_huong.py $pdf.FullName 'C:/duong-dan/tessdata' ./duyet-du-lieu/ocr-toa-thuoc --first 57 --last 621
python ./Xulydulieu/lap_bang_thanh_phan_ocr.py ./duyet-du-lieu/ocr-toa-thuoc ./csdl_yhct/vi_thuoc.csv ./duyet-du-lieu/toa-thuoc-co-truyen-ung-vien.csv
```
