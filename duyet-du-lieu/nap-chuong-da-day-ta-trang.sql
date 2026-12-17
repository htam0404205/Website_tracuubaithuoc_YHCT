IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-NM-044' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-DDTT-001', 131, 131, N'Sa dạ dày', N'["Mề gà","Mạch nha (đường mạch nha)"]'),
    (N'SACH-NVH-DDTT-002', 131, 132, N'Hẹ', N'["Lá hẹ","Hoa đu đủ đực","Hạt chanh","Đường","Nước"]'),
    (N'SACH-NVH-DDTT-003', 132, 133, N'Cắt cơn đau dạ dày I', N'["Củ gấu","Vỏ quít","Lá Khổ sâm","Lá củ cây độc lực"]'),
    (N'SACH-NVH-DDTT-004', 133, 133, N'Cắt cơn đau dạ dày II', N'["Lá khôi","Khổ sâm","Bồ công anh","Nhân trần","Chút chít"]'),
    (N'SACH-NVH-DDTT-005', 133, 133, N'Cắt cơn đau dạ dày III', N'["Bột lá khôi","Đường kính","Bột gạo nếp"]'),
    (N'SACH-NVH-DDTT-006', 133, 133, N'Cắt cơn đau dạ dày IV', N'["Độc lực","Khiên ngưu","Bồ công anh","Bưởi bung","Ô dược","Nhân trần","Trần bì","Vọng cách","Nam mộc hương","Khổ sâm"]'),
    (N'SACH-NVH-DDTT-007', 133, 133, N'Loét dạ dày I', N'["Gạo tẻ","Ô tặc cốt","Mẫu lệ","Tiểu hồi hương","Hương phụ tứ chế","Chích thảo","Bạch cập"]'),
    (N'SACH-NVH-DDTT-008', 134, 134, N'Bài thuốc chữa đau dạ dày', N'["Lá dung (hoa trắng)","Lá dạ cẩm","Cỏ xước","Lá thủ ô trắng"]'),
    (N'SACH-NVH-DDTT-009', 134, 134, N'Viêm dạ dày', N'["Rau má","Bột cát căn","Rau muống","Cỏ hàn the","Lá mơ","Cỏ nhọ nồi"]'),
    (N'SACH-NVH-DDTT-010', 134, 134, N'Loét dạ dày thể thực nhiệt', N'["Lá khôi","Bồ công anh","Khổ sâm","Trần bì","Cao ngải cứu","Vỏ bưởi"]'),
    (N'SACH-NVH-DDTT-011', 134, 134, N'Loét dạ dày thể hàn nhiệt phức tạp', N'["Cây Loét mồm","Trần bì","Vỏ bưởi đào","Bồ công anh Bắc"]'),
    (N'SACH-NVH-DDTT-012', 134, 135, N'Loét dạ dày thể hư hàn', N'["Lưu hoàng","Trứng gà","Lưu hoàng chế","Ngô tẻ","Ngô nếp","Đậu đen"]'),
    (N'SACH-NVH-DDTT-013', 135, 135, N'Thuốc dạ dày I', N'["Thạch tín","Phèn phi","Bồ kết","Thạch đại","Lá ngung","Mộc hương"]'),
    (N'SACH-NVH-DDTT-014', 135, 135, N'Loét dạ dày II', N'["Tam thất","Mật","Nghệ","Sâm"]'),
    (N'SACH-NVH-DDTT-015', 135, 135, N'Thuốc đau dạ dày', N'["Lá khôi","Bồ công anh","Ngải cứu","Vỏ bưởi đào","Trần bì","Khổ sâm","Cam thảo đất"]'),
    (N'SACH-NVH-DDTT-016', 136, 136, N'Thuốc chữa dạ dày kinh niên', N'["Trần bì","Chỉ thực","Bán hạ","Mạch nha","Phục linh","Hoàng cầm","Thần khúc","Hồ hoàng liên","Sơn tra","Bạch thược","Liên kiều","Huyền hồ","Hương phụ","Mẫu lệ","Hậu phác","Đại hoàng","Thanh bì","Hồ ma nhân","Cát cánh","La bạc tử"]'),
    (N'SACH-NVH-DDTT-017', 136, 136, N'Thuốc dạ dày II', N'["Xuyên khung","Đại hoàng","Thương truật","Ô dược","Ngô thù du","Mộc hương","Chi tử","Hoàng liên","Chỉ xác","Hương phụ","Nhục quế","Thần khúc","Hậu phác"]'),
    (N'SACH-NVH-DDTT-018', 136, 136, N'Viêm loét dạ dày', N'["Mai mực","Lá cà độc dược","Cam thảo","Sơn tam nại","Nhũ hương","Thổ bối mẫu","Nghệ","Nước cất"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-DDTT-%';
