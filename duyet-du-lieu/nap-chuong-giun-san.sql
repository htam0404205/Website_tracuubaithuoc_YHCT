IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-STT-012' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-GS-001', 172, 172, N'Sán lãi', N'["Chuối chín","Hột","Muối"]'),
    (N'SACH-NVH-GS-002', 172, 172, N'Sán xơ mít I', N'["Hạt mủn","Đường cát","Thịt lợn"]'),
    (N'SACH-NVH-GS-003', 172, 172, N'Giun đũa I', N'["Nước cốt rau sam","Muối","Giấm thanh"]'),
    (N'SACH-NVH-GS-004', 172, 172, N'Sán lãi trẻ em I', N'["Củ và rễ cỏ ống"]'),
    (N'SACH-NVH-GS-005', 172, 172, N'Sán lãi trẻ em II', N'["Trâm bầu già","Nấm gốc tre","Đường"]'),
    (N'SACH-NVH-GS-006', 173, 173, N'Sên lãi làm bụng lớn “trướng”', N'["Rễ và vỏ cây lựu","Dây Hà thủ ô","Hạt cau tầm vung"]'),
    (N'SACH-NVH-GS-007', 173, 173, N'Thuốc xổ lãi', N'["Xuyên Đại hoàng"]'),
    (N'SACH-NVH-GS-008', 173, 173, N'Thuốc trừ căn', N'["Vôi ăn trầu","Cháo"]'),
    (N'SACH-NVH-GS-009', 173, 173, N'Toa trị sán lãi - bụng nổi gân xanh', N'["Rau sam","Muối"]'),
    (N'SACH-NVH-GS-010', 173, 173, N'Sán xơ mít II', N'["Cây thù lù tía (thân, gốc và rễ)"]'),
    (N'SACH-NVH-GS-011', 173, 173, N'Các loại giun sán, quấy trong bụng sinh đau nhức vùng tim, hoặc nhổ nhiều nước trong', N'["Cá lạt"]'),
    (N'SACH-NVH-GS-012', 173, 173, N'Bị giun quấy mà đau tim', N'["Mật gấu"]'),
    (N'SACH-NVH-GS-013', 174, 174, N'Giun đũa quấy đau nhói trong bụng, nhổ ra nước miếng trong', N'["Long đởm thảo"]'),
    (N'SACH-NVH-GS-014', 174, 174, N'Bạch thốn trùng', N'["Hạt ngút"]'),
    (N'SACH-NVH-GS-015', 174, 174, N'Bạch thốn trùng (sán xơ mít)', N'["Hạt cau khô","Vỏ cau"]'),
    (N'SACH-NVH-GS-016', 174, 174, N'Xà trùng bụng đau, miệng ứa ra nước dãi trong', N'["Lá ngải cứu"]'),
    (N'SACH-NVH-GS-017', 174, 174, N'Giun ra đằng miệng và mũi', N'["Ô mai"]'),
    (N'SACH-NVH-GS-018', 174, 175, N'Giun I', N'["Vỏ cây xoan tươi","Gạo","Đường"]'),
    (N'SACH-NVH-GS-019', 175, 175, N'Giun II', N'["Ô mai","Hạt đắng cay","Chỉ xác","Thanh bì","Vỏ núc nác","Binh lang","Nam mộc hương","Sử quân tử","Vỏ rễ xoan"]'),
    (N'SACH-NVH-GS-020', 175, 175, N'Đau bụng giun, thổ nhiều nước dãi trắng', N'["Cá trạch"]'),
    (N'SACH-NVH-GS-021', 175, 175, N'Sán xơ mít III', N'["Binh lang","Vỏ cau"]'),
    (N'SACH-NVH-GS-022', 175, 175, N'Giun đũa II', N'["Vỏ rễ cây xoan","Trứng gà"]'),
    (N'SACH-NVH-GS-023', 175, 175, N'Giun đũa, miệng chảy bọt dãi', N'["Sử quân tử","Nước cơm"]'),
    (N'SACH-NVH-GS-024', 175, 175, N'Tẩy giun đũa', N'["Hạt keo dậu"]'),
    (N'SACH-NVH-GS-025', 175, 176, N'Thuốc trừ giun', N'["Quán chúng (cải ráng)","Nga truật","Nam mộc hương","Thanh bì","Hậu phác (vỏ vối)","Sa nhân","Binh lang","Xuyên tiêu","Ngô thù","Sử quân (quả giun)","Nước gừng và ô mai"]'),
    (N'SACH-NVH-GS-026', 176, 176, N'Thuốc chữa bệnh sán', N'["Rễ lựu tươi","Rễ cau","Xuyên tiêu hoa","Hạt hẹ"]'),
    (N'SACH-NVH-GS-027', 176, 176, N'Sán nhỏ', N'["Nước cau","Rau sam","Muối","Giấm"]'),
    (N'SACH-NVH-GS-028', 177, 177, N'Sán xơ mít IV', N'["Rễ lựu","Tổ ong","Rượu"]'),
    (N'SACH-NVH-GS-029', 177, 177, N'Tẩy giun sán', N'["Phèn xanh","Thương truật"]'),
    (N'SACH-NVH-GS-030', 177, 177, N'Giun chui ống mật', N'["Ô mai","Thiên niên kiện","Sử quân tử","Chỉ thực","Binh lang","Hậu phác","Sài hồ","Thanh bì","Mộc hương"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-GS-%';
