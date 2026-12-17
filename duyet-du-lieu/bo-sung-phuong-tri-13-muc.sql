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
(N'SACH-NVH-TRI-006', 179, 179, N'Xuyên sơn giáp | Nhục đậu khấu | Nước cơm', N'Phương 1. Xuyên sơn giáp, Nhục đậu khấu, Nước cơm. Sách ghi gia Da nhím khi hư nhược.
Phương 2. Xuyên sơn giáp (vảy chỗ cuống đuôi), Xạ hương, Nước trà.'),
(N'SACH-NVH-TRI-008', 179, 179, N'Ích mẫu tươi', N'Phương 1. Ích mẫu tươi.
Phương 2. Lá Ké đầu ngựa, Nước.
Phương 3. Tro rơm lúa nếp, Nước nóng.
Phương 4. Đậu đỏ, Giấm, Rượu.
Phương 5. Củ Kim cang, Củ Ráng bay, Rượu.
Phương 6. Hành trắng, Nước, hoặc Chua me đất, Nước.'),
(N'SACH-NVH-TRI-010', 180, 180, N'Mộc nhĩ cây dâu | Đậu đỏ', N'Phương 1. Mộc nhĩ cây dâu. Đậu đỏ ghi ở phần dùng ngoài.
Phương 2. Mộc nhĩ cây hòe, Rượu.'),
(N'SACH-NVH-TRI-012', 180, 180, N'Lá Trắc bá | Muối', N'Phương 1. Lá Trắc bá tươi, Muối rang.
Phương 2. Lá Trắc bá, Phèn chua, Tro cước bẹ móc, Hoa hòe, Rượu.'),
(N'SACH-NVH-TRI-013', 180, 180, N'Nghể răm', N'Phương 1. Nghể răm, Nước. Lá chuối dùng để bịt nồi.
Phương 2. Quả Trấp, Ba đậu, Giấm. Nước hoa hòe ghi riêng ở phần rửa.'),
(N'SACH-NVH-TRI-015', 181, 181, N'Rết to đầu đỏ chân | Dầu vừng | Ngũ bội tử', N'Phương 1. Rết đầu đỏ, Dầu vừng, Ngũ bội tử.
Phương 2. Biển súc. Sách ghi có thể trộn với bột.
Phương 3. Quả trấp, hoặc Chỉ xác và Nước.
Phương 4. Rau giấp cá, Nước.
Phương 5. Lá hẹ.
Phương 6. Lá hẹ, Nước. Lá chuối dùng để bịt nồi. Phần dùng sau: Mật ngỗng, Bạch chỉ.
Phương 7. Vỏ trứng tằm đã nở, Rượu. Phần dùng ngoài: Nhện hùm, Hoa Kim ngân.
Phương 8. Cọng Thài lài, Nước thuốc bột ghi ở dòng trên. Có cách dùng Quả cà hoặc Rễ cà, kèm Băng phiến khi dùng Quả cà.
Phương 9. Nghệ, Nước.
Phương 10. Hạt Giần sàng, Nước.
Phương 11. Hạt vừng, Nước.
Phương 12. Kinh giới, Nước.
Phương 13. Mật trăn, Dầu vừng.
Phương 14. Bí đao, Nước.
Phương 15. Xương lươn.
Phương 16. Bầu đắng.'),
(N'SACH-NVH-TRI-017', 182, 182, N'Hạt mùi | Rượu', N'Phương 1. Hạt mùi, Rượu.
Phương 2. Hạt mùi, Chỉ xác, Bồ kết, Mật, Nước cơm.'),
(N'SACH-NVH-TRI-018', 182, 182, N'Móng chân ngựa | Mỡ lợn', N'Phương 1. Móng chân ngựa, Mỡ lợn.
Phương 2. Móng đeo chân giò lợn.'),
(N'SACH-NVH-TRI-019', 182, 182, N'Ngải cứu khô | Gừng tươi | Lá ngải | Rễ xoan', N'Phương 1. Ngải cứu khô, Gừng tươi, Nước. Phần dùng ngoài: Gừng, Lá ngải, Rễ xoan.
Phương 2. Lá đào.
Phương 3. Cỏ nụ áo, Hạt Cau rừng, Rễ hoặc Lá Thạch lựu, Nước.
Phương 4. Hạt Bìm bìm, Thịt lợn, Nước gạo trắng.'),
(N'SACH-NVH-TRI-022', 182, 183, N'Kim ngân hoa (hoặc cành, lá, rễ) | Rượu | Hồ', N'Phương 1. Kim ngân hoa hoặc Cành, Lá, Rễ Kim ngân, Rượu, Hồ.
Phương 2. Kim ngân hoa, Hồ, Nước sắc Chỉ xác. Sách ghi Nước sắc hạt hòe khi tiêu ra máu.
Phương 3. Thục địa, Kinh giới, Binh lang, Xuyên khung, Bạch thược, Phân tằm, Cam thảo, Đương quy.'),
(N'SACH-NVH-TRI-025', 183, 183, N'Tổ ong | Mỡ lợn mùa đông', N'Phương 1. Tổ ong. Sách ghi Mỡ lợn mùa đông nếu chỗ lở khô.
Phương 2. Mai rùa, Mai ba ba, Phèn chua.'),
(N'SACH-NVH-TRI-037', 184, 184, N'Vôi để lâu đời | Xuyên ô đầu | Cơm', N'Phương 1. Vôi để lâu, Xuyên ô đầu, Cơm, Nước sôi để nguội.
Phương 2. Thủy ngân, Đại táo.'),
(N'SACH-NVH-TRI-040', 185, 185, N'Hùng hoàng | Xác rắn | Tổ ong | Con rết | Hồi hương | Mỡ gà', N'Phương 1. Hùng hoàng, Xác rắn, Tổ ong, Rết, Hồi hương, Mỡ gà.
Phương 2. Lá rau dừa, Hoa và lá Thiên lý, Lá Tiết dê.');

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



