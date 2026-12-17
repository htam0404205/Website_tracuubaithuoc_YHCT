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
(N'SACH-NVH-DD-003', 221, 221, N'Ngải cứu khô | Sáp vàng', N'Phương 1. Ngải cứu khô, Sáp vàng.
Phương 2. Bồ kết.'),
(N'SACH-NVH-DD-004', 221, 221, N'Củ cải già', N'Phương 1. Củ cải già.
Phương 2. Lá Thầu dầu, Lá Tía tô.
Phương 3. Lá Ké đầu ngựa, Lá Quít hôi.'),
(N'SACH-NVH-DD-011', 222, 222, N'Thịt rắn hổ mang | Rượu', N'Phương 1. Thịt rắn hổ mang, Rượu.
Phương 2. Nam tinh, Nước tương, Thạch cao, Kinh giới, Địa cốt bì, Nước chè.'),
(N'SACH-NVH-DD-012', 222, 223, N'Đậu đen | Rượu', N'Phương 1. Đậu đen, Rượu.
Phương 2. Tỏi, Tằm vôi (Bạch cương tàm).
Phương 3. Hà thủ ô, Nước vo gạo, Hương phụ mễ, Hồ, Nước nấu với hành.
Phương 4. Mạn kinh tử, Rượu.'),
(N'SACH-NVH-DD-016', 223, 223, N'Hoa Kinh giới | Thạch cao | Nước chè', N'Phương 1. Hoa Kinh giới, Thạch cao, Nước chè.
Phương 2. Củ chuối hột.
Phương 3. Quyết minh tử sao, Nước chè.'),
(N'SACH-NVH-DD-018', 223, 223, N'Nam tinh | Lá Kinh giới | Hồ | Nước gừng', N'Phương 1. Nam tinh, Nước gừng, Lá Kinh giới, Hồ.
Phương 2. Quả Dành dành, Mật ong.');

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


