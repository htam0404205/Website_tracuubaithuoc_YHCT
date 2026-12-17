IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-TD-092' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-TK-001', 198, 198, N'Khát của bệnh bách hợp', N'["Thiên hoa phấn","Mẫu lệ sao"]'),
    (N'SACH-NVH-TK-002', 198, 199, N'Khát ở tam tiêu', N'["Bông bụp","Rễ dâu"]'),
    (N'SACH-NVH-TK-003', 199, 200, N'Tiêu khát một ngày uống đến 10 đấu nước', N'["Bèo ván tía","Thiên hoa phấn","Sữa người","Nước cơm"]'),
    (N'SACH-NVH-TK-004', 200, 200, N'Truyền trị người lớn trẻ con nóng khát nước lâu ngày không khỏi', N'["Củ sắn dây"]'),
    (N'SACH-NVH-TK-005', 200, 200, N'Tiêu khát, uống nhiều nước, các đốt xương phiền nóng', N'["Củ chuối"]'),
    (N'SACH-NVH-TK-006', 200, 200, N'Tiêu khát – Hạt tía tô và hạt củ cải', N'["Hạt tía tô","Hạt củ cải"]'),
    (N'SACH-NVH-TK-007', 200, 200, N'Tiêu khát do thận hư rất khó chữa', N'["Đậu đen","Thiên hoa phấn","Hồ"]'),
    (N'SACH-NVH-TK-008', 200, 200, N'Phòng ung nhọt sau khi tiêu khát đã khỏi', N'["Kim ngân (hoa hoặc rễ, cành, lá)","Cam thảo","Rượu","Hồ"]'),
    (N'SACH-NVH-TK-009', 200, 200, N'Tiêu khát', N'["Mao hương","Hương phụ","Thiên hoa phấn","Chỉ thiên","Trúc diệp","Xa tiền tử"]'),
    (N'SACH-NVH-TK-010', 201, 201, N'Hư suy phiền khát kèm mụn nhọt', N'["Chích kỳ","Cam thảo","Táo"]'),
    (N'SACH-NVH-TK-011', 201, 201, N'Nóng khát buồn bực', N'["Địa tương"]'),
    (N'SACH-NVH-TK-012', 201, 201, N'Tiêu khát tiểu nhiều', N'["Hoàng liên","Mật"]'),
    (N'SACH-NVH-TK-013', 201, 201, N'Tiêu khát không khỏi vì thận hư', N'["Ngưu tất","Sinh địa","Mật","Rượu"]'),
    (N'SACH-NVH-TK-014', 201, 201, N'Tiêu khát không khỏi, uống đến 1 thăng nước, tiểu tiện đỏ mà sủi bọt', N'["Bèo"]'),
    (N'SACH-NVH-TK-015', 201, 201, N'Tiêu khát – Bèo khô và Qua lâu căn', N'["Bèo khô","Qua lâu căn","Sữa người"]'),
    (N'SACH-NVH-TK-016', 201, 201, N'Tiêu khát – Đậu đen và mật bò', N'["Đậu đen","Mật bò"]'),
    (N'SACH-NVH-TK-017', 201, 201, N'Tiêu khát – Củ cải', N'["Củ cải củ","Thịt lợn"]'),
    (N'SACH-NVH-TK-018', 201, 201, N'Tiêu khát – Nhân sâm và lòng trắng trứng gà', N'["Nhân sâm","Lòng trắng trứng gà"]'),
    (N'SACH-NVH-TK-019', 201, 201, N'Tiêu khát – Nhân sâm và Qua lâu căn', N'["Nhân sâm","Qua lâu căn sống","Mật"]'),
    (N'SACH-NVH-TK-020', 202, 202, N'Tiêu khát – Nhân sâm và bột sắn', N'["Nhân sâm","Bột sắn","Mỡ lợn","Mật"]'),
    (N'SACH-NVH-TK-021', 202, 202, N'Tiêu khát – Bạch thược và Cam thảo', N'["Bạch thược","Cam thảo"]'),
    (N'SACH-NVH-TK-022', 202, 202, N'Tiêu khát – Ngũ linh chi và Đậu đen', N'["Ngũ linh chi","Đậu đen","Nước bí đao"]'),
    (N'SACH-NVH-TK-023', 202, 202, N'Bát vị hoàn gia Ngũ vị tử', N'["Thục địa","Hoài sơn","Sơn thù","Mẫu đơn","Phục linh","Trạch tả","Quế","Ngũ vị tử"]'),
    (N'SACH-NVH-TK-024', 202, 202, N'Tiêu khát – Mẫu lệ và Cá diếc', N'["Mẫu lệ","Cá diếc"]'),
    (N'SACH-NVH-TK-025', 202, 202, N'Tiêu khát – Mật đà tăng', N'["Mật đà tăng","Hồ","Nước ươm tơ","Muối"]'),
    (N'SACH-NVH-TK-026', 202, 202, N'Thận hư tiêu khát, khó chữa', N'["Đậu đen sao","Thiên hoa phấn","Hồ"]'),
    (N'SACH-NVH-TK-027', 202, 202, N'Tiêu khát, nóng trong xương', N'["Bí đao","Hoàng liên"]'),
    (N'SACH-NVH-TK-028', 202, 202, N'Tiêu khát có trùng', N'["Vỏ rễ xoan","Xạ hương"]'),
    (N'SACH-NVH-TK-029', 202, 202, N'Hạ hư tiêu khát', N'["Phục linh","Hoàng liên","Thiên hoa phấn"]'),
    (N'SACH-NVH-TK-030', 202, 202, N'Tiêu khát – Gà mái sắc vàng', N'["Gà mái sắc vàng"]'),
    (N'SACH-NVH-TK-031', 203, 203, N'Tiêu khát, nóng đốt trong tâm tỳ, hạ tiêu thì hư lãnh, đi tiểu luôn', N'["Sữa bò","Sữa dê"]'),
    (N'SACH-NVH-TK-032', 203, 203, N'Tiêu khát – Lá mơ lông', N'["Lá mơ lông"]'),
    (N'SACH-NVH-TK-033', 203, 203, N'Tiêu khát – Trái khổ qua', N'["Trái khổ qua","Nước"]'),
    (N'SACH-NVH-TK-034', 203, 203, N'Tiêu khát – Trái cóc', N'["Trái cóc"]'),
    (N'SACH-NVH-TK-035', 203, 203, N'Tiêu khát – Thân cây chuối hột', N'["Nước rỉ từ thân cây chuối hột"]'),
    (N'SACH-NVH-TK-036', 203, 203, N'Tiêu khát – Khóm chín và phèn chua', N'["Trái khóm chín","Phèn chua"]'),
    (N'SACH-NVH-TK-037', 203, 203, N'Tiêu khát – Vỏ con sam và cỏ vú sữa', N'["Vỏ con sam","Cỏ vú sữa"]'),
    (N'SACH-NVH-TK-038', 203, 203, N'Sơn dược thang', N'["Hoài sơn","Chích hoàng kỳ","Phòng đảng sâm","Sinh bạch truật","Chích cam thảo","Cát căn"]'),
    (N'SACH-NVH-TK-039', 203, 203, N'Tiêu khát – Củ cây dứa gai', N'["Củ cây dứa gai","Đường phèn","Nước"]'),
    (N'SACH-NVH-TK-040', 203, 203, N'Tiêu khát – Dây tơ hồng', N'["Dây tơ hồng"]'),
    (N'SACH-NVH-TK-041', 203, 203, N'Tiêu khát – Lục bình sông và rau ngò om', N'["Lục bình sông","Rau ngò om ruộng"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-TK-%';
