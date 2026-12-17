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
    (N'SACH-NVH-HS-021-1', 19, 19, N'Bài thuốc hen · đợt 1', N'["Quả bồ kết"]'),
    (N'SACH-NVH-HS-021-2', 19, 19, N'Bài thuốc hen · đợt 2', N'["Cóc cả con"]'),
    (N'SACH-NVH-HS-024-1', 20, 20, N'Hen I · bài 1', N'["Lá ngâu","Bồ kết","Phèn chua"]'),
    (N'SACH-NVH-HS-024-2', 20, 20, N'Hen I · bài 2', N'["Lá táo","Trạch lan","Lá nhót","Bạc hà","Vỏ quýt","Bồ kết","Phèn phi"]'),
    (N'SACH-NVH-HS-027-1', 21, 21, N'Hen suyễn · bài 1', N'["Thạch tín chế","Thần sa","Hùng hoàng","Chu sa","Khô phèn phi","Đậu xanh"]'),
    (N'SACH-NVH-HS-027-2', 21, 21, N'Hen suyễn · bài 2', N'["Cáp giới","Sâm nhị hồng","Hồng nhân","Đông trùng hạ thảo","Tắc kè"]'),
    (N'SACH-NVH-HS-027-3', 21, 21, N'Hen suyễn · bài 3', N'["Bông dương","Cây giần xay","Riềng","Trà tán","Vỏ quít"]'),
    (N'SACH-NVH-HS-027-4', 21, 21, N'Hen suyễn · bài 4', N'["Sả cả rễ, gốc, lá"]'),
    (N'SACH-NVH-HS-032-1', 22, 22, N'Suyễn lên cơn lúc nước lớn, lên cơn không chừng hoặc làm việc nhiều mệt sinh suyễn · bài 1', N'["Vỏ quít","Bạch phàn","Gừng khô","Khô phàn","Củ sả già","Tạo giác","Củ bồ bồ","Hậu phác","Hoạt thạch","Mật ong"]'),
    (N'SACH-NVH-HS-032-2', 22, 22, N'Suyễn lên cơn lúc nước lớn, lên cơn không chừng hoặc làm việc nhiều mệt sinh suyễn · bài 2', N'["Vỏ bưởi non","Trà tàu","Phèn chua"]'),
    (N'SACH-NVH-HS-032-3', 23, 23, N'Suyễn lên cơn lúc nước lớn, lên cơn không chừng hoặc làm việc nhiều mệt sinh suyễn · bài 3', N'["Bèo tím","Cháo nếp"]'),
    (N'SACH-NVH-HS-032-4', 23, 23, N'Suyễn lên cơn lúc nước lớn, lên cơn không chừng hoặc làm việc nhiều mệt sinh suyễn · bài 4', N'["Mật trâu","Mật ong"]'),
    (N'SACH-NVH-HS-034-1', 23, 23, N'Suyễn lâu năm mà không hết · bài 1', N'["Rễ cây ớt hiểm","Rễ ngâu","Rễ tiêu lốt","Rễ cây gai","Lá é tía","Vỏ bí đao"]'),
    (N'SACH-NVH-HS-034-2', 23, 23, N'Suyễn lâu năm mà không hết · bài 2', N'["Cam thảo đất","Cây nhang","Cỏ Mần trầu","Lá cũ trên mái nhà","Rễ tranh","Mía lau"]'),
    (N'SACH-NVH-HS-037-1', 24, 24, N'Hen II · bài 1', N'["Chuột con","Rượu","Nước cốt lá khế"]'),
    (N'SACH-NVH-HS-037-2', 24, 24, N'Hen II · thuốc bột đi kèm', N'["Ô tặc cốt","Phèn phi"]'),
    (N'SACH-NVH-HS-037-3', 24, 24, N'Hen II · bài 3', N'["Củ rau muống biển"]'),
    (N'SACH-NVH-HS-037-4', 24, 24, N'Hen II · bài 4', N'["Lá nhót"]'),
    (N'SACH-NVH-HS-037-5', 24, 25, N'Hen II · bài 5', N'["Hồng hoa","Hùng hoàng","Thạch tín","Mật"]'),
    (N'SACH-NVH-HS-043-1', 26, 26, N'Hen khò khè và ho đờm III · bài 1', N'["Vôi đá","Mật cá trắm"]'),
    (N'SACH-NVH-HS-043-2', 26, 26, N'Hen khò khè và ho đờm III · bài 2', N'["Phân lợn","Vỏ cây khế"]'),
    (N'SACH-NVH-HS-043-3', 26, 26, N'Hen khò khè và ho đờm III · bài 3', N'["Hùng hoàng","Mật lợn","Nước chanh"]'),
    (N'SACH-NVH-HS-044-1', 26, 26, N'Ho hen khò khè · bài 1', N'["Củ gai","Đậu sống"]'),
    (N'SACH-NVH-HS-044-2', 26, 26, N'Ho hen khò khè · bài 2', N'["Củ gai","Thịt lợn béo"]'),
    (N'SACH-NVH-HS-052-1', 27, 27, N'Ho suyễn do đờm khí V · biến thể toa 51', N'["Nghệ đen","Rượu","Tang bạch bì"]'),
    (N'SACH-NVH-HS-059-1', 27, 27, N'Lên cơn suyễn gần chết · bài 1', N'["Lá hẹ"]'),
    (N'SACH-NVH-HS-059-2', 27, 27, N'Lên cơn suyễn gần chết · bài 2', N'["Uất kim","Nước tiểu trẻ em"]'),
    (N'SACH-NVH-HS-062-1', 28, 28, N'Người già khí thực, cùng người trẻ bị đờm nghẹt mà lên cơn suyễn · bài 1', N'["Hạt tía tô","Hạt cải bẹ trắng","Hạt cải củ"]'),
    (N'SACH-NVH-HS-062-2', 28, 28, N'Người già khí thực, cùng người trẻ bị đờm nghẹt mà lên cơn suyễn · bài 2', N'["Hạt cải củ","Mật"]'),
    (N'SACH-NVH-HS-065-1', 28, 28, N'Suyễn nôn ra đờm bụng trướng đầy, đại tiện bí · bài 1', N'["Chỉ xác","Dây duối leo","Hạt tía tô","Trần bì","Gừng sống"]'),
    (N'SACH-NVH-HS-065-2', 28, 28, N'Suyễn nôn ra đờm bụng trướng đầy, đại tiện bí · bài 2', N'["Tắc kè","Xác rắn lột","Rượu"]'),
    (N'SACH-NVH-HS-069-1', 29, 29, N'Chuyên trị suyễn thở gấp · bài 1', N'["Cây vú bò","Mật ong","Đào nhân"]'),
    (N'SACH-NVH-HS-069-2', 29, 29, N'Chuyên trị suyễn thở gấp · bài 2', N'["Mai ba ba"]'),
    (N'SACH-NVH-HS-069-3', 29, 29, N'Chuyên trị suyễn thở gấp · bài 3', N'["Lá nhót"]'),
    (N'SACH-NVH-HS-076-1', 29, 29, N'Định suyễn hoàn · phần thuốc viên', N'["Phèn chua","Bạch phụ tử","Nước gừng"]'),
    (N'SACH-NVH-HS-076-2', 29, 29, N'Định suyễn hoàn · phần thang đi kèm', N'["Đình lịch","Tô tử"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach;
