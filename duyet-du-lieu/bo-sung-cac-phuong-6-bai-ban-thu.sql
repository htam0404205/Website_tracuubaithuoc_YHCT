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
(N'SACH-NVH-CHH-065', 54, 55, N'Phèn chua | Nhện | Mai băng phiến', N'Gia truyền thần phương
1. Phèn chua, Nhện sống, Mai băng phiến.
2. Lông ngỗng.
3. Củ chuối hột, Muối.
4. Lá chùm ruột.
5. Đọt cây phù dung, Muối.
6. Cây đậu săng.

Mã đao yết hầu
Rau dệu, Cây gạc nai, Đọt bông trang rừng, Lá thiền liền, Muối.

Song đao yết hầu
Bài 1. Hột hẹ, Sữa người sinh con so, Lòng trắng trứng gà so.
Bài 2. Cỏ Mần trầu, Đường thẻ.
Thang ghi sau Bài 2. Tiền hồ, Cát cánh, Sa sâm, Xuyên khung, Cam thảo, Độc hoạt, Khương hoạt, Chỉ xác, Liên kiều, Phục linh, Sài hồ.

Độc đao yết hầu
Bài 1. Rễ cây vú bò, Nước vo gạo lức.
Bài 2. Phác tiêu, Bạch phàn phi.
Bài 3. Cam thảo, Hàn the.
Bài 4. Mao căn.'),
(N'SACH-NVH-TT-035', 88, 88, N'Gạo lâu năm', N'Phương 1. Gạo lâu năm, Nước.
Phương 2. Đất vách đàng đông.
Phương 3. Lá lau.
Phương 4. Lá lau, Gạo nếp, Nước măng tre, Nước gừng, Mật.
Phương 5. Nước cốt ngó sen, Nước cốt gừng.
Phương 6. Gạo nếp, Mật, Nước.'),
(N'SACH-NVH-STT-010', 171, 171, N'Hành', N'Phương a. Hành, hoặc Ngũ bội tử.
Phương b. Đầu ba ba, Dầu vừng.
Phương c. Đầu ba ba, Đất vách lâu năm.
Phương d. Kinh giới, Tạo giác.
Phương e. Rau giấp cá, Phác tiêu, Lá chuối.
Phương f. Bồ hóng, Phân chuột.
Phương g. Bèo ván.
Phương h. Nhân hạt thầu dầu.'),
(N'SACH-NVH-TD-002', 186, 186, N'Bột đậu xanh', N'Phương 1. Bột đậu xanh, Nước.
Phương 2. Rau răm.'),
(N'SACH-NVH-TD-007', 187, 187, N'Cát căn', N'Phương 1. Cát căn, Nước.
Phương 2. Đất vách tường hướng đông, Nước.
Phương 3. Mầm tre non, Phèn chua, Nước.
Phương 4. Củ khoai nước, Nước.
Phương 5. Thạch xương bồ, Bạch phàn, Nước mưa.'),
(N'SACH-NVH-TD-026', 189, 189, N'Lá chàm', N'Phương 1. Lá chàm.
Phương 2. Nước vo gạo hoặc Nước muối.');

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
    THROW 50002, 'A target record has changed. Check its contents before updating.', 1;

UPDATE b
SET ThanhPhanNguyenVan = d.CacPhuong,
    NgayCapNhat = SYSUTCDATETIME()
FROM dbo.BaiThuoc b
JOIN @DoiChieu d ON d.Ma = b.MaBaiThuoc
WHERE b.MaVanBan = @Sach AND b.ThanhPhanNguyenVan = d.ThanhPhanCu;

SELECT @@ROWCOUNT AS BaiDaCapNhat;
COMMIT TRANSACTION;

SELECT b.MaBaiThuocDungChung, b.MaBaiThuoc, b.TenBaiThuoc
FROM dbo.BaiThuoc b
JOIN @DoiChieu d ON d.Ma = b.MaBaiThuoc
ORDER BY b.TrangBatDau;
