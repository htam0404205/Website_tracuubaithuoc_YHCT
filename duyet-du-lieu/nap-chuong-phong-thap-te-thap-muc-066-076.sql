IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-PTTT-065' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-PTTT-066', 280, 280, N'Thấp khớp cấp', N'["Hoàng cầm","Bạch thược","Chi tử","Bạch truật","Cam thảo","Chỉ xác","Hoạt thạch","Đại hoàng","Thạch cao","Xuyên quy","Phòng phong","Kim ngân hoa","Kinh giới","Sinh địa","Bạch chỉ","Cát cánh","Tế tân"]'),
    (N'SACH-NVH-PTTT-067', 280, 280, N'Tê thấp (tê ít buồn nhiều)', N'["Rễ cây rung rúc","Tang ký sinh","Bươm bướm","Dây ruột gà","Rễ ô dược","Kim ngân đằng","Rễ bưởi bung","Cây chân chim","Dành dành","Mỏ trắng"]'),
    (N'SACH-NVH-PTTT-068', 280, 280, N'Tê thấp, lâu ngày có chỗ bấm không đau', N'["Rễ bạc thau","Mỏ đỏ","Bưởi bung","Bạc hà","Rung rúc","Nụ áo","Chỉ thiên","Mỏ trắng","Lá Mần tươi","Roi ngựa","Rễ cỏ xước","Quy vĩ"]'),
    (N'SACH-NVH-PTTT-069', 280, 281, N'Hàn thấp, mình mẩy chân tay đau nhức, tê bì', N'["Cây bồ đề","Hồi hương","Sơn thù","Cây vòi voi","Thiên niên kiện","Quế chi","Cốt khí căn","Rễ cỏ xước","Huyết giác","Dây đau xương","Rượu"]'),
    (N'SACH-NVH-PTTT-070', 281, 281, N'Đau khớp, lưng đau, cổ đau, mắt cá đau, mỏi mệt, đau xương, đau mình', N'["Hoài sơn","Ngũ gia bì","Khiếm thực","Vòi voi","Tỳ giải","Rễ cây si","Lá đơn (gối hạc)","Huyết giác","Cẩu tích","Hà thủ ô","Thiên niên kiện"]'),
    (N'SACH-NVH-PTTT-071', 281, 281, N'Tê thấp III', N'["Rễ rung rúc","Ngưu tất","Dây bạc thau","Nụ áo","Rễ bưởi bung","Rễ đồng nữ","Rễ cỏ chỉ","Rễ đồng nam","Cây cứt lợn","Quy vĩ","Mã tiền thảo","Mần tươi"]'),
    (N'SACH-NVH-PTTT-072', 281, 281, N'Tê thấp IV', N'["Cây cứt lợn","Cây cỏ xước","Cây bưởi bung","Thạch xương bồ","Tang ký sinh"]'),
    (N'SACH-NVH-PTTT-073', 281, 282, N'Tê thấp, thấp khớp, đau xương sống, tê bì', N'["Hoàng nàn","Huyết giác","Thiên niên kiện","Trần bì","Gỗ mộc the (gỗ thơm)","Gạo"]'),
    (N'SACH-NVH-PTTT-074', 282, 284, N'Thấp khớp VI', N'["Trinh nữ","Lá lốt"]'),
    (N'SACH-NVH-PTTT-075', 284, 284, N'Phong thấp (3 đời)', N'["Củ cốt khí","Trắc bách tử","Ngân sài hồ","Dây đau xương","Hy thiêm thảo","Quế tâm","Thiên niên kiện","Bạch truật","Ngải cứu","Rượu"]'),
    (N'SACH-NVH-PTTT-076', 284, 284, N'Phong thấp V', N'["Hy thiêm thảo","Thương nhĩ tử","Thổ phục linh","Hà thủ ô","Cây vòi voi","Quán chúng","Thiên niên kiện","Rượu"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-PTTT-%';
