IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-ST-005' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-DD-001', 221, 221, N'Các chứng phong khí đau đầu buốt óc, mắt mờ', N'["Hương phụ mễ","Cúc hoa","Thạch cao","Bạc hà","Nước gừng sắc với hành"]'),
    (N'SACH-NVH-DD-002', 221, 221, N'Ngoại cảm thương hàn, đau đầu như búa bổ', N'["Gừng sống","Hành"]'),
    (N'SACH-NVH-DD-003', 221, 221, N'Đau đầu một bên hay chính giữa, hay đau đầu phong', N'["Ngải cứu khô","Sáp vàng"]'),
    (N'SACH-NVH-DD-004', 221, 221, N'Đau đầu một bên hay ngay giữa', N'["Củ cải già"]'),
    (N'SACH-NVH-DD-005', 221, 221, N'Đau nửa đầu', N'["Lá lốt"]'),
    (N'SACH-NVH-DD-006', 222, 222, N'Đau đầu chính giữa hay một bên, hễ trời âm âm hay mưa gió thì phát bệnh', N'["Quế tâm","Nước"]'),
    (N'SACH-NVH-DD-007', 222, 222, N'Đau đầu rất nặng', N'["Nước tiểu trẻ con","Đậu xị","Hành"]'),
    (N'SACH-NVH-DD-008', 222, 222, N'Đau đầu lâu ngày, thuốc không lành, châm cứu không khỏi, do thấp khí ở trên', N'["Cuống dưa đá"]'),
    (N'SACH-NVH-DD-009', 222, 222, N'Bỗng nhiên đau đầu', N'["Bồ kết"]'),
    (N'SACH-NVH-DD-010', 222, 222, N'Đau đầu chính giữa hoặc một bên, mắt choáng mờ', N'["Hương phụ mễ","Giấm"]'),
    (N'SACH-NVH-DD-011', 222, 222, N'Não bị phong, đầu lúc đau lúc không và đau đầu một bên', N'["Thịt rắn hổ mang","Rượu"]'),
    (N'SACH-NVH-DD-012', 222, 223, N'Não bị phong đau đầu', N'["Đậu đen","Rượu"]'),
    (N'SACH-NVH-DD-013', 223, 223, N'Phong tà lưu ở Nê hoàn, đau đỉnh đầu', N'["Bồ kết bỏ hột","Nhục quế","Giấm"]'),
    (N'SACH-NVH-DD-014', 223, 223, N'Đầu phong đau lâu năm', N'["Hột củ cải","Gừng sống","Xạ hương"]'),
    (N'SACH-NVH-DD-015', 223, 223, N'Đầu cổ cứng và phong', N'["Hoa Kinh giới"]'),
    (N'SACH-NVH-DD-016', 223, 223, N'Phong nhiệt đau đầu', N'["Hoa Kinh giới","Thạch cao","Nước chè"]'),
    (N'SACH-NVH-DD-017', 223, 223, N'Đầu sưng, nghe tiếng kêu như sấm, mê muội không tỉnh', N'["Địa phu tử","Gừng sống","Rượu nóng"]'),
    (N'SACH-NVH-DD-018', 223, 223, N'Phong đàm đau đầu không chịu nổi', N'["Nam tinh","Lá Kinh giới","Hồ","Nước gừng"]'),
    (N'SACH-NVH-DD-019', 223, 223, N'Bệnh tại kinh Thiếu dương đau đầu sốt rét, đó là trên cách mô có đàm', N'["Cuống dưa đá","Đậu đỏ nhỏ","Đậu xị"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-DD-%';
