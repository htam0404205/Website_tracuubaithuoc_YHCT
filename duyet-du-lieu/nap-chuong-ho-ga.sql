IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-HS-081' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-HG-001', 31, 31, N'Bài thuốc trị ho gà', N'["Mật gà","Hạt mướp đắng","Đường","Hạt chanh"]'),
    (N'SACH-NVH-HG-002', 31, 31, N'Bài thuốc ho gà I', N'["Trần bì","Sinh cam thảo (tả hỏa)","Bạch phàn phi","Mầm mạ nếp"]'),
    (N'SACH-NVH-HG-003', 31, 31, N'Bài thuốc ho gà II', N'["Huyết dụ","Tầm gửi cây dâu","Tầm gửi cây chanh","Trắc bách diệp"]'),
    (N'SACH-NVH-HG-004', 31, 32, N'Ho gà I', N'["Bán hạ tẩm Bồ kết","Bán hạ tẩm Cam thảo","Bán hạ tẩm Phèn chua"]'),
    (N'SACH-NVH-HG-005', 32, 32, N'Ho gà II', N'["Tang bạch bì","Cam thảo đất","Bách bộ","Nhọ nồi","Củ sả","Bạch phàn","Rau má","Trần bì","Ô mai","Lá táo","Lá chanh","Mần trầu","Rau sam"]'),
    (N'SACH-NVH-HG-006', 32, 32, N'Bài thuốc ho gà trẻ em', N'["Cây cỏ gà","Lá chanh","Rau má","Cỏ nhọ nồi","Vỏ trứng gà ấp","Hoa đu đủ đực"]'),
    (N'SACH-NVH-HG-007', 32, 32, N'Bài thuốc ho gà III', N'["Độc lực","Hạnh nhân","Vòi voi","Cát cánh","Mặt quỷ","Mạch môn"]'),
    (N'SACH-NVH-HG-008', 32, 32, N'Thuốc chữa ho gà', N'["Rễ dâu","Rau sam","Lá chanh","Rau má","Địa liền","Tía tô","Đường"]'),
    (N'SACH-NVH-HG-009', 33, 33, N'Bài thuốc ho gà IV', N'["Hoa đu đủ đực","Rễ chanh","Rễ cây xương rồng","Rau má","Lá táo dại","Cây chua me đất","Lá hẹ","Cỏ nhọ nồi","Gừng tươi","Đường trắng"]'),
    (N'SACH-NVH-HG-010', 33, 33, N'Bài thuốc ho gà V', N'["Lá chanh","Củ sả","Lá táo dại","Gừng tươi","Cỏ gà","Cỏ sữa nhỏ lá","Vỏ rễ dâu","Hoa đu đủ đực"]'),
    (N'SACH-NVH-HG-011', 33, 33, N'Ho gà III', N'["Lá chanh","Lá táo","Tinh tre","Gừng tươi"]'),
    (N'SACH-NVH-HG-012', 34, 34, N'Bài thuốc ho gà VI', N'["Hùng hoàng","Phèn phi","Cam thảo","Bột sắn sống","Bán hạ chế","Trần bì sao","Hạnh nhân","Lá tía tô","Xương bồ","Bách bộ tẩm mật"]'),
    (N'SACH-NVH-HG-013', 34, 34, N'Ho gà và các loại ho khác', N'["Lá chanh","Bách bộ","Chua me","Rễ dâu","Lá táo","Sài đất","Cỏ gà","Cam thảo đất","Rau má","Lá ngâu","Cỏ sữa","Hoa đu đủ đực","Vỏ trứng gà","Rau má lá mùng","Đường"]'),
    (N'SACH-NVH-HG-014', 34, 34, N'Bài thuốc ho gà VII', N'["Cây cà gai leo","Lá chanh"]'),
    (N'SACH-NVH-HG-015', 34, 34, N'Bài thuốc ho gà VIII', N'["Cao Bách bộ","Trần bì","Cao Tô tử","Cao Tử uyển","Teinture de valériane","Bromoforme officinal","Bromure de potassium","Nước cất"]'),
    (N'SACH-NVH-HG-016', 34, 35, N'Ho gà IV', N'["Hy thiêm","Tang bạch bì","Lá táo","Lá chanh","Mật ong","Lá La hán (Tỳ bà diệp)"]'),
    (N'SACH-NVH-HG-017', 35, 35, N'Ho gà V', N'["Lá hẹ","Xương rồng","Chua me đất","Húng lủi","Hoa hồng bạch","Hạt mướp đắng","Đường"]'),
    (N'SACH-NVH-HG-018', 35, 35, N'Ho gà đầy bụng lạnh có đàm', N'["Ô mai nhục","Trần bì","Cam thảo","Bạch linh","Bán hạ chế","Gừng sống","Tinh tre"]'),
    (N'SACH-NVH-HG-019', 35, 35, N'Ho gà VI', N'["Phục linh","Bán hạ","Qua lâu","Tinh tre","Bối mẫu","Đình lịch","Tang bạch bì","Sinh cam thảo"]'),
    (N'SACH-NVH-HG-020', 35, 35, N'Ho gà VII', N'["Rễ dâm bụt đỏ","Rễ cúc tần","Rễ rau dệu"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-HG-%';

