IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'Use the 8082 test database YHCT_ThuSach.', 1;
SET NOCOUNT ON;
SET XACT_ABORT ON;
BEGIN TRANSACTION;

DECLARE @DoiChieu TABLE (
    Ma nvarchar(40) PRIMARY KEY,
    TrangDau int NOT NULL,
    TrangCuoi int NOT NULL,
    ThanhPhanCu nvarchar(max) NOT NULL,
    CacPhuong nvarchar(max) NOT NULL
);

INSERT @DoiChieu VALUES
(N'SACH-NVH-TD-027', 189, 189, N'Bột đậu xanh | Hàn thủy thạch | Rễ chàm', N'Phương 1. Bột đậu xanh, Hàn thủy thạch, Nước cốt rễ chàm.
Phương 2. Bột nghệ, Nước lạnh, Mật.
Phương 3. Dầu vừng.
Phương 4. Tro rơm lúa nếp, Nước, Thanh đại.'),
(N'SACH-NVH-TD-028', 190, 190, N'Đậu đen', N'Phương 1. Đậu đen, Nước.
Phương 2. Vỏ bí đao.
Phương 3. Bột đậu xanh, Nước.'),
(N'SACH-NVH-TD-040', 191, 191, N'Đậu nành vàng | Muối', N'Phương 1. Đậu nành vàng, Nước, Muối.
Phương 2. Ốc đá (Thạch loa).'),
(N'SACH-NVH-TD-042', 191, 191, N'Thạch cao | Cam thảo | Thiên trúc hoàng | Long não | Nước cơm nếp | Nước mật', N'Phương 1. Thạch cao, Cam thảo, Thiên trúc hoàng, Long não, Nước cơm nếp, Nước mật.
Phương 2. Hoàng liên, Đậu đen, Cam thảo.'),
(N'SACH-NVH-TD-046', 191, 191, N'Bằng sa | Cam thảo | Dầu vừng', N'Phương 1. Bằng sa, Cam thảo, Dầu vừng.
Phương 2. Hùng hoàng, Thanh đại, Nước mới gánh.'),
(N'SACH-NVH-TD-056', 192, 192, N'Cam thảo', N'Cách ghi đầu mục. Cam thảo.
Cách ghi sau chữ «Hoặc». Nước lắng trong và Đờm. Đây là cách thử được chép trong sách.'),
(N'SACH-NVH-TD-060', 193, 193, N'Phòng phong | Kinh giới | Kim ngân | Xích thược | Quy vĩ | Liên kiều | Chi tử | Thiên hoa phấn | Chích cam thảo | Xuyên sơn giáp', N'Phương 1. Phòng phong, Kinh giới, Kim ngân, Xích thược, Quy vĩ, Liên kiều, Chi tử, Thiên hoa phấn, Chích cam thảo, Xuyên sơn giáp.
Phương 2. Đinh hương, Rễ Thanh táo.'),
(N'SACH-NVH-TD-063', 193, 193, N'Cỏ roi ngựa | Rượu', N'Phương 1. Cỏ roi ngựa, Rượu.
Phương 2. Hoàng liên, Đậu đen, Cam thảo.'),
(N'SACH-NVH-TD-065', 193, 194, N'Nước rễ chàm | Đường cát', N'Phương 1. Nước rễ chàm, Đường cát.
Phương 2. Hoàng liên, Đậu nành, hoặc Xương bồ.
Phương 3. Hàn thủy thạch, Nước.'),
(N'SACH-NVH-TD-076', 194, 195, N'Vỏ cây vông đồng', N'Phương 1. Vỏ cây Vông đồng.
Phương 2. Muối hột rang, Nước. Phần ghi thêm: Rễ lục bình như một lựa chọn riêng.
Phương 3. Gừng, Lá tía tô.'),
(N'SACH-NVH-TD-091', 197, 197, N'Mồ hôi trên lưng | Nước sôi', N'Phương 1. Mồ hôi cạo trên lưng, Nước sôi.
Phương 2. Lòng trắng trứng vịt. Sách nhắc Lông gà hoặc Lông vịt ở phần thao tác.'),
(N'SACH-NVH-TD-092', 197, 197, N'Mộng dừa', N'Phương 1. Mộng dừa.
Phương 2. Rau muống, Hột gà sống.');

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-PTTT-076');
IF @Sach IS NULL OR EXISTS (
    SELECT 1
    FROM @DoiChieu d
    LEFT JOIN dbo.BaiThuoc b WITH (UPDLOCK, HOLDLOCK)
      ON b.MaBaiThuoc = d.Ma AND b.MaVanBan = @Sach
     AND b.TrangBatDau = d.TrangDau AND b.TrangKetThuc = d.TrangCuoi
     AND b.ThanhPhanNguyenVan IN (d.ThanhPhanCu, d.CacPhuong)
    WHERE b.MaBaiThuoc IS NULL
)
    THROW 50002, 'A target record changed since reconciliation.', 1;

UPDATE b
SET ThanhPhanNguyenVan = d.CacPhuong, NgayCapNhat = SYSUTCDATETIME()
FROM dbo.BaiThuoc b
JOIN @DoiChieu d ON d.Ma = b.MaBaiThuoc
WHERE b.MaVanBan = @Sach AND b.ThanhPhanNguyenVan = d.ThanhPhanCu;

SELECT @@ROWCOUNT AS BaiDaCapNhat;
COMMIT TRANSACTION;

SELECT b.MaBaiThuocDungChung, b.MaBaiThuoc, b.TenBaiThuoc
FROM dbo.BaiThuoc b
JOIN @DoiChieu d ON d.Ma = b.MaBaiThuoc
ORDER BY b.TrangBatDau, b.MaBaiThuoc;



