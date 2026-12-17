IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-TT-057' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-KL-001', 94, 94, N'Bài thuốc chữa kiết lỵ trẻ em', N'["Cây sò huyết","Cây nhọ nồi","Cây sài đất"]'),
    (N'SACH-NVH-KL-002', 94, 94, N'Bài thuốc chữa kiết lỵ', N'["Lá cỏ xước","Lòng đỏ trứng gà"]'),
    (N'SACH-NVH-KL-003', 95, 95, N'Tả lỵ tán', N'["Thương truật","Hoàng liên","Bắc Mộc hương","Anh túc xác"]'),
    (N'SACH-NVH-KL-004', 95, 95, N'Chữa kiết lỵ I', N'["Lá mơ tam thể","Trứng gà"]'),
    (N'SACH-NVH-KL-005', 95, 95, N'Chữa kiết lỵ II', N'["Rau sam","Cỏ nhọ nồi","Cỏ sữa","Rau mơ","Phượng vĩ"]'),
    (N'SACH-NVH-KL-006', 95, 95, N'Chữa kiết lỵ III', N'["Búp tre non","Hạt cau già","Chè tươi sao vàng"]'),
    (N'SACH-NVH-KL-007', 95, 95, N'Chữa kiết lỵ IV', N'["Vỏ cây tầm sọng","Búp ổi","Rễ tầm xuân","Vỏ quả chuối hột","Vỏ quả lựu"]'),
    (N'SACH-NVH-KL-008', 95, 95, N'Chữa kiết lỵ V', N'["Khoai lang","Rau sam","Cây cỏ vịt","Rau mơ tam thể","Rễ phèn đen"]'),
    (N'SACH-NVH-KL-009', 96, 96, N'Chữa kiết lỵ VI', N'["Rau sam","Cỏ sữa","Đường kính"]'),
    (N'SACH-NVH-KL-010', 96, 96, N'Chữa kiết lỵ VII', N'["Hương phụ","Nam Mộc hương","Hạt vải khô","Hoàng nàn"]'),
    (N'SACH-NVH-KL-011', 96, 96, N'Thuốc chữa lỵ (Hương Liên hoàn)', N'["Hoàng liên nam","Nam Mộc hương","Hạt Ngô thù"]'),
    (N'SACH-NVH-KL-012', 96, 97, N'Nha đảm tử', N'["Quả Sầu đâu cứt chuột"]'),
    (N'SACH-NVH-KL-013', 97, 97, N'Chữa kiết lỵ VIII', N'["Đinh lăng","Hậu phác","Nước đường"]'),
    (N'SACH-NVH-KL-014', 97, 97, N'Chữa kiết lỵ IX', N'["Kim ngân hoa"]'),
    (N'SACH-NVH-KL-015', 98, 98, N'Chữa kiết lỵ X', N'["Sơn tra","Binh lang","Hoàng đằng","Khổ luyện sâm","Chỉ xác"]'),
    (N'SACH-NVH-KL-016', 98, 98, N'Chữa kiết lỵ XI', N'["Phèn phi","Phèn sống","Bồ kết"]'),
    (N'SACH-NVH-KL-017', 98, 98, N'Chữa kiết lỵ XII', N'["Hoàng liên","Ngũ bội tử","Khổ luyện tử","Anh túc xác","Ngô thù","A giao","Đương quy"]'),
    (N'SACH-NVH-KL-018', 98, 98, N'Viên Pan-ma', N'["Pan-ma tin chiết xuất từ Hoàng đằng"]'),
    (N'SACH-NVH-KL-019', 98, 99, N'Viên cỏ sữa', N'["Cao cỏ sữa","Cao Hoàng đằng"]'),
    (N'SACH-NVH-KL-020', 99, 99, N'Viên mộc hương', N'["Rễ Mộc hương","Gélotanin"]'),
    (N'SACH-NVH-KL-021', 99, 100, N'Bài thuốc gia truyền kiết lỵ', N'["Xuyên hoàng liên","Ngô thù","Hoàng liên","Nhân Khổ luyện","Binh lang","Cù túc xác","Bách thảo sương"]'),
    (N'SACH-NVH-KL-022', 100, 100, N'Chữa kiết lỵ XIII', N'["Cam thảo","Xa tiền","Hoàng liên","Thổ phục linh","Bán hạ","Hoài sơn","Sinh khương","Mộc hương"]'),
    (N'SACH-NVH-KL-023', 100, 100, N'Kiết lỵ trẻ em', N'["Rễ cây nam khổ sâm","Hạt vải"]'),
    (N'SACH-NVH-KL-024', 100, 101, N'Chữa kiết lỵ XIV', N'["Lá diệp đất (duối dây)","Phượng vĩ"]'),
    (N'SACH-NVH-KL-025', 101, 101, N'Thổ tả kiết lỵ', N'["Cám gạo tẻ sao vàng cháy","Khoai lang","Nhọ nồi (Bách thảo sương)","Phèn chua","Sái thuốc phiện"]'),
    (N'SACH-NVH-KL-026', 101, 101, N'Chữa kiết lỵ XV', N'["Huyết giác"]'),
    (N'SACH-NVH-KL-027', 101, 101, N'Đạo trệ thang', N'["Hoàng cầm","Bạch thược","Đương quy","Hoàng liên","Cam thảo","Chỉ xác","Binh lang","Đại hoàng","Mộc hương","Chi tử","Hoạt thạch"]'),
    (N'SACH-NVH-KL-028', 101, 102, N'Tả lỵ hàn', N'["Thương truật","Hoàng nàn","Cam thảo","Xuyên liên","Trần bì","Binh lang","Chế bán hạ","Xuyên hậu phác","Bạch linh","Bắc Mộc hương"]'),
    (N'SACH-NVH-KL-029', 102, 102, N'Kiết lỵ ra máu', N'["Rau sam","Quả cây phèn đen","Lá mơ","Cỏ sữa nhỏ lá","Hoa gạo","Cỏ nhọ nồi","Rau má","Buồng cau rũ"]'),
    (N'SACH-NVH-KL-030', 102, 102, N'Biến chứng lỵ', N'["Hoa hòe","Nhân trần","Bạch thược","Cát cánh","Chỉ xác","Hoạt thạch","La bạc tử","Cam thảo","Binh lang","Địa du sao","Tỳ giải","Hoàng cầm"]'),
    (N'SACH-NVH-KL-031', 102, 102, N'Chữa kiết lỵ XVI', N'["Huyết dụ","Tầm gửi cây chanh","Tầm gửi cây dâu","Trắc bách diệp"]'),
    (N'SACH-NVH-KL-032', 102, 102, N'Chữa kiết lỵ XVII', N'["Hoa gạo","Mộc nhĩ","Nam Mộc hương","Hoa và lá Từ bi","Rau sam khô"]'),
    (N'SACH-NVH-KL-033', 103, 103, N'Chữa kiết lỵ XVIII', N'["Nam Sơn tra","Mộc nhĩ"]'),
    (N'SACH-NVH-KL-034', 103, 103, N'Chữa kiết lỵ XIX', N'["Hoàng liên","Liên nhục","Vỏ quả chanh","Kinh giới tuệ"]'),
    (N'SACH-NVH-KL-035', 103, 103, N'Chữa kiết lỵ XX', N'["Khổ luyện tử","Tổ tò vò","Trắc bách diệp","Hoa hòe"]'),
    (N'SACH-NVH-KL-036', 103, 103, N'Chữa kiết lỵ XXI', N'["Rau sam","Mật ong","Cỏ sữa","Rau má","Cỏ nhọ nồi"]'),
    (N'SACH-NVH-KL-037', 103, 103, N'Chữa kiết lỵ XXII', N'["Rau sam","Mật ong"]'),
    (N'SACH-NVH-KL-038', 104, 104, N'Chữa kiết lỵ XXIII', N'["Cỏ sữa","Cây chó đẻ"]'),
    (N'SACH-NVH-KL-039', 104, 104, N'Chữa kiết lỵ XXIV', N'["Lá mơ","Lòng đỏ trứng gà","Muối"]'),
    (N'SACH-NVH-KL-040', 104, 104, N'Kiết đàm tiêu ra phân trắng', N'["Thuốc cứu khô","Vỏ quít","Gừng"]'),
    (N'SACH-NVH-KL-041', 104, 104, N'Chữa kiết lỵ XXV', N'["Nam mộc hương","Tổ ong vàng","Hồi hương","Hoàng liên","Khổ luyện tử","Ngũ bội tử"]'),
    (N'SACH-NVH-KL-042', 104, 105, N'Chữa kiết lỵ thể nhiệt', N'["Cát cánh","Tang diệp","Bạc hà","Thông bạch"]'),
    (N'SACH-NVH-KL-043', 105, 105, N'Chữa kiết lỵ thể hàn', N'["Vỏ rụt","Vòi voi","Hương phụ","Khoai lang"]'),
    (N'SACH-NVH-KL-044', 105, 105, N'Chữa kiết lỵ mạn tính', N'["Thảo quả","Chỉ thực","Binh lang","Kha tử","Trần bì","Can khương","Nhục đậu khấu","Hậu phác","Anh túc xác"]'),
    (N'SACH-NVH-KL-045', 105, 105, N'Chữa kiết lỵ cấp tính thể nhiệt', N'["Rau sam","Cỏ mực","Cỏ sữa","Lá nhót","Đường"]'),
    (N'SACH-NVH-KL-046', 106, 106, N'Bệnh kiết lỵ cấp tính do a-mib I', N'["Trứng gà","Rau mơ lông"]'),
    (N'SACH-NVH-KL-047', 106, 106, N'Bệnh kiết lỵ cấp tính do a-mib II', N'["Rau sam","Cỏ sữa","Cỏ mực"]'),
    (N'SACH-NVH-KL-048', 106, 107, N'Bệnh kiết lỵ mạn tính do a-mib', N'["Rau sam","Củ mơ lông","Củ phượng vĩ","Nõn chè tươi","Hạt cau già","Hạt cải củ","Rau má","Ý dĩ"]'),
    (N'SACH-NVH-KL-049', 107, 107, N'Bệnh kiết lỵ mạn tính do amib', N'["Ý dĩ sao vàng","Ngân hoa","Rau má"]'),
    (N'SACH-NVH-KL-050', 107, 107, N'Kiết lỵ tiêu chảy I', N'["Lòng đỏ trứng gà","Xuyên khung","Sáp ong","Nõn lá mơ lông"]'),
    (N'SACH-NVH-KL-051', 107, 107, N'Trường phong hạ huyết XIII', N'["Vỏ đỏ cây phèn đen"]'),
    (N'SACH-NVH-KL-052', 107, 107, N'Kiết lỵ bụng đau, phân sệt, tay chân hơi lạnh, phát sốt rét', N'["Mạch nha","Thần khúc","Can khương","Trần bì sống","Bán hạ sống"]'),
    (N'SACH-NVH-KL-053', 107, 107, N'Kiết lỵ', N'["Liên phòng (gương sen)","Sơn dược","Cam thảo"]'),
    (N'SACH-NVH-KL-054', 107, 107, N'Kiết lỵ tiêu chảy II', N'["Ô đầu","Giấm"]');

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







