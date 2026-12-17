IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-DC-024' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-BDR-001', 256, 256, N'Say rượu bất tỉnh', N'["Ốc nhồi","Đậu xị","Hành củ"]'),
    (N'SACH-NVH-BDR-002', 256, 256, N'Uống rượu rồi đi tiêu ra máu', N'["Hoa hòe","Hạt dành dành","Nước mới múc"]'),
    (N'SACH-NVH-BDR-003', 256, 256, N'Say rượu, nôn ọe', N'["Đậu đỏ"]'),
    (N'SACH-NVH-BDR-004', 257, 257, N'Say rượu nhức đầu', N'["Tim tre","Trứng gà","Nước"]'),
    (N'SACH-NVH-BDR-005', 257, 257, N'Say rượu thành bệnh', N'["Đậu xị","Hành","Nước"]'),
    (N'SACH-NVH-BDR-006', 257, 257, N'Uống rượu sinh ho', N'["Bạch cương tàm","Nước chè"]'),
    (N'SACH-NVH-BDR-007', 257, 257, N'Uống rượu môi miệng lở loét', N'["Ốc nhồi hoặc nghêu"]'),
    (N'SACH-NVH-BDR-008', 257, 257, N'Thuốc cai rượu', N'["Quả ké đầu ngựa","Rượu"]'),
    (N'SACH-NVH-BDR-009', 257, 257, N'Uống rượu không say', N'["Muối"]'),
    (N'SACH-NVH-BDR-010', 257, 257, N'Rượu nóng làm đỏ mặt lên', N'["Sương mùa đông"]'),
    (N'SACH-NVH-BDR-011', 257, 257, N'Uống rượu quá độ thành tích độc rượu, đầu choáng, lợm giọng, nôn mửa', N'["Hùng hoàng","Ba đậu","Yết sào (đuôi bò cạp)","Bột mì","Nước phấn khô"]'),
    (N'SACH-NVH-BDR-012', 257, 257, N'Độc rượu làm mờ mắt', N'["Tô mộc","Bột sâm"]'),
    (N'SACH-NVH-BDR-013', 257, 257, N'Uống rượu mà sinh nhọt', N'["Nhân trần cao","Chi tử","Ốc nhồi","Rượu trắng"]'),
    (N'SACH-NVH-BDR-014', 258, 258, N'Tích tiểu ra máu', N'["Mã tiêu thảo","Bạch chỉ","Bánh chưng","Nước cơm"]'),
    (N'SACH-NVH-BDR-015', 258, 258, N'Uống rượu sinh đờm và ho', N'["Qua lâu","Thanh đại","Nước gừng","Mật"]'),
    (N'SACH-NVH-BDR-016', 258, 258, N'Tiết tả, gầy guộc và kém ăn do rượu', N'["Lộc nhung","Váng sữa","Nhục thung dung","Xạ hương","Cơm gạo trắng","Nước cơm"]'),
    (N'SACH-NVH-BDR-017', 258, 258, N'Say rượu không tỉnh', N'["Hoàng cúc hoa","Củ sắn dây (sinh Cát căn)"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-BDR-%';
