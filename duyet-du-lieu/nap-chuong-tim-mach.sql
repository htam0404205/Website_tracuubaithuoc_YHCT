IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-TK-041' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-TM-001', 205, 205, N'Tâm thống hàn ngưng', N'["Huyền hồ","Thảo quả","Mộc dược","Ngũ linh chi"]'),
    (N'SACH-NVH-TM-002', 205, 205, N'Huyết nhân tạo, trị yếu tim, thiếu máu', N'["Khương hoạt","Sinh địa","Thiên ma","Đương quy","Đỗ trọng","Ngưu tất","Phụ tử","Huyền sâm","Mật","Rượu"]'),
    (N'SACH-NVH-TM-003', 205, 205, N'Bổ tim', N'["Châu sa","Thần sa","Tim heo"]'),
    (N'SACH-NVH-TM-004', 205, 205, N'Tim đập mạnh, làm hồi hộp choáng váng', N'["Gừng sống","Đường cát","Nước sôi"]'),
    (N'SACH-NVH-TM-005', 205, 205, N'Tim lớn và căng mạch máu I', N'["Cua biển (cua cái)","Dừa tươi"]'),
    (N'SACH-NVH-TM-006', 205, 205, N'Tim lớn và căng mạch máu II', N'["Rễ cỏ tranh","Rễ cây Mắc cỡ","Cam thảo","Mía cây"]'),
    (N'SACH-NVH-TM-007', 205, 206, N'Thuốc hoàn bổ tim', N'["Nhân sâm","Bá tử nhân","Sinh địa","Phục thần","Mạch môn","Hắc táo nhân","Thạch xương bồ","Huyền sâm","Long nhãn","Viễn chí","Đại quy","Tim heo đực","Bột chu sa"]'),
    (N'SACH-NVH-TM-008', 206, 206, N'Đau tim I', N'["Đu đủ chín","Đường cát"]'),
    (N'SACH-NVH-TM-009', 206, 206, N'Đau tim II', N'["Sơn chi","Nước gừng sống"]'),
    (N'SACH-NVH-TM-010', 206, 206, N'Đau tim suyễn thở gấp', N'["Bán hạ","Trần bì","Tiền hồ","Nhục quế","Đương quy","Hương phụ","Chỉ xác","Cát cánh","Tô tử","Cam thảo","Hậu phác","Khương","Táo"]'),
    (N'SACH-NVH-TM-011', 206, 206, N'Tim đau nhói vì huyết', N'["Mai mực","Giấm"]'),
    (N'SACH-NVH-TM-012', 206, 206, N'Tim hồi hộp', N'["Ma hoàng","Bán hạ chế gừng","Mật"]'),
    (N'SACH-NVH-TM-013', 206, 206, N'Bỗng nhiên kinh sợ, ngất', N'["Rượu ấm"]'),
    (N'SACH-NVH-TM-014', 207, 207, N'Đờm sục, mê tâm sinh ra kinh sợ', N'["Cuống dưa đá","Đậu đỏ","Đậu xị"]'),
    (N'SACH-NVH-TM-015', 207, 207, N'Can bị hỏa tà sinh ra kinh sợ', N'["Huyền hồ","Hoài sơn","Toan táo"]'),
    (N'SACH-NVH-TM-016', 207, 207, N'Kinh sợ hồi hộp', N'["Bá tử nhân","Hương phụ mễ","Toan táo nhân","Nước sắc Mạch môn"]'),
    (N'SACH-NVH-TM-017', 207, 207, N'Cao huyết áp I', N'["Lá tre","Kim ngân","Gạo nếp sao vàng","Đậu đen sao xém"]'),
    (N'SACH-NVH-TM-018', 207, 207, N'Cao huyết áp II', N'["Rau dừa cạn","Hải đồng bì","Trúc đào","Bạch đồng nữ","Tang bạch bì","Hàm tu thảo (xấu hổ)"]'),
    (N'SACH-NVH-TM-019', 207, 208, N'Cao huyết áp (Thể can hỏa vượng)', N'["Trùng đất (giun)","Rau má","Tim sen","Ngưu tất","Hạ khô thảo","Lá tre","Tầm gửi dâu","Cành dâu (sao)"]'),
    (N'SACH-NVH-TM-020', 208, 208, N'Cao lạc tiên', N'["Lá và dây lạc tiên","Lá vông nem","Lá dâu tằm","Đường","Nước cất","Acid benzoic","Cồn"]'),
    (N'SACH-NVH-TM-021', 208, 208, N'Cao ba gạc', N'["Cao ba gạc"]'),
    (N'SACH-NVH-TM-022', 208, 208, N'Cao huyết áp III', N'["Ích mẫu","Hương phụ","Ngải cứu","Bạch đồng nữ","Nước","Đường"]'),
    (N'SACH-NVH-TM-023', 208, 209, N'Đau nhói ở tim do lạnh khí', N'["Bồng Nga truật","Mộc hương","Giấm"]'),
    (N'SACH-NVH-TM-024', 209, 209, N'Chứng hành huyết tâm thống và triệu tràng bàng quang đau không chịu được', N'["Phụ tử chế","Uất kim","Quất hồng","Giấm","Hồ","Chu sa","Rượu"]'),
    (N'SACH-NVH-TM-025', 209, 209, N'Nhiệt huyết tâm thống, hoặc phát hoặc ngừng, lâu không khỏi, mình nóng, chân lạnh', N'["Huyền hồ","Kim anh tử (quả xoan vứt hột đi)","Rượu ấm hoặc nước sôi"]'),
    (N'SACH-NVH-TM-026', 209, 209, N'Tâm khí bỗng nhiên đau', N'["Muội nồi","Nước tiểu"]'),
    (N'SACH-NVH-TM-027', 209, 209, N'Tâm khí chợt đau dữ dội', N'["Ngũ linh chi","Bào khương","Rượu nóng"]'),
    (N'SACH-NVH-TM-028', 209, 209, N'Tâm thống lâu năm không chịu được', N'["Tỏi"]'),
    (N'SACH-NVH-TM-029', 209, 209, N'Tâm khí thống và tiểu trường khí thống', N'["Hột vải","Rượu"]'),
    (N'SACH-NVH-TM-030', 209, 209, N'U uất không được cởi mở, trong ngực khó chịu', N'["Bối mẫu","Nước gừng"]'),
    (N'SACH-NVH-TM-031', 209, 209, N'Tâm khí bị uất kết', N'["Tim dê","Hồng hoa","Rượu","Muối"]'),
    (N'SACH-NVH-TM-032', 209, 209, N'Trong ngực buồn phiền khó chịu', N'["Bạch truật","Nước"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-TM-%';
