IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-DTCS-025' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-PTTT-001', 264, 264, N'Cao trị phong thấp', N'["Xương trâu","Thiên niên kiện","Địa liền","Hy thiêm","Ngải diệp"]'),
    (N'SACH-NVH-PTTT-002', 264, 265, N'Cao chữa phong tê thấp', N'["Xương heo rừng","Xương bò","Địa liền","Mộc miên bì","Ngũ trảo","Mẫu đơn","Chích thảo","Can khương","Hạc tất","Ngũ gia bì"]'),
    (N'SACH-NVH-PTTT-003', 265, 265, N'Phong thấp I', N'["Thương truật","Nhũ hương","Hy thiêm","Quế chi","Rượu","Mật","Xôi"]'),
    (N'SACH-NVH-PTTT-004', 265, 265, N'Phong thấp II', N'["Rễ đơn móng hổ","Củ Tỳ giải","Rễ cây Uy linh tiên","Rễ cỏ xước","Nhục quế","Hà thủ ô đỏ"]'),
    (N'SACH-NVH-PTTT-005', 265, 266, N'Phong tý', N'["Hoàng nàn","Hoàng hạc","Huyết giác","Phòng phong"]'),
    (N'SACH-NVH-PTTT-006', 266, 266, N'Phong hàn thấp', N'["Lá cây bưởi bung","Rễ gắm","Cây đỗ đẻ","Kinh giới tuệ","Kim cương","Rễ tầm xuân (hồng gai)","Bạc hà","Cây rung rúc","Cốt khí củ","Rễ tầm sọng (độc lực quít rừng)","Vây nước (đồng chim)"]'),
    (N'SACH-NVH-PTTT-007', 266, 266, N'Thấp hàn', N'["Đại hồi","Giấm thanh","Hoàng nàn"]'),
    (N'SACH-NVH-PTTT-008', 266, 266, N'Trước tý', N'["Thương truật","Gừng khô","Phòng kỷ","Nữ trinh tử","Ý dĩ","Rễ cỏ xước","Thổ phục linh","Quế chi","Nam sâm","Cam thảo"]'),
    (N'SACH-NVH-PTTT-009', 266, 266, N'Hành tý', N'["Kinh giới","Gừng sống","Phòng phong","Hoắc hương","Thương truật","Độc hoạt","Đại táo","Khương hoạt"]'),
    (N'SACH-NVH-PTTT-010', 266, 267, N'Thống tý', N'["Bạch phụ tử","Đại táo","Độc hoạt","Cam thảo","Gừng khô","Thương truật","Sa sâm","Hoài sơn","Tế tân","Quế chi","Gừng sống"]'),
    (N'SACH-NVH-PTTT-011', 267, 267, N'Cao phong tê thấp', N'["Kê huyết đằng","Hy thiêm","Quế chi tiêm","Ý dĩ","Hà thủ ô đỏ","Vẩy ốc","Thổ phục linh","Rượu trắng","Vòi voi","Ké đầu ngựa"]'),
    (N'SACH-NVH-PTTT-012', 267, 267, N'Phong thấp III', N'["Đương quy","Thục địa","Sa sâm","Bạch thược","Chích thảo","Huỳnh kỳ","Kháng sinh","Độc hoạt","Đỗ trọng","Hồng hoa","Phục linh","Hoài sơn","Quan quế","Phòng phong","Lộc giác","Táo nhục","Cố chỉ","Rượu"]'),
    (N'SACH-NVH-PTTT-013', 267, 267, N'Cao Hy thiêm', N'["Hy thiêm","Thiên niên kiện","Đường","Rượu","Nước cất"]'),
    (N'SACH-NVH-PTTT-014', 267, 267, N'Viên Hy thiêm', N'["Hy thiêm"]'),
    (N'SACH-NVH-PTTT-015', 267, 268, N'Rượu phong tê thấp', N'["Hà thủ ô đỏ chế","Huyết giác","Hy thiêm thảo","Thiên niên kiện","Thương nhĩ tử","Thổ phục linh","Phòng kỷ","Rượu","Nước cất"]'),
    (N'SACH-NVH-PTTT-016', 268, 268, N'Rượu bổ huyết trừ phong', N'["Hà thủ ô đỏ","Hà thủ ô trắng","Hoàng tinh chế","Tục đoạn","Cẩu tích","Thổ phục linh","Ngưu tất","Huyết giác","Kê huyết đằng","Ngũ gia bì","Hy thiêm thảo","Thiên niên kiện","Tang chi","Rượu","Đường","Nước cất"]'),
    (N'SACH-NVH-PTTT-017', 268, 268, N'Rượu phong thấp', N'["Hy thiêm","Cẩu tích","Thổ phục linh","Ngưu tất","Huyết giác","Kê huyết đằng","Ngũ gia bì","Hy thiêm thảo","Thiên niên kiện","Tang chi","Cao lương khương","Trần bì","Quế chi","Rễ Xuyên khung","Lộ lộ thông","Rượu","Đường","Nước cất"]'),
    (N'SACH-NVH-PTTT-018', 268, 269, N'Rượu Ngũ gia bì', N'["Ngũ gia bì","Thổ phục linh","Trần bì","Rượu","Đường","Nước cất"]'),
    (N'SACH-NVH-PTTT-019', 269, 269, N'Rượu rắn', N'["Rắn hổ mang","Rắn cạp nong","Rắn ráo","Kê huyết đằng","Trần bì","Tiểu hồi","Thiên niên kiện","Cẩu tích","Huyết giác","Hà thủ ô đỏ","Rượu","Đường","Nước cất"]'),
    (N'SACH-NVH-PTTT-020', 269, 269, N'Rượu tắc kè', N'["Tắc kè","Huyết giác","Trần bì","Phòng đảng sâm","Tiểu hồi","Rượu","Đường","Nước cất"]'),
    (N'SACH-NVH-PTTT-021', 269, 270, N'Rượu hổ cốt', N'["Cao hổ cốt","Quế chi","Thiên niên kiện","Tỳ giải","Ngưu tất","Phòng kỷ","Cốt toái bổ","Tang chi","Tục đoạn","Ba kích","Chỉ xác","Sinh địa","Rượu","Đường","Nước cất"]'),
    (N'SACH-NVH-PTTT-022', 270, 270, N'Rượu chổi Thiên sơn', N'["Tinh dầu tràm","Tinh dầu chổi","Thiên niên kiện","Cao lương khương","Huyết giác","Đại hồi","Quế","Cồn"]'),
    (N'SACH-NVH-PTTT-023', 270, 270, N'Thấp khớp I', N'["Bạch tiền bì","Phòng phong","Xích thược","Liên kiều","Hoàng cầm","Ngưu bàng","Kim ngân","Chi tử","Quy vĩ","Kinh giới","Hòe hoa","Khương hoạt","Hoàng liên","Cam thảo","Mộc thông","Địa cốt bì","Thục địa"]'),
    (N'SACH-NVH-PTTT-024', 270, 270, N'Thấp khớp II', N'["Hoạt thạch","Rễ cà pháo sao","Nước"]');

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
