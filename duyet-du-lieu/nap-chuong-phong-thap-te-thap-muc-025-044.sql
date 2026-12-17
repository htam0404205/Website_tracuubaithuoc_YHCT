IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-PTTT-024' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-PTTT-025', 271, 271, N'Phong thấp chạy đau các chỗ', N'["Keo da trâu","Nước gừng","Bột Nhũ hương"]'),
    (N'SACH-NVH-PTTT-026', 271, 271, N'Phong thấp co đau', N'["Ké đầu ngựa"]'),
    (N'SACH-NVH-PTTT-027', 271, 271, N'Chữa phong thấp, cước khí, đau các khớp xương, đầu nhức', N'["Thổ phục linh","Ô dược","Thục địa","Ngưu tất","Đương quy","Xích hoa xà","Rượu"]'),
    (N'SACH-NVH-PTTT-028', 271, 271, N'Phong thấp cước khí', N'["Hột Tía tô","Củ riềng ấm","Vỏ quất","Mật","Rượu"]'),
    (N'SACH-NVH-PTTT-029', 271, 271, N'Phong thấp IV', N'["Thục địa","Đương quy","Ngưu tất","Khương hoạt","Độc hoạt","Ý dĩ","Bạch phục linh","Tần giao","Tục đoạn","Tang ký sinh","Tùng tiết","Thương truật","Phòng phong","Thiên ma","Nhũ hương","Mộc dược","Đỗ trọng","Mộc qua","Trần bì","Bán hạ","Bạch thược","Ngũ gia bì","Xuyên khung","Cam thảo","Thảo ô","Xuyên ô","Xương ống chân hổ","Xích hoa xà","Bạch hoa xà","Đan sâm","Bạch truật","Tỳ giải","Hoàng bá","Quy bản","Hoàng kỳ","Rượu"]'),
    (N'SACH-NVH-PTTT-030', 271, 271, N'Tê dại chân tay, tê liệt – Cỏ Hy thiêm', N'["Cỏ Hy thiêm cành đỏ","Rượu","Mật ong"]'),
    (N'SACH-NVH-PTTT-031', 271, 271, N'Hỏa long cao', N'["Nhũ hương","Mộc dược","Gừng sống","Xạ hương","Quảng Ngưu tất"]'),
    (N'SACH-NVH-PTTT-032', 272, 272, N'Phong thấp đau các khớp xương và thân', N'["Sinh địa sao rượu","Đương quy","Bạch thược","Xuyên khung","Khương hoạt","Tần giao","Hoàng cầm","Hồng hoa"]'),
    (N'SACH-NVH-PTTT-033', 272, 272, N'Phong và thấp cùng xâm nhập vào cơ thể, khớp xương đau nhức', N'["Khương hoạt","Thăng ma","Bán hạ","Thương truật","Phòng kỷ","Uy linh tiên","Bạch truật","Xuyên khung","Đương quy","Phục linh","Trạch tả"]'),
    (N'SACH-NVH-PTTT-034', 272, 272, N'Chữa đau xương', N'["Củ Khúc khắc","Rễ Cúc tần","Rễ Vú bò lá sẻ","Rượu"]'),
    (N'SACH-NVH-PTTT-035', 272, 272, N'Chữa thấp khớp I', N'["Hạt Cốt khí nướng","Rượu"]'),
    (N'SACH-NVH-PTTT-036', 272, 272, N'Chữa thấp khớp II', N'["Hy thiêm (cành và lá)"]'),
    (N'SACH-NVH-PTTT-037', 272, 273, N'Chữa thấp khớp cấp và mạn tính', N'["Rễ cây trứng cuốc","Rễ cây Bồ công anh"]'),
    (N'SACH-NVH-PTTT-038', 273, 273, N'Chữa tê thấp', N'["Củ Cẩm địa la","Bồ kết","Rượu"]'),
    (N'SACH-NVH-PTTT-039', 273, 273, N'Chữa đau các khớp tay chân', N'["Tang ký sinh","Cây vòi voi","Cành dâu","Rễ cây mắc cỡ","Rễ cỏ xước","Tỳ giải","Ngũ gia bì"]'),
    (N'SACH-NVH-PTTT-040', 273, 273, N'Chữa đau các khớp xương, đau lưng', N'["Cẩu tích","Củ cốt khí","Rễ cỏ xước","Uy linh tiên","Rễ cây tứ quý","Tang ký sinh","Tùng tiết"]'),
    (N'SACH-NVH-PTTT-041', 273, 273, N'Chữa đau gân xương tê bại', N'["Củ cốt khí","Rễ cây si","Dây đau xương","Rễ cỏ xước","Vỏ trút","Quế chi","Kê huyết đằng","Rượu"]'),
    (N'SACH-NVH-PTTT-042', 273, 273, N'Chữa đau khớp xương, sưng, ngứa', N'["Hy thiêm","Thương nhĩ tử","Thổ phục linh","Hà thủ ô","Quán chúng","Thiên niên kiện","Rượu"]'),
    (N'SACH-NVH-PTTT-043', 274, 274, N'Chữa bán thân bất toại (tê bại một bên)', N'["Rễ cây ráng (vương tôn)","Rễ rung rúc (nam đằng)","Dây chìa vôi (bạch phấn đằng)","Rễ bươm bướm (hồ điệp căn)","Rễ bưởi bung (cát bối)","Rễ cỏ xước (ngưu tất)","Vảy trắng (bạch đồng nữ) hoặc Vảy đỏ (xích đồng nam)","Rượu"]'),
    (N'SACH-NVH-PTTT-044', 274, 274, N'Bài thuốc Vân Đình chữa thấp khớp mạn tính ở trẻ em', N'["Rễ tầm xuân","Gừng tươi","Củ khúc khắc","Rễ độc lực","Rễ bưởi bung","Rễ lá lốt","Cây cối xay","Hạt Thầu dầu tía","Cây kim ngân"]');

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
