IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-DD-019' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-DD-020', 224, 224, N'Chứng đờm quyết, đầu đau như bổ', N'["Ô mai nhục","Muối","Rượu"]'),
    (N'SACH-NVH-DD-021', 224, 224, N'Phong đờm đau đầu, nấc rất nguy kịch', N'["Nước măng tre","Nước gừng"]'),
    (N'SACH-NVH-DD-022', 224, 224, N'Phong nhiệt bị phong xung lên đau đầu', N'["Củ Nam tinh","Giấm"]'),
    (N'SACH-NVH-DD-023', 224, 224, N'Nhức đầu kinh niên', N'["Rễ cây Ba đậu","Giấm thanh"]'),
    (N'SACH-NVH-DD-024', 224, 224, N'Nhức đầu không cứ lâu hay mới', N'["Thang Tứ vật","Đại hoàng","Hoàng bá"]'),
    (N'SACH-NVH-DD-025', 224, 224, N'Thấp khí xung lên, đỉnh đầu đau nhức, các thuốc không khỏi', N'["Ngải cứu (cành và lá)","Khổ luyện (cành và lá)"]'),
    (N'SACH-NVH-DD-026', 224, 224, N'Đầu phong, đầu thống I', N'["Lưu hoàng","Tiêu thạch","Nước chè"]'),
    (N'SACH-NVH-DD-027', 224, 224, N'Chứng đầu phong nhức lâu ngày', N'["Ngải cứu"]'),
    (N'SACH-NVH-DD-028', 224, 224, N'Đầu phong, đầu thống II', N'["Địa phu tử","Rượu"]'),
    (N'SACH-NVH-DD-029', 225, 225, N'Tám loại đầu phong', N'["Bán hạ","Muối"]'),
    (N'SACH-NVH-DD-030', 225, 225, N'Đầu phong nhức một bên', N'["Hùng hoàng","Tế tân"]'),
    (N'SACH-NVH-DD-031', 225, 225, N'Đầu phong chóng mặt (nhức đầu một bên hoặc nhức ở giữa đầu), nhiều mồ hôi, sợ gió, ngực đầy trướng có đàm ẩm', N'["Xuyên khung","Thiên ma","Mật","Nước chè"]'),
    (N'SACH-NVH-DD-032', 225, 225, N'Đầu phong chóng mặt, thai tiêu, sản hậu, thượng phong nhức đầu, huyết phong gây nhiệt gây nổi thành u hạch', N'["Bạch chỉ","Mật","Nước sắc Kinh giới"]'),
    (N'SACH-NVH-DD-033', 225, 225, N'Đầu óc đau nhức', N'["Long não"]'),
    (N'SACH-NVH-DD-034', 225, 225, N'Nhức đầu phong', N'["Màn kinh tử","Rượu"]'),
    (N'SACH-NVH-DD-035', 225, 225, N'Đầu phong chóng mặt', N'["Thuyền thoái","Rượu hoặc nước sôi"]'),
    (N'SACH-NVH-DD-036', 225, 225, N'Chứng đầu phong, mặt ngứa chảy nước vàng', N'["Ngải cứu","Giấm thanh"]'),
    (N'SACH-NVH-DD-037', 225, 225, N'Thận hư nhức đầu', N'["Lưu hoàng","Hồ"]'),
    (N'SACH-NVH-DD-038', 225, 225, N'Nhức đầu I', N'["Xuyên khung","Nước vo gạo","Nước chè"]'),
    (N'SACH-NVH-DD-039', 226, 226, N'Nhức đầu một bên hoặc giữa', N'["Hương phụ sao","Ô đầu sao","Cam thảo","Nước hành hoặc nước chè"]'),
    (N'SACH-NVH-DD-040', 226, 226, N'Nhức đầu một bên hoặc chính giữa vì phong hàn chạy khắp, lâu năm không khỏi', N'["Phụ tử sống","Nước gừng","Củ riềng ấm","Nước chè"]'),
    (N'SACH-NVH-DD-041', 226, 226, N'Nhức đầu một bên hoặc chính giữa và nhức ở huyệt Thái dương', N'["Bạch cương tàm","Hành","Nước chè"]'),
    (N'SACH-NVH-DD-042', 226, 226, N'Nhức đầu như búa bổ', N'["Đương quy","Rượu"]'),
    (N'SACH-NVH-DD-043', 226, 226, N'Phong đờm chóng mặt, nhức đầu khí uất, lồng ngực bứt rứt', N'["Bạch phụ tử","Thạch cao","Chu sa","Long não","Cơm","Nước chè"]'),
    (N'SACH-NVH-DD-044', 226, 226, N'Nhức đầu vì phong hàn', N'["Hột Đình lịch"]'),
    (N'SACH-NVH-DD-045', 226, 226, N'Phong hàn nhức đầu', N'["Lưu hoàng","Ô dược"]'),
    (N'SACH-NVH-DD-046', 226, 226, N'Khí quyết nhức đầu', N'["Xuyên khung","Ô dược","Nước hành"]'),
    (N'SACH-NVH-DD-047', 226, 226, N'Khí uất nhức đầu', N'["Hương phụ sao","Xuyên khung","Nước chè"]'),
    (N'SACH-NVH-DD-048', 226, 226, N'Đàn bà huyết uất, nhức đầu', N'["Hương phụ","Nước chè"]'),
    (N'SACH-NVH-DD-049', 227, 227, N'Đàn bà nhức đầu vì huyết phong', N'["Thảo ô đầu","Chi tử","Nước hành"]'),
    (N'SACH-NVH-DD-050', 227, 227, N'Nhức đầu thuộc kinh thiếu dương và thái dương, bất cứ là đau một bên hay đau giữa đầu', N'["Hoàng cầm","Rượu"]'),
    (N'SACH-NVH-DD-051', 227, 227, N'Thiên đầu thống', N'["Sinh địa","Táo nhân","Địa hoàng","Thuyền thoái","Trần bì","Thương truật","Chỉ xác","Bạch chỉ","Liên kiều","Cúc hoa","Cam thảo","Táo tàu"]'),
    (N'SACH-NVH-DD-052', 227, 227, N'Bệnh thiên đầu thống', N'["Đông đơn","Tế tân","Kinh giới","Cương tàm","Hành tăm","Bột gạo chín","Rượu trắng"]'),
    (N'SACH-NVH-DD-053', 227, 227, N'Đau đầu đông I', N'["Cơm nếp","Lá chanh giấy"]'),
    (N'SACH-NVH-DD-054', 227, 227, N'Đau đầu đông II', N'["Ve cua đinh","Giấm"]'),
    (N'SACH-NVH-DD-055', 227, 227, N'Đau đầu đông III', N'["Long não","Gừng"]'),
    (N'SACH-NVH-DD-056', 227, 227, N'Nhức đầu có chóng mặt và xây xẩm', N'["Cháo nếp","Đậu xanh","Bí rợ để cả vỏ"]'),
    (N'SACH-NVH-DD-057', 227, 227, N'Đau đầu kinh niên I', N'["Thịt heo","Lá cẩm (lá nấu xôi)"]'),
    (N'SACH-NVH-DD-058', 227, 227, N'Đau đầu kinh niên II', N'["Nấm mèo","Đường phèn"]'),
    (N'SACH-NVH-DD-059', 228, 228, N'Đau đầu kinh niên III', N'["Lá đu đủ non"]'),
    (N'SACH-NVH-DD-060', 228, 228, N'Nhức đầu II', N'["Mủ cây sung"]'),
    (N'SACH-NVH-DD-061', 228, 228, N'Nhức đầu III', N'["Nước trái ớt hiểm"]'),
    (N'SACH-NVH-DD-062', 228, 228, N'Nhức đầu IV', N'["Cuống trầu xanh","Mật ong"]'),
    (N'SACH-NVH-DD-063', 228, 228, N'Đàn bà vì huyết hư sinh nhức đầu', N'["Muối hột","Nước sôi"]'),
    (N'SACH-NVH-DD-064', 228, 228, N'Nhức đầu V', N'["Lá mãng cầu","Muối"]'),
    (N'SACH-NVH-DD-065', 228, 228, N'Nhức đầu chóng mặt', N'["Giấm"]'),
    (N'SACH-NVH-DD-066', 228, 228, N'Nhức đầu đau mắt vì bệnh cảm', N'["Rễ cây cải trời","Cam thảo đất","Ngũ trảo"]'),
    (N'SACH-NVH-DD-067', 228, 228, N'Phong', N'["Lá ké đầu ngựa","Kinh giới","Cúc tần"]'),
    (N'SACH-NVH-DD-068', 228, 228, N'Can vị nhiệt', N'["Thạch cao trắng","Hoạt thạch","Cát căn","Cam thảo"]'),
    (N'SACH-NVH-DD-069', 228, 228, N'Khí hư', N'["Vỏ xay","Thổ phục linh","Lá vông","Hoài sơn","Hà thủ ô trắng","Vỏ Phục linh"]'),
    (N'SACH-NVH-DD-070', 229, 229, N'Huyết hư', N'["Hà thủ ô đỏ","Cà rốt","Huyết đằng","Sinh địa"]'),
    (N'SACH-NVH-DD-071', 229, 229, N'Thận hư (suy nhược thần kinh)', N'["Lạc tiên","Cối xay","Lá vông","Cúc tần","Rau dệu","Cam thảo","Sinh địa"]'),
    (N'SACH-NVH-DD-072', 229, 232, N'Đau đầu', N'["Kinh giới","Bạc hà","Cây Cúc tần","Lá ké đầu ngựa","Cây vòi voi","Hạt Màn kinh tử","Củ gấu chế","Củ chóc","Vỏ rụt","Vỏ quít","Cam thảo dây"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-DD-%';
