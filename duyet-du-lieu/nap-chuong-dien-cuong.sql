IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-TP-047' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-DC-001', 249, 249, N'Điên cuồng thực nhiệt', N'["Khổ sâm","Mật chó vàng"]'),
    (N'SACH-NVH-DC-002', 249, 249, N'Chứng thổ khí nhiệt phát cuồng', N'["Củ chuối tiêu"]'),
    (N'SACH-NVH-DC-004', 249, 249, N'Chứng điên cuồng thực nhiệt và chứng huyết nhiệt', N'["Đại hoàng","Rượu"]'),
    (N'SACH-NVH-DC-005', 249, 249, N'Đàn bà nhân khi đói làm việc khó nhọc phát cuồng', N'["Độc sâm thang","Trúc lịch"]'),
    (N'SACH-NVH-DC-006', 249, 249, N'Nói điên cuồng nhảm nhí', N'["Ễnh ương","Rượu"]'),
    (N'SACH-NVH-DC-007', 249, 249, N'Điên cuồng – Toàn yết và hạt cà độc dược', N'["Toàn yết","Nước mía","Hạt cà độc dược","Lúa nếp non","Giấy quạt rách"]'),
    (N'SACH-NVH-DC-008', 249, 250, N'Chữa bệnh cuồng (phương kinh nghiệm)', N'["Thạch tín","Thần sa","Chu sa","Hùng hoàng","Thư hoàng","Hồ","Chuối tiêu"]'),
    (N'SACH-NVH-DC-009', 250, 250, N'Điên cuồng, thương hàn nói mê nói nhảm (phương kinh nghiệm)', N'["Viễn chí","Xương bồ","Hổ phách","Uất kim","Xạ hương","Ngưu hoàng","Mật","Chu sa","Nước cơm"]'),
    (N'SACH-NVH-DC-010', 250, 250, N'Đàn bà uất lên mà bị điên cuồng kinh giản', N'["Phèn chua","Uất kim","Hồ"]'),
    (N'SACH-NVH-DC-011', 250, 250, N'Vì thất tình sinh điên cuồng lúc múa hoặc rú cười, lúc khóc', N'["Bạch truật","Bạch thược","Đương quy","Táo nhân","Viễn chí","Thạch xương bồ","Chi tử","Sài hồ","Mẫu đơn","Cam thảo"]'),
    (N'SACH-NVH-DC-012', 250, 250, N'Các chứng cuồng tà', N'["Thạch cao sống","Cam thảo sống","Chu sa","Nước cốt lá Mã đề"]'),
    (N'SACH-NVH-DC-013', 250, 250, N'Điên cuồng vì có máu xấu tà khí vào tâm', N'["Châu sa","Giun khoanh cổ","Nước"]'),
    (N'SACH-NVH-DC-014', 250, 250, N'Phát cuồng ca hát nghêu ngao, thường trèo tường leo vách vì huyết làm mê tâm bào lạc', N'["Tứ vật thang","Thanh đại"]'),
    (N'SACH-NVH-DC-015', 250, 250, N'Nói cuồng máu công lên phiền khát không ngừng', N'["Củ gấu","Gừng sống","Đại táo"]'),
    (N'SACH-NVH-DC-016', 251, 251, N'Nói cuồng như người mất trí vì máu đưa lên', N'["Cánh kiến","Rượu"]'),
    (N'SACH-NVH-DC-017', 251, 251, N'Điên cuồng vì quá lo sợ', N'["Cuống dưa đá","Nước giếng"]'),
    (N'SACH-NVH-DC-018', 251, 251, N'Điên cuồng, tức bực, lo sợ do đàm huyết kết tụ trong tâm khảm', N'["Nghệ khô","Phèn chua","Hồ"]'),
    (N'SACH-NVH-DC-019', 251, 251, N'Cuồng hoảng như ma tà, phát điên, không ngủ, chạy lung tung', N'["Gà trống bạch","Muối","Hành","Gừng"]'),
    (N'SACH-NVH-DC-020', 251, 251, N'Chứng cuồng điên, 5 chứng kinh phong', N'["Hoàng đơn","Phèn chua","Máu tim lợn","Nước sắc Trần bì"]'),
    (N'SACH-NVH-DC-021', 251, 251, N'Tâm bệnh điên cuồng mê hoặc', N'["Rượu","Dầu vừng"]'),
    (N'SACH-NVH-DC-022', 251, 251, N'Thiên thời cuồng nhiệt', N'["Củ chuối"]'),
    (N'SACH-NVH-DC-023', 251, 251, N'Cuồng suốt ngày không ngớt', N'["Muối","Nước đã nấu sôi"]'),
    (N'SACH-NVH-DC-024', 251, 252, N'Bài thuốc chữa bệnh điên', N'["Hạt sen bỏ tim xanh","Hạt cây xấu hổ (Nữ trinh tử)","Con bọ nước","Cam thảo đất","Thần sa","Hoa rau muống trắng","Dây lá Chi chi","Ô dược"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-DC-%';
