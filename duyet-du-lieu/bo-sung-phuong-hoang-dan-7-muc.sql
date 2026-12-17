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
(N'SACH-NVH-HD-008', 151, 152, N'Nhân trần | Chi tử | Thạch cao', N'Phương 1. Nhân trần, Chi tử, Thạch cao. Sách ghi thêm phấn để xoa ngoài.
Phương 2. Chi tử, Chỉ thực, Đậu xị. Phần gia thêm: Cát căn, Cam thảo nướng.
Phương 3. Hạt củ cải, Nước cơm.'),
(N'SACH-NVH-HD-010', 152, 152, N'Rễ bươm bướm', N'Phương 1. Rễ bươm bướm.
Phương 2. Ốc nhồi. Phần ghi riêng: vỏ ốc nung, Rượu.
Phương 3. Hạt Đình lịch, Chi tử, Nhân trần, Hoàng cầm.
Phương 4. Hạt Đình lịch, Chi tử, Nhân trần, Cam thảo, Chỉ thực.
Phương 5. Trứng gà cả vỏ, Giấm.
Phương 6. Trứng gà, Gạo trần mễ.
Phương 7. Châu chàng, Phèn đen (có thể bỏ), Mề gà trống.'),
(N'SACH-NVH-HD-011', 152, 153, N'Rễ cây đào | Rượu', N'Phương 1. Rễ cây đào, Nước. Sách ghi Rượu dùng kèm.
Phương 2. Dây nho.
Phương 3. Rễ cỏ bấc, Rượu, Nước.
Phương 4. Gừng sống.
Phương 5. Gừng sống, Nhân trần.
Phương 6. Rễ Ý dĩ. Sách ghi một cách có Rượu.
Phương 7. Cuống dưa đá, Đinh hương.
Phương 8. Hạt Mã đề, Nước hoặc Nước cơm.'),
(N'SACH-NVH-HD-019', 154, 154, N'Rễ hoa hiên', N'Phương 1. Rễ hoa hiên.
Phương 2. Nhân trần, Dành dành, Ốc nhồi cả vỏ, Rượu.
Phương 3. Nhân trần, Rượu.'),
(N'SACH-NVH-HD-028', 155, 155, N'Thanh phàn | Đương quy | Rượu | Muội nồi | Hồ', N'Phương 1. Thanh phàn, Đương quy, Muội nồi, Rượu, Hồ.
Phương 2. Tạo phàn, Muội nồi, Ngũ bội tử, Mộc hương, Thần khúc, Rượu.'),
(N'SACH-NVH-HD-029', 155, 155, N'Nhân trần | Bạch tiền bì', N'Phương 1. Nhân trần, Bạch tiền bì.
Phương 2. Lòng trắng trứng gà. Sách ghi ngâm trứng với Rượu và Giấm.'),
(N'SACH-NVH-HD-031', 155, 155, N'Ma hoàng | Rượu nhạt', N'Thành phần chính. Ma hoàng.
Chất dùng kèm theo sách. Rượu nhạt hoặc Nước lá vào mùa xuân và mùa hè.');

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



