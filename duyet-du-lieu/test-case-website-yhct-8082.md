# Bộ test case thủ công cho website YHCT

**Môi trường** [Bản thử 8082](http://127.0.0.1:8082/) · SQL Server `YHCT_ThuSach`

## Chuẩn bị

- Mở hai cửa sổ trình duyệt độc lập cho Admin và Editor. Dùng cửa sổ riêng tư cho ca khách chưa đăng nhập.
- Dùng tiền tố `QA-` khi tạo dữ liệu thử. Chỉ xóa dữ liệu QA và lưu lại mã bài, mã vị do web cấp. Dùng một bài và một vị đã tạo trong bài kiểm thử để thử liên kết, bỏ liên kết và xóa.
- Chạy các nhóm theo thứ tự. Ghi `PASS`, `FAIL` hoặc `BLOCKED` vào cột cuối. Khi lỗi, lưu URL, vai trò, dữ liệu nhập, ảnh và kết quả thực tế.
- Ca có ★ nên chạy trước khi bàn giao. Mỗi thao tác ghi cần kiểm tra lại sau khi tải lại trang.

## 1. Trang công khai và tra cứu

| Mã | Thao tác | Kết quả mong đợi | Kết quả |
|---|---|---|---|
| PUB-01 | Mở trang chủ, bấm từng mục trên thanh điều hướng. | Trang bài thuốc, vị thuốc, nguồn dữ liệu và giới thiệu đều mở. Mục hiện tại được đánh dấu. | |
| PUB-02 ★ | Ở tab Bài thuốc, nhập `ho`, bấm Tìm kiếm rồi tải lại. | Ô vẫn giữ `ho`. Có bài liên quan đến ho. Không trả về “Âm hộ ngứa” hoặc “Âm hoàng đản” do trùng một phần chữ. | |
| PUB-03 | Tìm `đau đầu` rồi `dau dau`. Thử thêm khoảng trắng đầu và cuối. | Tìm được bài Đau đầu. Khoảng trắng thừa không làm mất kết quả. | |
| PUB-04 | Tìm từ khóa không có thật, sau đó xóa bộ lọc. | Có thông báo danh sách trống. Đặt lại đưa danh sách về trạng thái mặc định. | |
| PUB-05 | Chọn bệnh danh rồi chọn một thể lâm sàng. Đổi sang bệnh khác. | Danh sách thể lâm sàng phù hợp bệnh đang chọn. Thể cũ không bị giữ khi không còn phù hợp. | |
| PUB-06 ★ | Tìm bài `Đau đầu một bên hay chính giữa` và lọc thành phần `bo ket`. | [Bài 9001080](http://127.0.0.1:8082/bai-thuoc/9001080#thanh-phan) xuất hiện, dù Bồ kết chỉ có ở phương 2. | |
| PUB-07 ★ | Tìm `Trúng phong méo miệng` và lọc thành phần `lá mít`. | [Bài 9001224](http://127.0.0.1:8082/bai-thuoc/9001224#thanh-phan) xuất hiện. Lá mít nằm ở phương 3. | |
| PUB-08 | Đổi tab Theo thành phần và tìm `Cam thảo`. Sau đó đổi tab Vị thuốc và tìm cùng từ khóa. | Tab thứ nhất trả bài thuốc theo thành phần. Tab thứ hai mở danh mục vị thuốc với từ khóa đã nhập. | |
| PUB-09 | Đổi sắp xếp rồi chuyển trang khi đang có từ khóa. | Thứ tự đổi, từ khóa và bộ lọc vẫn được giữ. Điều khiển đầu/cuối phù hợp với trang hiện tại. | |
| PUB-10 | Tìm các bài cùng tên đã đánh số, ví dụ `Phong thấp`. Mở Phong thấp VI và VII. | Hai bài có mã và nội dung riêng. Số La Mã nhất quán giữa thẻ và trang chi tiết. | |
| PUB-11 | Mở bài có nhiều phương và bài chỉ có văn bản nguồn. | Từng phương có dòng riêng, đúng bài và đúng trang nguồn. Bài văn bản nguồn hiển thị được thành phần. | |
| PUB-12 | Mở một mã bài thuốc không tồn tại, ví dụ `/bai-thuoc/999999999`. | Báo không tìm thấy hoặc trả 404, không hiện trang trống hay lỗi 500. | |
| PUB-13 | Mở `/search?q=ho` và thử điều hướng trên trang kết quả. | Trang tìm kiếm cũ vẫn hoạt động và không lỗi phân trang. | |
| PUB-14 | Mở `/ban-thu/ocr` trên 8082 và thử tìm theo tiêu đề. | Nếu chế độ OCR được bật, thấy đúng bản nháp phù hợp. Nếu môi trường tắt tính năng, ghi BLOCKED kèm trạng thái. | |

## 2. Danh mục vị thuốc

| Mã | Thao tác | Kết quả mong đợi | Kết quả |
|---|---|---|---|
| VIT-01 | Tìm `Cam thảo`, rồi tìm theo mã `05V.1`. | Tìm được vị theo tên hoặc mã tương ứng. Từ khóa hiện trên trang kết quả. | |
| VIT-02 | Dùng chữ cái A–Z, bộ phận dùng và sắp xếp Tên Z–A. | Thẻ phù hợp các bộ lọc. Đổi trang giữ bộ lọc và thứ tự. | |
| VIT-03 ★ | Mở danh mục mặc định, đếm thẻ trang đầu, đổi mức 24 rồi đi đến trang cuối. | Trang đầu có 12 thẻ ở mức mặc định. Mức 24 có 24 thẻ nếu đủ dữ liệu. Thẻ lẻ ở trang cuối vẫn mở được. | |
| VIT-04 | Mở hai vị có và chưa có bài liên kết. Bấm “Bài thuốc chứa vị này”. | Vị đã liên kết hiện danh sách và mở được bài. Vị còn lại hiện thông báo chưa có liên kết. | |
| VIT-05 | Thu cửa sổ còn khoảng 390 px. Mở bộ lọc bộ phận dùng và cuộn danh sách. | Tiêu đề đọc được, lọc thao tác được, trang không tràn ngang vì bộ lọc hay thẻ. | |
| VIT-06 | Mở chi tiết vị có ảnh riêng và vị dùng ảnh minh họa. | Ảnh tải được, tên và mã đúng với thẻ tương ứng. | |

## 3. Đăng nhập và phân quyền

| Mã | Thao tác | Kết quả mong đợi | Kết quả |
|---|---|---|---|
| AUTH-01 ★ | Trong cửa sổ chưa đăng nhập, mở `/admin` và `/admin/lien-ket`. | Chuyển tới đăng nhập. | |
| AUTH-02 | Nhập mật khẩu sai rồi nhập đúng với từng vai trò. | Sai thì có thông báo. Đúng thì vào quản trị với đúng tài khoản. | |
| AUTH-03 ★ | Đăng nhập Editor và mở một bài QA có thành phần. | Editor gửi được đề xuất. Thao tác duyệt, liên kết trực tiếp và xóa thuộc quyền Admin. | |
| AUTH-04 | Trong phiên Admin, mở danh sách đề xuất và bài QA. | Admin truy cập được chức năng duyệt và sửa liên kết trực tiếp. | |
| AUTH-05 | Đăng xuất rồi mở lại trang quản trị, thử nút Back và tải lại. | Trang quản trị yêu cầu đăng nhập lại. | |
| AUTH-06 | Giữ hai phiên bằng hai cửa sổ độc lập, đổi qua lại sau khi Editor gửi đề xuất. | Vai trò và trạng thái đăng nhập không bị lẫn. | |

## 4. Quản trị và dữ liệu thử

| Mã | Thao tác | Kết quả mong đợi | Kết quả |
|---|---|---|---|
| ADM-01 | Mở Tổng quan và các mục quản trị. Cuộn dài danh sách thành phần. | Các trang mở được. Thanh điều hướng trái ghim trên màn hình rộng. | |
| ADM-02 ★ | Tạo hai bài tên `QA-Bài thử` bằng biểu mẫu. | Hai bài có mã tự sinh khác nhau. Mỗi bài mở và sửa riêng theo mã. | |
| ADM-03 | Thử lưu bài thiếu tên, sau đó sửa tên một bài QA hợp lệ. | Dữ liệu thiếu bị báo lỗi. Tên hợp lệ lưu đúng và vẫn giữ mã bài. | |
| ADM-04 | Trong danh sách bài thuốc quản trị, tìm theo tên và mã. Đổi bệnh danh, thể lâm sàng và trang. | Có thể tìm đúng bản ghi. Phân trang và bộ lọc giữ trạng thái phù hợp. | |
| ADM-05 | Tạo vị `QA-Vị thử`, chọn hoặc nhập thông tin theo biểu mẫu. Mở lại, đổi một trường và tải ảnh hợp lệ. | Vị lưu được. Thông tin và ảnh mới xuất hiện khi mở lại. | |
| ADM-06 | Thử tải tệp không phải ảnh ở vị QA. | Có thông báo hoặc từ chối tệp. Dữ liệu hiện có vẫn mở được. | |
| ADM-07 ★ | Mở [danh sách thành phần](http://127.0.0.1:8082/admin/lien-ket). Tìm riêng mã `SACH-NVH-NV-CSV-2632`. | Danh sách chung ưu tiên bài có thành phần dạng dòng. Mã mẫu hiện nhãn “Văn bản nguồn” thay cho số 0. | |
| ADM-08 | Thêm hai thành phần vào một bài QA, trong đó một dòng để trống liên kết. | Cả hai tên gốc hiển thị theo vị trí. Dòng chưa liên kết vẫn được lưu. | |
| ADM-09 | Với Admin, đổi liên kết một dòng QA rồi tải lại trang. | Vị liên kết và trạng thái phản ánh đúng lựa chọn. Tên thành phần gốc còn nguyên. | |
| ADM-10 | Khi vị QA đang được một bài dùng, thử nút xóa vị QA. | Hệ thống chặn hoặc báo rõ lý do vị đang có liên kết. Bài và vị vẫn mở được. | |
| ADM-11 | Xóa một dòng thành phần QA bằng tài khoản Admin. | Chỉ dòng được chọn biến mất. Các thành phần còn lại vẫn hiển thị. | |

## 5. Rà soát, đề xuất và nhật ký

| Mã | Thao tác | Kết quả mong đợi | Kết quả |
|---|---|---|---|
| FLOW-01 | Vào Rà soát mã vị, thử các tab trạng thái và tìm theo bài QA. | Danh sách khớp bộ lọc. Một vị trí có thể vắng ở tab Chờ duyệt nhưng vẫn hiện ở Tất cả nếu trạng thái khác. | |
| FLOW-02 | Chọn dòng chưa liên kết. Tìm vị theo tên hoặc mã rồi thử lưu khi chưa chọn kết quả. | Gợi ý có tên và mã. Lưu chưa hợp lệ không làm đổi liên kết. | |
| FLOW-03 ★ | Editor gửi đề xuất liên kết cho dòng QA. Kiểm tra bài trước khi Admin duyệt. | Đề xuất xuất hiện cho Admin. Liên kết hiện tại của bài chưa đổi. | |
| FLOW-04 ★ | Admin duyệt đề xuất QA rồi mở lại bài và nhật ký. | Liên kết đúng vị được ghi nhận. Nhật ký có tài khoản thực hiện, thời điểm và giá trị trước/sau. | |
| FLOW-05 ★ | Editor gửi đề xuất khác cho một dòng QA, Admin từ chối. | Đề xuất phản ánh trạng thái từ chối. Liên kết của bài giữ giá trị trước đó. | |
| FLOW-06 ★ | Admin bỏ liên kết đã duyệt ở bài QA. | Thành phần gốc vẫn còn, vị liên kết được gỡ. Nhật ký ghi thay đổi sang chưa liên kết. | |
| FLOW-07 | Tại Nhật ký, lọc theo mã bài và khoảng ngày Việt Nam. Nhập ngày bắt đầu lớn hơn ngày kết thúc. | Kết quả đúng mã và khoảng ngày. Khoảng đảo ngược có thông báo. | |
| FLOW-08 | Sau khi thử xong, xóa bài QA và vị QA bằng Admin khi vị không còn được dùng. | Bản ghi QA biến mất khỏi danh sách tương ứng. Dữ liệu sách gốc vẫn tra được. | |

## 6. Kiểm tra phiên và tốc độ

| Mã | Thao tác | Kết quả mong đợi | Kết quả |
|---|---|---|---|
| WEB-01 ★ | Đo ba lần tải trang chủ tìm `ho`, danh mục vị thuốc và trang quản trị thành phần. Ghi riêng lần đầu và các lần tiếp theo. | Trang tải đủ. Ghi số giây thực tế và đánh dấu lỗi nếu treo, timeout hoặc chuyển về đăng nhập bất ngờ. | |
| WEB-02 | Thử trên Edge hoặc Chrome với cửa sổ rộng và chiều rộng điện thoại. | Tiêu đề, ô lọc, phân trang và nút thao tác đọc được. Có thể thao tác bằng bàn phím trên các phần tử chính. | |
| WEB-03 | Tải lại trang sau khi tìm kiếm, đổi bộ lọc hoặc lưu liên kết. | Trang hiển thị đúng dữ liệu đã lưu và điều kiện tra cứu hiện tại. Không phát sinh thêm bản ghi do tải lại. | |

## Mẫu ghi lỗi

| Mã ca | Vai trò | URL | Dữ liệu nhập và các bước | Mong đợi | Thực tế | Ảnh hoặc log |
|---|---|---|---|---|---|---|
| | | | | | | |
