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
(N'SACH-NVH-HO-047', 44, 44, N'Trần bì | Cam thảo | Đởm tinh | Xạ can | Cát cánh | Bạch phèn phi | Tạo giác | Uất kim | Xuyên bối mẫu', N'Nhóm 1. Trần bì, Cam thảo, Đởm tinh, Xạ can, Cát cánh, Bạch phèn phi, Tạo giác, Uất kim, Xuyên bối mẫu.
Nhóm 2. Bạc hà, Húng cây, Lá dâu, Mạch môn, Thiên môn, Trần bì.'),
(N'SACH-NVH-CHH-056', 51, 52, N'Mật cá trắm | Mật ong', N'Phương 1. Mật cá trắm (phơi khô hoặc tẩm giấm rồi phơi khô), Mật ong.
Phương 2. Phác tiêu, Ruột cá trắm.
Phương 3. Đởm phàn, Mật cá trắm.
Phương 4. Cỏ nụ áo, Muối.
Phương 5. Chua me đất, Bồ hóng.
Phương 6. Cành và lá Kim ngân hoa tươi, hoặc hoa khô.'),
(N'SACH-NVH-CHH-067', 55, 56, N'Vỏ khoai môn | Vỏ khoai sọ', N'Bài 1. Vỏ khoai môn, Vỏ khoai sọ.
Bài 2. Vỏ khoai để dùng ngoài. Nhóm ăn gồm Khoai sọ, Côn bố, Đường.
Bài 3. Bắc huỳnh kỳ, Hồng táo, Khoai sọ, Đường.
Bài 4. Hải tảo (rong biển), Thịt vịt, Xương heo.'),
(N'SACH-NVH-CHH-072', 56, 56, N'Cà gai | Lá lốt', N'Thành phần chính. Cà gai, Lá lốt.
Phần cải tiến. Ngâm hoa giấy, Bồ công anh, Sài đất.
Phần gia thêm. Dây Bạc thau.'),
(N'SACH-NVH-TT-029', 87, 87, N'Muối | Ngải nhung', N'Phương 1. Muối, Ngải nhung.
Phương 2. Vỏ xanh quả dừa hoặc Cùi dừa.
Phương 3. Lá cây phèn đen, Nước, Muối.
Phương 4. Lá đào, Nước.
Phương 5. Hột cây vuốt hùm (thần sa lực), Nước.'),
(N'SACH-NVH-TT-031', 87, 87, N'Trần bì | Hoắc hương', N'Phương 1. Trần bì, Hoắc hương, Nước. Sách ghi thêm giấm trong phần chườm.
Phương 2. Bột đậu xanh, Đường kính, Nước.
Phương 3. Lá đậu xanh, Giấm.
Phương 4. Ngải cứu, Nước.'),
(N'SACH-NVH-TT-032', 87, 87, N'Hột cải', N'Phương 1. Hột cải, Nước.
Phương 2. Giấm, Muối.
Phương 3. Vỏ Thạch lựu, Hột Bìm bìm trắng.
Phương 4. Quả mơ muối, Nước.
Phương 5. Gỗ mun hoa, Rượu.
Phương 6. Muội nồi, Quả bồ hòn.'),
(N'SACH-NVH-TT-033', 87, 88, N'Hồ tiêu | Đậu xanh | Mộc qua', N'Phương 1. Hồ tiêu, Đậu xanh, Mộc qua.
Phương 2. Hồ tiêu, Đậu xanh, Cỏ Tim bấc, Nước.'),
(N'SACH-NVH-TT-034', 88, 88, N'Gạo tẻ | Trúc lịch', N'Phương 1. Gạo tẻ, Nước, Trúc lịch.
Phương 2. Cơm gạo tẻ, Cát cánh, Lá tre, Gừng sống.'),
(N'SACH-NVH-TT-036', 88, 88, N'Lá hòe | Lá dâu | Cam thảo nướng', N'Phương 1. Lá hòe, Lá dâu, Cam thảo nướng.
Phương 2. Chè ngon, Can khương.'),
(N'SACH-NVH-TT-037', 88, 88, N'Muối | Gừng sống sao vàng | Nước tiểu trẻ em', N'Phương 1. Muối, Gừng sống sao vàng, Nước tiểu trẻ em.
Phương 2. Tóc, Muối.
Phương 3. Gừng sống, Nước.'),
(N'SACH-NVH-TT-038', 88, 88, N'Tỏi nhỏ', N'Phương 1. Tỏi nhỏ, Nước.
Phương 2. Giấm.
Phương 3. Tía tô tươi hoặc lá khô.
Phương 4. Thạch xương bồ.
Phương 5. Trần bì, Nước.
Phương 6. Đậu đen, Nước.'),
(N'SACH-NVH-TT-045', 90, 90, N'Khô bạch phàn', N'Phương 1. Khô bạch phàn, Nước đã đun sôi.
Phương 2. Nhục đậu khấu, Nước gừng.'),
(N'SACH-NVH-TT-048', 90, 90, N'Lá tía tô', N'Phương 1. Lá tía tô sống hoặc Lá tía tô khô.
Phương 2. Đinh hương, Sinh khương, Binh lang, Nước, Nước tiểu.
Phương 3. Ba đậu, Nước.'),
(N'SACH-NVH-TT-055', 92, 92, N'Hoài sơn sao | Cháo', N'Phương 1. Hoài sơn sao, Cháo.
Phương 2. Vỏ quả lựu.'),
(N'SACH-NVH-TT-056', 92, 93, N'Hạt cau khô', N'Phương 1. Hạt cau khô, Nước cơm.
Phương 2. Hoắc hương, Gừng sống, Tinh tre, Cam thảo.
Phương 3. Gạc hươu, Tóc rối, Nước cơm.'),
(N'SACH-NVH-NM-002', 124, 124, N'Mộc nhĩ mọc ở cây liễu', N'Phương 1. Mộc nhĩ mọc ở cây liễu.
Phương 2. Củ cải, Mật.
Phương 3. Trần bì, Gừng, Táo. Sách ghi dùng đất vách đàng tây để sao rồi bỏ đất.'),
(N'SACH-NVH-NM-016', 125, 125, N'Rễ cây Ngô thù', N'Phương 1. Rễ cây Ngô thù, Nước.
Phương 2. Rễ Ngô thù, Nước tiểu trẻ con.'),
(N'SACH-NVH-NM-019', 125, 125, N'Củ sắn dây', N'Phương 1. Củ sắn dây.
Phương 2. Nước mía, Nước gừng sống.'),
(N'SACH-NVH-NM-027', 126, 126, N'Hoàng đơn | Giấm', N'Phương 1. Hoàng đơn, Giấm.
Phương 2. Hỏa ma (rễ cây gai làm bánh), Muối.'),
(N'SACH-NVH-NM-029', 126, 126, N'Củ sắn dây', N'Phương 1. Củ sắn dây.
Phương 2. Nước mía, Nước gừng.'),
(N'SACH-NVH-TD-003', 187, 187, N'Da nhím', N'Phương 1. Da nhím, Nước.
Phương 2. Bèo cái.'),
(N'SACH-NVH-TD-006', 187, 187, N'Xơ mướp | Ba đậu | Trầm mễ', N'Phương 1. Xơ mướp, Ba đậu, Trầm mễ. Sách ghi chỉ giữ lại Trầm mễ sau khi sao.
Phương 2. Lá chàm.'),
(N'SACH-NVH-TD-009', 187, 187, N'Đậu ván trắng', N'Phương 1. Đậu ván trắng.
Phương 2. Đậu đỏ, Nước.'),
(N'SACH-NVH-TD-014', 188, 188, N'Đậu đen', N'Phương 1. Đậu đen, Nước.
Phương 2. Cỏ roi ngựa, Nước.
Phương 3. Cây vang, Nước.
Phương 4. Vỏ quít, Nước.
Phương 5. Bí đao.'),
(N'SACH-NVH-TD-015', 188, 188, N'Hạt hoặc lá tía tô', N'Phương 1. Hạt hoặc lá tía tô, Nước.
Phương 2. Tỏi, Nước.'),
(N'SACH-NVH-TD-021', 189, 189, N'Vỏ rễ cỏ chỉ', N'Phương 1. Vỏ rễ cỏ chỉ, Nước.
Phương 2. Lá Kim ngân, hoặc Hoa Kim ngân khô.');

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
