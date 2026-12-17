IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-KL-159' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-NM-001', 123, 123, N'Chứng đàm khí kết, ăn nghẹn, phiên vị', N'["Hạt Cải củ","Hạt Tía tô","Hạt Cải trắng","Nhục Sơn tra","Hương phụ mễ","Nước gừng"]'),
    (N'SACH-NVH-NM-002', 124, 124, N'Phiên vị, mửa ra đàm', N'["Mộc nhĩ mọc ở cây liễu"]'),
    (N'SACH-NVH-NM-003', 124, 124, N'Phiên vị, sớm ăn chiều mửa, chiều ăn sớm mửa, mửa liên miên', N'["Nước mía","Nước cốt gừng"]'),
    (N'SACH-NVH-NM-004', 124, 124, N'Phiên vị – Hạt sen và Đậu khấu', N'["Hạt sen già","Đậu khấu"]'),
    (N'SACH-NVH-NM-005', 124, 124, N'Phiên vị – Gừng và Gạo tẻ', N'["Gừng già sống","Gạo tẻ"]'),
    (N'SACH-NVH-NM-006', 124, 124, N'Phiên vị – Đất lòng bếp', N'["Đất lòng bếp lâu năm"]'),
    (N'SACH-NVH-NM-007', 124, 124, N'Phiên vị – Gạo nếp, Binh lang và Hồ tiêu', N'["Gạo nếp sao vàng","Binh lang","Hồ tiêu","Chỉ xác"]'),
    (N'SACH-NVH-NM-008', 124, 124, N'Lợm mửa nước chua', N'["Hạt cau khô","Trần bì sao","Mật ong"]'),
    (N'SACH-NVH-NM-009', 124, 124, N'Tạp bệnh thương hàn, nôn ói, tay chân giá lạnh', N'["Trần bì","Gừng tươi"]'),
    (N'SACH-NVH-NM-010', 124, 124, N'Lợm giọng, muốn mửa mà không mửa được, vì dạ dày bị nhiệt', N'["Trần bì","Tinh tre","Gừng sống"]'),
    (N'SACH-NVH-NM-011', 124, 124, N'Lợm giọng và bên trong có đàm lạnh', N'["Củ nưa"]'),
    (N'SACH-NVH-NM-012', 124, 124, N'Mửa ra nước trong I', N'["Lá Ngải cứu khô"]'),
    (N'SACH-NVH-NM-013', 124, 124, N'Nôn ói không dứt', N'["Gạo nếp sao vàng","Gừng tươi"]'),
    (N'SACH-NVH-NM-014', 125, 125, N'Hoắc hương, Hương phụ mễ và Trần bì', N'["Hoắc hương","Hương phụ mễ","Trần bì","Gừng sống"]'),
    (N'SACH-NVH-NM-015', 125, 125, N'Nôn mửa ra nước, đờm', N'["Hạt cau khô","Trần bì sao"]'),
    (N'SACH-NVH-NM-016', 125, 125, N'Nôn ọc không ngừng, người giá lạnh', N'["Rễ cây Ngô thù"]'),
    (N'SACH-NVH-NM-017', 125, 125, N'Nôn mửa và khí nghịch lên', N'["Hạt cải","Mật"]'),
    (N'SACH-NVH-NM-018', 125, 125, N'Nôn khan, mình giá lạnh', N'["Gừng sống"]'),
    (N'SACH-NVH-NM-019', 125, 125, N'Nôn khan không thôi', N'["Củ sắn dây"]'),
    (N'SACH-NVH-NM-020', 125, 125, N'Đờm lạnh sinh lợm giọng', N'["Lá lốt"]'),
    (N'SACH-NVH-NM-021', 125, 125, N'Chợt bị lợm giọng', N'["Bạch đậu khấu"]'),
    (N'SACH-NVH-NM-022', 125, 125, N'Chợt bị mửa xốc lên, thức ăn không xuống được', N'["Hoạt thạch sống","Bột mì"]'),
    (N'SACH-NVH-NM-023', 125, 125, N'Vị hư, lợm giọng, nôn mửa có đờm', N'["Nhân sâm","Trúc lịch","Nước gừng"]'),
    (N'SACH-NVH-NM-024', 125, 125, N'Hư hàn nôn mửa, thức ăn, thức uống không xuống được', N'["Tế tân","Đinh hương","Tai hồng"]'),
    (N'SACH-NVH-NM-025', 126, 126, N'Nôn mửa nôn khan, quyết nghịch (đó là nhiệt chạy vào sâu)', N'["Rễ lau","Đồng tiện"]'),
    (N'SACH-NVH-NM-026', 126, 126, N'Ăn vào liền mửa, là trong bụng có hỏa', N'["Đại hoàng","Cam thảo"]'),
    (N'SACH-NVH-NM-027', 126, 126, N'Mửa xốc lên không thôi', N'["Hoàng đơn","Giấm"]'),
    (N'SACH-NVH-NM-028', 126, 126, N'Mửa ra nước trong II', N'["Ngải cứu khô"]'),
    (N'SACH-NVH-NM-029', 126, 126, N'Nôn khan không ngớt', N'["Củ sắn dây"]'),
    (N'SACH-NVH-NM-030', 126, 126, N'Hơi đưa lên nôn mửa', N'["Bạch giới tử","Mật"]'),
    (N'SACH-NVH-NM-031', 126, 126, N'Bụng đầy nôn', N'["Gừng sống","Bán hạ"]'),
    (N'SACH-NVH-NM-032', 126, 126, N'Nôn mà ngực đầy', N'["Ngô thù","Đại táo","Gừng sống","Nhân sâm"]'),
    (N'SACH-NVH-NM-033', 126, 126, N'Mửa xốc lên không ngớt, nhiều ngày không nuốt được cơm cháo và thuốc', N'["Ngũ linh chi","Mật chó","Rượu"]'),
    (N'SACH-NVH-NM-034', 126, 126, N'Nôn thốc không thôi (nghiệm phương)', N'["Nhục quế","Bạch đàn","Trầm hương","Mộc hương","Lá Hoắc hương"]'),
    (N'SACH-NVH-NM-035', 127, 127, N'Nôn mửa và thức ăn bị tắc ở ngực', N'["Bán hạ","Nhân sâm","Mật ong"]'),
    (N'SACH-NVH-NM-036', 127, 127, N'Nôn mửa, ăn uống vào liền mửa ngay, người yếu mất sức', N'["Đảng sâm","Gạo","Trứng gà","Củ kiệu"]'),
    (N'SACH-NVH-NM-037', 127, 127, N'Khí nghịch lên ăn vào mửa ngay', N'["Rễ tranh","Rễ lau"]'),
    (N'SACH-NVH-NM-038', 127, 127, N'Lợm giọng, ăn uống không nuốt xuống được', N'["Kinh Tam lăng","Đinh hương"]'),
    (N'SACH-NVH-NM-039', 127, 127, N'Phiên vị nôn mửa', N'["Củ cải","Mật"]'),
    (N'SACH-NVH-NM-040', 127, 127, N'Tỳ hư phiên vị', N'["Bạch đậu khấu","Sa nhân","Đinh hương","Gạo lâu năm","Nước gừng"]'),
    (N'SACH-NVH-NM-041', 127, 127, N'Phiên vị nghẹn hơi không thông', N'["Đinh hương","Mộc hương","Đất sét vàng"]'),
    (N'SACH-NVH-NM-042', 127, 127, N'Nôn ọc, choáng váng run sợ, cơm nuốt không xuống', N'["Bán hạ","Gừng sống","Phục linh"]'),
    (N'SACH-NVH-NM-043', 127, 128, N'Ruột xót', N'["Bí đao non","Đường phèn"]'),
    (N'SACH-NVH-NM-044', 128, 128, N'Chữa nôn ra máu', N'["Củ sắn dây","Cỏ mực","Trắc bách diệp sao đen","Mạch môn","Lá tre","Phấn lọ chảo"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-NM-%';
