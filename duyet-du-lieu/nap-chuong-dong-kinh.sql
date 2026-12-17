IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-MNGu-008' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-DK-001', 235, 235, N'Truyền trị động kinh', N'["Thạch xương bồ","Thần sa","Bột gạo","Máu tim lợn"]'),
    (N'SACH-NVH-DK-002', 235, 235, N'Động kinh I', N'["Chua me đất"]'),
    (N'SACH-NVH-DK-003', 235, 235, N'Động kinh II', N'["Óc lợn","Nước","Rượu"]'),
    (N'SACH-NVH-DK-004', 235, 235, N'Kinh giản tái phát theo tháng', N'["Lá Tô mộc","Binh lang","Thảo quả"]'),
    (N'SACH-NVH-DK-005', 235, 235, N'Chữa chứng trúng vào kinh lạc, miệng mắt méo lệch', N'["Xuyên khung","Đương quy","Bạch thược","Phòng phong","Kinh giới","Tế tân","Hoàng cầm","Ô dược","Thiên ma","Bạch truật","Phục linh","Trần bì","Bán hạ","Chỉ xác","Bạch chỉ","Cát cánh","Cam thảo","Sinh khương"]'),
    (N'SACH-NVH-DK-006', 235, 235, N'Kinh khóc', N'["Hoàng cầm","Nhân sâm"]'),
    (N'SACH-NVH-DK-007', 236, 236, N'Nóng mà kinh hãi', N'["Ngưu hoàng","Trúc lịch","Nước gừng"]'),
    (N'SACH-NVH-DK-008', 236, 236, N'Kinh khóc, lúc khóc lúc nín không nhất định', N'["Xạ hương","Nước trong"]'),
    (N'SACH-NVH-DK-009', 236, 236, N'Kinh khóc, giống như bị vật gì châm vào', N'["Da nhím"]'),
    (N'SACH-NVH-DK-010', 236, 236, N'Kinh phong nội động', N'["Hồ tiêu","Mộc miết tử (hột gấc)","Đậu đen","Giấm","Nước sắc Kinh giới"]'),
    (N'SACH-NVH-DK-011', 236, 236, N'Mạn kinh thuộc can phong', N'["Thổ chu","Nước hạt bí đao"]'),
    (N'SACH-NVH-DK-012', 236, 236, N'Mạn tỳ kinh phong', N'["Bạch phụ tử","Thiên nam tinh","Hắc phụ tử","Gừng"]'),
    (N'SACH-NVH-DK-013', 236, 236, N'Mạn kinh, chân tay co giật', N'["Huyết kiệt","Nhũ hương","Hồ","Nước Bạc hà"]'),
    (N'SACH-NVH-DK-014', 236, 236, N'Cấp mạn kinh phong, đờm dãi lấp tắc cổ họng', N'["Thanh mông thạch","Diêm tiêu","Nước Bạc hà","Mật ong sống"]'),
    (N'SACH-NVH-DK-015', 236, 236, N'Kinh giản I', N'["Kinh giới tuệ","Phèn chua","Thanh đại","Hồ","Châu sa","Nước gừng"]'),
    (N'SACH-NVH-DK-016', 237, 237, N'Kinh giản II', N'["Kinh giới tuệ","Phèn chua","Hồ"]'),
    (N'SACH-NVH-DK-017', 237, 237, N'Động kinh III', N'["Mai ba ba","Mật hoặc sữa"]'),
    (N'SACH-NVH-DK-018', 237, 237, N'Động kinh IV', N'["Lòng đỏ trứng gà","Sữa"]'),
    (N'SACH-NVH-DK-019', 237, 237, N'Động kinh, cắn lưỡi, hôn mê, trừng mắt lên', N'["Ngưu hoàng","Nước mật"]'),
    (N'SACH-NVH-DK-020', 237, 237, N'Động kinh thuộc phong tà', N'["Bồ kết","Rễ và lá cây Ké đầu ngựa","Mật đà tăng","Mật","Châu sa","Nước Đại táo"]'),
    (N'SACH-NVH-DK-021', 237, 237, N'Trẻ con động kinh', N'["Lá giấp cá","Lá Kinh giới","Nước tiểu"]'),
    (N'SACH-NVH-DK-022', 237, 237, N'Động kinh V', N'["Củ nghệ","Phèn chua","Lá Bạc hà","Chu sa","Con quay quay"]'),
    (N'SACH-NVH-DK-023', 237, 237, N'Động kinh VI', N'["Cây vú bò (cao Tu hú)","Hổ phách","Thiên trúc hoàng","Xương bò","Chu sa","Cam thảo"]'),
    (N'SACH-NVH-DK-024', 237, 238, N'Trẻ em sốt cao, sinh chứng kinh phong', N'["Câu đằng","Cam thảo","Hoạt thạch","Nước Bạc hà"]'),
    (N'SACH-NVH-DK-025', 238, 238, N'Chữa kinh phong (trấn kinh)', N'["Bọ hung","Cam thảo","Thần sa","Xạ hương","Thiên trúc hoàng","Nước hồ gạo tẻ"]'),
    (N'SACH-NVH-DK-026', 238, 238, N'Kinh phong cắn răng thở khì', N'["Toàn yết","Mật"]'),
    (N'SACH-NVH-DK-027', 238, 238, N'Kinh phong – Mèo mun và gừng', N'["Nước bọt mèo mun","Gừng"]'),
    (N'SACH-NVH-DK-028', 238, 238, N'Sả lâu năm lấy củ dài', N'["Củ sả lâu năm"]'),
    (N'SACH-NVH-DK-029', 238, 238, N'Da nóng đàm lên phế thương', N'["Thạch cao","Hoạt thạch","Châu thần"]'),
    (N'SACH-NVH-DK-030', 238, 238, N'Trầu và trùn đất không nhiều', N'["Trầu","Trùn đất"]'),
    (N'SACH-NVH-DK-031', 238, 238, N'Hầu kỳ đà khô phong thương', N'["Hầu kỳ đà khô","Nước cay"]'),
    (N'SACH-NVH-DK-032', 238, 239, N'Kinh giật, mạch huyền sác, nóng ghê, phân táo, tiểu tiện vàng', N'["Long đởm thảo","Mộc thông","Sài hồ","Hoàng cầm","Chi tử sao","Xích linh","Hoàng liên","Xa tiền","Đại hoàng","Câu đằng","Địa cốt bì","Sinh địa","Cam thảo","Đăng tâm hoặc Trúc diệp hoặc Bạc hà"]'),
    (N'SACH-NVH-DK-033', 239, 239, N'Động kinh phong', N'["Tạo giác","Bán hạ","Phèn phi"]'),
    (N'SACH-NVH-DK-034', 239, 239, N'Kinh phong trẻ em', N'["Đẳng sâm","Trầm hương","Cương tàm","Thuyền thoái","Lô hội","Thục địa","Huỳnh liên","Liên nhục","Địa long","Đương quy","Đường cát hoặc mật ong"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-DK-%';
