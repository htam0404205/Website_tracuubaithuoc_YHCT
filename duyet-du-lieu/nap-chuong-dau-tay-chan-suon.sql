IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-BDR-017' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-DTCS-001', 260, 260, N'Tay và cánh tay đau nhức', N'["Đương quy","Rượu"]'),
    (N'SACH-NVH-DTCS-002', 260, 260, N'Đờm thấp chạy ra, cánh tay đau', N'["Thương truật","Bạch truật","Nam tinh","Trần bì","Phục linh","Hương phụ","Hoàng cầm sao rượu","Khương hoạt","Uy linh","Cam thảo","Bán hạ","Quế mỏng","Gừng"]'),
    (N'SACH-NVH-DTCS-003', 260, 260, N'Tê thấp, tứ chi không cử động được', N'["Thương truật","Hồi hương","Quế chi","Lá ngải","Rượu"]'),
    (N'SACH-NVH-DTCS-004', 260, 260, N'Đau lưng (vùng thận)', N'["Ngô thù","Quan quế","Sa nhân","Mộc hương","Cam thảo","Nhục đậu khấu","Đại hồi","Tiểu hồi","Cố chỉ"]'),
    (N'SACH-NVH-DTCS-005', 260, 260, N'Đau lưng', N'["Bông cây móng tay","Rượu"]'),
    (N'SACH-NVH-DTCS-006', 261, 261, N'Đau lưng có nhức đầu I', N'["Vỏ bưởi đào","Lá thuốc cứu"]'),
    (N'SACH-NVH-DTCS-007', 261, 261, N'Đau lưng có nhức đầu II', N'["Rượu trắng","Hột chanh"]'),
    (N'SACH-NVH-DTCS-008', 261, 261, N'Sản hậu đau lưng', N'["Đương quy","Đỗ trọng sao muối","Tang ký sinh","Xuyên khung","Tục đoạn","Thục địa","Độc hoạt","Phòng phong","Nhục quế"]'),
    (N'SACH-NVH-DTCS-009', 261, 261, N'Đau nhức ngang lưng quằn', N'["Rắn trung","Rượu","Lá cách"]'),
    (N'SACH-NVH-DTCS-010', 261, 261, N'Đau lưng nằm không yên, đi không thẳng lưng', N'["Lá nhàu","Thuốc cứu","Lá Ngũ trảo","Giấm"]'),
    (N'SACH-NVH-DTCS-011', 261, 261, N'Nhức xương sống', N'["Đậu đen","Rượu"]'),
    (N'SACH-NVH-DTCS-012', 261, 261, N'Bị cụp xương sống', N'["Khổ qua đèo","Giấm","Lá nhàu"]'),
    (N'SACH-NVH-DTCS-013', 262, 262, N'Bị nước ăn chân', N'["Búp ổi","Muối","Lá khoai lang","Lá mướp"]'),
    (N'SACH-NVH-DTCS-014', 262, 262, N'Ngứa háng, kẹt nách', N'["Cỏ mực","Hành lá"]'),
    (N'SACH-NVH-DTCS-015', 262, 262, N'Bàn tay đau nhức co lại không được', N'["Lá Ngũ trảo","Nghệ","Thuốc cứu","Nước tiểu trẻ em","Giấm"]'),
    (N'SACH-NVH-DTCS-016', 262, 262, N'Sưng chân khi có thai', N'["Dầu lửa"]'),
    (N'SACH-NVH-DTCS-017', 262, 262, N'Đầu gối sưng nhức', N'["Tỏi","Muối"]'),
    (N'SACH-NVH-DTCS-018', 262, 262, N'Gan bàn chân bị dày cứng đi đứng bị đau', N'["Mỡ trăn","Nước muối nóng"]'),
    (N'SACH-NVH-DTCS-020', 262, 262, N'Kinh nghiệm dùng phép chườm chữa các bệnh đau', N'["Gốc hẹ","Giấm","Rễ và lá hẹ","Rượu lạt"]'),
    (N'SACH-NVH-DTCS-021', 263, 263, N'Tâm phiền, sườn đau suốt ngày', N'["Hương nhu tươi"]'),
    (N'SACH-NVH-DTCS-022', 263, 263, N'Dưới sườn đau đớn', N'["Địa phu tử","Rượu"]'),
    (N'SACH-NVH-DTCS-023', 263, 263, N'Đau sườn như dùi đánh, đâm', N'["Trần bì","Chỉ xác","Nước hành trắng"]'),
    (N'SACH-NVH-DTCS-024', 263, 263, N'Dưới sườn đau nhói như đâm', N'["Hạt tiêu hồi","Chỉ xác","Cám","Muối","Rượu"]'),
    (N'SACH-NVH-DTCS-025', 263, 263, N'Can thận kiêm tư thang', N'["Thục địa","Đương quy","Bạch thược","Bạch giới","Cam thảo","Chi tử"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-DTCS-%';
