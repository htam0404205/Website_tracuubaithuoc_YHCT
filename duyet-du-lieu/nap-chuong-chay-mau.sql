IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-TM-032' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-CM-001', 210, 210, N'Cầm máu vết thương I', N'["Hạt cau già","Lá trầu không"]'),
    (N'SACH-NVH-CM-002', 210, 210, N'Cầm máu vết thương II', N'["A giao","Tóc đốt","Bách thảo sương (lọ nồi)","Lá thuốc bỏng","Cỏ nhọ nồi (cỏ mực)","Xơ mướp","Trắc bách diệp"]'),
    (N'SACH-NVH-CM-003', 210, 210, N'Cầm máu cam', N'["Lá dành dành tươi","Muối ăn"]'),
    (N'SACH-NVH-CM-004', 210, 210, N'Chứng thổ huyết', N'["Tía tô","Đậu đỏ","Rượu"]'),
    (N'SACH-NVH-CM-005', 210, 211, N'Miệng mũi ra máu', N'["Bồ hoàng"]'),
    (N'SACH-NVH-CM-006', 211, 211, N'Miệng mũi chảy máu nhiều', N'["Kinh giới","Nước sắc Trần bì"]'),
    (N'SACH-NVH-CM-007', 211, 211, N'Bỗng nhiên thổ huyết một hai bãi', N'["Ngải nhung"]'),
    (N'SACH-NVH-CM-008', 211, 211, N'Thượng tiêu hỏa tức khạc ra máu hay ứ máu buồn phiền, khô ráo khát nước', N'["Đậu đen","Tía tô","Lá hoa lý","Ô mai","Nước gừng"]'),
    (N'SACH-NVH-CM-009', 211, 211, N'Vấp ngã tổn thương gây thổ huyết', N'["Củ nghệ","Nước giếng"]'),
    (N'SACH-NVH-CM-010', 211, 211, N'Thổ huyết kèm tay chân quyết lạnh', N'["Gừng khô sao đen","Nước tiểu trẻ em"]'),
    (N'SACH-NVH-CM-011', 211, 211, N'Phổi bị tổn thương sinh thổ huyết', N'["Thạch xương bồ","Phèn chua","Nước mới múc"]'),
    (N'SACH-NVH-CM-012', 211, 211, N'Khí uất sinh thổ huyết', N'["Hương phụ mễ","Nước tiểu trẻ em"]'),
    (N'SACH-NVH-CM-013', 211, 212, N'Lao tâm mà thổ huyết', N'["Tim sen","Gạo nếp","Rượu"]'),
    (N'SACH-NVH-CM-014', 212, 212, N'Thổ huyết mãi không thôi', N'["Hoa hòe sao đen"]'),
    (N'SACH-NVH-CM-015', 212, 212, N'Thổ huyết, hạ huyết kèm chảy máu miệng mũi', N'["Nhân sâm","Trắc bách diệp","Kinh giới tuệ","Nước mới múc"]'),
    (N'SACH-NVH-CM-016', 212, 212, N'Hư hao, thổ huyết kèm mỏi mệt', N'["Nhân sâm","Táo"]'),
    (N'SACH-NVH-CM-017', 212, 212, N'Huyết tràn vào dạ dày, mửa vọt ra mãi không thôi', N'["Ngũ linh chi","Hoàng kỳ","Nước mới múc"]'),
    (N'SACH-NVH-CM-018', 212, 212, N'Chảy máu cam không ngừng', N'["Rễ Quán chúng","Nước lạnh"]'),
    (N'SACH-NVH-CM-019', 213, 213, N'Chảy máu cam không ngớt', N'["Lá ngải cứu"]'),
    (N'SACH-NVH-CM-020', 213, 213, N'Chảy máu cam không thuốc gì cầm', N'["Mạch môn","Mật"]'),
    (N'SACH-NVH-CM-021', 213, 213, N'Chảy máu cam vì nhiệt', N'["Củ hoa hiệu","Mật ong"]'),
    (N'SACH-NVH-CM-022', 213, 213, N'Vừa chảy máu cam vừa thổ huyết', N'["Muội nồi","Nước cháo nếp"]'),
    (N'SACH-NVH-CM-023', 213, 213, N'Chảy máu mũi đêm ngày không dứt, máu chảy thành vũng', N'["Cỏ nhọ nồi"]'),
    (N'SACH-NVH-CM-024', 213, 213, N'Ho thổ ra máu, mệt, gầy, âm ỉ, tối thì nóng lạnh', N'["Cháo","Nước Địa hoàng"]'),
    (N'SACH-NVH-CM-025', 213, 213, N'Thổ ra máu', N'["Hoa hòe sao","Nước cơm nếp"]'),
    (N'SACH-NVH-CM-026', 214, 214, N'Thổ ra máu, ho ra máu', N'["Quả dành dành","Hoa hòe","Củ sắn dây","Nước mới múc","Muối"]'),
    (N'SACH-NVH-CM-027', 214, 214, N'Phổi rách khạc ra máu', N'["Hương phụ mễ","Nước cơm"]'),
    (N'SACH-NVH-CM-028', 214, 214, N'Phổi nóng khạc ra máu', N'["Thanh đại","Hạnh nhân","Bột Mẫu lệ sao","Sáp vàng","Quả hồng","Cháo"]'),
    (N'SACH-NVH-CM-029', 214, 214, N'Phổi bị tổn thương khạc ra máu', N'["Ý dĩ nhân","Phổi lợn"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-CM-%';
