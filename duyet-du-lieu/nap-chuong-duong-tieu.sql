IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-CM-029' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-DT-001', 216, 216, N'Tiểu dầm (Bạch tuyết đơn)', N'["Bạch linh","Ý dĩ","Khiếm thực (củ súng)","Củ mài","Liên nhục","Ích trí nhân"]'),
    (N'SACH-NVH-DT-002', 216, 216, N'Tiểu dầm', N'["Phá cố chỉ"]'),
    (N'SACH-NVH-DT-003', 216, 216, N'Tiểu mê, tiểu dầm I', N'["Phá cố chỉ","Nước trà"]'),
    (N'SACH-NVH-DT-004', 216, 216, N'Tiểu mê, tiểu dầm II', N'["Trứng vịt","Cà cuống","Gỗ vang"]'),
    (N'SACH-NVH-DT-005', 216, 217, N'Tiểu ra máu I', N'["Buồng cau chưa trổ (cọng và trái non)","Nước"]'),
    (N'SACH-NVH-DT-006', 217, 217, N'Tiểu ra máu II', N'["Trứng vịt","Cà cuống","Vỏ cây vang"]'),
    (N'SACH-NVH-DT-007', 217, 217, N'Tiểu ra máu III', N'["Củ nghệ","Hành tăm"]'),
    (N'SACH-NVH-DT-008', 217, 217, N'Tiểu ra máu IV', N'["Ô mai","Giấm","Nước rau sam"]'),
    (N'SACH-NVH-DT-009', 217, 217, N'Tiểu không thông I', N'["Rễ rau","Cơm gạo","Rễ tranh"]'),
    (N'SACH-NVH-DT-010', 217, 217, N'Tiểu nước vàng do cơ thể nóng, nước tiểu màu sậm', N'["Trái dành dành","Rau má","Me đất"]'),
    (N'SACH-NVH-DT-011', 217, 217, N'Tiểu láu I', N'["Lông đuôi gà trống"]'),
    (N'SACH-NVH-DT-012', 217, 217, N'Tiểu buốt, tiểu gắt', N'["Lá cây Cối xay tươi","Lá Bồ công anh","Cỏ Hàn the","Lá Tre gai"]'),
    (N'SACH-NVH-DT-013', 217, 217, N'Tiểu láu II', N'["Lông đuôi gà cồ","Rượu hoặc nước cơm rượu hoặc nước trà nóng"]'),
    (N'SACH-NVH-DT-014', 218, 218, N'Đàn bà tiểu gắt, ngày tiểu nhiều lần, mỗi lần 1 chút', N'["Sa sâm","Cam thảo","Thông thảo","Đăng tâm","Bạch truật","Huỳnh kỳ","Hoài sơn"]'),
    (N'SACH-NVH-DT-015', 218, 218, N'Tiểu không thông II', N'["Rễ cau non"]'),
    (N'SACH-NVH-DT-016', 218, 218, N'Tiểu gắt do viêm nhiệt', N'["Rau trai","Muối"]'),
    (N'SACH-NVH-DT-017', 218, 218, N'Sanh mà bí tiểu', N'["Rễ dừa non","Rễ dứa gai non","Nước giữa dòng sông"]'),
    (N'SACH-NVH-DT-018', 218, 218, N'Người già tiểu đêm', N'["Xuyên tâm liên tươi","Nước"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-DT-%';
