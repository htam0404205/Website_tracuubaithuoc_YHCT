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
(N'SACH-NVH-TM-015', 207, 207, N'Huyền hồ | Hoài sơn | Toan táo', N'Nhóm 1. Huyền hồ, Hoài sơn, Toan táo sao.
Nhóm 2. Long đởm thảo, Bá tử nhân, Hậu phác tẩm gừng sao, Gừng sống, Trúc lịch.'),
(N'SACH-NVH-TM-017', 207, 207, N'Lá tre | Kim ngân | Gạo nếp sao vàng | Đậu đen sao xém', N'Phương 1. Lá tre, Kim ngân, Gạo nếp sao vàng, Đậu đen sao xém.
Phương 2. Đậu cọc rào, Vỏ khế, Cam thảo dây, Rau dệu.
Phương 3. Rau diếp cá, Tổ tò vò.'),
(N'SACH-NVH-TM-025', 209, 209, N'Huyền hồ | Kim anh tử (quả xoan vứt hột đi) | Rượu ấm hoặc nước sôi', N'Phương 1. Huyền hồ, Kim anh tử, Rượu ấm hoặc Nước sôi.
Phương 2. Khổ luyện, Huyền hồ, Rượu ấm.'),
(N'SACH-NVH-TM-026', 209, 209, N'Muội nồi | Nước tiểu', N'Phương 1. Muội nồi, Nước tiểu.
Phương 2. Đào nhân, Nước.
Phương 3. Can khương, Nước cơm.
Phương 4. Cành đào đằng Đông, Rượu.'),
(N'SACH-NVH-TM-027', 209, 209, N'Ngũ linh chi | Bào khương | Rượu nóng', N'Phương 1. Ngũ linh chi sao, Bào khương, Rượu nóng.
Phương 2. Đinh hương, Sáp vàng, Muội nồi, Nước giếng.');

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



