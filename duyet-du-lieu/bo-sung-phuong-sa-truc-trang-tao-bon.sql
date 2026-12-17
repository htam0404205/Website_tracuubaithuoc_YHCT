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
(N'SACH-NVH-STT-002', 169, 170, N'Lá sen | Rượu', N'Phương 1. Lá sen, Rượu.
Phương 2. Bồ kết, Nước.
Phương 3. Hoa hòe, Nước.
Phương 4. Lá hẹ.
Phương 5. Ba ba (thịt, nước luộc và xương đầu được ghi riêng trong cùng cách).
Phương 6. Nhện, Dầu vừng.
Phương 7. Cỏ Hy thiêm, Giấm.
Phương 8. Củ gai, Nước, hoặc Cỏ Tháp bút.
Phương 9. Đất vách đàng đông lâu năm.
Phương 10. Hương phụ, Nụ hoa Kinh giới.
Phương 11. Bồ hoàng, Mỡ lợn.
Phương 12. Quả hòe, Hạt hòe, Tiết dê tươi, Rượu.
Phương 13. Xương bò, Nước.'),
(N'SACH-NVH-STT-003', 170, 170, N'Nước mài dao mổ lợn', N'Phương 1. Dao mổ lợn, Nước mài dao.
Phương 2. Rau sam, Chua me đất.
Phương 3. Thỏ ti tử, Lòng trắng trứng gà, hoặc Củ gai.'),
(N'SACH-NVH-STT-005', 170, 170, N'Xà sàng tử | Cam thảo', N'Phương 1. Xà sàng tử, Cam thảo, Nước đã đun sôi.
Phương 2. Khổ sâm, Ngũ bội tử, Đất vách lâu năm. Mộc tặc ghi ở phần bôi.'),
(N'SACH-NVH-STT-009', 170, 171, N'Củ càng gai', N'Phương 1. Củ càng gai, Nước.
Phương 2. Mộc tặc, Long cốt.
Phương 3. Rễ mơ lông, Hồ. Phần rửa: Ngũ bội tử, Bạch phàn, Nước.
Phương 4. Quả Bồ kết, Nước. Phần ghi sau: Vỏ cây Bồ kết, Váng sữa, Táo nhục, Nước cơm.
Phương 5. Nước trong của kim cương mài đá nam châm. Phần bôi ghi Nước mài sắt.'),
(N'SACH-NVH-TB-005', 163, 163, N'Hành trắng (cọng và rễ) | Nước mới múc | Cao da trâu | Mật', N'Phương 1. Hành trắng cả cọng và rễ, Nước, Cao da trâu, Mật.
Phương 2. Hạt Tía tô, Hạt Vừng, Nước, Gạo trắng.'),
(N'SACH-NVH-TB-006', 163, 163, N'Hành trắng (cọng và rễ) | Gừng sống | Đậu xị | Muối', N'Phương 1. Hành trắng cả cọng và rễ, Gừng sống, Đậu xị, Muối.
Phương 2. Quả Bồ kết.'),
(N'SACH-NVH-TB-011', 164, 164, N'Binh lang | Hành', N'Phương 1. Binh lang, Hành, Nước tiểu trẻ em.
Phương 2. Binh lang, Nước, Mật.'),
(N'SACH-NVH-TB-013', 164, 164, N'Củ rẻ quạt già', N'Phương 1. Củ rẻ quạt già, Nước.
Phương 2. Ô mai, Nước nóng.'),
(N'SACH-NVH-TB-023', 165, 165, N'Tật lê | Tạo giác | Mật hoặc váng sữa', N'Phương 1. Tật lê sao, Tạo giác, Mật hoặc Váng sữa. Nước trà hoặc Nước muối ghi dùng kèm.
Phương 2. Tạo giác. Sách ghi phương này bỏ Tật lê.'),
(N'SACH-NVH-TB-026', 165, 165, N'Mật | Bột Tạo giác', N'Phương 1. Mật, Bột Tạo giác.
Phương 2. Hành, Cuống lá dong.'),
(N'SACH-NVH-TB-034', 167, 168, N'Đại hoàng | Chỉ xác | Cam thảo', N'Nhóm đầu. Đại hoàng, Chỉ xác, Cam thảo.
Thừa khí thang. Đại hoàng, Hậu phác, Chỉ thực, Sinh khương.
Thừa khí dưỡng doanh thang. Thành phần của Thừa khí thang, gia Tri mẫu, Bạch thược, Đương quy, Sinh địa.');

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



