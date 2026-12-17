IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-TRI-041' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-TD-001', 186, 186, N'Ngộ độc kèm tiêu ra máu hoặc mửa ra máu', N'["Củ ráng bay","Dành dành","Hạt tía tô"]'),
    (N'SACH-NVH-TD-002', 186, 186, N'Trúng thuốc độc (nhiệt độc)', N'["Bột đậu xanh"]'),
    (N'SACH-NVH-TD-003', 187, 187, N'Trúng độc trùng, tiêu ra máu', N'["Da nhím"]'),
    (N'SACH-NVH-TD-004', 187, 187, N'Trúng độc ở khe nước', N'["Gốc cành cỏ xước (cành lá đỏ tía)","Rượu"]'),
    (N'SACH-NVH-TD-005', 187, 187, N'Trúng nước độc, đau đầu nhức mắt', N'["Ké đầu ngựa (cả cây, lá, cành)"]'),
    (N'SACH-NVH-TD-006', 187, 187, N'Cổ trướng đau bụng', N'["Xơ mướp","Ba đậu","Trầm mễ"]'),
    (N'SACH-NVH-TD-007', 187, 187, N'Uống nhầm thuốc độc phát cuồng, thổ tả, phiền muộn, gần chết', N'["Cát căn"]'),
    (N'SACH-NVH-TD-008', 187, 187, N'Ăn nhầm các thứ độc', N'["Gừng sống"]'),
    (N'SACH-NVH-TD-009', 187, 187, N'Ăn nhầm thịt lục súc độc', N'["Đậu ván trắng"]'),
    (N'SACH-NVH-TD-010', 188, 188, N'Ăn nhầm chất độc hoặc thịt độc', N'["Hạt mùi"]'),
    (N'SACH-NVH-TD-011', 188, 188, N'Trúng độc do ăn thịt ngựa, chó, cá hoặc cua', N'["Rễ lau"]'),
    (N'SACH-NVH-TD-012', 188, 188, N'Ăn nhầm gan ngựa độc', N'["Xương lợn"]'),
    (N'SACH-NVH-TD-013', 188, 188, N'Trúng thịt bò độc, thịt ngựa độc', N'["Sữa người"]'),
    (N'SACH-NVH-TD-014', 188, 188, N'Ăn nhầm cá độc, sinh bệnh cổ trướng, bụng trướng to', N'["Đậu đen"]'),
    (N'SACH-NVH-TD-015', 188, 188, N'Ăn cua trúng độc, buồn bực đau bụng', N'["Hạt hoặc lá tía tô"]'),
    (N'SACH-NVH-TD-016', 188, 188, N'Ăn nhầm mật con công', N'["Củ nghệ"]'),
    (N'SACH-NVH-TD-017', 188, 188, N'Ăn thịt vịt, trướng bụng, không tiêu', N'["Nước vo gạo nếp"]'),
    (N'SACH-NVH-TD-018', 188, 188, N'Ăn nhầm các thứ chim độc', N'["Đậu ván trắng"]'),
    (N'SACH-NVH-TD-019', 188, 188, N'Ăn nhiều rau quả làm lạnh dạ dày, trướng bụng, thở gấp, khó chịu', N'["Nhục quế","Cơm nguội"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-TD-%';
