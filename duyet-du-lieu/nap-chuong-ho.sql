IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-HS-081' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-HO-001', 36, 36, N'Ho lâu mất tiếng, ho do hư nhiệt, thể hiện khô miệng, sổ mũi', N'["Mía","Hạt kê"]'),
    (N'SACH-NVH-HO-002', 36, 36, N'Ho lâu mất tiếng I', N'["Phân tằm","Gạo tẻ"]'),
    (N'SACH-NVH-HO-003', 36, 36, N'Ho lâu mất tiếng II', N'["Thiên môn đông","Mạch môn đông","Củ Bách bộ","Bạch mai","Tang bạch bì","Nước cốt gừng","Mật ong"]'),
    (N'SACH-NVH-HO-004', 36, 36, N'Ho lâu mất tiếng III', N'["Đào nhân","Nước tiểu trẻ em"]'),
    (N'SACH-NVH-HO-005', 36, 37, N'Chứng cốt chứng, ho nóng cơn', N'["Ba ba","Tử uyển","Tiền hồ","Tri mẫu","Bối mẫu","Hạnh nhân"]'),
    (N'SACH-NVH-HO-006', 37, 37, N'Phổi nóng ho', N'["Sa sâm","Tử uyển"]'),
    (N'SACH-NVH-HO-007', 37, 37, N'Gan nóng, sinh ho thì sườn bên tả đau', N'["Hoàng liên","Ngô thù"]'),
    (N'SACH-NVH-HO-008', 37, 37, N'Ho đã lâu, nóng trong xương phát sốt hoặc mửa, khát, ăn kém, mạch phù', N'["Hoàng cầm"]'),
    (N'SACH-NVH-HO-009', 37, 37, N'Ho, phổi khô ráo (mất tiếng)', N'["Củ sắn dây","Hoa hòe","Chi tử","Muối ăn","Ô mai","Cam thảo","Mật"]'),
    (N'SACH-NVH-HO-010', 37, 37, N'Trẻ con ho mất tiếng', N'["Tử uyển","Hạnh nhân","Mật","Ngũ vị tử"]'),
    (N'SACH-NVH-HO-011', 37, 37, N'Ho lâu mất tiếng IV', N'["Cát cánh","Cam thảo","Kha tử","Mạch môn","Thanh đại","Mật"]'),
    (N'SACH-NVH-HO-012', 37, 37, N'Ho lâu mất tiếng V', N'["Cát cánh","Trần bì","Cam thảo","Khô phàn","Bồ kết","Hùng hoàng","Mật"]'),
    (N'SACH-NVH-HO-013', 37, 37, N'Ho mất tiếng', N'["Hạnh nhân","Bột quế"]'),
    (N'SACH-NVH-HO-014', 37, 37, N'Hư nhiệt ho khan', N'["Mía","Tinh tre (trúc thanh)","Hạt kê"]'),
    (N'SACH-NVH-HO-015', 37, 37, N'Ngoại cảm ho mất tiếng', N'["Kha tử","Cát cánh","Bạc hà","Mộc hương","Hà diệp"]'),
    (N'SACH-NVH-HO-016', 38, 38, N'Thuốc cao làm cho trong tiếng, chữa chứng sau khi khỏi bệnh mất tiếng hoặc ho lâu mất tiếng', N'["Quả mơ chín vàng","Nước chanh","Mật ong","Cam thảo"]'),
    (N'SACH-NVH-HO-017', 38, 38, N'Ho do hàn, thể hiện đàm đặc, đàm lỏng đọng lại đầy tức trong ngực, đầu mặt choáng váng, ho hen đàm miếng, hoặc uống rượu quá nhiều, nôn ọe, lợm giọng', N'["Riềng sao","Thanh bì","Can khương sao","Trần bì","Giấm"]'),
    (N'SACH-NVH-HO-018', 38, 38, N'Ho có nhiều đàm I', N'["Gừng sống","Lá chanh"]'),
    (N'SACH-NVH-HO-019', 38, 38, N'Ho có nhiều đàm II', N'["Tỏi","Rượu"]'),
    (N'SACH-NVH-HO-020', 38, 38, N'Viêm ho', N'["Trần bì","Bán hạ","Cát cánh","Lá chanh","Gừng","Lá táo","Ô mai","Cam thảo","Củ nghệ vàng","Vỏ rễ dâu","Tang bạch bì","Nước tiểu trẻ em"]'),
    (N'SACH-NVH-HO-021', 38, 38, N'Ho sản hậu từ nửa đêm về sáng ho, có khi có máu', N'["Lá hẹ","Lá chanh","Lá gai","Cam thảo đất","Phèn chua"]'),
    (N'SACH-NVH-HO-022', 39, 39, N'Chỉ khái hoàn', N'["Cát cánh","Kinh giới","Tử uyển sao","Bách bộ sao","Cam thảo","Trần bì sao","Bạch tiền","Gừng sống","Đường trắng"]'),
    (N'SACH-NVH-HO-023', 39, 40, N'Thuốc ho I', N'["Bách bộ","Đường kính","Cù túc xác"]'),
    (N'SACH-NVH-HO-024', 40, 40, N'Bổ phế thủy', N'["Cát cánh","Ô mai","Tang bạch bì","Cù túc xác","Dầu Hạnh nhân","Lá Tỳ bà","Lá Bạc hà","Bán hạ chế","Bạch linh","Bách bộ","Cam thảo","Thiên môn","Ma hoàng","Bạch phàn","Tinh dầu chanh","Băng sa","Đường kính"]'),
    (N'SACH-NVH-HO-025', 40, 40, N'Viên ho Cam thảo', N'["Cao Cam thảo","Bạc hà","Bột gừng"]'),
    (N'SACH-NVH-HO-026', 40, 40, N'Cao Bách bộ', N'["Rễ Bách bộ","Túc xác"]'),
    (N'SACH-NVH-HO-027', 40, 40, N'Viên Bách bộ', N'["Cao Bách bộ","Cao thuốc phiện"]'),
    (N'SACH-NVH-HO-028', 40, 40, N'Viên cao mật', N'["Cao khô mật lợn"]'),
    (N'SACH-NVH-HO-029', 40, 40, N'Ho gió I', N'["Đình lịch","Phèn phi","Gừng sống","Xạ can","Cam thảo","Muối"]'),
    (N'SACH-NVH-HO-030', 40, 41, N'Ho I', N'["Lá hẹ","Muối"]'),
    (N'SACH-NVH-HO-031', 41, 41, N'Ho II', N'["Cam thảo nam","Gừng sống","Vỏ quít"]'),
    (N'SACH-NVH-HO-032', 41, 41, N'Ho III', N'["Nước mật gà","Đường cát trắng"]'),
    (N'SACH-NVH-HO-033', 41, 41, N'Ho người lớn I', N'["Củ gừng","Mật ong"]'),
    (N'SACH-NVH-HO-034', 41, 41, N'Ho cảm, có đàm vướng cổ', N'["Củ Địa liền","Muối"]'),
    (N'SACH-NVH-HO-035', 41, 41, N'Ho người lớn II', N'["Trần bì","Khô phàn","Bán hạ chế","Long não","Cam thảo nam"]'),
    (N'SACH-NVH-HO-036', 41, 42, N'Ho cảm mạo', N'["Trắc bách diệp","Trà ngon","Gừng","Lá Nguyệt bạch","Vỏ quít"]'),
    (N'SACH-NVH-HO-037', 42, 42, N'Ho cảm, ho phong, ho có đàm', N'["Cát cánh","Thạch hộc","Bán hạ","Bối mẫu","Tô tử","Phục linh","Bạc hà","Hạnh nhân","Tang bạch bì","Quít hồng","Cam thảo"]'),
    (N'SACH-NVH-HO-038', 42, 42, N'Chữa chứng ho của đàn ông, đàn bà', N'["Bã đậu","Mộc hương","Cam thảo","Thần sa","Chu sa"]'),
    (N'SACH-NVH-HO-039', 42, 42, N'Ho do ngoại cảm', N'["Lá tử tô","Củ nghệ","Gừng tươi","Củ cây Chỉ thiên","Củ tay quạt","Vỏ quít"]'),
    (N'SACH-NVH-HO-040', 42, 42, N'Ho thường', N'["Lá dâu","Lá gai","Lá chanh","Trắc bách diệp"]'),
    (N'SACH-NVH-HO-041', 42, 42, N'Ho thuộc hàn I', N'["Rễ dâu","Ngải cứu","Thạch xương bồ"]'),
    (N'SACH-NVH-HO-042', 43, 43, N'Ho thuộc hàn II', N'["Hùng hoàng","Hồ tiêu","Thảo quả","Quế"]'),
    (N'SACH-NVH-HO-043', 43, 43, N'Các chứng ho lâu hay mới', N'["Đậu xanh","Hương phụ","Ba đậu","Trầu không"]'),
    (N'SACH-NVH-HO-044', 43, 43, N'Trẻ con ho lạnh ban đêm', N'["Cỏ chân vịt","Ngò tây (có gai)","Củ sả"]'),
    (N'SACH-NVH-HO-045', 43, 43, N'Viên ho phèn nghệ', N'["Phèn chua phi","Nghệ vàng","Hạt tiêu","Hoàng nàn chế"]'),
    (N'SACH-NVH-HO-046', 43, 44, N'Xi-rô nhuận phổi', N'["Thiên môn","Mạch môn","Bách bộ","Diêm bạch mai","Vỏ rễ dâu","Mật","Đường"]'),
    (N'SACH-NVH-HO-047', 44, 44, N'Thuốc ho II', N'["Trần bì","Cam thảo","Đởm tinh","Xạ can","Cát cánh","Bạch phèn phi","Tạo giác","Uất kim","Xuyên bối mẫu"]'),
    (N'SACH-NVH-HO-048', 44, 44, N'Ho cảm I', N'["Hồ tiêu","Xạ can","Nghệ vàng","Đại hoàng","Phèn phi"]'),
    (N'SACH-NVH-HO-049', 44, 44, N'Ho sưng phổi', N'["Hắc sửu","Bạch sửu","Binh lang","Đại hoàng","Mật ong"]'),
    (N'SACH-NVH-HO-050', 44, 44, N'Ho cảm II', N'["Trần bì sao","Hạnh nhân","Bán hạ","Bạch giới tử","Bạch phục linh","Cam thảo sao","Thanh đại","Đình lịch"]'),
    (N'SACH-NVH-HO-051', 44, 44, N'Ho gió II', N'["Rễ quạt","Nghệ","Chè tàu","Gừng"]'),
    (N'SACH-NVH-HO-052', 45, 45, N'Ho gió III', N'["Cửu lý","Đường phèn"]'),
    (N'SACH-NVH-HO-053', 45, 45, N'Ho gió IV', N'["Bòng bong","Trắc bá","Đinh lăng","Quế khâu","Can khương","Nguyệt bạch","Hoắc hương","Cam thảo","Đậu khấu","Củ Bồ bồ"]'),
    (N'SACH-NVH-HO-054', 45, 45, N'Ho gió V', N'["Nàng hai"]'),
    (N'SACH-NVH-HO-055', 45, 45, N'Ho gió VI', N'["Thiên môn","Bạc hà","Bạch giới","Cam thảo","Nhựa thông"]'),
    (N'SACH-NVH-HO-056', 45, 45, N'Ho gió VII', N'["Gừng già"]'),
    (N'SACH-NVH-HO-057', 45, 45, N'Ho gió VIII', N'["Cỏ ống"]'),
    (N'SACH-NVH-HO-058', 45, 45, N'Thuốc ho III', N'["Trần bì","Đởm tinh","Cát cánh","Cam thảo","Xạ can","Bạch phèn phi","Tạo giác","Uất kim","Xuyên bối mẫu"]'),
    (N'SACH-NVH-HO-059', 45, 45, N'Ho IV', N'["Huyền sâm","Cam thảo"]'),
    (N'SACH-NVH-HO-060', 45, 45, N'Ho V', N'["Bao tử heo","Tiêu sọ"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-HO-%';


