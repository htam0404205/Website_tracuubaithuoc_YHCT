IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-TRM-050' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-TT-001', 81, 81, N'Vọp bẻ, thổ tả', N'["Trái ré","Muối","Nước cốt gừng"]'),
    (N'SACH-NVH-TT-002', 81, 81, N'Thổ tả I', N'["Rau cần","Hoắc hương","Trần bì lâu năm","Gừng","Trà tàu"]'),
    (N'SACH-NVH-TT-003', 81, 82, N'Thổ tả II', N'["Phòng phong","Hậu phác","Tế tân","Chỉ xác","Sài hồ","Ngô thù","Phục linh","Trần bì","Quế hương","Can khương","Trạch tả","Thương truật","Ma hoàng","Xương bồ","Đậu khấu","Thăng ma","Cửu bổn"]'),
    (N'SACH-NVH-TT-004', 82, 82, N'Thổ tả III', N'["Đậu khấu","Rượu"]'),
    (N'SACH-NVH-TT-005', 82, 82, N'Thổ tả IV', N'["Sa sâm","Bạch truật","Gừng","Phục linh","Cam thảo","Sa nhân","Mộc hương","Bán hạ","Hoài sơn","Ô mai","Trạch tả","Quế khâu","Trần bì","Hương phụ","Hậu phác","Thương truật","Hoắc hương","Thần khúc","Chỉ xác","Bạch thược","Biển đậu","Đinh hương","Bạch bì","Phụ tử","Thục địa","Tiêu sọ","Mộc qua","Đậu khấu","Đường cát","Rượu"]'),
    (N'SACH-NVH-TT-006', 82, 82, N'Thổ tả V', N'["Trà tàu","Quế khâu","Riềng","Can khương","Tiêu sọ","Trái ré","Sa nhân","Trần bì","Rượu","Đường cát"]'),
    (N'SACH-NVH-TT-007', 82, 82, N'Thuốc dịch tả gia truyền', N'["Đường cát trắng","Đinh hương","Trà tàu","Tiểu hồi hương sao","Tiêu sọ","Đại hồi hương sao","Quan quế","Cao lương khương","Cà phê"]'),
    (N'SACH-NVH-TT-008', 83, 83, N'Chữa dịch tả I', N'["Vỏ rụt","Củ gấu","Thảo quả","Hoàng nàn chế"]'),
    (N'SACH-NVH-TT-009', 83, 83, N'Chữa dịch tả II', N'["Hột tiêu sọ","Lưu huỳnh chế"]'),
    (N'SACH-NVH-TT-010', 83, 83, N'Chữa dịch tả III', N'["Quế","Sa nhân","Sinh khương","Trần bì","Hoắc hương"]'),
    (N'SACH-NVH-TT-011', 83, 83, N'Chữa dịch tả IV', N'["Hồ tiêu trắng","Rượu trắng"]'),
    (N'SACH-NVH-TT-012', 83, 84, N'Thổ tả - hoắc loạn', N'["Hoắc hương","Hậu phác","Trần bì","Vỏ rụt","Phèn phi"]'),
    (N'SACH-NVH-TT-013', 84, 84, N'Chữa dịch tả V', N'["Trái ré","Muối","Nước gừng"]'),
    (N'SACH-NVH-TT-014', 84, 84, N'Chữa dịch tả VI', N'["Trâm bầu","Muối"]'),
    (N'SACH-NVH-TT-015', 84, 85, N'Chữa dịch tả VII', N'["Rau cần","Hoắc hương","Trần bì lâu năm","Gừng","Trà"]'),
    (N'SACH-NVH-TT-016', 85, 85, N'Chữa dịch tả VIII', N'["Phòng phong","Hậu phác","Tế tân","Chỉ xác","Sài hồ","Ngô thù","Linh","Kỳ","Quan quế","Lương khương","Bạch chỉ","Phụ tử","Hoắc hương","Xuyên khung","Trạch tả","Can khương","Ma hoàng","Xương bồ","Đậu khấu","Thăng ma","Cửu bổn"]'),
    (N'SACH-NVH-TT-017', 85, 85, N'Chữa dịch tả IX', N'["Nhục đậu khấu","Rượu"]'),
    (N'SACH-NVH-TT-018', 85, 85, N'Chữa dịch tả X', N'["Sa sâm","Bạch truật","Gừng khô","Phục linh","Cam thảo","Sa nhân","Mộc hương","Bán hạ","Hoài sơn","Ô mai","Trạch tả","Quế khâu","Hương phụ","Đường cát","Hậu phác","Thương truật","Hoắc hương","Thần khúc","Chỉ xác","Bạch thược","Biển đậu","Đinh hương","Bạch bì","Phụ tử","Thục địa","Tiêu sọ","Trư linh","Mộc qua","Đậu khấu","Trần bì","Rượu"]'),
    (N'SACH-NVH-TT-019', 86, 86, N'Hoắc loạn, bụng đầy trướng, không thổ tả', N'["Binh lang","Đồng tiện"]'),
    (N'SACH-NVH-TT-020', 86, 86, N'Hoắc loạn, mửa đi cầu không được, đờm tắc, bụng trướng', N'["Muối ăn","Gừng sao","Đồng tiện"]'),
    (N'SACH-NVH-TT-021', 86, 86, N'Hoắc loạn thổ tả đã nguy', N'["Hoắc hương","Trần bì"]'),
    (N'SACH-NVH-TT-022', 86, 86, N'Hoắc loạn phiền khát', N'["Nước ngó sen","Nước gừng sống"]'),
    (N'SACH-NVH-TT-023', 86, 86, N'Hoắc loạn chuyển gân vào bụng', N'["Tạo giác","Gừng sống","Rượu","Củ tỏi"]'),
    (N'SACH-NVH-TT-024', 86, 86, N'Chuyển gân bụng trướng thổ tả chưa yên', N'["Chi tử","Rượu"]'),
    (N'SACH-NVH-TT-025', 86, 86, N'Hoắc loạn', N'["Cây cỏ gà","Gạo trắng","Muối ăn"]'),
    (N'SACH-NVH-TT-026', 86, 86, N'Hoắc loạn thổ tả I', N'["Phù lão diệp (lá trầu không)","Bạch địa dương diệp (lá bồ cu vẽ)","Vỏ hoa diệp (lá sung)","Muối"]'),
    (N'SACH-NVH-TT-027', 86, 86, N'Hoắc loạn cấp tính', N'["Trần bì","Hoắc hương","Gừng sống","Mộc hương","Trầm hương"]'),
    (N'SACH-NVH-TT-028', 86, 87, N'Mọi chứng hoắc loạn chuyển gân nấc cụt', N'["Gạo tẻ","Đinh hương","Mộc hương","Cam thảo"]'),
    (N'SACH-NVH-TT-029', 87, 87, N'Hoắc loạn, tay chân giá lạnh', N'["Muối","Ngải nhung"]'),
    (N'SACH-NVH-TT-030', 87, 87, N'Hoắc loạn thổ tả bụng đau thuốc vào thổ ra', N'["Nước (âm dương thủy)"]'),
    (N'SACH-NVH-TT-031', 87, 87, N'Hoắc loạn thổ tả gần chết I', N'["Trần bì","Hoắc hương"]'),
    (N'SACH-NVH-TT-032', 87, 87, N'Hoắc loạn thổ tả gần chết II', N'["Hột cải"]'),
    (N'SACH-NVH-TT-033', 87, 88, N'Hoắc loạn thổ tả II', N'["Hồ tiêu","Đậu xanh","Mộc qua"]'),
    (N'SACH-NVH-TT-034', 88, 88, N'Hoắc loạn thổ tả, phiền khát', N'["Gạo tẻ","Trúc lịch"]'),
    (N'SACH-NVH-TT-035', 88, 88, N'Hoắc loạn khát quá I', N'["Gạo lâu năm"]'),
    (N'SACH-NVH-TT-036', 88, 88, N'Hoắc loạn khát quá II', N'["Lá hòe","Lá dâu","Cam thảo nướng"]'),
    (N'SACH-NVH-TT-037', 88, 88, N'Hoắc loạn không thổ tả, toát mồ hôi lạnh', N'["Muối","Gừng sống sao vàng","Nước tiểu trẻ em"]'),
    (N'SACH-NVH-TT-038', 88, 88, N'Hoắc loạn không thổ tả', N'["Tỏi nhỏ"]'),
    (N'SACH-NVH-TT-039', 89, 89, N'Hoắc loạn khí nóng nung nấu gân co rút không duỗi được', N'["Gừng sống","Rượu"]'),
    (N'SACH-NVH-TT-040', 89, 89, N'Truyền trị hoắc loạn thổ tả chuyển gân tay chân quyết lạnh ẩu thổ, hơi thở ngắn', N'["Lá Ké đầu ngựa tươi"]'),
    (N'SACH-NVH-TT-041', 89, 89, N'Hoắc loạn chuột rút trong bụng buồn phiền khó chịu', N'["Lá dâu"]'),
    (N'SACH-NVH-TT-042', 89, 89, N'Hoắc loạn chuột rút', N'["Lá Trắc bá"]'),
    (N'SACH-NVH-TT-043', 89, 89, N'Mùa hè bị hoắc loạn, hoặc chuột rút', N'["Đậu ván trắng (Bạch biển đậu)","Giấm"]'),
    (N'SACH-NVH-TT-044', 89, 90, N'Âm dương kỳ phương', N'["Đậu xanh sống","Đậu xanh chín","Nhũ hương","Mộc dược","Hạt tiêu sọ"]'),
    (N'SACH-NVH-TT-045', 90, 90, N'Hoắc loạn thổ tả III', N'["Khô bạch phàn"]'),
    (N'SACH-NVH-TT-046', 90, 90, N'Hoắc loạn nôn mửa', N'["Nhân sâm","Lòng trắng trứng gà","Sinh khương"]'),
    (N'SACH-NVH-TT-047', 90, 90, N'Hoắc loạn thổ tả sắp nguy', N'["Lá Hoắc hương","Trần bì"]'),
    (N'SACH-NVH-TT-048', 90, 90, N'Hoắc loạn đầy trướng chưa thổ, hạ được', N'["Lá tía tô"]'),
    (N'SACH-NVH-TT-049', 90, 90, N'Hoắc loạn, buồn phiền trướng bụng', N'["Bán hạ chế","Quế","Tô diệp","Xương bồ"]'),
    (N'SACH-NVH-TT-050', 91, 91, N'Hoắc loạn chuyển gân, bụng trướng không thể tả được', N'["Chi tử","Tóc rối","Muối","Rượu"]'),
    (N'SACH-NVH-TT-051', 91, 91, N'Hoắc loạn chuyển gân', N'["Bồ kết"]'),
    (N'SACH-NVH-TT-052', 91, 91, N'Thổ tả VI', N'["Vỏ ổi giộp","Lá Mã đề","Vỏ quít sao","Hoắc hương","Gừng tươi"]'),
    (N'SACH-NVH-TT-053', 91, 91, N'Thổ tả VII', N'["Hoắc hương","Ngải cứu","Lá bìm bìm","Bông Mã đề","Búp tre","Vỏ ổi giộp","Cây cải rừng","Tinh tre"]'),
    (N'SACH-NVH-TT-054', 91, 92, N'Thổ tả VIII', N'["Long não","Địa liền","Gừng già","Phèn chua","Hồ tiêu"]'),
    (N'SACH-NVH-TT-055', 92, 92, N'Trẻ tiêu chảy không ngớt', N'["Hoài sơn sao","Cháo"]'),
    (N'SACH-NVH-TT-056', 92, 93, N'Chuyên trị trẻ thổ tả', N'["Hạt cau khô"]'),
    (N'SACH-NVH-TT-057', 93, 93, N'Trẻ tả lỵ', N'["Tỏi"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-TT-%';






