IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.VanBanNguon
    WHERE LoaiNguon = 'SACH' AND TenVanBan = N'Toa thuốc Đông y cổ truyền Việt Nam');
IF @Sach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-XGCT-016' AND MaVanBan = @Sach)
    THROW 50002, 'The chapter pilot is missing.', 1;

DECLARE @Mau TABLE (Ma nvarchar(40) PRIMARY KEY, TrangDau int, TrangCuoi int, Ten nvarchar(300), ThanhPhan nvarchar(max));
INSERT @Mau VALUES
    (N'SACH-NVH-LGM-001', 143, 143, N'Lợi gan mật I', N'["Mật lợn - mật bò","Nghệ khô","Dung dịch phèn chua bão hòa"]'),
    (N'SACH-NVH-LGM-002', 143, 143, N'Đởm hoàn trẻ em', N'["Sinh địa","Đại hoàng","Thiên hoa phấn","Nhân trần","Thổ phục linh","Chi tử","Cam thảo"]'),
    (N'SACH-NVH-LGM-003', 143, 144, N'Khí thũng: Do suy gan hoặc xơ gan nhẹ sau khi bị viêm gan siêu vi', N'["Bạch linh","Sài hồ","Bạch truật","Bạc hà","Bạch thược","Xuyên quy","Thanh bì","Chỉ xác","Hương phụ","Nhân trần","Gừng tươi","Chi tử","Đại táo"]'),
    (N'SACH-NVH-LGM-004', 144, 144, N'Gan (xơ gan, vàng da, đau gan)', N'["Mật bò","Mật lợn","Hoàng liên","Địa long tươi","Lá tre tươi","Ngũ gia bì","Trần bì"]'),
    (N'SACH-NVH-LGM-005', 144, 144, N'Bình can tán', N'["Lá chanh","Lá gai","Phèn phi"]'),
    (N'SACH-NVH-LGM-006', 144, 145, N'Lợi gan mật II', N'["Mật lợn","Ngải cứu tươi","Nghệ vàng tươi"]'),
    (N'SACH-NVH-LGM-007', 145, 145, N'Lợi gan mật III', N'["Lá chanh","Rễ mắc cỡ","Lá gai","Phèn phi","Tinh tre"]'),
    (N'SACH-NVH-LGM-008', 145, 145, N'Viêm gan mãn tính', N'["Hoàng bá","Chỉ thực","Chi tử","Bạch tật lê","Nhân trần","Thanh bì","Đại hoàng","Trúc nhự","Hương phụ"]'),
    (N'SACH-NVH-LGM-009', 145, 145, N'Đau vàng gan', N'["Vỏ quả dứa","Chó đẻ răng cưa"]'),
    (N'SACH-NVH-LGM-010', 145, 145, N'Viêm gan I', N'["Cây cỏ sữa","Cây lá cối xay và quả","Râu ngô","Cây lá bưởi bung"]'),
    (N'SACH-NVH-LGM-011', 145, 146, N'Chữa viêm gan mạn tính (Âm hoàng)', N'["Hoa hạt Mã đề","Ốc bươu","Rau má tươi","Gan heo tươi","Rễ cây chó đẻ","Rễ dền gai","Cỏ mực"]'),
    (N'SACH-NVH-LGM-012', 146, 146, N'Chữa bệnh sỏi mật', N'["Kim tiền thảo","Củ gấu","Màng trong mề gà","Hải tảo","Dái nghệ vàng","Vẩy tê tê","Rau má tươi","Rễ cỏ xước","Hoạt thạch"]'),
    (N'SACH-NVH-LGM-013', 146, 146, N'Chữa viêm gan (Dương hoàng)', N'["Nhân trần","Hạt dành dành","Vỏ đại"]'),
    (N'SACH-NVH-LGM-014', 146, 147, N'Đau tim - da vàng - mặt vàng - trống ngực đập', N'["Đan sâm","Tục đoạn","Bách hợp","Cẩu tích","Ngọc trúc","Nam Mộc hương","Bạch thược","Cam thảo","Bạch giới tử","Quế"]'),
    (N'SACH-NVH-LGM-015', 147, 147, N'Viêm gan II', N'["Nghệ","Hương phụ","Nước Nhân trần"]'),
    (N'SACH-NVH-LGM-016', 147, 147, N'Lợi gan', N'["Chó đẻ răng cưa","Ốc bươu","Dứa","Gan"]'),
    (N'SACH-NVH-LGM-017', 147, 147, N'Chứng gan nóng', N'["Lá cỏ xước (Ngưu tất) tươi","Nước dừa tươi"]'),
    (N'SACH-NVH-LGM-018', 147, 147, N'Yếu gan', N'["Cây và rễ cỏ may","Gan bò tươi"]'),
    (N'SACH-NVH-LGM-019', 147, 147, N'Sưng gan xanh mét', N'["Rau đắng biển"]');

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
SELECT COUNT(*) AS ToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @Sach AND MaBaiThuoc LIKE 'SACH-NVH-LGM-%';
