-- Run against the restored pilot database only. The source database is not modified.
IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

IF (SELECT COUNT_BIG(*) FROM dbo.BaiThuoc WITH (TABLOCKX, HOLDLOCK)) <> 516
    THROW 50002, 'Expected the untouched 516-formula snapshot.', 1;

DECLARE @Toa TABLE (
    SoToa int PRIMARY KEY,
    Trang int NOT NULL,
    Ten nvarchar(300) NOT NULL,
    ThanhPhanJson nvarchar(max) NOT NULL
);

-- Manual transcription of ingredient labels, chapter Hen suyễn, pp. 17–18.
-- Ambiguous readings and proposed ingredient IDs are for review only.
INSERT @Toa (SoToa, Trang, Ten, ThanhPhanJson) VALUES
    (1, 17, N'Bài thuốc suyễn (Tạ Văn Tân)', N'["Kiến cò"]'),
    (2, 17, N'Bài thuốc suyễn (Tạ Văn Tân)', N'["Cút sùng","Hạnh nhân"]'),
    (3, 17, N'Bài thuốc suyễn (Tạ Văn Tân)', N'["Tía tô","Ý dĩ","Địa long"]'),
    (4, 17, N'Bài thuốc suyễn (Tạ Văn Tân)', N'["Bìm bìm"]'),
    (5, 17, N'Bài thuốc suyễn (Tạ Văn Tân)', N'["Tóc tiên","Nguyệt bạch","Bồ bồ lấy củ","Tía tô lấy cành","Rễ chanh","Cườm gạo","Giây lành","Thuốc dù dùng rễ"]'),
    (6, 17, N'Bài thuốc suyễn (Tạ Văn Tân)', N'["Thiên liền củ"]'),
    (7, 17, N'Suyễn kéo đàm', N'["Xuyên bối","Bán hạ","Gừng lùi","Nhựa bông","Chuột xạ đốt thui","Trần bì"]'),
    (8, 18, N'Suyễn kéo đàm', N'["Khô phàn","Thần sa","Chuột xạ đốt cháy","Sữa mẹ"]'),
    (9, 18, N'Suyễn đàm', N'["Tất bát","Trần bì","Bán hạ","Xạ can","Thương truật","Bối mẫu","Tế tân","Sa sâm","Bạch chỉ","Trầm hương","Đậu khấu"]'),
    (10, 18, N'Suyễn đàm', N'["Tô diệp","Tất bát","Đại hoàng","Mai phiến","Thương truật","Hắc khương","Trần bì","Phục linh","Bán hạ","Đồng thì","Ô mai"]');

DECLARE @UngVien TABLE (SoToa int, TenGoc nvarchar(300), MaViThuoc bigint);
INSERT @UngVien VALUES
    (2, N'Hạnh nhân', 6581537),
    (3, N'Tía tô', 6581747), (3, N'Ý dĩ', 6581829), (3, N'Ý dĩ', 6581841),
    (3, N'Địa long', 6581516),
    (9, N'Trần bì', 6581790), (9, N'Trần bì', 6581791),
    (9, N'Bán hạ', 6581429), (9, N'Bán hạ', 6581430), (9, N'Bán hạ', 6581431),
    (9, N'Xạ can', 6581815), (9, N'Thương truật', 6581784),
    (9, N'Tế tân', 6581733), (9, N'Sa sâm', 6581705),
    (10, N'Đại hoàng', 6581497);

DECLARE @TenSach nvarchar(500) = N'Toa thuốc Đông y cổ truyền Việt Nam';
DECLARE @MaSach int = (SELECT MaVanBan FROM dbo.VanBanNguon WHERE LoaiNguon = 'SACH' AND TenVanBan = @TenSach);
IF @MaSach IS NULL
BEGIN
    INSERT dbo.VanBanNguon (LoaiNguon, TenVanBan, GhiChu)
    VALUES ('SACH', @TenSach, N'BS. Nguyễn Văn Hưởng. Bản nạp thử chương Hen suyễn, trang 17–18.');
    SET @MaSach = CONVERT(int, SCOPE_IDENTITY());
END;

-- Components cascade only in this restored pilot snapshot.
DELETE FROM dbo.BaiThuoc;
ALTER TABLE dbo.BaiThuoc ALTER COLUMN MaTheLamSang varchar(30) NULL;

INSERT dbo.BaiThuoc (MaBaiThuoc, TenBaiThuoc, ThanhPhanNguyenVan, MaVanBan, TrangBatDau, TrangKetThuc)
SELECT CONCAT(N'SACH-NVH-HS-', RIGHT(CONCAT('00', t.SoToa), 3)),
       CASE WHEN t.SoToa BETWEEN 1 AND 6 THEN
           CONCAT(N'Bài thuốc suyễn ', CHOOSE(t.SoToa, 'I', 'II', 'III', 'IV', 'V', 'VI'))
           WHEN t.SoToa IN (7, 9) THEN CONCAT(t.Ten, N' I')
           WHEN t.SoToa IN (8, 10) THEN CONCAT(t.Ten, N' II')
           ELSE t.Ten END,
       (SELECT STRING_AGG(CONVERT(nvarchar(max), j.value), N' | ')
               WITHIN GROUP (ORDER BY CONVERT(int, j.[key])) FROM OPENJSON(t.ThanhPhanJson) j),
       @MaSach, t.Trang, t.Trang
FROM @Toa t;

INSERT dbo.ThanhPhanBaiThuoc (MaBaiThuocDungChung, ViTri, TenGoc, TrangThai, UngVienReview)
SELECT b.MaBaiThuocDungChung, CONVERT(int, j.[key]) + 1, j.value, 'REVIEW', candidates.DanhSach
FROM @Toa t
JOIN dbo.BaiThuoc b ON b.MaBaiThuoc = CONCAT(N'SACH-NVH-HS-', RIGHT(CONCAT('00', t.SoToa), 3))
CROSS APPLY OPENJSON(t.ThanhPhanJson) j
OUTER APPLY (
    SELECT STRING_AGG(CONCAT(v.MaDungChung, N':', v.TenViThuoc), N' | ')
           WITHIN GROUP (ORDER BY v.MaDungChung) AS DanhSach
    FROM @UngVien u JOIN dbo.ViThuoc v ON v.MaDungChung = u.MaViThuoc
    WHERE u.SoToa = t.SoToa AND u.TenGoc = j.value
) candidates;

IF (SELECT COUNT(*) FROM dbo.BaiThuoc) <> 10
   OR (SELECT COUNT(*) FROM dbo.ThanhPhanBaiThuoc) <> 48
    THROW 50003, 'Unexpected number of pilot formulas or ingredients.', 1;

COMMIT TRANSACTION;

SELECT MaBaiThuocDungChung, MaBaiThuoc, TenBaiThuoc, TrangBatDau
FROM dbo.BaiThuoc ORDER BY MaBaiThuoc;
