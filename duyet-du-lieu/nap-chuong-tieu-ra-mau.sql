IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-TC-075' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-TRM-001', 73, 73, N'Tiêu ra máu', N'["Mực tàu","A giao"]'),
    (N'SACH-NVH-TRM-002', 73, 73, N'Tích nhiệt tiêu ra máu', N'["Hoàng liên","Hoàng cầm","Phòng phong","Chỉ xác"]'),
    (N'SACH-NVH-TRM-003', 73, 73, N'Tiêu ra máu không cầm được', N'["Kinh giới sao"]'),
    (N'SACH-NVH-TRM-004', 73, 73, N'Các chứng tiêu ra máu', N'["Hương phụ","Đậu đen","Bồ kết","Giấm chua","Mỡ lợn"]'),
    (N'SACH-NVH-TRM-005', 74, 74, N'Tiêu ra phân trước rồi sau ra máu', N'["Lá ngải","Gừng tươi"]'),
    (N'SACH-NVH-TRM-006', 74, 74, N'Tiêu tiểu ra máu', N'["Lưu kí nô","Tầm gửi đất"]'),
    (N'SACH-NVH-TRM-007', 74, 74, N'Tiêu ra máu không khỏi', N'["Mộc tặc"]'),
    (N'SACH-NVH-TRM-008', 74, 74, N'Tiêu ra máu vì hư hàn', N'["Phụ tử chế","Gừng sống","Phèn chua","Đậu đen"]'),
    (N'SACH-NVH-TRM-009', 74, 74, N'Tiêu ra máu nguy quá không cứu được', N'["Quả mướp","Hoa hòe"]'),
    (N'SACH-NVH-TRM-010', 74, 74, N'Tiêu máu lâu năm không khỏi', N'["Quyển bách","Địa du"]'),
    (N'SACH-NVH-TRM-011', 74, 74, N'Tiêu chảy ra máu', N'["Hạt mùi"]'),
    (N'SACH-NVH-TRM-012', 74, 74, N'Tiêu chảy ra máu không ngớt', N'["Cỏ Tháp bút"]'),
    (N'SACH-NVH-TRM-013', 74, 74, N'Người già tiêu ra máu không ngừng đã uống thuốc cầm không thấy công hiệu', N'["Đơn bì","Bạch truật"]'),
    (N'SACH-NVH-TRM-014', 75, 75, N'Đi ngoài ra máu, không kể là chứng trường phong hay chứng tạng độc', N'["Lá đơn tía"]'),
    (N'SACH-NVH-TRM-015', 75, 76, N'Trường phong hạ huyết I', N'["Quả cà già"]'),
    (N'SACH-NVH-TRM-016', 76, 76, N'Tiêu chảy rồi kiết lỵ', N'["Khô phàn phi","Giấm"]'),
    (N'SACH-NVH-TRM-017', 76, 76, N'Trường phong tiêu ra máu hàng tuần không khỏi', N'["Củ cải","Lá cải","Giấm lạt"]'),
    (N'SACH-NVH-TRM-018', 76, 77, N'Tạng độc ra máu không ngớt', N'["Hà thủ ô"]'),
    (N'SACH-NVH-TRM-019', 77, 77, N'Đàn ông tiêu ra máu', N'["Đậu đen","Rượu"]'),
    (N'SACH-NVH-TRM-020', 77, 77, N'Đại tiện ra máu vài tháng', N'["Hoàng bá","Lòng trắng trứng gà","Rượu"]'),
    (N'SACH-NVH-TRM-021', 77, 77, N'Sau khi lành bệnh tiêu ra máu, nguyên khí trong mình suy, sưng phổi nặng nề yếu sức', N'["Tầm gửi cây dâu"]'),
    (N'SACH-NVH-TRM-022', 77, 77, N'Tiêu ra máu do di truyền', N'["Sa nhân"]'),
    (N'SACH-NVH-TRM-023', 77, 77, N'Tiêu ra phân trước rồi ra máu', N'["Lá ngải cứu","Gừng sống"]'),
    (N'SACH-NVH-TRM-024', 77, 77, N'Tiêu ra máu do uống rượu nhiều', N'["Thanh hao"]'),
    (N'SACH-NVH-TRM-025', 77, 78, N'Vì độc rượu tiêu ra máu hoặc đi lỵ', N'["Lá Trắc bá non","Hoa hòe","Mật"]'),
    (N'SACH-NVH-TRM-026', 78, 78, N'Vì uống nước nóng mà ra máu hoặc vì ăn đồ nóng mà ra máu', N'["Đậu đỏ"]'),
    (N'SACH-NVH-TRM-027', 78, 78, N'Tiêu ra máu vì độc rượu sinh đi lỵ, hoặc đi lỵ lâu ngày', N'["Ô mai","Giấm"]'),
    (N'SACH-NVH-TRM-028', 78, 78, N'Trường phong, uống rượu sinh lỵ và chứng loét ruột sinh lỵ ra máu', N'["Quán chúng"]'),
    (N'SACH-NVH-TRM-029', 78, 78, N'Trẻ con tiêu ra máu', N'["Rễ cây mai"]'),
    (N'SACH-NVH-TRM-030', 78, 78, N'Trường phong tạng độc', N'["Bột muội nồi đất"]'),
    (N'SACH-NVH-TRM-031', 78, 78, N'Đại trường hạ huyết vì tửu độc', N'["Ốc nhồi","Rượu"]'),
    (N'SACH-NVH-TRM-032', 78, 79, N'Trường phong hạ huyết, lâu năm không khỏi, hư yếu', N'["Phèn xanh","Thanh diêm","Lưu hoàng","Bột Phụ tử"]'),
    (N'SACH-NVH-TRM-033', 79, 79, N'Trường phong hạ huyết II', N'["Thổ chu","Giấm"]'),
    (N'SACH-NVH-TRM-034', 79, 79, N'Trường phong hạ huyết III', N'["Hoa hòe","Ô mai","Sinh địa","Đương quy","Kinh giới tuệ","Chỉ xác","Thược dược","Xuyên khung","Địa du"]'),
    (N'SACH-NVH-TRM-035', 79, 79, N'Trường phong hạ huyết IV', N'["Cá diếc tươi","Bột nghệ","Ngũ vị tử","Rượu"]'),
    (N'SACH-NVH-TRM-036', 79, 79, N'Trường phong hạ huyết V', N'["Bán nguyệt hoa (nấm đỏ)"]'),
    (N'SACH-NVH-TRM-037', 79, 79, N'Trường phong hạ huyết VI', N'["Hoài sơn","Hoa hòe","Phục linh","Ruột già lợn"]'),
    (N'SACH-NVH-TRM-038', 79, 79, N'Trường phong hạ huyết VII', N'["Hoàng kỳ","Hoàng liên"]'),
    (N'SACH-NVH-TRM-039', 79, 79, N'Trường phong hạ huyết VIII', N'["Dái lợn lòi"]'),
    (N'SACH-NVH-TRM-040', 79, 79, N'Bệnh trường phong đã lâu năm', N'["Thạch yến"]'),
    (N'SACH-NVH-TRM-041', 79, 79, N'Trường phong đã lâu, đau ngứa không khỏi', N'["Địa du","Chích thảo","Sa nhân"]'),
    (N'SACH-NVH-TRM-042', 80, 80, N'Đại trường hạ huyết', N'["Hoa mồng gà trắng","Tóc rối"]'),
    (N'SACH-NVH-TRM-043', 80, 80, N'Trường phong hạ huyết IX', N'["Đậu đen","Rau má","Muội nồi"]'),
    (N'SACH-NVH-TRM-044', 80, 80, N'Trường phong hạ huyết X', N'["Liên tu","Mao căn","Ý dĩ","Hoài sơn","Đường phèn","Cam thảo"]'),
    (N'SACH-NVH-TRM-045', 80, 80, N'Trường phong hạ huyết XI', N'["Trắc bá","Ngải diệp","Kinh giới","Hòe hoa","Cam thảo","Chỉ xác","Địa du","Huỳnh liên"]'),
    (N'SACH-NVH-TRM-046', 80, 80, N'Trường phong hạ huyết XII', N'["Hoạt thạch phi sao","Cam thảo"]'),
    (N'SACH-NVH-TRM-047', 80, 80, N'Tiêu chảy ra máu (do viêm nhiệt) I', N'["Mộng dừa"]'),
    (N'SACH-NVH-TRM-048', 80, 80, N'Tiêu chảy ra máu (do viêm nhiệt) II', N'["Cây dừa con vừa lú mộng","Nước gạo vo"]'),
    (N'SACH-NVH-TRM-049', 80, 80, N'Tiêu chảy ra máu (do viêm nhiệt) III', N'["Tỏi"]'),
    (N'SACH-NVH-TRM-050', 80, 80, N'Tiêu chảy ra máu (do viêm nhiệt) IV', N'["Sữa dê"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-TRM-%';





