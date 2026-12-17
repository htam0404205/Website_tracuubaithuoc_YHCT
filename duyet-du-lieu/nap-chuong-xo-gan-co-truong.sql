IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-DDTT-018' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-XGCT-001', 137, 137, N'Chứng lớn bụng nước do gan cứng', N'["Nước ép củ hành tây","Mật ong","Rượu nhẹ"]'),
    (N'SACH-NVH-XGCT-002', 137, 138, N'Xơ gan cổ trướng I', N'["Nam sâm","Đinh lăng","Bạch linh","Thanh bì","Bạch truật","Chỉ thực","Bạch thược","Can khương","Phụ tử"]'),
    (N'SACH-NVH-XGCT-003', 138, 139, N'Xơ gan cổ trướng II', N'["Phòng kỷ","Hoàng kỳ","Bạch truật","Sinh khương","Đại táo"]'),
    (N'SACH-NVH-XGCT-004', 139, 139, N'Xơ gan cổ trướng III', N'["Đại hồi","Muối ăn","Mộc hương","Phèn đen","Quế hương","Phác tiêu"]'),
    (N'SACH-NVH-XGCT-005', 140, 140, N'Xơ gan cổ trướng IV', N'["Viên Lô hội"]'),
    (N'SACH-NVH-XGCT-006', 140, 140, N'Cổ trướng', N'["Ngũ linh chi","Hương phụ","Hắc sửu","Bạch sửu"]'),
    (N'SACH-NVH-XGCT-007', 140, 140, N'Chữa bệnh cổ trướng', N'["Cỏ roi ngựa","Bông mã đề","Thanh bì","Chỉ xác","Vỏ rụt","Củ gấu","Tô tử","Sa nhân","Chỉ thực","Vỏ cau khô","Hạt cải củ","Trần bì","Ô dược","Binh lang","Nghệ xanh (Nga truật)"]'),
    (N'SACH-NVH-XGCT-008', 140, 141, N'Thuốc trị xơ gan cổ trướng', N'["Cây cỏ may","Cây mâm xôi","Củ cây cỏ gừng","Cây đuồm đuỗm"]'),
    (N'SACH-NVH-XGCT-009', 141, 141, N'Xơ gan', N'["Khởi tử","Ngưu tất","Ô dược","Tiểu hồi","Thanh bì"]'),
    (N'SACH-NVH-XGCT-010', 141, 141, N'Thuốc xơ gan cổ trướng', N'["Rau má khô","Vỏ núc nác","Rễ cây lá gai","Hạt dành dành (Chi tử)","Chùm gởi cây dâu"]'),
    (N'SACH-NVH-XGCT-011', 141, 142, N'Chữa bệnh cổ trướng thời kỳ 2', N'["Hạt bìm bìm","Rễ cỏ tranh","Trần bì","Binh lang","Vỏ rụt","Hạt củ cải","Chỉ thực","Thanh bì"]'),
    (N'SACH-NVH-XGCT-012', 142, 142, N'Chữa trị cổ trướng thời kỳ 3', N'["Nguyên hoa","Cam toại","Đại kích"]'),
    (N'SACH-NVH-XGCT-013', 142, 142, N'Bài thuốc chữa xơ gan cổ trướng', N'["Lá cỏ chân vịt"]'),
    (N'SACH-NVH-XGCT-014', 142, 142, N'Bài thuốc chữa chứng xơ gan, cổ trướng', N'["Vỏ cây chân chim","Lá tía tô","Cây thòng bong","Cây cúc tần","Cây cỏ bồng"]'),
    (N'SACH-NVH-XGCT-015', 142, 142, N'Xơ gan cổ trướng V', N'["Cây mua"]'),
    (N'SACH-NVH-XGCT-016', 142, 142, N'Xơ gan cổ trướng VI', N'["Tua rễ cây da","Lá da tươi"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-XGCT-%';
