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
(N'SACH-NVH-TK-002', 198, 199, N'Bông bụp | Rễ dâu', N'Phương 1. Bông bụp, Rễ dâu, Nước.
Phương 2. Nước vo gạo nếp.
Phương 3. Nước ươm tơ.
Phương 4. Nước trụng gà trống, phần lắng trong.'),
(N'SACH-NVH-TK-003', 199, 200, N'Bèo ván tía | Thiên hoa phấn | Sữa người | Nước cơm', N'Phương 1. Bèo ván tía phơi khô, Thiên hoa phấn, Sữa người, Nước cơm.
Phương 2. Bèo ván tía tươi.
Phương 3. Hạt Ý dĩ, Gạo tẻ.
Phương 4. Củ Kim cang dại, Ô mai, Nước.
Phương 5. Lá hẹ, Muối hoặc Tương.
Phương 6. Bí đao.
Phương 7. Đậu xị.
Phương 8. Đậu xị, Ô mai.
Phương 9. Cháo đậu xanh.
Phương 10. Đậu đen, Mật bò.
Phương 11. Củ cải già, Nước thịt lợn. Sách còn ghi cách dùng Củ cải tươi.
Phương 12. Gừng tươi phơi khô, Mật cá diếc, Nước cơm hoặc Cơm.
Phương 13. Nước măng tre, Gừng.
Phương 14. Rễ tầm xuân.
Phương 15. Cá diếc, Lá chè.
Phương 16. Ốc nhồi, Nước ngâm.
Phương 17. Gạo nếp, Ốc nhồi.
Phương 18. Dạ dày lợn đực, Đậu xị, Nước.'),
(N'SACH-NVH-TK-004', 200, 200, N'Củ sắn dây', N'Phương 1. Củ sắn dây, Nước.
Phương 2. Ngó sen tươi, Mật ong.
Phương 3. Sữa người, Mật ong.'),
(N'SACH-NVH-TK-005', 200, 200, N'Củ chuối', N'Phương 1. Củ chuối.
Phương 2. Ô mai nhục, Đậu xị, Nước.'),
(N'SACH-NVH-TK-006', 200, 200, N'Hạt tía tô | Hạt củ cải', N'Phương 1. Hạt tía tô, Hạt củ cải.
Phương 2. Vỏ trắng rễ dâu.'),
(N'SACH-NVH-TK-011', 201, 201, N'Địa tương', N'Phương 1. Địa tương (phần nước lắng trong theo mô tả trong sách).
Phương 2. Hoàng đơn, Nước mới múc. Sách ghi Cháo kiều mạch ở phần dùng kèm.'),
(N'SACH-NVH-TK-012', 201, 201, N'Hoàng liên | Mật', N'Phương 1. Hoàng liên, Mật.
Phương 2. Hoàng liên, Rượu.
Phần tiêu khát lâu năm, phương 1. Hương phụ, Bạch phục linh, Nước cơm.
Phần tiêu khát lâu năm, phương 2. Hạt tía tô, Nước sắc vỏ dâu.');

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



