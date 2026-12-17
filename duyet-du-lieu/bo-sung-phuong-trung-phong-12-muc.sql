IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'Use the 8082 test database YHCT_ThuSach.', 1;
SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRANSACTION;

DECLARE @DoiChieu TABLE (
    Ma nvarchar(40) PRIMARY KEY,
    TrangDau int NOT NULL,
    TrangCuoi int NOT NULL,
    ThanhPhanCu nvarchar(max) NOT NULL,
    CacPhuong nvarchar(max) NOT NULL
);

INSERT @DoiChieu VALUES
(N'SACH-NVH-TP-002', 240, 240, N'Đậu đen lớn hạt', N'Phương 1. Đậu đen lớn hạt.
Phương 2. Hoa Kinh giới, Rượu.
Phương 3. Hạt cải, Giấm.
Phương 4. Hạt củ cải, Trư nha, Tạo giác.'),
(N'SACH-NVH-TP-003', 241, 241, N'Nước vòi măng tre (Trúc lịch) | Nước cốt gừng (Khương trấp)', N'Phương 1. Trúc lịch, Nước cốt gừng.
Phương 2. Trúc lịch, Nước cốt gừng, Nước sắn dây tươi, Mật ong.
Phương 3. Nam tinh, Long não.
Phương 4. Bồ kết, Mỡ lợn, Rượu, Nước sôi.
Phương 5. Lão bổ đằng, Thạch xương bồ, Lá Ké đầu ngựa, Bạch long bì, Đại bì đằng, Gừng.
Phương 6. Ba đậu.
Phương 7. Toàn yết, Lá Bạc hà.
Phương 8. Quất hồng, Nước.'),
(N'SACH-NVH-TP-012', 242, 243, N'Vỏ cây hòe | Nước | Rượu', N'Phương 1. Vỏ cây hòe, Nước, Rượu.
Phương 2. Lá đào.
Phương 3. Vỏ cây quít, Rượu.'),
(N'SACH-NVH-TP-013', 243, 243, N'Bèo ván | Mật | Nước đậu đen ngâm rượu', N'Phương 1. Bèo ván, Mật, Nước đậu đen ngâm rượu.
Phương 2. Lá và cành cây liễu, Kinh giới, Mật ong, Trúc lịch.'),
(N'SACH-NVH-TP-015', 243, 243, N'Đất chuột đùn', N'Phương 1. Đất chuột đùn.
Phương 2. Phân tằm.
Phương 3. Cành và lá Ké đầu ngựa, Rượu hoặc Nước đậu.'),
(N'SACH-NVH-TP-017', 244, 244, N'Bạch cương tàm | Nhục quế | Rượu', N'Phương 1. Bạch cương tàm, Nhục quế, Rượu.
Phương 2. Quế, Nước.'),
(N'SACH-NVH-TP-029', 245, 245, N'Hùng hoàng | Bạch chỉ | Rượu', N'Phương 1. Hùng hoàng, Bạch chỉ, Rượu.
Phương 2. Hùng hoàng, Kinh giới, Đỗ đen, Rượu.'),
(N'SACH-NVH-TP-033', 245, 246, N'Vôi sống | Giấm | Hột cây thông | Rượu', N'Phương 1. Vôi sống, Giấm. Phần sách ghi dùng trong: Hột cây thông, Rượu.
Phương 2. Hột Ba đậu.
Phương 3. Lá mít, Vôi.'),
(N'SACH-NVH-TP-035', 246, 246, N'Tủy bò | Mật đã luyện | Bột mì rang | Gạo rang | Rượu', N'Phương 1. Tủy bò, Mật, Bột mì rang, Gạo rang, Rượu.
Phương 2. Ngũ linh chi, Nước, Rượu. Thang Tục mệnh ghi sau nhóm này gồm Phòng kỷ, Quế, Hạnh nhân, Hoàng cầm, Cam thảo, Xuyên khung, Nhân sâm, Ma hoàng, Phụ tử, Đại táo, Gừng.'),
(N'SACH-NVH-TP-037', 246, 246, N'Sinh phụ tử | Khương hoạt | Ô dược | Gừng', N'Phương 1. Sinh phụ tử, Khương hoạt, Ô dược, Gừng.
Phương 2. Rễ và lá cây Địa dương (Bồ cu vẽ), Nước.'),
(N'SACH-NVH-TP-039', 247, 247, N'Bạch phụ tử | Cương tàm | Toàn yết | Rượu nóng', N'Phương 1. Bạch phụ tử, Cương tàm, Toàn yết, Rượu nóng.
Phương 2. Thương truật, Xuyên tiêu, Rượu.'),
(N'SACH-NVH-TP-041', 247, 247, N'Thiên nam tinh | Phòng phong | Nước tiểu', N'Phương 1. Thiên nam tinh, Phòng phong, Nước tiểu.
Phương 2. Trúc lịch.');

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-PTTT-076');
IF @Sach IS NULL OR EXISTS (
    SELECT 1
    FROM @DoiChieu d
    LEFT JOIN dbo.BaiThuoc b WITH (UPDLOCK, HOLDLOCK)
      ON b.MaBaiThuoc = d.Ma AND b.MaVanBan = @Sach
     AND b.TrangBatDau = d.TrangDau AND b.TrangKetThuc = d.TrangCuoi
     AND b.ThanhPhanNguyenVan IN (d.ThanhPhanCu, d.CacPhuong)
    WHERE b.MaBaiThuoc IS NULL
)
    THROW 50002, 'A target record changed since reconciliation.', 1;

UPDATE b
SET ThanhPhanNguyenVan = d.CacPhuong, NgayCapNhat = SYSUTCDATETIME()
FROM dbo.BaiThuoc b
JOIN @DoiChieu d ON d.Ma = b.MaBaiThuoc
WHERE b.MaVanBan = @Sach AND b.ThanhPhanNguyenVan = d.ThanhPhanCu;

SELECT @@ROWCOUNT AS BaiDaCapNhat;
COMMIT TRANSACTION;

SELECT b.MaBaiThuocDungChung, b.MaBaiThuoc, b.TenBaiThuoc
FROM dbo.BaiThuoc b
JOIN @DoiChieu d ON d.Ma = b.MaBaiThuoc
ORDER BY b.TrangBatDau, b.MaBaiThuoc;



