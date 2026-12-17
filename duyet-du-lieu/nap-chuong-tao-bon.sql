IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-HD-047' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-TB-001', 162, 162, N'Huyết hư, phổi ráo, da khô, táo bón', N'["Thiên môn đông","Nước trà"]'),
    (N'SACH-NVH-TB-002', 162, 162, N'Phong nhiệt ở đại tràng, táo bón', N'["Bồ kết","Chỉ xác","Mật"]'),
    (N'SACH-NVH-TB-003', 163, 163, N'Khí kết ngực đầy, khí nghịch xông lên táo bón', N'["Chỉ xác","Mộc thông","Thanh bì","Trần bì","Tang bạch bì","Hạt cải củ","Hạt bìm bìm","Hồi hương","Nga truật","Tam lăng","Bột gạo"]'),
    (N'SACH-NVH-TB-004', 163, 163, N'Người tráng kiện bị khí huyết kết nhiệt, táo bón', N'["Hương phụ","Chỉ xác","Đào nhân","Ô dược","Hạt tía tô","Nước Trần bì"]'),
    (N'SACH-NVH-TB-005', 163, 163, N'Người già yếu táo bón', N'["Hành trắng (cọng và rễ)","Nước mới múc","Cao da trâu","Mật"]'),
    (N'SACH-NVH-TB-006', 163, 163, N'Táo bón I', N'["Hành trắng (cọng và rễ)","Gừng sống","Đậu xị","Muối"]'),
    (N'SACH-NVH-TB-007', 163, 163, N'Táo bón ở người yếu hoặc dùng nhiều đồ cay nóng', N'["Trần bì","Cành lá tía tô non","Chỉ xác","Mộc thông"]'),
    (N'SACH-NVH-TB-008', 163, 163, N'Phương thuốc nhuận khí lợi ruột, trị táo bón', N'["Hạt tía tô","Hạt gai dầu","Gạo"]'),
    (N'SACH-NVH-TB-009', 163, 163, N'Đại tiện bí kết đến nỗi hôn mê bất tỉnh', N'["Ốc nhồi cả vỏ","Muối"]'),
    (N'SACH-NVH-TB-010', 164, 164, N'Táo bón, phân tắc trong ruột sưng đau không thông', N'["Đào nhân"]'),
    (N'SACH-NVH-TB-011', 164, 164, N'Bí đại tiện do có thấp nhiệt trong trường vị', N'["Binh lang","Hành"]'),
    (N'SACH-NVH-TB-012', 164, 164, N'Truyền trị chứng bụng trướng đầy, đại tiện bí kết', N'["Nghệ vàng","Mủ cây vú bò"]'),
    (N'SACH-NVH-TB-013', 164, 164, N'Truyền trị đại tiện không thông', N'["Củ rẻ quạt già"]'),
    (N'SACH-NVH-TB-014', 164, 164, N'Truyền trị chứng táo kết bụng trướng lên, mặt vàng mà sưng, ợ chua ăn không được', N'["Gạo nếp","Can khương","Vỏ quít","Ba đậu","Hồ","Nước sắc gừng và tía tô"]'),
    (N'SACH-NVH-TB-015', 164, 164, N'Táo bón II', N'["Hòe hoa"]'),
    (N'SACH-NVH-TB-016', 164, 164, N'Táo bón III', N'["Hành trắng cả rễ","Gừng sống","Muối","Đậu xị"]'),
    (N'SACH-NVH-TB-017', 164, 164, N'Táo bón IV', N'["Chỉ thực","Bồ kết","Nước cơm"]'),
    (N'SACH-NVH-TB-018', 164, 164, N'Táo bón V', N'["Mủ trắng cây vú bò","Bồ hóng bếp","Gừng"]'),
    (N'SACH-NVH-TB-019', 165, 165, N'Táo bón VI', N'["Hạt bìm bìm","Nước gừng"]'),
    (N'SACH-NVH-TB-020', 165, 165, N'Táo bón VII', N'["Hạt bìm bìm","Chỉ xác","Mật"]'),
    (N'SACH-NVH-TB-021', 165, 165, N'Đại tiện bí kết', N'["Cao da trâu","Hành trắng","Mật"]'),
    (N'SACH-NVH-TB-022', 165, 165, N'Người già bị phong hư mà táo bón', N'["Bồ kết lâu ngày","Rượu"]'),
    (N'SACH-NVH-TB-023', 165, 165, N'Truyền trị đại tiện bí vì phong', N'["Tật lê","Tạo giác","Mật hoặc váng sữa"]'),
    (N'SACH-NVH-TB-024', 165, 165, N'Kinh phương trị đại tiện bí vì phong và khí', N'["Hạt củ cải","Bột bồ kết"]'),
    (N'SACH-NVH-TB-025', 165, 165, N'Phép thông khoan bằng dầu', N'["Hành trắng","Dầu vừng"]'),
    (N'SACH-NVH-TB-026', 165, 165, N'Thông khoan bằng mật', N'["Mật","Bột Tạo giác"]'),
    (N'SACH-NVH-TB-027', 165, 165, N'Thông khoan bằng mật lợn', N'["Mật lợn","Giấm"]'),
    (N'SACH-NVH-TB-028', 165, 165, N'Thông khoan bằng gừng', N'["Gừng","Nước muối"]'),
    (N'SACH-NVH-TB-029', 166, 166, N'Nhuận tràng I', N'["Rau mồng tơi","Rau đay tươi","Khoai sọ"]'),
    (N'SACH-NVH-TB-030', 166, 166, N'Nhuận tràng II', N'["Cỏ mực","Lá muồng","Mắc cỡ","Mè đen"]'),
    (N'SACH-NVH-TB-031', 166, 167, N'Bổ âm nhuận tràng', N'["Bột lá dâu bánh tẻ","Bột vừng đen","Mật ong cô lại"]'),
    (N'SACH-NVH-TB-032', 167, 167, N'Bí đại tiện I', N'["Bồ kết","Xà phòng giặt (cục)"]'),
    (N'SACH-NVH-TB-033', 167, 167, N'Bí đại tiện II', N'["Ốc lá","Muối đen","Tiêu"]'),
    (N'SACH-NVH-TB-034', 167, 168, N'Bí đại tiện III', N'["Đại hoàng","Chỉ xác","Cam thảo"]'),
    (N'SACH-NVH-TB-035', 168, 168, N'Bí đại tiện (người lớn và trẻ em)', N'["Rễ Lục bình","Muối"]'),
    (N'SACH-NVH-TB-036', 168, 168, N'Thuốc xổ thông lợi', N'["Đại hoàng","Chỉ xác"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-TB-%';
