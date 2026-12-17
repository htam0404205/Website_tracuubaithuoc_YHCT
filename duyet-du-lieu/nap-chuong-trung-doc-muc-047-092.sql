IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-TD-046' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-TD-047', 192, 192, N'Ăn phải thịt trâu, ngựa chết toi mà trúng độc', N'["Cam thảo","Rượu"]'),
    (N'SACH-NVH-TD-048', 192, 192, N'Ăn cá thịt rau mà trúng độc', N'["Khổ sâm","Giấm"]'),
    (N'SACH-NVH-TD-049', 192, 192, N'Hết thảy những chứng trúng độc vì ăn', N'["Sa nhân"]'),
    (N'SACH-NVH-TD-050', 192, 192, N'Ăn cua trúng độc', N'["Tử tô"]'),
    (N'SACH-NVH-TD-051', 192, 192, N'Ăn uống rượu trúng độc và trúng độc của cá', N'["Đậu tương"]'),
    (N'SACH-NVH-TD-052', 192, 192, N'Ăn trứng gà trúng độc', N'["Giấm"]'),
    (N'SACH-NVH-TD-053', 192, 192, N'Ăn phải những thịt chết toi trúng độc', N'["Hoàng bá"]'),
    (N'SACH-NVH-TD-054', 192, 192, N'Trúng độc các loại trùng, vì ăn nhầm phải chất độc mà phát ra', N'["Phèn chua","Chè khô"]'),
    (N'SACH-NVH-TD-055', 192, 192, N'Tả trùng hoàn', N'["Rễ cây Thương lục","Hồ","Nước chè"]'),
    (N'SACH-NVH-TD-056', 192, 192, N'Trúng phải độc còn ngờ chưa rõ', N'["Cam thảo"]'),
    (N'SACH-NVH-TD-057', 192, 193, N'Trúng phải độc', N'["Củ chuối tiêu","Lá chàm"]'),
    (N'SACH-NVH-TD-058', 193, 193, N'Trúng độc rồi bị ho, giống như lao', N'["Rễ ý dĩ","Nhân sâm","Đậu xanh","Tô mộc (gỗ mun)","Mật"]'),
    (N'SACH-NVH-TD-059', 193, 193, N'Trúng phải thuốc độc', N'["Rễ cây gạo","Cam thảo"]'),
    (N'SACH-NVH-TD-060', 193, 193, N'Chữa bị trúng thuốc độc', N'["Phòng phong","Kinh giới","Kim ngân","Xích thược","Quy vĩ","Liên kiều","Chi tử","Thiên hoa phấn","Chích cam thảo","Xuyên sơn giáp"]'),
    (N'SACH-NVH-TD-061', 193, 193, N'Giải thuốc bùa yêu', N'["Trầm hương","Bạch đàn","Đinh hương","Mộc hương","Cam thảo","Quế chi","Hồi hương","Phụ tử","Bạch tiền bì","Nước khúc khắc"]'),
    (N'SACH-NVH-TD-062', 193, 193, N'Trúng thuốc độc hoặc thức ăn độc', N'["Bản lam căn","Quán chúng","Thanh đại","Cam thảo","Cơm"]'),
    (N'SACH-NVH-TD-063', 193, 193, N'Ăn phải chất độc của các loại cá', N'["Cỏ roi ngựa","Rượu"]'),
    (N'SACH-NVH-TD-064', 193, 193, N'Chữa mọi thứ thuốc độc, thức ăn độc', N'["Hoàng liên","Đậu đen","Cam thảo"]'),
    (N'SACH-NVH-TD-065', 193, 194, N'Giải các thứ thuốc độc, thức ăn độc và độc của Ba đậu', N'["Nước rễ chàm","Đường cát"]'),
    (N'SACH-NVH-TD-066', 194, 194, N'Chữa chứng ăn phải độc, thịt súc vật chết toi', N'["Hoàng bá"]'),
    (N'SACH-NVH-TD-067', 194, 194, N'Độc phát ra ở gan bàn tay, gan bàn chân', N'["Muối","Hạt tiêu","Giấm"]'),
    (N'SACH-NVH-TD-068', 194, 194, N'Phương kinh nghiệm để bao vây độc', N'["Đại hoàng","Phù dung","Xích thược","Lòng trắng trứng gà","Thục địa","Bối mẫu","Sơn dược","Gai bồ kết","Thiên hùng","Vẩy tê tê","Cam thảo","Liên kiều","Kim ngân"]'),
    (N'SACH-NVH-TD-069', 194, 194, N'Trúng phải tên độc và mũi nhọn', N'["Bạch chỉ","Hùng hoàng"]'),
    (N'SACH-NVH-TD-070', 194, 194, N'Đi nơi xa, ngã nước và uống phải thuốc độc', N'["Phèn chua sống","Cam thảo sống"]'),
    (N'SACH-NVH-TD-071', 194, 194, N'Thuốc giải các thứ độc', N'["Mộc hương","Đại hoàng","Rượu","Mủ cây xương rồng"]'),
    (N'SACH-NVH-TD-072', 194, 194, N'Trúng hơi độc, ngực bụng đau nhức', N'["Cát cánh","Gừng sống"]'),
    (N'SACH-NVH-TD-073', 194, 194, N'Độc nắng sinh ra tiêu chảy, kiết lỵ hoặc sốt rét', N'["Hùng hoàng","Nước Cam thảo"]'),
    (N'SACH-NVH-TD-074', 194, 194, N'Trúng phải cổ độc', N'["Cam thảo"]'),
    (N'SACH-NVH-TD-075', 194, 194, N'Trúng thực I', N'["Gừng cay","Trà lá","Trần bì"]'),
    (N'SACH-NVH-TD-076', 194, 195, N'Trúng thực II', N'["Vỏ cây vông đồng"]'),
    (N'SACH-NVH-TD-077', 195, 195, N'Ăn trúng mật cóc', N'["Lá khổ qua"]'),
    (N'SACH-NVH-TD-078', 195, 195, N'Uống rượu lỡ say I', N'["Gà ác sống","Muối"]'),
    (N'SACH-NVH-TD-079', 195, 195, N'Uống rượu lỡ say II', N'["Trái tràm khô","Nước"]'),
    (N'SACH-NVH-TD-080', 195, 195, N'Uống rượu lỡ say III', N'["Thiềng liềng"]'),
    (N'SACH-NVH-TD-081', 195, 195, N'Uống rượu lỡ say IV', N'["Miếng chì","Nước lạnh"]'),
    (N'SACH-NVH-TD-082', 195, 195, N'Uống nhầm á phiện, giấm I', N'["Bông gòn","Nước"]'),
    (N'SACH-NVH-TD-083', 195, 195, N'Uống nhầm á phiện, giấm II', N'["Rau muống","Nước","Muối"]'),
    (N'SACH-NVH-TD-084', 196, 196, N'Uống nhầm á phiện', N'["Lòng trắng trứng gà","Nước"]'),
    (N'SACH-NVH-TD-085', 196, 196, N'Uống nhầm á phiện, giấm III', N'["Bông vải","Muối đen","Nước lạnh"]'),
    (N'SACH-NVH-TD-086', 196, 196, N'Uống nhầm á phiện, giấm IV', N'["Đường trắng","Nước lạnh"]'),
    (N'SACH-NVH-TD-087', 196, 196, N'Uống nhầm Ba đậu', N'["Cháo trắng"]'),
    (N'SACH-NVH-TD-088', 196, 196, N'Uống nhầm á phiện, giấm V', N'["Lá chuối lá ta"]'),
    (N'SACH-NVH-TD-089', 196, 197, N'Uống nhầm nước độc', N'["Đương qui","Bạch thược","Sơn tra","Giới tử","Xa tiền","Cam thảo","Binh lang","Hùng hoàng"]'),
    (N'SACH-NVH-TD-090', 197, 197, N'Trúng nấm độc', N'["Bột sắn dây","Nước"]'),
    (N'SACH-NVH-TD-091', 197, 197, N'Ăn nhầm trứng cóc', N'["Mồ hôi trên lưng","Nước sôi"]'),
    (N'SACH-NVH-TD-092', 197, 197, N'Giải độc chung chung', N'["Mộng dừa"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-TD-%';
