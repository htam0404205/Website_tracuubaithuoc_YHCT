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
(N'SACH-NVH-DD-024', 224, 224, N'Thang Tứ vật | Đại hoàng | Hoàng bá', N'Phương 1. Thang Tứ vật, Đại hoàng, Hoàng bá.
Phương 2. Thang Tứ quân, Đại hoàng, Hoàng bá.'),
(N'SACH-NVH-DD-030', 225, 225, N'Hùng hoàng | Tế tân', N'Phương 1. Hùng hoàng, Tế tân.
Phương 2. Xuyên khung, Phòng phong, Bạch chỉ, Rượu.');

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



