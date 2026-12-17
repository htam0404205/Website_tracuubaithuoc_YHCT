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
(N'SACH-NVH-TT-001', 81, 81, N'Trái ré | Muối | Nước cốt gừng', N'Nhóm 1. Trái ré, Muối, Nước cốt gừng, Nước.
Nhóm 2. Lá trâm bầu, Muối.'),
(N'SACH-NVH-TT-053', 91, 91, N'Hoắc hương | Ngải cứu | Lá bìm bìm | Bông Mã đề | Búp tre | Vỏ ổi giộp | Cây cải rừng | Tinh tre', N'Nhóm đầu. Hoắc hương, Ngải cứu, Lá bìm bìm, Bông Mã đề, Búp tre, Vỏ ổi giộp, Cây cải rừng, Tinh tre.
Nhóm dưới mục Thuốc sắc đặc. Hoa hòe sao, Sa nhân, Vỏ quả lựu trắng.
Nhóm xoa ở bụng. Quế chi, Đại hồi, Gừng tươi, Rượu.
Nhóm sách ghi khi không khỏi. Thanh đại, Muối trắng, Hành củ.');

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



