IF DB_NAME() <> N'YHCT_ThuSach' THROW 50001, 'Use YHCT_ThuSach.', 1;
SET XACT_ABORT ON;
BEGIN TRANSACTION;

DECLARE @Mau TABLE (Ma nvarchar(40), ViTri int, Trang nvarchar(80), ThanhPhan nvarchar(max), PRIMARY KEY (Ma, ViTri));
INSERT @Mau VALUES
(N'SACH-NVH-CM-003', 1, N'PDF trang 210 · trang in 212', N'Lá dành dành tươi | 40 | g
Muối ăn | 2 | g
Nước đun sôi để nguội | 40 | ml'),
(N'SACH-NVH-CM-003', 2, N'PDF trang 210 · trang in 212', N'Hoa cây cỏ tranh | 30 | g
Lá Trắc bá sao đen | 30 | g
Nước trước khi sắc | 600 | ml'),
(N'SACH-NVH-CM-004', 1, N'PDF trang 210 · trang in 212', N'Tía tô
Đậu đỏ
Rượu'),
(N'SACH-NVH-CM-004', 2, N'PDF trang 210 · trang in 212', N'Lá Ngải cứu | 2 | phần
Tinh tre | 2 | phần
Can khương | 1 | phần'),
(N'SACH-NVH-BDR-002', 1, N'PDF trang 256', N'Hoa hòe | 1 | lạng
Hạt dành dành sao | 2 | đc
Nước mới múc'),
(N'SACH-NVH-BDR-002', 2, N'PDF trang 256', N'Cá diếc
Lá hẹ
Rượu'),
(N'SACH-NVH-DD-024', 1, N'PDF trang 224 · trang in 228', N'Thang Tứ vật
Đại hoàng
Hoàng bá'),
(N'SACH-NVH-DD-024', 2, N'PDF trang 224 · trang in 228', N'Thang Tứ quân
Đại hoàng
Hoàng bá'),
(N'SACH-NVH-DTCS-010', 1, N'PDF trang 261 · trang in 266', N'Lá nhàu | 10 | lá
Lá thuốc cứu | 20 | lá
Lá Ngũ trảo | 1 | nắm
Giấm'),
(N'SACH-NVH-DTCS-010', 2, N'PDF trang 261 · trang in 266', N'Đuôi heo
Đậu đen'),
(N'SACH-NVH-DT-018', 1, N'PDF trang 218 · trang in 221', N'Xuyên tâm liên tươi
Nước | 1/2 | chén'),
(N'SACH-NVH-DT-018', 2, N'PDF trang 218 · trang in 221', N'Lá cây dương tươi');

IF EXISTS (
    SELECT 1 FROM @Mau m LEFT JOIN dbo.BaiThuoc b ON b.MaBaiThuoc = m.Ma
    WHERE b.MaBaiThuocDungChung IS NULL
) THROW 50002, 'A source record is missing.', 1;

INSERT dbo.CongThucBaiThuoc (MaBaiThuocDungChung, ViTri, Ten, ThanhPhan, TrangNguon)
SELECT b.MaBaiThuocDungChung, m.ViTri, CONCAT(N'Phương ', m.ViTri), m.ThanhPhan, m.Trang
FROM @Mau m JOIN dbo.BaiThuoc b ON b.MaBaiThuoc = m.Ma
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.CongThucBaiThuoc c WITH (UPDLOCK, HOLDLOCK)
    WHERE c.MaBaiThuocDungChung = b.MaBaiThuocDungChung AND c.ViTri = m.ViTri
);
SELECT @@ROWCOUNT AS PhuongMoi;
COMMIT TRANSACTION;

SELECT DISTINCT b.MaBaiThuocDungChung, b.MaBaiThuoc FROM @Mau m JOIN dbo.BaiThuoc b ON b.MaBaiThuoc = m.Ma;
