IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-LGM-019' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-HD-001', 150, 150, N'Chữa Âm hoàng', N'["Nhân trần","Quế","Thổ phục linh","Củ sả","Can khương","Củ nghệ"]'),
    (N'SACH-NVH-HD-002', 151, 151, N'Chữa Dương hoàng I', N'["Rễ cỏ may","Nhân trần","Vỏ núc nác (Hoàng bá nam)","Quả hoặc lá Dành dành"]'),
    (N'SACH-NVH-HD-003', 151, 151, N'Chữa Dương hoàng II', N'["Cây và củ rau má","Củ nghệ","Nhân trần","Tỳ giải"]'),
    (N'SACH-NVH-HD-004', 151, 151, N'Chữa chung cả 2 thể bệnh Âm và Dương', N'["Củ cây rau má","Nhân trần"]'),
    (N'SACH-NVH-HD-005', 151, 151, N'Nữ lao hắc đản', N'["Phèn chua","Cháo lúa mì"]'),
    (N'SACH-NVH-HD-006', 151, 151, N'Hoàng đản', N'["Bố chính sâm","Rau sam"]'),
    (N'SACH-NVH-HD-007', 151, 151, N'Vàng da mới phát', N'["Cành liễu"]'),
    (N'SACH-NVH-HD-008', 151, 152, N'Khắp mình, mặt mắt đều như giấy vàng', N'["Nhân trần","Chi tử","Thạch cao"]'),
    (N'SACH-NVH-HD-009', 152, 152, N'Vàng da hoặc tiểu nhiều, tiểu ra máu', N'["Mật ong","Gừng sống","Nước mới múc"]'),
    (N'SACH-NVH-HD-010', 152, 152, N'Chuyên trị mọi chứng vàng da', N'["Rễ bươm bướm"]'),
    (N'SACH-NVH-HD-011', 152, 153, N'Thấp nhiệt da vàng như màu vàng thật', N'["Rễ cây đào","Rượu"]'),
    (N'SACH-NVH-HD-012', 153, 153, N'Vàng da vì thức ăn tích trệ', N'["Xơ mướp để cả hạt"]'),
    (N'SACH-NVH-HD-013', 153, 153, N'Kinh giản, da vàng như vàng thật, ham ngủ, chảy nước miếng', N'["Nhân trần","Bạch tiền bì"]'),
    (N'SACH-NVH-HD-014', 153, 153, N'Mọi chứng vàng da, mồ hôi vàng như nước Hoàng bá', N'["Mỡ lợn"]'),
    (N'SACH-NVH-HD-015', 153, 153, N'Vàng da, tức thở, tiểu tiện tự lợi', N'["Chế bán hạ","Gừng sống"]'),
    (N'SACH-NVH-HD-016', 153, 153, N'Chuyên trị đau mới khỏi, da vàng, bụng trướng to, tiểu tiện không thông', N'["Lá hẹ","Bã rượu","Muối"]'),
    (N'SACH-NVH-HD-017', 153, 153, N'Thâm da đen (hắc đản)', N'["Thiên hoa phấn"]'),
    (N'SACH-NVH-HD-018', 153, 154, N'Vàng da rất nguy hiểm', N'["Gà trống"]'),
    (N'SACH-NVH-HD-019', 154, 154, N'Tích rượu, vàng khắp mình', N'["Rễ hoa hiên"]'),
    (N'SACH-NVH-HD-020', 154, 154, N'Bệnh hắc đản nguy ngặt', N'["Qua lâu căn"]'),
    (N'SACH-NVH-HD-021', 154, 154, N'Chữa 5 chứng vàng da', N'["Rễ cỏ tranh tươi","Thịt lợn"]'),
    (N'SACH-NVH-HD-022', 154, 154, N'Chữa 5 thứ bệnh vàng da', N'["Tần giao","Rượu"]'),
    (N'SACH-NVH-HD-023', 154, 154, N'Chữa 5 thứ vàng da', N'["Trứng gà để cả vỏ","Rượu"]'),
    (N'SACH-NVH-HD-024', 154, 154, N'Vàng da do thấp nhiệt', N'["Sài hồ","Cam thảo","Rễ cỏ tranh"]'),
    (N'SACH-NVH-HD-025', 154, 154, N'Bệnh hoàng đản, vàng khắp trong ngoài, nước tiểu đỏ, tâm phiền miệng khô', N'["Tần giao","Sữa bò"]'),
    (N'SACH-NVH-HD-026', 154, 154, N'Hoàng đản, suyễn đầy, tiểu tiện nhiều', N'["Bán hạ","Gừng sống"]'),
    (N'SACH-NVH-HD-027', 155, 155, N'Cốc đản vì thức ăn tích tụ mà sinh ra, lao đản vì nhọc mà sinh ra', N'["Khổ sâm","Long não","Nước cơm"]'),
    (N'SACH-NVH-HD-028', 155, 155, N'Hoàng đản thuộc tỳ, tiểu tiện đỏ sẻn', N'["Thanh phàn","Đương quy","Rượu","Muội nồi","Hồ"]'),
    (N'SACH-NVH-HD-029', 155, 155, N'Sắc da vàng như vàng (kim loại) hay ngủ, mửa nước dãi', N'["Nhân trần","Bạch tiền bì"]'),
    (N'SACH-NVH-HD-030', 155, 155, N'Khắp mình vàng da', N'["Nhân trần","Gừng tươi"]'),
    (N'SACH-NVH-HD-031', 155, 155, N'Thương hàn vàng da, ngoài biểu nhiệt', N'["Ma hoàng","Rượu nhạt"]'),
    (N'SACH-NVH-HD-032', 155, 155, N'Ngũ đản (5 chứng hoàng đản)', N'["Cây cối tía"]'),
    (N'SACH-NVH-HD-033', 155, 156, N'Chữa Dương hoàng đản I', N'["Ma hoàng","Sinh khương","Nhân trần","Rễ mướp đắng","Chi tử","Liên kiều","Cam thảo","Hoàng bá","Đậu đỏ","Đại hoàng"]'),
    (N'SACH-NVH-HD-034', 156, 156, N'Chữa Dương hoàng đản II', N'["Lá quít","Phèn chua","Tinh tre","Long đởm thảo","Nhân trần","Hoàng liên","Bạch tiền bì","Đại hoàng","Hạt quả Dành dành"]'),
    (N'SACH-NVH-HD-035', 156, 157, N'Chữa Âm hoàng đản', N'["Bạch truật","Quế chi","Chích cam thảo","Nhân trần","Can khương","Hoàng kỳ","Chế phụ tử","Đảng sâm"]'),
    (N'SACH-NVH-HD-036', 157, 157, N'Chữa chứng Tửu đản', N'["Sinh địa","Đậu đỏ","Đan bì","Trần bì","Bạch thược","Đại hoàng","Nhân trần","Cam thảo","Chỉ thực","Cát căn","Chi tử"]'),
    (N'SACH-NVH-HD-037', 157, 157, N'Chữa bệnh Cốc đản I', N'["Sài hồ","Cam thảo","Bạch truật","Chi tử","Nhân trần","Hoàng cầm","Chỉ thực","Long đởm thảo","Mật lợn","Sinh khương"]'),
    (N'SACH-NVH-HD-038', 157, 158, N'Chữa chứng Cốc đản', N'["Lá chanh","Phèn chua","Hạt quả Dành dành","Tinh tre","Nhân trần","Long đởm thảo"]'),
    (N'SACH-NVH-HD-039', 158, 158, N'Chữa bệnh Nữ lao đản', N'["Sinh địa","Qua lâu nhân","Đan bì","Nhân trần","Trạch tả","Sơn thù","Phục linh","Hoài sơn","Phèn chua (phi)","Thục địa"]'),
    (N'SACH-NVH-HD-040', 158, 158, N'Chữa bệnh Hắc đản I', N'["Rễ mướp đắng","Nhân trần"]'),
    (N'SACH-NVH-HD-041', 158, 158, N'Chữa bệnh Cốc đản II', N'["Hoàng cầm","Liên kiều","Hoàng liên","Sài hồ","Chi tử","Hoàng bá","Bạch thược"]'),
    (N'SACH-NVH-HD-042', 158, 159, N'Chữa bệnh Hắc đản II', N'["Nhân trần","Bạch truật","Chích can khương","Đảng sâm","Chích cam thảo","Chế phụ tử"]'),
    (N'SACH-NVH-HD-043', 159, 159, N'Chữa Ứ huyết', N'["Xuyên quy","Mang tiêu","Đào nhân","Quế chi","Xuyên khung","Bạch truật","Xích thược","Cam thảo"]'),
    (N'SACH-NVH-HD-044', 159, 159, N'Chữa bệnh Hoàng đản I', N'["Bạch truật","Trần bì","Nhân trần","Hương phụ","Chích cam thảo","Hoàng kỳ"]'),
    (N'SACH-NVH-HD-045', 159, 160, N'Chữa bệnh Hoàng đản II', N'["Cây cối xay","Chi tử","Nhân trần","Hạt Mã đề","Trần bì","Hương phụ (tứ chế)"]'),
    (N'SACH-NVH-HD-046', 160, 161, N'Dương hoàng đản', N'["Nhân trần","Bạch truật","Trần bì","Bán hạ chế","Bạch linh"]'),
    (N'SACH-NVH-HD-047', 161, 161, N'Âm hoàng đản', N'["Nhân trần","Quất hồng bì","Bào khương","Trạch tả","Bạch truật","Chỉ thực","Bán hạ chế","Thảo khấu","Bạch linh","Phụ tử chế","Gừng tươi"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-HD-%';
