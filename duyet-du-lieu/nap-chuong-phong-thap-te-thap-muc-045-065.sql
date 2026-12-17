IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-PTTT-044' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-PTTT-045', 274, 275, N'Chữa thấp khớp mạn tính', N'["Đỗ trọng","Hà thủ ô","Ý dĩ","Cam thảo","Cẩu tích","Ngũ gia bì","Cốt toái bổ","Kim ngân","Thổ phục linh","Tỳ giải","Tục đoạn","Thạch hộc","Nhục thung dung"]'),
    (N'SACH-NVH-PTTT-046', 275, 275, N'Đau các khớp tay, chân không sưng, hai chân lạnh', N'["Rễ cói","Rễ bông trang","Rễ cây mua","Rễ đậu hôm","Quế chi","Rễ quít rừng (độc lực)","Rễ bồng bồng","Gừng tươi","Rễ trần (hoàng lực)","Rễ ngón đất (Phòng kỷ)","Dây gắm (vương tôn)","Giấm thanh"]'),
    (N'SACH-NVH-PTTT-047', 275, 276, N'Chứng lịch tiết phong (đau các khớp tay chân)', N'["Mắt cây thông","Cành dâu","Ngũ gia bì","Tần giao","Tang ký sinh","Than mộc hương","Cẩu tích","Xuyên quỳ","Thiên ma","Mộc thông","Tục đoạn","Câu đằng","Cúc hoa","Quế chi","Xương hổ","Rượu"]'),
    (N'SACH-NVH-PTTT-048', 276, 276, N'Thấp khớp (loại hư hàn)', N'["Hùng hoàng sống","Tế tân","Nhục quế","Xuyên khung","Phụ tử","Đương quy","Ngô công","Hương phụ","Yết tử","Mộc dược","Bạch thược","Nhũ hương","Độc hoạt","Phòng phong","Khương hoạt","Xuyên tục đoạn","Đỗ trọng"]'),
    (N'SACH-NVH-PTTT-049', 276, 277, N'Thuốc thấp khớp xoa bóp', N'["Màn kinh tử","Mộc dược","Bạch chỉ","Ngưu bàng tử","Độc hoạt","Cam thảo","Lưu kí nô","Mộc hương","Hồng hoa","Phòng phong","Khương hoạt","Xuyên tục đoạn","Mã tiền tử","Nhũ hương","Huyết kiệt","Ma hoàng","Thổ miết trùng"]'),
    (N'SACH-NVH-PTTT-050', 277, 277, N'Tê thấp I', N'["Thảo ô","Xuyên ô","Hoài sơn","Đương quy","Rượu"]'),
    (N'SACH-NVH-PTTT-051', 277, 277, N'Thuốc xoa bóp tê thấp', N'["Đinh hương","Đại hồi","Quế chi","Huyết giác","Tam nại","Ô đầu","Long não"]'),
    (N'SACH-NVH-PTTT-052', 277, 277, N'Thấp khớp, đau nhức chân tay', N'["Cúc tần (cành và lá)","Lá tía tô","Lá và vỏ cây chân chim","Cây gối hạc","Dây đau xương","Cây lá lốt","Rễ cỏ xước","Rễ cây tầm sọng"]'),
    (N'SACH-NVH-PTTT-053', 277, 277, N'Phong tê thấp, đau nhức khớp xương, chân tay bại liệt', N'["Rễ cà gai leo","Dây lá đơn ngân","Rễ cây lá lốt","Huyết giác","Cây xó nhà","Cây gối hạc","Hồi hương","Rễ cây cỏ xước","Quế chi","Địa liền","Tế tân","Bạch chỉ","Độc hoạt","Cam thảo"]'),
    (N'SACH-NVH-PTTT-054', 278, 278, N'Thấp khớp III', N'["Cây rễ lá thấp rút","Cây lá móng tay","Cây cốt khí","Rượu"]'),
    (N'SACH-NVH-PTTT-055', 278, 278, N'Tê thấp II', N'["Tắc kè","Thục địa","Đại táo","Hoàng kỳ","Bắc khởi tử","Trần bì","Cao hổ cốt"]'),
    (N'SACH-NVH-PTTT-056', 278, 278, N'Thấp khớp IV', N'["Tắc kè","Cao hổ cốt"]'),
    (N'SACH-NVH-PTTT-057', 278, 278, N'Cứng khớp', N'["Giấm","Ngải cứu","Dây tơ hồng vàng","Cúc tần"]'),
    (N'SACH-NVH-PTTT-058', 278, 278, N'Khớp sưng', N'["Dây chìa vôi","Lá lốt","Ngải cứu","Tỏi","Lá thầu dầu tía"]'),
    (N'SACH-NVH-PTTT-059', 278, 278, N'Thấp tay chân', N'["Lá tía tô"]'),
    (N'SACH-NVH-PTTT-060', 278, 279, N'Thấp khớp gia truyền', N'["Rễ tầm xuân","Củ khúc khắc","Lá bưởi bung","Lá thầu dầu tía","Lá và cành cối xay","Mộc thông","Rễ lá lốt"]'),
    (N'SACH-NVH-PTTT-061', 279, 279, N'Thấp khớp V', N'["Cỏ xước","Dây trâu cổ","Cây mắc cỡ"]'),
    (N'SACH-NVH-PTTT-062', 279, 279, N'Phong tê thấp', N'["Xuyên khung","Xuyên quy","Thục địa","Bạch linh","Cam thảo chích","Tục đoạn","Tần giao","Phòng phong","Mã tiền","Độc hoạt","Ngưu tất","Tang ký sinh","Hắc phụ tử","Cốt toái bổ","Quế thanh","Cẩu tích","Bắc Đỗ trọng","Bạch thược","Đan sâm"]'),
    (N'SACH-NVH-PTTT-063', 279, 279, N'Thấp khớp mạn (thấp nhiệt)', N'["Kim ngân","Vòi voi","Độc lực","Sài hồ nam (rễ cúc tần)","Cát căn"]'),
    (N'SACH-NVH-PTTT-064', 279, 279, N'Thấp khớp cấp (thấp hàn)', N'["Cây lịch diệp","Rễ bóng cá","Cây gối hạc","Cây rung rúc","Trinh nữ","Rễ cây đùm đũm"]'),
    (N'SACH-NVH-PTTT-065', 279, 279, N'Viêm đa khớp', N'["Bạch thược","Cam thảo"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-PTTT-%';
