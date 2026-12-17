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
(N'SACH-NVH-CM-003', 210, 210, N'Lá dành dành tươi | Muối ăn', N'Phương 1. Lá dành dành tươi, Muối ăn, Nước.
Phương 2. Hoa cây cỏ tranh, Lá Trắc bá sao đen, Nước.'),
(N'SACH-NVH-CM-004', 210, 210, N'Tía tô | Đậu đỏ | Rượu', N'Phương 1. Tía tô, Đậu đỏ, Rượu.
Phương 2. Lá Ngải cứu, Tinh tre, Can khương.'),
(N'SACH-NVH-CM-005', 210, 211, N'Bồ hoàng', N'Phương 1. Bồ hoàng, Rượu nóng hoặc Nước lạnh.
Phương 2. Đại giả thạch, Giấm, Nước nóng.
Phương 3. Muội nồi, Nước sắc gạo nếp hoặc Nước giếng ban mai.
Phương 4. Muội nồi, Hoa hòe sao, Nước sắc rễ cỏ tranh.'),
(N'SACH-NVH-CM-007', 211, 211, N'Ngải nhung', N'Phương 1. Ngải nhung, Nước.
Phương 2. Tro Ngải cứu, Nước.
Phương 3. Lá Ngải cứu tươi, Gừng.
Phương 4. Ngó sen, Mật, Nước.
Phương 5. Vôi đá, Nước giếng.
Phương 6. Mai mực, Nước cơm.'),
(N'SACH-NVH-CM-009', 211, 211, N'Củ nghệ | Nước giếng', N'Phương 1. Củ nghệ, Nước giếng.
Biến thể trong cùng phương. Củ nghệ, Nước tiểu trẻ con.'),
(N'SACH-NVH-CM-013', 211, 212, N'Tim sen | Gạo nếp | Rượu', N'Phương 1. Tim sen, Gạo nếp, Rượu.
Phương 2. Lá sen non.
Phương 3. Lá sen khô, Bồ hoàn sống, Nước sắc vỏ rễ dâu.
Phương 4. Tro lá sen tàn, Nước.
Phương 5. Lá Trắc bá, Nước cơm.
Phương 6. Nước vo gạo lâu năm.'),
(N'SACH-NVH-CM-014', 212, 212, N'Hoa hòe sao đen', N'Phương 1. Hoa hòe sao đen, Nước ấm hoặc Nước cơm nếp.
Phương 2. Kinh giới cả rễ.
Phương 3. Củ cải sống, Muối. Thay thế khi không có củ cải: Hột củ cải, Tía tô.
Phương 4. Gừng khô, Nước tiểu trẻ em.
Phương 5. Gừng sống, Lá hẹ, Muội nồi, Nước tiểu trẻ em.'),
(N'SACH-NVH-CM-018', 212, 212, N'Rễ Quán chúng | Nước lạnh', N'Phương 1. Rễ Quán chúng, Nước lạnh.
Phương 2. Lá Bạc hà, gồm phần sắc và lá tươi.
Phương 3. Củ nghệ, Nước giếng.
Phương 4. Hương nhu, Nước sôi.'),
(N'SACH-NVH-CM-019', 213, 213, N'Lá ngải cứu', N'Phương 1. Lá Ngải cứu và tro Ngải cứu.
Phương 2. Thanh cao.
Phương 3. Giấy trắng, Nước.
Phương 4. Hột hoặc lá Mã đề.
Phương 5. Bồ hoàng, Thanh đại, Nước.
Phương 6. Củ sắn dây tươi.
Phương 7. Hột cải trắng, Nước.
Phương 8. Tỏi.
Phương 9. Củ cải, Rượu.
Phương 10. Lá Trắc bá, dạng tán hoặc lá sống.
Phương 11. Hoa hòe, Mai mực.
Phương 12. Tro quả dành dành.
Phương 13. Nước mới múc.'),
(N'SACH-NVH-CM-022', 213, 213, N'Muội nồi | Nước cháo nếp', N'Phương 1. Muội nồi, Nước cháo nếp.
Phương 2. Muội nồi, Hoa hòe, Nước, Chanh.'),
(N'SACH-NVH-CM-029', 214, 214, N'Ý dĩ nhân | Phổi lợn', N'Phương 1. Ý dĩ nhân, Phổi lợn.
Phương 2. Lá sen sấy khô, Nước cơm.
Phương 3. Lá sen tàn, Bồ hóng, Rễ cỏ tranh, Nước sắc rễ dâu.
Phương 4. Hoa hòe sao, Nước cơm nếp.'),
(N'SACH-NVH-BDR-001', 256, 256, N'Ốc nhồi | Đậu xị | Hành củ', N'Phương 1. Ốc nhồi, Đậu xị, Hành củ.
Phương 2. Củ sắn dây tươi, hoặc Bột sắn và Nước.
Phương 3. Đậu xị, Nước.
Phương 4. Cúc hoa.
Phương 5. Hương phụ mỹ, Sa nhân, Cam thảo, Nước, Muối.'),
(N'SACH-NVH-BDR-002', 256, 256, N'Hoa hòe | Hạt dành dành | Nước mới múc', N'Phương 1. Hoa hòe, Hạt dành dành, Nước.
Phương 2. Cá diếc, Lá hẹ, Rượu.'),
(N'SACH-NVH-BDR-012', 257, 257, N'Tô mộc | Bột sâm', N'Giai đoạn 1. Tô mộc, Bột sâm.
Giai đoạn 2. Tứ vật thang (Xuyên khung, Xuyên quy, Sinh địa, Bạch thược), gia Đào nhân, Hồng hoa, Tô mộc, Trần bì và Bột Nhân sâm.'),
(N'SACH-NVH-DTCS-010', 261, 261, N'Lá nhàu | Thuốc cứu | Lá Ngũ trảo | Giấm', N'Phương 1. Lá nhàu, Lá thuốc cứu, Lá Ngũ trảo, Giấm.
Phương 2. Đuôi heo, Đậu đen.'),
(N'SACH-NVH-DTCS-012', 261, 261, N'Khổ qua đèo | Giấm | Lá nhàu', N'Phương 1. Khổ qua đèo, Giấm, Lá nhàu.
Biến thể trong cùng phương. Trái đu đủ non thay Khổ qua đèo.'),
(N'SACH-NVH-DTCS-013', 262, 262, N'Búp ổi | Muối | Lá khoai lang | Lá mướp', N'Phương 1. Búp ổi, Muối, Lá khoai lang, Lá mướp.
Phương 2. Rễ Lá lốt.
Phương 3. Dầu trong trét ghe (cách ghi trong sách).
Phương 4. Phèn chua, Nước.'),
(N'SACH-NVH-DTCS-017', 262, 262, N'Tỏi | Muối', N'Phương 1. Tỏi, Muối.
Phương 2. Rượu, Băng phiến.
Phương 3. Lá cỏ gạc nai, Muối.
Phương 4. Lá gạc nai.'),
(N'SACH-NVH-DTCS-018', 262, 262, N'Mỡ trăn | Nước muối nóng', N'Phương 1. Mỡ trăn, Nước muối.
Phương 2. Hột đu đủ dầu.
Phương 3. Tro củi trâm bầu, Nước.
Phương 4. Tỏi.');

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

