IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-KL-054' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-KL-055', 107, 108, N'Tả lỵ', N'["Nhu mễ (gạo nếp)","Khô phàn","Cam thảo","Hạnh nhân"]'),
    (N'SACH-NVH-KL-056', 108, 108, N'Kiết lỵ đi ra sắc đỏ hay trắng', N'["Khổ luyện tử","Mật","Rượu"]'),
    (N'SACH-NVH-KL-057', 108, 108, N'Dịch lỵ, khắp vùng đều bị', N'["Thương truật","Hậu phác","Trần bì","Cam thảo","Gừng","Tục đoạn","Rượu"]'),
    (N'SACH-NVH-KL-058', 108, 108, N'Kiết lỵ vì tỳ tiết, tạng độc ra máu vì nhiệt chứng', N'["Xuyên hoàng liên","Ruột già lợn","Rượu"]'),
    (N'SACH-NVH-KL-059', 108, 108, N'Tỳ vị bị thấp, đi lỵ bụng đau, thức ăn không tiêu', N'["Hoàng liên","Ngô thù","Bạch thược"]'),
    (N'SACH-NVH-KL-060', 108, 108, N'Người già đi lỵ không ngừng, không ăn uống được', N'["Đảng sâm","Mạt sừng hươu"]'),
    (N'SACH-NVH-KL-061', 108, 108, N'Lỵ lâu không khỏi', N'["Đương quy","Ngô thù","Mật"]'),
    (N'SACH-NVH-KL-062', 108, 109, N'Chứng kiết lỵ', N'["Hoa hòe","Khổ luyện","Chu sa","Chuối"]'),
    (N'SACH-NVH-KL-063', 109, 109, N'Lỵ lâu ngày', N'["Lá Ngải cứu","Trần bì"]'),
    (N'SACH-NVH-KL-064', 109, 109, N'Hoắc loạn thành lỵ', N'["Lưu ký nô"]'),
    (N'SACH-NVH-KL-065', 109, 109, N'Đi lỵ, miệng khát, uống nước vô độ', N'["Mạch môn đông","Ô mai"]'),
    (N'SACH-NVH-KL-066', 109, 109, N'Lỵ 30 năm', N'["Vỏ xanh cây Xích tùng (thông tía)"]'),
    (N'SACH-NVH-KL-067', 109, 109, N'Tỳ hư đi lỵ', N'["Gà mái vàng","Muối","Giấm"]'),
    (N'SACH-NVH-KL-068', 109, 109, N'Hư lỵ nguy kịch bởi khí suy yếu sinh ra', N'["Lộc nhung","Váng mỡ","Xạ hương","Cổ bắc","Táo nhục"]'),
    (N'SACH-NVH-KL-069', 109, 109, N'Lỵ ra máu, đau quanh rốn', N'["Đậu đen","Ngô thù"]'),
    (N'SACH-NVH-KL-070', 109, 109, N'Lỵ ra máu không ngừng', N'["Hỏa ma nhân","Đậu xanh"]'),
    (N'SACH-NVH-KL-071', 109, 109, N'Trẻ già bị bạch lỵ', N'["Ngải lâu năm","Can khương","Giấm","Gạo"]'),
    (N'SACH-NVH-KL-072', 109, 109, N'Xích bạch lỵ I', N'["Phụ tử","Nước tiểu trẻ em","Gừng khô","Mộc hương"]'),
    (N'SACH-NVH-KL-073', 109, 109, N'Xích bạch lỵ II', N'["Quế chi","Cam thảo","Lá Ngải","Gừng sống","Gạo trắng","Rượu"]'),
    (N'SACH-NVH-KL-074', 110, 110, N'Xích bạch lỵ III', N'["Hồ tiêu","Đậu xanh"]'),
    (N'SACH-NVH-KL-075', 110, 110, N'Xích bạch lỵ lâu ngày', N'["Phụ tử","Rượu","Sáp ong"]'),
    (N'SACH-NVH-KL-076', 110, 110, N'Xích bạch lỵ IV', N'["Khô phàn (phèn phi)","Gạo nếp"]'),
    (N'SACH-NVH-KL-077', 110, 110, N'Xích bạch lỵ V', N'["Nhục đậu khấu","Kha tử","Mộc hương","Hoàng liên"]'),
    (N'SACH-NVH-KL-078', 110, 110, N'Lỵ vì thấp chứng trường phong đi cầu ra máu mủ, ngày đêm không ngừng', N'["Hoàng liên","Ngô thù"]'),
    (N'SACH-NVH-KL-079', 110, 110, N'Hạ lỵ xích + bạch, gầy trơ xương', N'["Địa du"]'),
    (N'SACH-NVH-KL-080', 110, 110, N'Xích bạch lỵ cấp diễn, phân như cứt ngỗng cứt vịt, đau không chịu được', N'["Hoàng liên","Hoàng cầm"]'),
    (N'SACH-NVH-KL-081', 110, 110, N'Xích bạch lỵ, bụng đau, ăn uống không tiêu', N'["Vỏ Thạch lựu","Táo nhục","Cơm"]'),
    (N'SACH-NVH-KL-082', 111, 111, N'Hàn lỵ quyết nghịch, 6 bộ mạch đều trầm tế', N'["Nhân sâm","Phụ tử","Gừng","Đinh hương","Gạo tẻ"]'),
    (N'SACH-NVH-KL-083', 111, 111, N'Chứng hàn đi ra nước và đi lỵ đã lâu ngày', N'["Phụ tử","Đậu đen","Hoàng liên"]'),
    (N'SACH-NVH-KL-084', 111, 111, N'Hàn lỵ đi ra sắc xanh', N'["Gừng khô"]'),
    (N'SACH-NVH-KL-085', 111, 111, N'Lỵ nhiệt mà đau', N'["Hồ hoàng liên","Cơm"]'),
    (N'SACH-NVH-KL-086', 111, 111, N'Chứng hạ lỵ xích + bạch hiệp nhiệt', N'["Lưu hoàng","Cáp phấn"]'),
    (N'SACH-NVH-KL-087', 111, 111, N'Tích nhiệt hạ lỵ', N'["Sài hồ","Hoàng cầm","Rượu"]'),
    (N'SACH-NVH-KL-088', 111, 111, N'Nhiệt lỵ lý uất (quặn đau mót rặn)', N'["Đại hoàng","Rượu"]'),
    (N'SACH-NVH-KL-089', 111, 111, N'Nhiệt độc đi lỵ ra máu và nước', N'["Lá cây Kim ngân"]'),
    (N'SACH-NVH-KL-090', 111, 111, N'Lỵ thực khí bệnh, đi mãi không ngừng', N'["Khô phàn","Thiên lục mộc","Cơm"]'),
    (N'SACH-NVH-KL-091', 111, 111, N'Lỵ về khí bệnh, quặn đau mót rặn hoặc đi chảy', N'["Gừng sống","Hoàng liên","Mộc hương","Giấm"]'),
    (N'SACH-NVH-KL-092', 111, 111, N'Huyết lỵ không cầm', N'["Địa du","Tam thất"]'),
    (N'SACH-NVH-KL-093', 112, 112, N'Lỵ ra máu đen, hoặc máu mủ lùng lùng như máu cá', N'["Trắc bách diệp","Hoàng liên"]'),
    (N'SACH-NVH-KL-094', 112, 112, N'Thủy cốc lỵ', N'["Lá hẹ"]'),
    (N'SACH-NVH-KL-095', 112, 112, N'Nghiện rượu, tửu độc tích lại thành lỵ', N'["Vôi","Đậu tương","Bạch truật"]'),
    (N'SACH-NVH-KL-096', 112, 112, N'Lỵ lâu ngày, khi phát khi không', N'["Thử vĩ thảo hoa (cỏ đuôi chồn)","Long cốt"]'),
    (N'SACH-NVH-KL-097', 112, 112, N'Lỵ', N'["Hạnh nhân"]'),
    (N'SACH-NVH-KL-098', 112, 112, N'Lỵ cấm khẩu I', N'["Nhân sâm","Liên nhục"]'),
    (N'SACH-NVH-KL-099', 112, 112, N'Lỵ cấm khẩu và khi đi lỵ rồi đau bụng', N'["Sơn dược","Khô phàn","Củ cải","Mật"]'),
    (N'SACH-NVH-KL-100', 112, 112, N'Kiết lỵ (Phương gia truyền)', N'["Hoàng liên","Mộc hương","Cháo gạo trắng"]'),
    (N'SACH-NVH-KL-101', 112, 112, N'Sau khi lỵ bị lòi dom', N'["Tây dương sâm","Ốc cửu khổng","Dạ minh sa","Sơn dược"]'),
    (N'SACH-NVH-KL-102', 113, 113, N'Xích lỵ, bạch lỵ, hoặc xích bạch lẫn lộn, lâu không khỏi, hoặc tả lỵ kiêm cả đau bụng', N'["Nha đảm tử","Khổ luyện tử","Ngũ bội tử","Khô phàn","Hoàng liên"]'),
    (N'SACH-NVH-KL-103', 113, 113, N'Hạ lỵ đau bụng', N'["Trứng gà ác","Hoàng đơn"]'),
    (N'SACH-NVH-KL-104', 113, 113, N'Lỵ khát lâu ngày, tân dịch khô, chân tay phù thũng, lưỡi ráo môi khô và thương hàn lỵ khát', N'["Ô mai","Mạch môn đông","Bí đao"]'),
    (N'SACH-NVH-KL-105', 113, 113, N'Những chứng hạ lỵ', N'["Lá rau dền","Lá Ké đầu ngựa"]'),
    (N'SACH-NVH-KL-106', 113, 113, N'Lỵ xích bạch đã lâu, người hư yếu', N'["Hoàng liên","Mật ong"]'),
    (N'SACH-NVH-KL-107', 113, 113, N'Lỵ đi cầu ra nước', N'["Trắc bách diệp"]'),
    (N'SACH-NVH-KL-108', 113, 113, N'Chữa lỵ trực trùng I', N'["Rễ cây Xích đồng nam","Rễ cây Ké hoa vàng"]'),
    (N'SACH-NVH-KL-109', 113, 113, N'Chữa lỵ trực trùng II', N'["Lòng đỏ trứng gà","Sáp ong"]'),
    (N'SACH-NVH-KL-110', 114, 114, N'Chữa lỵ trực trùng III', N'["Xa tiền tử (hạt Mã đề)","Thạch lựu (rễ cây lựu)"]'),
    (N'SACH-NVH-KL-111', 114, 114, N'Chữa lỵ trực trùng IV', N'["Củ nâu đỏ","Lá mơ lông (mơ tam thể)"]'),
    (N'SACH-NVH-KL-112', 114, 114, N'Chữa lỵ trực trùng V', N'["Cỏ Mần trầu","Cây Tía tô","Bông Mã đề","Lá Mía tía","Cây cỏ Mã vĩ"]'),
    (N'SACH-NVH-KL-113', 115, 115, N'Thuốc chữa xích bạch lỵ', N'["Xuyên hoàng liên","Ngũ bội tử","Khổ luyện tử","Binh lang","Bắc Mộc hương","Hoàng lạp"]'),
    (N'SACH-NVH-KL-114', 115, 115, N'Bạch lỵ', N'["Hoài sơn","Liên nhục","Bạch linh","Sa nhân","Hồ tiêu"]'),
    (N'SACH-NVH-KL-115', 115, 115, N'Bệnh lỵ', N'["Vỏ cây bàng","Cổ gà"]'),
    (N'SACH-NVH-KL-116', 115, 116, N'Viên kiết lỵ Hòa lỵ hoàn', N'["Nha đảm tử","Tá dược","Hoàng liên","Binh lang","Mộc hương bắc","Chỉ xác"]'),
    (N'SACH-NVH-KL-117', 116, 116, N'Chữa kiết lỵ XXVI', N'["Mộc nhĩ","Lá mơ lông","Gạo tẻ"]'),
    (N'SACH-NVH-KL-118', 116, 116, N'Chữa kiết lỵ: Kiết lỵ trắng đỏ lẫn lộn', N'["Tai hoa gạo"]'),
    (N'SACH-NVH-KL-119', 116, 116, N'Chữa kiết lỵ: Kiết lỵ có huyết nhiều', N'["Rễ cây sẹo gà","Dây bòng bong","Tiền đồng","Gừng tươi"]'),
    (N'SACH-NVH-KL-120', 116, 116, N'Chữa kiết lỵ: Chữa lỵ a-mib', N'["Lá cây ba chẽ"]'),
    (N'SACH-NVH-KL-121', 116, 117, N'Truyền trị mọi chứng lỵ', N'["Rễ cây Sầu đâu cứt chuột"]'),
    (N'SACH-NVH-KL-122', 117, 117, N'Truyền trị mọi chứng lỵ, hoặc đỏ hoặc trắng, mót rặn, ngày đêm đi luôn', N'["Hoàng đơn","Ba đậu","Sáp vàng"]'),
    (N'SACH-NVH-KL-123', 117, 117, N'Lỵ lâu ngày không khỏi, dù chất nhầy trong ruột đã ra', N'["Quả mơ"]'),
    (N'SACH-NVH-KL-124', 118, 118, N'Sau khi đi lỵ, tiểu tiện nhiều bụng đầy và rất đau, là do âm dương không điều hòa', N'["Quả dành dành","Củ riềng"]'),
    (N'SACH-NVH-KL-125', 118, 118, N'Lỵ lâu ngày, ăn uống không tiêu', N'["Chỉ thực"]'),
    (N'SACH-NVH-KL-126', 118, 118, N'Lỵ đi mãi không ngớt, ợ khan, gầy yếu, hay ngủ, mặt đỏ là do trùng', N'["Nước mật lợn","Giấm","Nước gừng"]'),
    (N'SACH-NVH-KL-127', 118, 118, N'Lỵ đỏ trắng, đi cầu ra máu đờm lẫn lộn, bụng đau mót rặn, khát nước, tiểu tiện đỏ gắt', N'["Thanh Mộc hương","Đại hồi","Hắc sửu","Hạt cải củ","Hạt cau"]'),
    (N'SACH-NVH-KL-128', 118, 118, N'Truyền trị mọi chứng xích bạch lỵ đau bụng mót rặn', N'["Củ mài","Gương sen","Phấn thảo"]'),
    (N'SACH-NVH-KL-129', 118, 119, N'Lỵ cấm khẩu II', N'["Thạch liên nhục"]'),
    (N'SACH-NVH-KL-130', 119, 119, N'Lãnh lỵ đi ngoài, không cần mót rặn', N'["Lá nhãn sao","Gan dê","Can khương","Cơm"]'),
    (N'SACH-NVH-KL-131', 119, 119, N'Truyền trị lỵ máu vì nhiệt độc', N'["Dành dành","Mật"]'),
    (N'SACH-NVH-KL-132', 119, 119, N'Lỵ ra máu, đau thắt ở bụng rốn', N'["Đậu xị"]'),
    (N'SACH-NVH-KL-133', 119, 119, N'Lỵ ra máu do tỳ thấp', N'["Thanh bì","Hòe hoa","Kinh giới"]'),
    (N'SACH-NVH-KL-134', 120, 120, N'Lỵ ra máu, đau bụng hoặc phân như óc cá, nhiều màu sắc lẫn lộn, đó là do độc rượu', N'["Quả mướp","Rượu"]'),
    (N'SACH-NVH-KL-135', 120, 120, N'Lỵ ra máu mủ ngày vài chục lần, lâu không khỏi', N'["Tạo giác thích","Hòe hoa","Chỉ thực","Cám","Mật"]'),
    (N'SACH-NVH-KL-136', 120, 120, N'Lỵ khát nước, uống rất nhiều nước', N'["Mạch môn đông","Ô mai"]'),
    (N'SACH-NVH-KL-137', 120, 120, N'Lỵ ra sắc xanh', N'["Can khương"]'),
    (N'SACH-NVH-KL-138', 120, 120, N'Lỵ do ăn đồ sống lạnh như cua trai, tỳ vị bị lạnh sinh ra, chữa nhiều chưa khỏi', N'["Ngó sen","Rượu"]'),
    (N'SACH-NVH-KL-139', 120, 120, N'Truyền phương chữa lỵ', N'["Dây mơ lông","Cỏ sẹo gà","Rễ cỏ tranh","Rễ cây phèn đen","Gừng sống"]'),
    (N'SACH-NVH-KL-140', 120, 120, N'Truyền trị lỵ ra máu', N'["Vỏ ốc nhồi"]'),
    (N'SACH-NVH-KL-141', 120, 120, N'Kiết lỵ ngày đêm đi vô độ', N'["Cỏ sẹo gà","Rễ Cỏ tranh","Lá phèn đen","Lá Mơ lông","Vỏ cây duối","Nam mộc hương","Củ gấu","Lá ngải cứu","Hoàng liên","Chỉ xác","Binh lang"]'),
    (N'SACH-NVH-KL-142', 120, 120, N'Lỵ ra máu nhỏ từng giọt', N'["Địa du","Hoàng bá"]'),
    (N'SACH-NVH-KL-143', 120, 121, N'Kiết lỵ lâu ngày không khỏi', N'["Sáp ong","Lòng trắng trứng gà","Muối"]'),
    (N'SACH-NVH-KL-144', 121, 121, N'Trẻ đi lỵ lâu ngày', N'["Rễ cây Ý dĩ"]'),
    (N'SACH-NVH-KL-145', 121, 121, N'Trẻ bị tả lỵ ngày đêm không biết mấy lần', N'["Lá Trắc bá"]'),
    (N'SACH-NVH-KL-146', 121, 121, N'Trẻ lỵ cấm khẩu, nấc cụt không ăn được', N'["Hạt sen"]'),
    (N'SACH-NVH-KL-147', 121, 121, N'Trẻ đi lỵ, khát nước', N'["Bí đao"]'),
    (N'SACH-NVH-KL-148', 121, 121, N'Trẻ bị bệnh lỵ và lòi dom', N'["Hoa hòe lâu năm"]'),
    (N'SACH-NVH-KL-149', 121, 121, N'Trẻ bị bệnh bạch lỵ, đau bụng mót rặn', N'["Hạt vừng","Mật"]'),
    (N'SACH-NVH-KL-150', 121, 121, N'Trẻ bị ra máu không ngớt', N'["Rau sam","Mật ong"]'),
    (N'SACH-NVH-KL-151', 122, 122, N'Lỵ ra máu tươi', N'["Ốc nhồi"]'),
    (N'SACH-NVH-KL-152', 122, 122, N'Truyền trị trẻ già, bị lỵ ra phân đủ màu lẫn lộn', N'["Bột gạo tẻ","Chuối","Lá mơ","Hoa Mã đề"]'),
    (N'SACH-NVH-KL-153', 122, 122, N'Các chứng lỵ', N'["Tạo giác","Sơn tần","Cơm","Chuối tiêu"]'),
    (N'SACH-NVH-KL-154', 122, 122, N'Lỵ ra huyết', N'["Nam xuyên luyện tử","Trần mễ","Mã đề"]'),
    (N'SACH-NVH-KL-155', 122, 122, N'Lỵ phân đỏ, trắng hoặc đen', N'["Xuyên luyện tử","Đậu xanh","Cơm","Nước gừng nhạt"]'),
    (N'SACH-NVH-KL-156', 122, 122, N'Lỵ tiết tả', N'["Quả bồ hòn"]'),
    (N'SACH-NVH-KL-157', 122, 122, N'Thuốc hoàn chữa mọi chứng tiêu chảy', N'["Hạt quả vải","Mai mực","Nước lá rau dừa"]'),
    (N'SACH-NVH-KL-158', 122, 122, N'Tiêu chảy, ói mửa nguy cấp', N'["Củ tỏi"]'),
    (N'SACH-NVH-KL-159', 122, 122, N'Kiết lỵ trẻ em và người lớn', N'["Hoàng cầm","Thăng ma","Địa du"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-KL-%';
