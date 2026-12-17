IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-DD-072' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-MNGu-001', 233, 233, N'Mất ngủ', N'["Nước lòng sông","Gạo nếp","Bán hạ"]'),
    (N'SACH-NVH-MNGu-002', 233, 233, N'Buồn phiền mất ngủ', N'["Táo","Hành tăm"]'),
    (N'SACH-NVH-MNGu-003', 233, 233, N'Đởm hư mất ngủ, tâm hay hồi hộp', N'["Táo nhân","Sâm","Thần sa","Nhũ hương","Nước sắc lá tre"]'),
    (N'SACH-NVH-MNGu-004', 233, 233, N'Sợ run không ngủ được', N'["Táo nhân sao","Phục linh","Bạch truật","Sâm","Cam thảo","Sinh khương"]'),
    (N'SACH-NVH-MNGu-005', 233, 233, N'Trong xương nóng như đốt, mất ngủ tâm buồn phiền', N'["Táo nhân","Gạo","Nước ép Địa hoàng"]'),
    (N'SACH-NVH-MNGu-006', 233, 233, N'Đởm hư mất ngủ', N'["Xương đầu ngựa","Nhũ hương","Táo nhân","Rượu ấm"]'),
    (N'SACH-NVH-MNGu-007', 233, 233, N'Ngủ nhiều hoặc không ngủ được', N'["Táo nhân","Nhân sâm","Bạch linh"]'),
    (N'SACH-NVH-MNGu-008', 234, 234, N'Thuốc an thần, chữa cao huyết áp', N'["Cao Lạc tiên","Lá dâu tằm","Bá tử nhân","Lá vông nem","Long nhãn","Mạch môn","Viễn chí","Thảo quyết minh","Đại táo","Đường nước"]');

DECLARE @Moi TABLE (Ma nvarchar(40) PRIMARY KEY, Id bigint);
INSERT dbo.BaiThuoc (MaBaiThuoc, TenBaiThuoc, MaVanBan, TrangBatDau, TrangKetThuc, ThanhPhanNguyenVan)
OUTPUT inserted.MaBaiThuoc, inserted.MaBaiThuocDungChung INTO @Moi
SELECT m.Ma, m.Ten, @Sach, m.TrangDau, m.TrangCuoi,
       (SELECT STRING_AGG(CONVERT(nvarchar(max), c.value), N' | ')
            WITHIN GROUP (ORDER BY CONVERT(int, c.[key])) FROM OPENJSON(m.ThanhPhan) c)
FROM @Mau m
WHERE NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc b WITH (UPDLOCK, HOLDLOCK) WHERE b.MaBaiThuoc = m.Ma);

INSERT dbo.ThanhPhanBaiThuoc (MaBaiThuocDungChung, ViTri, TenGoc, TrangThai)
SELECT n.Id, CONVERT(int, c.[key]) + 1, c.value, 'REVIEW'
FROM @Mau m JOIN @Moi n ON n.Ma = m.Ma
CROSS APPLY OPENJSON(m.ThanhPhan) c;

DECLARE @ThanhPhanMoi int = @@ROWCOUNT;
COMMIT TRANSACTION;

SELECT (SELECT COUNT(*) FROM @Moi) AS ToaMoi, @ThanhPhanMoi AS ThanhPhanMoi;
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-MNGu-%';
