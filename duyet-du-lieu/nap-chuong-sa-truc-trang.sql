IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-TB-036' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-STT-001', 169, 169, N'Lòi dom do đi lỵ lâu ngày', N'["Quả trấp","Mật ong"]'),
    (N'SACH-NVH-STT-002', 169, 170, N'Lòi dom lâu ngày', N'["Lá sen","Rượu"]'),
    (N'SACH-NVH-STT-003', 170, 170, N'Hậu môn lở sưng đau muốn hoại tử', N'["Nước mài dao mổ lợn"]'),
    (N'SACH-NVH-STT-004', 170, 170, N'Hư lãnh lòi dom', N'["Vôi"]'),
    (N'SACH-NVH-STT-005', 170, 170, N'Trực tràng thoát ra', N'["Xà sàng tử","Cam thảo"]'),
    (N'SACH-NVH-STT-006', 170, 170, N'Người già, trẻ con lòi dom', N'["Hương phụ","Kinh giới tuệ"]'),
    (N'SACH-NVH-STT-007', 170, 170, N'Đi tiêu ra máu lòi dom', N'["Hoa mào gà trắng","Phòng phong","Hồ","Nước cơm"]'),
    (N'SACH-NVH-STT-008', 170, 170, N'Đi lỵ lâu ngày mà lòi dom', N'["Long cốt"]'),
    (N'SACH-NVH-STT-009', 170, 171, N'Hậu môn lòi ra không thu vào', N'["Củ càng gai"]'),
    (N'SACH-NVH-STT-010', 171, 171, N'Trẻ con lòi dom sau tả lỵ', N'["Hành"]'),
    (N'SACH-NVH-STT-011', 171, 171, N'Trẻ bị 5 chứng trĩ, bất luận lâu hay mới', N'["Chỉ thực","Mật","Nước cơm"]'),
    (N'SACH-NVH-STT-012', 171, 171, N'Trẻ con lòi dom', N'["Sa nhân","Cật lợn","Bạch phàn hoàn"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-STT-%';
