IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-DK-034' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-TP-001', 240, 240, N'Kinh trị trúng phong, bất tỉnh sùi bọt mép, cấm khẩu, tay chân không cử động', N'["Trắc bá diệp","Hành trắng cả rễ","Rượu"]'),
    (N'SACH-NVH-TP-002', 240, 240, N'Kinh trị trúng phong, không nói, tâm phiền hoảng hốt, tay chân không cử động, hoặc đau bụng, đầy hơi, hoặc có lúc ngất đi rồi lại tỉnh', N'["Đậu đen lớn hạt"]'),
    (N'SACH-NVH-TP-003', 241, 241, N'Kinh trị trúng phong, miệng câm, sùi bọt mép, tay chân không co duỗi, bất tỉnh', N'["Nước vòi măng tre (Trúc lịch)","Nước cốt gừng (Khương trấp)"]'),
    (N'SACH-NVH-TP-004', 241, 241, N'Kinh trị trúng phong, lưỡi cứng không nói được, con người không động đậy, trong ngoài phiền nhiệt', N'["Gà mái đen","Rượu","Hành tăm","Gừng","Gạo"]'),
    (N'SACH-NVH-TP-005', 241, 241, N'Trúng phong, khí nghịch, tay chân quyết lạnh, mửa toàn nước trong, kêu la vật vã', N'["Quế","Nước"]'),
    (N'SACH-NVH-TP-006', 241, 241, N'Trúng phong, trúng khí, đàm quyết (đàm chặn), bất tỉnh, hàm răng cắn chặt, đổ thuốc không vào', N'["Bán hạ"]'),
    (N'SACH-NVH-TP-007', 242, 242, N'Trúng phong, mắt miệng méo lệch, mửa đờm dãi, miệng nói ú ớ, chân tay xuôi rũ', N'["Lá cỏ Hy thiêm","Rượu","Mật","Nước cơm"]'),
    (N'SACH-NVH-TP-008', 242, 242, N'Trúng phong, méo miệng, cũng trị chứng phong 30 năm', N'["Lá thông tươi","Rượu"]'),
    (N'SACH-NVH-TP-009', 242, 242, N'Tất cả các chứng phong bán thân bất toại, miệng mặt méo', N'["Kinh giới tươi","Bạc hà tươi"]'),
    (N'SACH-NVH-TP-010', 242, 242, N'Trị 36 chứng phong, 16 chứng tê tay chân không co duỗi được, hoại xương mềm liệt (cốt suy) đều hay cả', N'["Thạch xương bồ","Nước vo gạo","Rượu"]'),
    (N'SACH-NVH-TP-011', 242, 242, N'Trúng phong, thình lình tay chân co rút, không cử động được', N'["Đậu đen to hạt","Giấm","Thang Trúc lịch"]'),
    (N'SACH-NVH-TP-012', 242, 243, N'Trúng phong mình mẩy cứng đờ, không thể co duỗi', N'["Vỏ cây hòe","Nước","Rượu"]'),
    (N'SACH-NVH-TP-013', 243, 243, N'Tất cả các chứng phong, tê liệt tay chân, nhức cả đầu hay nhức một phía, miệng mặt méo, với các chứng phong khác', N'["Bèo ván","Mật","Nước đậu đen ngâm rượu"]'),
    (N'SACH-NVH-TP-014', 243, 243, N'Trúng phong cong mình, uốn ván', N'["Nam tinh","Bán hạ","Nước măng tre","Nước cốt gừng"]'),
    (N'SACH-NVH-TP-015', 243, 243, N'Trúng phong, gân cốt không cử động được vì tê lạnh, các khớp xương đau, tay chân co quắp, tinh hoàn rất đau, 1/2 người tê liệt, tê dại', N'["Đất chuột đùn"]'),
    (N'SACH-NVH-TP-016', 243, 243, N'Phong lao thũng độc, đau buốt hoặc phong nhập vào bụng dưới, đau lưng', N'["Đào nhân","Rượu"]'),
    (N'SACH-NVH-TP-017', 244, 244, N'Tất cả các chứng phong và phong cấm khẩu', N'["Bạch cương tàm","Nhục quế","Rượu"]'),
    (N'SACH-NVH-TP-018', 244, 244, N'Kê trảo phong, miệng lập cập, tay run, không cầm nắm được', N'["Ngũ gia bì","Ngưu tất","Thạch hộc","Nhục quế","Can khương","Nước","Dầu vừng"]'),
    (N'SACH-NVH-TP-019', 244, 244, N'Trúng phong, tê liệt hoặc co quắp tay chân', N'["Rễ cây Kim anh","Rượu"]'),
    (N'SACH-NVH-TP-020', 244, 244, N'Chữa bệnh trúng phong, hàm răng cắn chặt, không mở ra được', N'["Phèn chua","Muối rang"]'),
    (N'SACH-NVH-TP-021', 244, 244, N'Trúng phong, đờm quyết, chân tay không co lại được, khí bế tắc', N'["Phèn chua","Bồ kết"]'),
    (N'SACH-NVH-TP-022', 244, 244, N'Trúng phong không nói được, mình lạnh, bất tỉnh', N'["Độc hoạt","Rượu","Đậu nành sao vàng"]'),
    (N'SACH-NVH-TP-023', 244, 244, N'Trúng ám phong bỗng nhiên ngã vật ra, bất tỉnh', N'["Tế tân"]'),
    (N'SACH-NVH-TP-024', 244, 244, N'Trúng phong khí quyết, vít lấp lại, mê man bất tỉnh, 6 mạch trầm phục', N'["Phụ tử","Nam tinh","Mộc hương","Gừng"]'),
    (N'SACH-NVH-TP-025', 245, 245, N'Trúng phong bất tỉnh, nước dãi trào ra, cấm khẩu, tay chân co kéo', N'["Trắc bá diệp","Củ hành","Rượu"]'),
    (N'SACH-NVH-TP-026', 245, 245, N'Trúng phong đã 3 năm', N'["Lá thông","Rượu"]'),
    (N'SACH-NVH-TP-027', 245, 245, N'Trúng phong lạnh toát, thở ra nước trong, quằn quại kêu khóc', N'["Quế","Nước"]'),
    (N'SACH-NVH-TP-028', 245, 245, N'Trúng phong cấm khẩu, đờm quyết, bất tỉnh nhân sự', N'["Đởm phàn","Rượu ấm"]'),
    (N'SACH-NVH-TP-029', 245, 245, N'Trúng phong cứng lưỡi', N'["Hùng hoàng","Bạch chỉ","Rượu"]'),
    (N'SACH-NVH-TP-030', 245, 245, N'Trúng phong cấm khẩu, bất tỉnh', N'["Bạch truật","Rượu"]'),
    (N'SACH-NVH-TP-031', 245, 245, N'Trúng phong, cấm khẩu', N'["Kinh giới tuệ","Nước Trúc lịch","Nước gừng","Rượu","Nước"]'),
    (N'SACH-NVH-TP-032', 245, 245, N'Trúng phong cấm khẩu, nước dãi trào lên, nghẹn lấp cổ', N'["Bồ kết","Mỡ lợn","Rượu ấm"]'),
    (N'SACH-NVH-TP-033', 245, 246, N'Trúng phong méo miệng', N'["Vôi sống","Giấm","Hột cây thông","Rượu"]'),
    (N'SACH-NVH-TP-034', 246, 246, N'Trúng phong méo miệng, mặt mắt cùng méo xệch, 1 bên má giật gấp, lưỡi không chuyển động được', N'["Quế tâm","Rượu"]'),
    (N'SACH-NVH-TP-035', 246, 246, N'Trúng phong tê liệt, cử động khó khăn', N'["Tủy bò","Mật đã luyện","Bột mì rang","Gạo rang","Rượu"]'),
    (N'SACH-NVH-TP-036', 246, 246, N'Trúng phong tê liệt 1/2 người, cử động khó khăn, tay chân không cất lên được', N'["Đại Xuyên ô đầu","Hồng hải cáp (con sò)","Nước hành"]'),
    (N'SACH-NVH-TP-037', 246, 246, N'Trúng phong bại nửa người', N'["Sinh phụ tử","Khương hoạt","Ô dược","Gừng"]'),
    (N'SACH-NVH-TP-038', 247, 247, N'Trúng phong, miệng mắt méo xệch', N'["Thương truật","Phòng phong","Xuyên khung","Tế tân","Nhũ hương","Khổ luyện tử","Xương bồ","Củ tỏi","Kinh giới tuệ","Khương hoạt","Độc hoạt","Tạo giác","Hồ","Hùng hoàng","Dầu vừng"]'),
    (N'SACH-NVH-TP-039', 247, 247, N'Trúng phong không nói được, tê liệt 1/2 người, miệng mắt méo xệch', N'["Bạch phụ tử","Cương tàm","Toàn yết","Rượu nóng"]'),
    (N'SACH-NVH-TP-040', 247, 247, N'Trúng phong tê liệt 1/2 người đến đỗi người cứng đờ', N'["Phụ tử","Rượu"]'),
    (N'SACH-NVH-TP-041', 247, 247, N'Bị trúng phong hàm răng cắn chặt', N'["Thiên nam tinh","Phòng phong","Nước tiểu"]'),
    (N'SACH-NVH-TP-042', 247, 247, N'Chứng phong miệng mắt méo xệch, hàm răng cắn chặt', N'["Kỳ nam","Trầm hương","Bạch đàn","Thần sa","Chu sa","Nhũ hương","Mộc dược","Hùng hoàng","An tức","Thương truật","Xương bồ","Chích thảo","Tế tân","Mộc hương","Châu giáng hương","Hoắc hương","Nam tinh","Bạch phụ","Tạo giác","Ô dược","Hồ","Nước gừng"]'),
    (N'SACH-NVH-TP-043', 247, 247, N'Trúng phong nói ngượng nghịu, tay chân co rút', N'["Khương hoạt","Rượu","Nước"]'),
    (N'SACH-NVH-TP-044', 248, 248, N'Trúng phong không còn biết gì, sùi bọt, chân tay co giật', N'["Đương quy","Hoa Kinh giới","Nước","Rượu","Đồng tiện"]'),
    (N'SACH-NVH-TP-045', 248, 248, N'Thân mình cứng, chân tay duỗi cứng', N'["Trúc lịch"]'),
    (N'SACH-NVH-TP-046', 248, 248, N'Chứng phong hư', N'["Độc hoạt","Bạch tiền bì","Rượu"]'),
    (N'SACH-NVH-TP-047', 248, 248, N'Trúng phong đau sườn', N'["Sinh địa hoàng","Gừng sống","Rượu"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-TP-%';
