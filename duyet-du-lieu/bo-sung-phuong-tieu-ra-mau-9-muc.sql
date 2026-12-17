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
(N'SACH-NVH-TRM-011', 74, 74, N'Hạt mùi', N'Phương 1. Hạt mùi, Nước chín.
Phương 2. Địa phu tử hoặc Lá địa phu, Gạo tẻ.
Phương 3. Tóc rối, Hoa Mào gà, Lá Trắc bá, Rượu.
Phương 4. Hoa hòe, Hột Mã đề, Nước.'),
(N'SACH-NVH-TRM-014', 75, 75, N'Lá đơn tía', N'Phương 1. Lá đơn tía.
Phương 2. Cỏ sẹo gà, Gương sen, Vỏ cây vải, Tinh tre, Hồng hoa, Vỏ bưởi, Cỏ Bắc, Mộc thông, Mật ong.
Phương 3. Lá Ngải cứu, Đậu đen, Nước.'),
(N'SACH-NVH-TRM-017', 76, 76, N'Củ cải | Lá cải | Giấm lạt', N'Phương 1. Củ cải cả lá, Nước giếng, Giấm lạt.
Phương 2. Nhân hột đào, Nước cơm.
Phương 3. Vỏ củ cải, Lá sen, Nước cơm.
Phương 4. Tỏi mật, Hoàng liên, Nước cơm.
Phương 5. Dạ dày lợn, Hoa hòe, Giấm, Rượu, Nước. Sách ghi Rượu hoặc Nước cơm dùng kèm.
Phương 6. Chỉ xác, Da nhím, Tóc rối, Hoa hòe, Nước sắc rễ chanh.
Phương 7. Mai mực, Nước sắc Mộc tặc.
Phương 8. Nam tinh, Vôi đá dùng khi sao rồi bỏ, Hồ rượu, Rượu nhạt.
Phương 9. Cốt toái bổ, Rượu hoặc Nước cơm.'),
(N'SACH-NVH-TRM-020', 77, 77, N'Hoàng bá | Lòng trắng trứng gà | Rượu', N'Phương 1. Hoàng bá, Lòng trắng trứng gà, Nước, Rượu nóng.
Phương 2. Lá Trắc bá.'),
(N'SACH-NVH-TRM-023', 77, 77, N'Lá ngải cứu | Gừng sống', N'Phương 1. Lá Ngải cứu, Gừng sống, Nước. Sách ghi có thể gia Đậu đen.
Phương 2. Nốt sù sì trên cây dâu, Nước.'),
(N'SACH-NVH-TRM-025', 77, 78, N'Lá Trắc bá non | Hoa hòe | Mật', N'Phương 1. Lá Trắc bá non, Hoa hòe, Mật, Rượu ấm.
Phương 2. Lá Trắc bá, Hoa hòe, Bẹ mốc (Tông bì), Nước cơm.
Phương 3. Nhân quả Dành dành, Nước.
Phương 4. Hột hòe, Nhân quả Dành dành, Nước.
Phương 5. Hột hòe, Gương sen, Chỉ xác, Nước cơm. Sách ghi bỏ Nhân quả Dành dành.'),
(N'SACH-NVH-TRM-028', 78, 78, N'Quán chúng', N'Phương 1. Quán chúng, Nước cơm.
Phương 2. Quán chúng, Xạ hương, Nước cơm.'),
(N'SACH-NVH-TRM-033', 79, 79, N'Thổ chu | Giấm', N'Phương 1. Thổ chu, Giấm, Nước sôi.
Phương 2. Thương truật, Nước bồ kết.
Phương 3. Bạch chỉ, Hoa hòe, Chỉ xác, Nước mới múc hoặc Nước cơm.
Phương 4. Mộc hương, Hoàng liên, Ruột già lợn.'),
(N'SACH-NVH-TRM-042', 80, 80, N'Hoa mồng gà trắng | Tóc rối', N'Phương 1. Hoa mào gà trắng, Tóc rối.
Phương 2. Trắc bá diệp, Rượu.');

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



