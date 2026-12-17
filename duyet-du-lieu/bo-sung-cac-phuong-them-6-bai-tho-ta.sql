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
(N'SACH-NVH-TT-039', 89, 89, N'Gừng sống | Rượu', N'Phương 1. Gừng sống, Rượu.
Phương 2. Rau nghể, Nước.
Phương 3. Bồ kết.'),
(N'SACH-NVH-TT-040', 89, 89, N'Lá Ké đầu ngựa tươi', N'Phương 1. Lá Ké đầu ngựa tươi, Nước.
Phương 2. Đồng tiền cổ, Mộc qua, Ô mai, Nước.'),
(N'SACH-NVH-TT-041', 89, 89, N'Lá dâu', N'Phương 1. Lá dâu.
Phương 2. Vải nhuộm chàm, Giấm.
Phương 3. Muội nồi, Rượu.
Phương 4. Gừng sống, Rượu. Sách ghi thêm Gừng sống ở phần dùng ngoài.
Phương 5. Tỏi nhỏ, Muối, Ngải cứu.'),
(N'SACH-NVH-TT-042', 89, 89, N'Lá Trắc bá', N'Phương 1. Lá Trắc bá hoặc Cành Trắc bá, Nước.
Phương 2. Tỏi.'),
(N'SACH-NVH-TT-043', 89, 89, N'Đậu ván trắng (Bạch biển đậu) | Giấm', N'Phương 1. Đậu ván trắng (Bạch biển đậu), Giấm. Sách ghi có thể dùng lá thay hột, và có phương gia Hương nhu.
Phương 2. Giấm, Bông cũ.'),
(N'SACH-NVH-TT-057', 93, 93, N'Tỏi', N'Phương 1. Tỏi.
Phương 2. Hoàng bá, Cháo, Nước cơm.
Phương 3. Lòng trắng trứng gà, Hoàng bá, Nước cơm.');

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

