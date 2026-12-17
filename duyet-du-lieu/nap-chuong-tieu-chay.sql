IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-CHH-073' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-TC-001', 58, 58, N'Tỳ tả lâu năm', N'["Hạt sen già"]'),
    (N'SACH-NVH-TC-002', 58, 58, N'Bỗng nhiên đi tả bụng chướng ngày đêm đi mãi, do khí thoát', N'["Ích trí nhân"]'),
    (N'SACH-NVH-TC-003', 58, 58, N'Hàn tả tiêu toàn nước', N'["Can khương"]'),
    (N'SACH-NVH-TC-004', 58, 58, N'Sau khi thổ tả thoát dương nguy cấp chân tay lạnh bất tỉnh', N'["Hành tăm","Rượu"]'),
    (N'SACH-NVH-TC-005', 58, 58, N'Đau bụng tiêu chảy do tạng hàn cực hư', N'["Lưu hoàng","Sáp ong"]'),
    (N'SACH-NVH-TC-006', 58, 58, N'Tiêu chảy lâu ngày sắp nguy do thận hư', N'["Cốt toái bổ","Bầu dục lợn"]'),
    (N'SACH-NVH-TC-007', 58, 58, N'Tiêu chảy lâu, ăn kém', N'["Sát gạo nếp than","Củ mài","Đường cát","Hồ tiêu"]'),
    (N'SACH-NVH-TC-008', 59, 59, N'Nhiệt tả tiêu mãi không thôi', N'["Lá Mã đề","Mật ong"]'),
    (N'SACH-NVH-TC-009', 59, 59, N'Tiêu chảy, mọi thuốc không khỏi', N'["Dạ dày lợn đực","Tỏi"]'),
    (N'SACH-NVH-TC-010', 59, 59, N'Bỗng nhiên tiêu chảy, ngày đêm không ngớt', N'["Lá Gai"]'),
    (N'SACH-NVH-TC-011', 59, 59, N'Tiêu chảy không ngớt + xích bạch lỵ', N'["Vỏ quả lựu"]'),
    (N'SACH-NVH-TC-012', 59, 59, N'Tiêu chảy về mùa hè', N'["Ngũ bội tử","Cơm","Lá Bạc hà"]'),
    (N'SACH-NVH-TC-013', 59, 59, N'Nhiệt tả', N'["Hạt Mã đề"]'),
    (N'SACH-NVH-TC-014', 59, 59, N'Phục thử tiết tả', N'["Hoạt thạch","Lưu hoàng","Nước gừng"]'),
    (N'SACH-NVH-TC-015', 59, 59, N'Phục thử hoặc thổ hoặc tả, hoặc sốt rét, phiền khát, tiểu tiện đỏ', N'["Hoạt thạch nung","Hoắc hương","Sinh khương"]'),
    (N'SACH-NVH-TC-016', 59, 59, N'Tiêu chảy dữ dội không ngừng', N'["Ngải cứu","Gừng sống"]'),
    (N'SACH-NVH-TC-017', 60, 60, N'Đột nhiên đi cầu ra nước, ngày đêm không cầm', N'["Lá cây gai"]'),
    (N'SACH-NVH-TC-018', 60, 60, N'Phong hàn tiết tả, đó là khí phong hàn lưu hành ở trường vị', N'["Hy thiêm thảo","Giấm"]'),
    (N'SACH-NVH-TC-019', 60, 60, N'Tiêu chảy khát nước', N'["Ô mai"]'),
    (N'SACH-NVH-TC-020', 60, 60, N'Chứng tả lạnh bụng đau vì nguyên khí các tạng hư hàn', N'["Lưu hoàng","Muối xanh","Sáp ong"]'),
    (N'SACH-NVH-TC-021', 60, 60, N'Hư tổn vì lạnh, đi cầu tháo chảy không ngừng', N'["Vũ dư lương","Ô đầu","Giấm"]'),
    (N'SACH-NVH-TC-022', 60, 60, N'Người già tiêu chảy không ngừng', N'["Khô bạch phàn","Kha lê tặc (lộc vừng)"]'),
    (N'SACH-NVH-TC-023', 60, 60, N'Tỳ hư tiêu chảy I', N'["Bạch truật","Bạch thược"]'),
    (N'SACH-NVH-TC-024', 60, 60, N'Đi tả lâu (hoạt tràng)', N'["Bạch truật","Phục linh","Gạo nếp","Táo nhục"]'),
    (N'SACH-NVH-TC-025', 60, 60, N'Người già thường đi tả', N'["Bạch truật","Thương truật","Phục linh"]'),
    (N'SACH-NVH-TC-026', 60, 60, N'Bụng đầy đột nhiên đi cầu tháo chảy, ngày đêm không ngừng, đó là nguyên khí thoát', N'["Ích trí nhân"]'),
    (N'SACH-NVH-TC-027', 61, 61, N'Người già tiêu lỏng thuộc chứng hư', N'["Nhục đậu khấu","Nhũ hương","Gạo lâu năm"]'),
    (N'SACH-NVH-TC-028', 61, 61, N'Tỳ thận tiêu chảy', N'["Phá cố chỉ","Nhục đậu khấu","Mộc hương","Táo nhục"]'),
    (N'SACH-NVH-TC-029', 61, 61, N'Đi tả lâu không khỏi', N'["Nhục đậu khấu","Mộc hương","Táo nhục"]'),
    (N'SACH-NVH-TC-030', 61, 61, N'Cảm khí lạnh tiêu chảy như tháo', N'["Phụ tử","Mộc hương","Giấm","Trần bì"]'),
    (N'SACH-NVH-TC-031', 61, 61, N'Trẻ, già tiêu chảy', N'["Bạch truật","Sơn dược","Nhân sâm"]'),
    (N'SACH-NVH-TC-032', 61, 61, N'Tỳ hư tiết tả, người già trung khí không sung túc, tiêu chảy không ngừng', N'["Nhục đậu khấu","Thục phụ tử","Liên nhục"]'),
    (N'SACH-NVH-TC-033', 61, 61, N'Tỳ vị hư, đại trường sinh tiết tả thức ăn không tiêu sức yếu', N'["Địa phụ tử","Táo sấy khô","Táo nhục"]'),
    (N'SACH-NVH-TC-034', 61, 61, N'Hoắc loạn thổ tả không ngừng', N'["Phụ tử","Muối"]'),
    (N'SACH-NVH-TC-035', 61, 61, N'Tạng hàn tiêu chảy nhọc mệt kém ăn và tiêu chảy không ngừng', N'["Ngô thù","Ruột lợn"]'),
    (N'SACH-NVH-TC-036', 61, 61, N'Tỳ hư tiêu chảy II', N'["Liên nhục","Nhục đậu khấu","Thảo quả"]'),
    (N'SACH-NVH-TC-037', 62, 62, N'Thổ tả thuộc chứng thực mới mắc kiêm cả hoắc loạn, hoặc chỉ có thổ tả thôi', N'["Ô dược","Khổ luyện tử","Mộc hương"]'),
    (N'SACH-NVH-TC-038', 62, 62, N'Đi tả vì chướng khí và sốt rét kiết lỵ', N'["Hoắc hương","Phúc bì","Tử tô","Cam thảo","Cát cánh","Trần bì","Phục linh","Bạch truật","Hậu phác","Bán hạ","Thần khúc","Bạch chỉ","Lá Sung","Lá Duối","Mộc hương nam","Quế","Binh lang","Phượng vĩ","Chỉ thiên"]'),
    (N'SACH-NVH-TC-039', 62, 62, N'Tiêu phân sống thối, chứng hỏa lỵ', N'["Xuyên tiêu","Thương truật"]'),
    (N'SACH-NVH-TC-040', 62, 62, N'Tiêu phân sống, hoạt lợi lâu không khỏi', N'["Bạch phục linh","Mộc hương","Tía tô","Mộc qua"]'),
    (N'SACH-NVH-TC-041', 62, 62, N'Tiêu chảy I', N'["Lá ổi non","Vỏ rụt","Củ gấu"]'),
    (N'SACH-NVH-TC-042', 62, 62, N'Chữa tiêu chảy do lạnh hoặc do ăn uống các thứ tanh mát', N'["Vỏ ổi giộp","Gừng sống","Trần bì","Hoắc hương","Vỏ quả lựu","Nụ sim"]'),
    (N'SACH-NVH-TC-043', 62, 63, N'Chữa tiêu chảy đi nhiều nước, tiểu ít, chân tay lạnh có khi khát nước, môi se, nôn mửa, bụng đau chướng đầy, mùi phân hôi tanh', N'["Vỏ ổi giộp","Lá Hoắc hương","Gừng","Quế","Vỏ vối","Nụ sim","Bông mã đề"]'),
    (N'SACH-NVH-TC-044', 63, 63, N'Chữa tiêu chảy phân loãng đi vọt ra như xối hoặc hay rặn và sủi bọt, có thể nóng rát hậu môn, khát nước dữ dội, môi se đỏ, tiểu ít vàng đỏ, mùi phân thường chua hăng khắm', N'["Hạt đậu ván trắng","Củ mạch môn","Lá chè dây","Bông mã đề","Củ sắn dây","Củ rau bát","Hạt kê vông"]'),
    (N'SACH-NVH-TC-045', 63, 63, N'Viên Tô mộc', N'["Cao khô Tô mộc","Bột lá ổi"]'),
    (N'SACH-NVH-TC-046', 63, 63, N'Đau bụng tiêu chảy', N'["Hạt Thì là (Tiểu hồi)","Vỏ Bùi tía (Mộc hương nam)"]'),
    (N'SACH-NVH-TC-047', 63, 64, N'Đau bụng, đầy bụng và tiêu chảy', N'["Hoàng nàn","Mộc hương nam","Rễ quít rừng","Hậu phác","Thương truật","Hoắc hương","Cam thảo","Bạch phàn","Vỏ quít","Rễ cây trân (Hoàng lực)"]'),
    (N'SACH-NVH-TC-048', 64, 64, N'Tiêu chảy II', N'["Lá ổi","Vỏ sung","Rễ cây phèn đen","Gừng"]'),
    (N'SACH-NVH-TC-049', 65, 65, N'Lục thần thủy', N'["Cù túc xác","Quế thông","Đại hoàng","Can khương","Bạch đậu khấu","Hồ tiêu","Long não bột","Hậu phác","Đại hồi","Menthol","Cao lương khương","Cồn"]'),
    (N'SACH-NVH-TC-050', 65, 65, N'Tế chúng thủy', N'["Menthol","Hồ tiêu","Long não bột","Quế chi","Sinh khương","Đại hoàng chế"]'),
    (N'SACH-NVH-TC-051', 65, 66, N'Viên nhân đơn', N'["Hồ tiêu","Hài nhi trà","Mộc hương Bắc","Mai phiến","Đại hồi","Can khương","Đinh hương","Sa nhân","Chu sa","Quế chi","Cam thảo","Xạ can","Tô mộc","Huyết giác","Hoạt thạch"]'),
    (N'SACH-NVH-TC-052', 66, 66, N'Cam tướt trẻ em', N'["Hoạt thạch","Lá lốt","Quế chi","Bạch thược","Trần bì","Binh lang","Cam thảo","Cao Tô mộc","Tá dược"]'),
    (N'SACH-NVH-TC-053', 66, 67, N'Tiêu chảy III', N'["Hậu phác (vỏ cây vối)","Nam Mộc hương","Hương phụ","Trần bì","Gạo tẻ rang vàng"]'),
    (N'SACH-NVH-TC-054', 67, 67, N'Bình Vị hoàn', N'["Thương truật","Hoàng nàn chế","Trần bì","Nhục đậu khấu","Hậu phác","Thảo quả","Cam thảo"]'),
    (N'SACH-NVH-TC-055', 67, 67, N'Chữa đau bụng, tiêu lỏng', N'["Rễ cây Sa nhân"]'),
    (N'SACH-NVH-TC-056', 67, 67, N'Chữa tiêu chảy nhiễm độc', N'["Lá cây ké hoa vàng","Lá cây ba chẽ"]'),
    (N'SACH-NVH-TC-057', 68, 68, N'Tiêu chảy trẻ em', N'["Đầu ruồi quả chuối tiêu","Ngải cứu sao"]'),
    (N'SACH-NVH-TC-058', 68, 68, N'Tiêu chảy IV', N'["Vỏ đoãn","Cơm"]'),
    (N'SACH-NVH-TC-059', 68, 68, N'Tiêu chảy V', N'["Hoắc hương","Vỏ ổi giộp","Vỏ quả lựu","Vỏ quít","Nụ sim"]'),
    (N'SACH-NVH-TC-060', 68, 68, N'Tiêu chảy VI', N'["Hoài sơn","Cháo gạo"]'),
    (N'SACH-NVH-TC-061', 68, 68, N'Đau bụng, sôi bụng, đầy hơi, tiêu chảy, kiết lỵ', N'["Nam mộc hương","Vỏ bưởi đào","Vỏ quít","Vỏ quả thạch lựu","Hoa hòe","Bánh đúc"]'),
    (N'SACH-NVH-TC-062', 68, 68, N'Tiêu chảy VII', N'["Củ mài","Cốc nha","Bố chính sâm","Trần bì","Hạt sen","Bột cóc","Sa nhân","Ý dĩ","Nhục đậu khấu","Kê nội kim"]'),
    (N'SACH-NVH-TC-063', 69, 69, N'Tiêu chảy VIII', N'["Cát căn","Hoài sơn","Thạch cao","Bột gạo tẻ","Xa tiền tử","Cam thảo","Nhục quế","Can khương","Trần bì","Kha tử","Bạch đậu khấu","Bố chính sâm","Chích thảo","Ý dĩ","Bạch biển đậu","Hậu phác","Xích tiểu đậu","Thổ phục linh"]'),
    (N'SACH-NVH-TC-064', 69, 69, N'Tiêu chảy IX', N'["Củ gấu","Cam thảo","Quế","Hạt vải","Gừng","Vỏ ổi","Bột gạo"]'),
    (N'SACH-NVH-TC-065', 69, 69, N'Tiêu chảy X', N'["Lá ổi tàu","Lá mơ tam thể","Lá phèn đen","Lá sa nhân","Lá mã đề","Bấc đèn"]'),
    (N'SACH-NVH-TC-066', 70, 70, N'Tiêu chảy, rối loạn tiêu hóa', N'["Nghệ","Xuyên tâm liên"]'),
    (N'SACH-NVH-TC-067', 70, 70, N'Tiêu chảy do lạnh', N'["Tô mộc","Nụ sim","Búp ổi"]'),
    (N'SACH-NVH-TC-068', 70, 70, N'Tiêu chảy chột ruột, tháo dạ', N'["Dái mít","Chuối sống","Lá ổi non","Muối"]'),
    (N'SACH-NVH-TC-069', 70, 71, N'Tiêu chảy XI', N'["Hột khổ qua","Nước trà"]'),
    (N'SACH-NVH-TC-070', 71, 71, N'Tiêu chảy XII', N'["Củ riềng"]'),
    (N'SACH-NVH-TC-071', 71, 71, N'Tiêu chảy do nóng', N'["Hoạt thạch","Cam thảo"]'),
    (N'SACH-NVH-TC-072', 71, 72, N'Đau bụng nhiệt', N'["Rau má tươi cả rễ lá","Cơm nguội"]'),
    (N'SACH-NVH-TC-073', 72, 72, N'Đau bụng hàn', N'["Nhục quế","Mẫu lệ","Chỉ xác","Nga truật","Ngói non"]'),
    (N'SACH-NVH-TC-074', 72, 72, N'Đầy trướng bụng', N'["Muối ăn","Vôi ăn trầu","Nước"]'),
    (N'SACH-NVH-TC-075', 72, 72, N'Bình vị tán', N'["Thương truật","Trần bì","Hậu phác","Cam thảo"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-TC-%';




