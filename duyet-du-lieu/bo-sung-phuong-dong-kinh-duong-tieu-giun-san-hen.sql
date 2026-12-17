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
(N'SACH-NVH-DK-014', 236, 236, N'Thanh mông thạch | Diêm tiêu | Nước Bạc hà | Mật ong sống', N'Nhóm ghi đầu mục. Thanh mông thạch, Diêm tiêu.
Phần cấp kinh có đờm nhiệt. Nước Bạc hà, Mật ong sống.
Phần mạn kinh do tỳ hư. Mộc hương, Hoa hòe, Mật đun chín.'),
(N'SACH-NVH-DT-002', 216, 216, N'Phá cố chỉ', N'Phương 1. Phá cố chỉ, Nước.
Phương 2. Huỳnh kỳ, Gà giò.
Phương 3. Gan gà trống, Cật gà trống.'),
(N'SACH-NVH-DT-008', 217, 217, N'Ô mai | Giấm | Nước rau sam', N'Nhóm 1. Ô mai, Giấm, Nước rau sam.
Nhóm 2. Rau trai tía, Nước dừa tươi. Phần gia thêm khi tiểu ra máu: Cỏ mực.'),
(N'SACH-NVH-DT-018', 218, 218, N'Xuyên tâm liên tươi | Nước', N'Phương 1. Xuyên tâm liên tươi, Nước.
Phương 2. Lá cây dương tươi.'),
(N'SACH-NVH-GS-001', 172, 172, N'Chuối chín | Hột | Muối', N'Phương 1. Chuối chín, «hột» (sách không ghi rõ tên), Muối.
Phương 2. Tiểu hồi, Bông cỏ, Sử quân, Cam thảo.'),
(N'SACH-NVH-GS-011', 173, 173, N'Cá lạt', N'Phương 1. Cá lạt.
Phương 2. Cỏ nụ áo, Mật.'),
(N'SACH-NVH-GS-014', 174, 174, N'Hạt ngút', N'Phương 1. Hạt ngút, Nước. Sách ghi kèm thịt nướng trước và cháo sau.
Phương 2. Rễ lựu, Hạt cau khô. Sách ghi kèm thịt lợn nướng.'),
(N'SACH-NVH-GS-015', 174, 174, N'Hạt cau khô | Vỏ cau', N'Phương 1. Hạt cau khô, Vỏ cau, Nước.
Phương 2. Vỏ trắng cành dâu, Nước.
Phương 3. Rau sam, Nước, Muối, Giấm.'),
(N'SACH-NVH-GS-016', 174, 174, N'Lá ngải cứu', N'Phương 1. Lá Ngải cứu, Nước.
Phương 2. Rễ Ý dĩ.
Phương 3. Lá Ngải tươi. Sách ghi kèm thịt nướng.
Phương 4. Hạt cau khô, Rượu.
Phương 5. Hạt Cà dại, Mật.
Phương 6. Mộc nhĩ cây hòe, Nước nóng.'),
(N'SACH-NVH-GS-021', 175, 175, N'Binh lang | Vỏ cau', N'Phương 1. Binh lang, Vỏ cau, Nước. Sách ghi có thể gia Thạch lựu bì.
Phương 2. Tổ ong, Rượu.'),
(N'SACH-NVH-HS-033', 23, 23, N'Rau Tần dày lá | Lá sống đời | Đường phèn', N'Nhóm chính. Rau Tần dày lá, Lá sống đời, Đường phèn.
Phần sách ghi riêng cho người già. Hột gà, Nước tiểu trẻ em.');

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



