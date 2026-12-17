IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-TD-019' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-TD-020', 189, 189, N'Ăn rau quả trúng độc, làm cho bụng dạ buồn bực', N'["Đậu đen","Rượu"]'),
    (N'SACH-NVH-TD-021', 189, 189, N'Ăn trúng nấm độc, phát cuồng, gần chết', N'["Vỏ rễ cỏ chỉ"]'),
    (N'SACH-NVH-TD-022', 189, 189, N'Ăn nhầm độc mộc nhĩ sinh phiền muộn', N'["Dây bí đao"]'),
    (N'SACH-NVH-TD-023', 189, 189, N'Ăn nhầm độc củ sắn dại (dã cát) say gần chết', N'["Lòng trắng trứng gà"]'),
    (N'SACH-NVH-TD-024', 189, 189, N'Nuốt nhầm con đỉa, bụng tích trướng đau đớn', N'["Nước ngâm chàm"]'),
    (N'SACH-NVH-TD-025', 189, 189, N'Nuốt nhầm đỉa', N'["Bột chàm"]'),
    (N'SACH-NVH-TD-026', 189, 189, N'Uống thuốc quá liều, ngộ độc, buồn bực gần chết', N'["Lá chàm"]'),
    (N'SACH-NVH-TD-027', 189, 189, N'Trị ngộ độc Thạch tín gần chết', N'["Bột đậu xanh","Hàn thủy thạch","Rễ chàm"]'),
    (N'SACH-NVH-TD-028', 190, 190, N'Ngộ độc Thạch tín cùng độc Ba đậu, đi tả không ngớt', N'["Đậu đen"]'),
    (N'SACH-NVH-TD-029', 190, 190, N'Giải độc Thạch tín, Ô đầu', N'["Nước"]'),
    (N'SACH-NVH-TD-030', 190, 190, N'Ngộ độc Ô đầu, Phụ tử cùng nấm dại', N'["Đậu đen"]'),
    (N'SACH-NVH-TD-031', 190, 190, N'Người bệnh giang mai, uống nhiều chất Khinh phấn, độc ngấm vào gân cốt làm nhức nhối', N'["Vỏ trắng rễ tầm xuân","Nước","Rượu"]'),
    (N'SACH-NVH-TD-032', 190, 190, N'Giải độc hóa học, bom đạn', N'["Lá trầu không tươi","Rượu trắng"]'),
    (N'SACH-NVH-TD-033', 190, 190, N'Trị mắt không mở được do thuốc, hoặc thức đêm quá nhiều', N'["Lá cối xay","Cỏ nhọ nồi","Muối ăn"]'),
    (N'SACH-NVH-TD-034', 190, 190, N'Bị hơi ngạt, cay mũi, khó thở, ngạt khói', N'["Trái cau tươi"]'),
    (N'SACH-NVH-TD-035', 190, 190, N'Chống hơi độc, thuốc độc', N'["Đại hoàng","Kinh giới","Lô hội chế","Hồ"]'),
    (N'SACH-NVH-TD-036', 191, 191, N'Giải độc khinh phấn, chân răng ra máu sưng thối', N'["Quán chúng","Hoàng liên","Băng phiến"]'),
    (N'SACH-NVH-TD-037', 191, 191, N'Giải độc Ba đậu, đi tiêu không ngừng', N'["Hoàng liên","Cát căn","Gừng khô"]'),
    (N'SACH-NVH-TD-038', 191, 191, N'Giải độc Ô đầu, Phụ tử, Thiên hùng', N'["Phòng phong"]'),
    (N'SACH-NVH-TD-039', 191, 191, N'Giải độc Thạch tín', N'["Củ nghệ","Bạch chỉ","Mật"]'),
    (N'SACH-NVH-TD-040', 191, 191, N'Giải tên độc', N'["Đậu nành vàng","Muối"]'),
    (N'SACH-NVH-TD-041', 191, 191, N'Trúng các loại thuốc độc', N'["Phòng phong"]'),
    (N'SACH-NVH-TD-042', 191, 191, N'Giải trúng mọi thứ độc', N'["Thạch cao","Cam thảo","Thiên trúc hoàng","Long não","Nước cơm nếp","Nước mật"]'),
    (N'SACH-NVH-TD-043', 191, 191, N'Trúng phải trùng độc và cỏ độc', N'["Hùng hoàng","Khinh phấn","Sáp ong"]'),
    (N'SACH-NVH-TD-044', 191, 191, N'Trùng có độc và các vị có chất độc', N'["Cam thảo","Dầu vừng"]'),
    (N'SACH-NVH-TD-045', 191, 191, N'Trúng độc mửa ra máu, hoặc tiêu ra máu mủ', N'["Muối","Giấm"]'),
    (N'SACH-NVH-TD-046', 191, 191, N'Ngộ độc vì ăn uống', N'["Bằng sa","Cam thảo","Dầu vừng"]');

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
