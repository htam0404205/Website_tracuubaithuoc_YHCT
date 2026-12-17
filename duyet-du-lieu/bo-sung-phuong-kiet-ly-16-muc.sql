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
(N'SACH-NVH-KL-121', 116, 117, N'Rễ cây Sầu đâu cứt chuột', N'Phương 1. Rễ cây Sầu đâu cứt chuột, Hồ.
Phương 2. Lá Ngải cứu, Vỏ quít. Dạng viên ghi thêm Rượu, Cơm và Nước muối.
Phương 3. Da nhím, Rượu.
Phương 4. Hành tăm, Gạo tẻ.
Phương 5. Rết, Nước cơm.
Phương 6. Đất giun đùn, Nước.
Phương 7. Rễ cây mơ, Cỏ sẹo gà, Hạt Mã đề.
Phương 8. Cây Tầm phỏng (Khổ luyện đằng), Cành và lá Ké đầu ngựa, Muối.
Phương 9. Ngũ bội tử, Phèn phi, Hồ, Nước cơm.
Phương 10. Hạt bồ kết, Hồ, Nước chè lâu năm.
Phương 11. Lá Thanh hao, Lá Ngải cứu, Đậu xị.
Phương 12. Cây Ích mẫu, Muối lâu năm, Ô mai. Phần dùng kèm: Nước Can khương hoặc Nước Cam thảo tùy trường hợp.
Phương 13. Lá Ké đầu ngựa, Mật, Nước.
Phương 14. Gà mái nâu, Muối, Giấm.
Phương 15. Hạt mùi. Phần dùng kèm: Nước đường hoặc Nước gừng tùy trường hợp.'),
(N'SACH-NVH-KL-128', 118, 118, N'Củ mài | Gương sen | Phấn thảo', N'Phương 1. Củ mài, Gương sen, Phấn thảo, Nước trà.
Phương 2. Hạt bồ kết, Cám, Chỉ xác, Cơm, Nước cơm.
Phương 3. Hắc sửu, Nước sắc Tim bấc. Sách ghi Cháo trắng ở phần sau.'),
(N'SACH-NVH-KL-129', 118, 119, N'Thạch liên nhục', N'Phương 1. Thạch liên nhục, Nước trần mễ. Phần gia thêm: Củ mài sao, Hạt sen.
Phương 2. Củ cải, Nước, Mật. Sách ghi Cháo ở phần sau.
Phương 3. Tỏi.
Phương 4. Bông bụp, Nước gừng, Nước nóng.
Phương 5. Cá diếc, Phèn chua, Nước cơm.'),
(N'SACH-NVH-KL-130', 119, 119, N'Lá nhãn sao | Gan dê | Can khương | Cơm', N'Phương 1. Lá nhãn sao, Gan dê, Can khương, Cơm, Nước sôi.
Phương 2. Củ mài, Nước cơm.
Phương 3. Cá diếc, Hẹ.
Phương 4. Lá lốt.'),
(N'SACH-NVH-KL-131', 119, 119, N'Dành dành | Mật', N'Phương 1. Dành dành, Mật hoặc Nước tùy dạng.
Phương 2. Ô mai, Hoa hòe, Nước cơm.
Phương 3. Cỏ Tháp bút.
Phương 4. Ngũ bội tử, Ô mai, Nước nóng.
Phương 5. Lá sen, Nước.
Phương 6. Bạc hà.
Phương 7. Hạt gai dầu, Đậu xanh, Nước.
Phương 8. Ô dược, Cơm gạo trần mễ, Nước cơm.
Phương 9. Can khương, Nước cơm.
Phương 10. Mộc nhĩ, Rượu hoặc Nước giếng ban mai.'),
(N'SACH-NVH-KL-136', 120, 120, N'Mạch môn đông | Ô mai', N'Phương 1. Mạch môn đông, Ô mai, Nước.
Phương 2. Ô mai, Nước.'),
(N'SACH-NVH-KL-143', 120, 121, N'Sáp ong | Lòng trắng trứng gà | Muối', N'Phương 1. Sáp ong, Lòng trắng trứng gà, Muối.
Phương 2. Rễ tầm xuân.
Phương 3. Cóc, Nước cơm.
Phương 4. Chẫu chàng, Nước cơm.
Phương 5. Cây Ích mẫu, Lá sen non, Gạo.'),
(N'SACH-NVH-KL-145', 121, 121, N'Lá Trắc bá', N'Phương 1. Lá Trắc bá.
Phương 2. Cá chép, Nước cơm.
Phương 3. Hạt Mã đề, Hoa Dâm bụt đỏ.
Phương 4. Cả cây Mã đề, Mật.'),
(N'SACH-NVH-KL-149', 121, 121, N'Hạt vừng | Mật', N'Phương 1. Hạt vừng, Nước, Mật.
Phương 2. Mai mực, Nước cơm.
Phương 3. Rau dừa nước, Tía tô, Bạc hà, Lá Ngải cứu, Gừng, Xương bồ.
Phương 4. Tổ ong, Nước cơm.
Phương 5. Ngó sen, Gừng sống.'),
(N'SACH-NVH-KL-024', 100, 101, N'Lá diệp đất (duối dây) | Phượng vĩ', N'Đi tiêu ra mủ. Lá diệp đất (duối dây), Phượng vĩ.
Đi tiêu ra máu. Phèn đen, Tía tô.'),
(N'SACH-NVH-KL-042', 104, 105, N'Cát cánh | Tang diệp | Bạc hà | Thông bạch', N'Nhóm đầu. Cát cánh, Tang diệp, Bạc hà, Thông bạch.
Cát cánh thang. Cát cánh, Ma hoàng, Sinh khương, Đại táo, Quế chi, Bạch thược, Cam thảo.
Nhóm cuối. Rau sam, Trứng gà.'),
(N'SACH-NVH-KL-053', 107, 107, N'Liên phòng (gương sen) | Sơn dược | Cam thảo', N'Phương 1. Liên phòng (gương sen), Sơn dược, Cam thảo, Nước cơm.
Phương 2. Lá xoan, Nước ô mai.'),
(N'SACH-NVH-KL-062', 108, 109, N'Hoa hòe | Khổ luyện | Chu sa | Chuối', N'Phương 1. Hoa hòe, Khổ luyện, Hồ, Chu sa, Chuối. Sách còn ghi Nước chè dùng kèm khi lỵ lâu.
Phương 2. Mộc hương, Hoàng liên, Nước. Sách ghi bỏ Hoàng liên sau khi đun, có thể dùng kèm Nước trần bì, Nước cơm hoặc Nước sắc Cam thảo.'),
(N'SACH-NVH-KL-092', 111, 111, N'Địa du | Tam thất', N'Phương 1. Địa du, Tam thất, Nước cơm.
Phương 2. Khổ sâm sao đen, Nước cơm.'),
(N'SACH-NVH-KL-097', 112, 112, N'Hạnh nhân', N'Thành phần của cùng một phương. Hạnh nhân, Gan lợn.
Chất dùng trong chế biến ghi trong sách. Nước tiểu trẻ em.'),
(N'SACH-NVH-KL-098', 112, 112, N'Nhân sâm | Liên nhục', N'Phương 1. Nhân sâm, Liên nhục, Nước giếng.
Phương 2. Thạch liên nhục, Sơn dược, Cỏ Phượng vĩ. Phần gia thêm: Mật ong khi đi cầu ra máu, Hoàng liên và Chỉ xác khi bạch lỵ.');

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



