IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-GS-030' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-TRI-001', 178, 178, N'Kinh trị 5 chứng trĩ', N'["Hoa hòe","Kinh giới","Chỉ xác","Lá ngải cứu","Bột phèn chua"]'),
    (N'SACH-NVH-TRI-002', 178, 178, N'Trĩ mới phát', N'["Rau sam"]'),
    (N'SACH-NVH-TRI-003', 179, 179, N'Trĩ rò lâu năm', N'["Tua sen","Hạt bìm bìm đen","Đương quy","Rượu"]'),
    (N'SACH-NVH-TRI-004', 179, 179, N'Trĩ rò mới phát', N'["Kén tằm","Móng tay","Tóc trẻ con","Mật"]'),
    (N'SACH-NVH-TRI-005', 179, 179, N'Thử trĩ, đau nhức', N'["Ốc nhồi","Phèn chua"]'),
    (N'SACH-NVH-TRI-006', 179, 179, N'Trường trĩ, khí trĩ, máu mủ đầm đìa', N'["Xuyên sơn giáp","Nhục đậu khấu","Nước cơm"]'),
    (N'SACH-NVH-TRI-007', 179, 179, N'Trường trĩ ra máu lâu năm', N'["Cỏ Tháp bút","Chỉ xác","Can khương","Đại hoàng"]'),
    (N'SACH-NVH-TRI-008', 179, 179, N'Trĩ rò ra máu I', N'["Ích mẫu tươi"]'),
    (N'SACH-NVH-TRI-009', 180, 180, N'Trĩ ra máu', N'["Lá hòe"]'),
    (N'SACH-NVH-TRI-010', 180, 180, N'Trị 5 loại trĩ ra máu', N'["Mộc nhĩ cây dâu","Đậu đỏ"]'),
    (N'SACH-NVH-TRI-011', 180, 180, N'Chuyên trị 5 loại trĩ', N'["Mai ba ba","Da nhím","Tổ ong","Móng chân giò lợn đeo giá trái"]'),
    (N'SACH-NVH-TRI-012', 180, 180, N'“Thử bao hạch” thịt đùn ra như hạch chuột, đau buốt mà chưa thành mủ', N'["Lá Trắc bá","Muối"]'),
    (N'SACH-NVH-TRI-013', 180, 180, N'Thử nhũ trĩ, thịt đùn như vú chuột', N'["Nghể răm"]'),
    (N'SACH-NVH-TRI-014', 181, 181, N'Trĩ đã hàng chục năm', N'["Mật gấu"]'),
    (N'SACH-NVH-TRI-015', 181, 181, N'Trĩ đau nhức không chịu nổi', N'["Rết to đầu đỏ chân","Dầu vừng","Ngũ bội tử"]'),
    (N'SACH-NVH-TRI-016', 181, 181, N'Phong trĩ sưng đau, lúc phát lúc không', N'["Bạch cương tàm","Ô mai","Gừng","Mật"]'),
    (N'SACH-NVH-TRI-017', 182, 182, N'Chuyên trị 5 loại trĩ đau nhức', N'["Hạt mùi","Rượu"]'),
    (N'SACH-NVH-TRI-018', 182, 182, N'Trùng ăn loét lở ruột cùng', N'["Móng chân ngựa","Mỡ lợn"]'),
    (N'SACH-NVH-TRI-019', 182, 182, N'Lòi dom, chảy nước, tức là có trùng', N'["Ngải cứu khô","Gừng tươi","Lá ngải","Rễ xoan"]'),
    (N'SACH-NVH-TRI-020', 182, 182, N'Trĩ có trùng, ngứa hoặc ra máu mủ', N'["Vỏ cây hòe"]'),
    (N'SACH-NVH-TRI-021', 182, 182, N'Trĩ có trùng, mót rặn, không đại tiện được', N'["Hạt cau rừng"]'),
    (N'SACH-NVH-TRI-022', 182, 183, N'5 chứng trĩ, các chứng rò', N'["Kim ngân hoa (hoặc cành, lá, rễ)","Rượu","Hồ"]'),
    (N'SACH-NVH-TRI-023', 183, 183, N'5 loại trĩ', N'["Kinh giới","Mật"]'),
    (N'SACH-NVH-TRI-024', 183, 183, N'Bệnh rò có nhiều lỗ thông', N'["Bán hạ"]'),
    (N'SACH-NVH-TRI-025', 183, 183, N'Trĩ rò, lở, chảy nước và lòi dom', N'["Tổ ong","Mỡ lợn mùa đông"]'),
    (N'SACH-NVH-TRI-026', 183, 183, N'Lòi dom, tửu trĩ (vì uống rượu mà sinh trĩ)', N'["Xơ mướp","Rượu"]'),
    (N'SACH-NVH-TRI-027', 183, 183, N'Trĩ rò đuôi chuột (thử vĩ trĩ)', N'["Băng phiến","Nhi trà","Hùng đởm","Xuyên tiêu","Chu sa","Mật lợn"]'),
    (N'SACH-NVH-TRI-028', 183, 183, N'Trĩ hoa sen (Liên hoa trĩ)', N'["Bột Mã tiền","Hùng hoàng","Rêu xanh trong nước","Rượu"]'),
    (N'SACH-NVH-TRI-029', 183, 183, N'Mụn trĩ sưng đau', N'["Xà sàng tử","Phần xanh củ nghệ","Nước mật lợn","Viễn chí"]'),
    (N'SACH-NVH-TRI-030', 183, 183, N'Trường phong trĩ lậu thoát giang, tiêu ra máu, sắc vàng, lâu năm không khỏi', N'["Bạch truật","Địa hoàng","Rượu","Mật","Nước cơm"]'),
    (N'SACH-NVH-TRI-031', 184, 184, N'Vì nghiện rượu thành trĩ đi cầu ra máu I', N'["Hoàng liên","Rượu","Hồ"]'),
    (N'SACH-NVH-TRI-032', 184, 184, N'Vì nghiện rượu thành trĩ đi cầu ra máu II', N'["Lá hoặc cành Thanh hao","Rượu"]'),
    (N'SACH-NVH-TRI-033', 184, 184, N'Trĩ mào gà', N'["Hoàng liên","Đậu đỏ nhỏ"]'),
    (N'SACH-NVH-TRI-034', 184, 184, N'Những chứng trĩ rò', N'["Khổ sâm","Giấm"]'),
    (N'SACH-NVH-TRI-035', 184, 184, N'Trĩ rò lâu không khỏi', N'["Phèn chua","Cá diếc"]'),
    (N'SACH-NVH-TRI-036', 184, 184, N'Trĩ rò ra máu II', N'["Bạch chỉ","Nước cơm"]'),
    (N'SACH-NVH-TRI-037', 184, 184, N'Lâu trĩ phát ngứa', N'["Vôi để lâu đời","Xuyên ô đầu","Cơm"]'),
    (N'SACH-NVH-TRI-038', 184, 184, N'Trĩ rò bí kết', N'["Hoàng liên","Chỉ xác","Hồ"]'),
    (N'SACH-NVH-TRI-039', 184, 184, N'Trĩ nội không ra', N'["Thái Ô đầu","Nước bọt","Khô trĩ tán"]'),
    (N'SACH-NVH-TRI-040', 185, 185, N'Một phương gia truyền chữa trĩ rò', N'["Hùng hoàng","Xác rắn","Tổ ong","Con rết","Hồi hương","Mỡ gà"]'),
    (N'SACH-NVH-TRI-041', 185, 185, N'Trĩ lậu, đau ngứa và chảy nước', N'["Xích thạch chi","Đởm phàn","Hải nhi trà","Nhũ hương","Mộc dược","Thiên hoa phấn","Băng phiến","Xạ hương"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-TRI-%';
