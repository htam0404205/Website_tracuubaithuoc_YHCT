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
(N'SACH-NVH-DD-065', 228, 228, N'Giấm', N'Cách 1. Giấm.
Cách 2. Nước đá.'),
(N'SACH-NVH-DD-072', 229, 232, N'Kinh giới | Bạc hà | Cây Cúc tần | Lá ké đầu ngựa | Cây vòi voi | Hạt Màn kinh tử | Củ gấu chế | Củ chóc | Vỏ rụt | Vỏ quít | Cam thảo dây', N'1. Phong thấp đàm. Kinh giới, Bạc hà, Cây Cúc tần, Lá ké đầu ngựa, Cây vòi voi, Hạt Mạn kinh tử, Củ gấu chế, Củ chóc (ngâm nước gừng, sao vàng sậm), Vỏ rụt, Vỏ quít, Cam thảo dây.
2. Can vị nhiệt. Cây lá Cối xay, Rau má, Cây Ích mẫu, Cỏ Mần trầu, Cây lá Bưởi bung, Cây Cúc tần hoặc Sài hồ, Lá và quả Dành dành.
Bột hạ nhiệt (nằm trong nhóm Can vị nhiệt). Bột sắn dây, Thạch cao, Hoạt thạch, Bột Cam thảo sống.
3. Đau đầu vì khí hư. Tây dương sâm hoặc Cát sâm, Hà thủ ô trắng, Vỏ sung, Hoài sơn, Thổ phục linh, Vỏ quít, Rễ cây lốt, Lá ngải, Rễ Bạch hoa xà, Lá Cam thảo nam.
4. Đau đầu vì huyết hư. Hà thủ ô đỏ, Thục địa, Sinh địa, Kê huyết đằng, Ích mẫu sao, Hương phụ chế, Ngải diệp sao, Cỏ nhọ nồi, Lá sim, Củ cà rốt, Đậu đen sao, Xuyên khung.
5. Đau đầu vì tâm, can tỳ thận suy. Thục địa, Hà thủ ô chế (đỏ và trắng, chế với nước đậu đen), Hoài sơn, Mẫu lệ nung, Lạc tiên, Lá vông, Dây Hà thủ ô, Thảo quyết minh, Táo nhân, Cúc hoa, Sa sâm, Vỏ lá hồng dại, Cây rau dệu tía, Bố chính sâm, Liên nhục, Long nhãn, Câu đằng, Cốt toái bổ, Ý dĩ sao, Thạch xương bồ, Nhân quả Trắc bá.'),
(N'SACH-NVH-DC-001', 249, 249, N'Khổ sâm | Mật chó vàng', N'Cách 1. Khổ sâm, Mật chó vàng.
Cách 2. Khổ sâm, Mật, Nước Bạc hà (sách gọi Thiên kim hoàn).
Dạng bột được nhắc ở cuối mục. Sách không ghi thêm vị.'),
(N'SACH-NVH-DC-014', 250, 250, N'Tứ vật thang | Thanh đại', N'Phương 1. Tứ vật thang, gia Thanh đại.
Phương 2. Tiêu dao, gia Tô mộc, Đào nhân, Viễn chí, Sinh địa, Hồng hoa.
Phương 3 (nhiệt quá). Tiểu sài hồ, gia Sinh địa.');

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



