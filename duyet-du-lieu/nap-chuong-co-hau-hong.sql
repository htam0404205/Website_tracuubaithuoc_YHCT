IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-HO-060' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-CHH-001', 46, 46, N'Hầu họng tê sưng đau', N'["Tùng dương","Cam thảo","Thanh đại","Giấm"]'),
    (N'SACH-NVH-CHH-002', 46, 46, N'Lưỡi sưng họng đau sinh ra cục thịt thừa trong họng', N'["Rượu"]'),
    (N'SACH-NVH-CHH-003', 46, 46, N'Hầu họng đau đớn', N'["Ngân chu","Hải phiêu tiêu"]'),
    (N'SACH-NVH-CHH-004', 46, 46, N'Triều hầu phong tý (đau họng) I', N'["Hùng hoàng"]'),
    (N'SACH-NVH-CHH-005', 46, 46, N'Triều hầu phong tý (đau họng) II', N'["Nụ áo","Muối"]'),
    (N'SACH-NVH-CHH-006', 47, 47, N'Triều hầu phong tý (đau họng) III', N'["Lá mướp","Lá tỏi"]'),
    (N'SACH-NVH-CHH-007', 47, 47, N'Trong cổ họng mọc ra miếng thịt', N'["Muối","Bông gòn"]'),
    (N'SACH-NVH-CHH-008', 47, 47, N'Cổ họng tê, cam răng', N'["Băng sa"]'),
    (N'SACH-NVH-CHH-009', 47, 47, N'Tê nhiệt trong cổ họng có đờm vướng', N'["Cam thảo sao","Cát cánh","A giao"]'),
    (N'SACH-NVH-CHH-010', 47, 47, N'Cổ họng tê đau do độc khí', N'["Cát cánh"]'),
    (N'SACH-NVH-CHH-011', 47, 47, N'Trong cổ họng nổi bong bóng sưng đau', N'["Quất hồng bì"]'),
    (N'SACH-NVH-CHH-012', 47, 47, N'Cổ họng đau 3 - 4 ngày thuộc chứng thiếu âm', N'["Cam thảo","Cát cánh"]'),
    (N'SACH-NVH-CHH-013', 47, 47, N'Hầu họng tê đau', N'["Thăng ma"]'),
    (N'SACH-NVH-CHH-014', 47, 47, N'Cấp hầu tý phong, bất kỳ người lớn trẻ con', N'["Huyền sâm","Ngưu bàng"]'),
    (N'SACH-NVH-CHH-015', 47, 47, N'Họng tắc cấm khẩu', N'["Khương hoạt","Ngưu bàng","Phèn"]'),
    (N'SACH-NVH-CHH-016', 47, 47, N'Cổ họng tê đau, miệng mím chặt', N'["Mã lau","Giấm"]'),
    (N'SACH-NVH-CHH-017', 48, 48, N'Cổ họng tê đau, tắc nghẹn, không thông', N'["Hồng hoa"]'),
    (N'SACH-NVH-CHH-018', 48, 48, N'Hầu họng sưng lở', N'["Hột Thầu dầu","Phác tiêu","Kinh giới tuệ","Mật"]'),
    (N'SACH-NVH-CHH-019', 48, 48, N'Hầu họng sưng, khó ăn, sưng liền đến cuống lưỡi', N'["Lá hẹ"]'),
    (N'SACH-NVH-CHH-020', 48, 48, N'Phong nhiệt đau yết hầu', N'["Đồng tiện"]'),
    (N'SACH-NVH-CHH-021', 48, 48, N'Trong họng có nhọt làm lưỡi sưng đau ngượng nghịu', N'["Ngũ bội tử","Bạch cương tàm","Cam thảo","Bạch mai"]'),
    (N'SACH-NVH-CHH-022', 48, 48, N'Hầu tê nhũ nga tắt thở', N'["Ba đậu","Kén tằm"]'),
    (N'SACH-NVH-CHH-023', 48, 48, N'Trẻ con họng sưng đau', N'["Xác rắn","Sữa"]'),
    (N'SACH-NVH-CHH-024', 48, 48, N'Đau và tắc cổ họng', N'["Mật cá chép","Đất lòng bếp"]'),
    (N'SACH-NVH-CHH-025', 48, 48, N'Đau họng sắp chết chỉ còn chút hơi thở', N'["Ba đậu"]'),
    (N'SACH-NVH-CHH-026', 48, 48, N'Tắc cổ họng hơi thở không thông', N'["Tỏi"]'),
    (N'SACH-NVH-CHH-027', 49, 49, N'Tắc cổ họng, thở không được, uống nước không vào', N'["Củ Rẻ quạt"]'),
    (N'SACH-NVH-CHH-028', 49, 49, N'Cổ họng bỗng nhiên bị tắc, không thể đổ thuốc vào', N'["Vỏ cây mận","Bồ kết"]'),
    (N'SACH-NVH-CHH-029', 49, 49, N'Cổ họng tắc nghẽn không thông', N'["Hồng hoa"]'),
    (N'SACH-NVH-CHH-030', 49, 49, N'Cổ họng đau tắc, hàm răng cắn chặt', N'["Hạt Thầu dầu"]'),
    (N'SACH-NVH-CHH-031', 49, 49, N'Đau họng muốn chết không thể dùng thuốc và châm cứu', N'["Sơn khô"]'),
    (N'SACH-NVH-CHH-032', 49, 49, N'Sưng to quanh cổ không thở được', N'["Xác rắn"]'),
    (N'SACH-NVH-CHH-033', 49, 49, N'Cổ họng bị tắc do phong, khó chữa', N'["Bồ kết","Mật"]'),
    (N'SACH-NVH-CHH-034', 49, 49, N'Đau họng sưng tắc', N'["Bán hạ sống"]'),
    (N'SACH-NVH-CHH-035', 49, 49, N'Đau họng nghẹt họng nguy cấp', N'["Cỏ Tháp bút","Phân bò khô"]'),
    (N'SACH-NVH-CHH-036', 49, 50, N'Hầu phong, hầu tê (đau họng)', N'["Bạch cương tàm","Phèn chua","Phèn phi khô","Nước gừng"]'),
    (N'SACH-NVH-CHH-037', 50, 50, N'Đau họng không nói được', N'["Đậu đen"]'),
    (N'SACH-NVH-CHH-038', 50, 50, N'Phong táo, đau họng, sưng lan ra má, thường thở ra máu', N'["Cỏ roi ngựa"]'),
    (N'SACH-NVH-CHH-039', 50, 50, N'Cổ họng sưng đau, khó nuốt', N'["Châu Thiềm tô"]'),
    (N'SACH-NVH-CHH-040', 50, 50, N'Cổ họng sưng, ăn uống khó', N'["Hẹ"]'),
    (N'SACH-NVH-CHH-041', 50, 50, N'Cuống họng bỗng nhiên sưng, ăn uống không xuống', N'["Giun đất","Muối","Mật"]'),
    (N'SACH-NVH-CHH-042', 50, 50, N'Cổ họng sưng đau', N'["Tỏi"]'),
    (N'SACH-NVH-CHH-043', 50, 50, N'Họng sưng đau I', N'["Bồ kết","Giấm"]'),
    (N'SACH-NVH-CHH-044', 50, 50, N'Họng sưng đau II', N'["Bồ kết","Giấm","Gừng"]'),
    (N'SACH-NVH-CHH-045', 51, 51, N'Họng sưng đau III', N'["Rơm lúa nếp","Giấm"]'),
    (N'SACH-NVH-CHH-046', 51, 51, N'Họng sưng đau IV', N'["Rễ cây Ké đầu ngựa","Gừng già","Rượu"]'),
    (N'SACH-NVH-CHH-047', 51, 51, N'Họng sưng đau V', N'["Bồ kết","Giấm"]'),
    (N'SACH-NVH-CHH-048', 51, 51, N'Họng sưng đau VI', N'["Ích mẫu tươi"]'),
    (N'SACH-NVH-CHH-049', 51, 51, N'Họng sưng đau VII', N'["Vỏ cây vải"]'),
    (N'SACH-NVH-CHH-050', 51, 51, N'Họng sưng đau VIII', N'["Hạt cải"]'),
    (N'SACH-NVH-CHH-051', 51, 51, N'Họng sưng đau IX', N'["Mầm ngải cứu non"]'),
    (N'SACH-NVH-CHH-052', 51, 51, N'Trong họng bỗng nhiên mọc mụt sưng đau', N'["Ý dĩ"]'),
    (N'SACH-NVH-CHH-053', 51, 51, N'Mùa đông bị đau họng, không thể đổ thuốc vào được', N'["Xà sàng tử"]'),
    (N'SACH-NVH-CHH-054', 51, 51, N'Trong họng nổi mụt, ăn uống không thông', N'["Muội nồi"]'),
    (N'SACH-NVH-CHH-055', 51, 51, N'Đau họng sưng lở', N'["Hạt Gai dầu","Kinh giới tuệ","Mật"]'),
    (N'SACH-NVH-CHH-056', 51, 52, N'Họng mọc mụn sưng đau', N'["Mật cá trắm","Mật ong"]'),
    (N'SACH-NVH-CHH-057', 52, 52, N'Đau họng, chứng nhũ nga (mụn mọc hai bên họng)', N'["Cây Mã đề","Cỏ Sẹo gà","Quả Mơ muối","Rượu"]'),
    (N'SACH-NVH-CHH-058', 52, 52, N'Phương thuốc yết hầu, hầu tý', N'["Củ cây Cầm quạt","Rễ cây Yết hầu","Rễ cây Móc méo","Bạch phàn phi"]'),
    (N'SACH-NVH-CHH-059', 52, 53, N'Đau họng (hầu phong), Tây y gọi là viêm họng', N'["Cây chua me đất","Muối ăn"]'),
    (N'SACH-NVH-CHH-060', 53, 53, N'Đau họng I', N'["Cương tàm","Cây cúc áo (dạ cúc)","Bồ công anh","Lá non cây xoan đâu","Củ nghệ","Muối","Mật ong"]'),
    (N'SACH-NVH-CHH-061', 53, 53, N'Đau họng II', N'["Muối","Lá cong tôm"]'),
    (N'SACH-NVH-CHH-062', 53, 53, N'Đau họng III', N'["Mật cá trầu"]'),
    (N'SACH-NVH-CHH-063', 53, 53, N'Đau họng IV', N'["Đọt non ngải cứu","Muối"]'),
    (N'SACH-NVH-CHH-064', 53, 54, N'Cổ sưng, có mụt ở trong, nuốt nước miếng đau, phát ho', N'["Muối hột","Ong bầu đen"]'),
    (N'SACH-NVH-CHH-065', 54, 55, N'Mụt trong cổ', N'["Phèn chua","Nhện","Mai băng phiến"]'),
    (N'SACH-NVH-CHH-066', 55, 55, N'Tràng nhạc - loa lịch', N'["Liên kiều","Ngưu bàng","Cát cánh","Xuyên khung","Tiền hồ","Sài hồ","Khương hoạt","Độc hoạt","Chỉ xác","Thổ phục linh","Cam thảo"]'),
    (N'SACH-NVH-CHH-067', 55, 56, N'Bệnh tiêu hạch', N'["Vỏ khoai môn","Vỏ khoai sọ"]'),
    (N'SACH-NVH-CHH-068', 56, 56, N'Viêm xoang I', N'["Cọng lá sen"]'),
    (N'SACH-NVH-CHH-069', 56, 56, N'Viêm xoang II', N'["Cà gai leo","Lá lốt","Kim ngân hoa","Bồ công anh","Sài đất"]'),
    (N'SACH-NVH-CHH-070', 56, 56, N'Viêm xoang III', N'["Hột nhãn","Bồ kết"]'),
    (N'SACH-NVH-CHH-071', 56, 56, N'Viêm họng', N'["Quả na điếc","Lá Bạc hà","Nhân hạt gấc","Lá táo","Củ rẻ quạt","Lá chanh","Sinh địa","Cam thảo","Đường"]'),
    (N'SACH-NVH-CHH-072', 56, 56, N'Viêm xoang IV', N'["Cà gai","Lá lốt"]'),
    (N'SACH-NVH-CHH-073', 56, 56, N'Viêm xoang và các chứng viêm khác', N'["Dây cà gai leo","Lá lốt","Dây lốt"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-CHH-%';



