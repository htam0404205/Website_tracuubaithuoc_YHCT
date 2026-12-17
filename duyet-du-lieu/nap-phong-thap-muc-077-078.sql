IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'Use YHCT_ThuSach.', 1;

SET XACT_ABORT ON;
BEGIN TRANSACTION;

DECLARE @Sach int = (SELECT MaVanBan FROM dbo.BaiThuoc WHERE MaBaiThuoc = 'SACH-NVH-PTTT-076' AND TrangBatDau = 284);
IF @Sach IS NULL OR NOT EXISTS (
    SELECT 1 FROM dbo.BaiThuoc
    WHERE MaBaiThuoc = 'SACH-NVH-NV-CSV-1277' AND MaVanBan = @Sach AND TrangBatDau = 286
)
    THROW 50002, 'Expected chapter records are missing.', 1;

INSERT dbo.BaiThuoc (MaBaiThuoc, TenBaiThuoc, MaVanBan, TrangBatDau, TrangKetThuc, ThanhPhanNguyenVan)
SELECT m.Ma, m.Ten, @Sach, m.Dau, m.Cuoi, m.ThanhPhan
FROM (VALUES
    (N'SACH-NVH-NV-CSV-1275', N'Phong thấp nhiệt', 284, 285,
     N'Thành phần chính: Cây mỏ váp; Cây mộc thông; Mặt quỷ; Kim cang; Thổ phục linh; Rung rúc (làm rễ); Cây rễ gắm; Tầm xuân; Thiên niên kiện; Hoàng lực; Dây đau xương; Bưởi bung; Cây cỏ xước; Củ Thương truật; Cam thảo. Các phần gia giảm trong sách: Mẫu lệ, Đỗ đen, Mai mực, Hoạt thạch; Vòi voi; Hậu phác, Lá lốt hoặc Sa nhân, Thần khúc, Mạch nha; Kim ngân, Quả ké, Hạ khô thảo hoặc Hoạt thạch, Cà gai leo; Bạch chỉ, Xuyên khung, Ngải diệp; Đào nhân, Thương truật hoặc Huyết giác, Nghệ đen hoặc Lõi tre, Rễ si hoặc Tô ngạnh; Ý dĩ, Bạch phấn đằng; Quế chi, Tiểu hồi, Thiên niên kiện, Rễ gấc; Ô dược, Trần bì, Hậu phác.'),
    (N'SACH-NVH-NV-CSV-1276', N'Phong thấp VI', 285, 286,
     N'Rượu Phật thủ: Phật thủ, Rượu. Các mục về Đậu đỏ: Đậu đỏ, Trần bì, Đường; Đậu đỏ, Ý dĩ. Trúng thấp, phần a: Rễ nhàu, Cây củ đèn, Cây đậu săng. Phần b: Cây và lá Ngũ trảo, Muồng trâu, Rễ ô môi, Ngải xanh, Cam thảo đất, Củ sả, Cỏ Mần trầu, Cây ké, Gừng sống, Vỏ quít, Rễ nhàu, Rễ tranh, Rau má, Vòi voi, Cỏ mực, Rượu.')
) AS m(Ma, Ten, Dau, Cuoi, ThanhPhan)
WHERE NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc b WITH (UPDLOCK, HOLDLOCK) WHERE b.MaBaiThuoc = m.Ma);

UPDATE dbo.BaiThuoc SET TenBaiThuoc = N'Phong thấp VII'
WHERE MaBaiThuoc = 'SACH-NVH-NV-CSV-1277' AND TenBaiThuoc = N'Phong thấp' AND MaVanBan = @Sach;

COMMIT TRANSACTION;
SELECT MaBaiThuocDungChung, MaBaiThuoc, TenBaiThuoc FROM dbo.BaiThuoc
WHERE MaBaiThuoc IN ('SACH-NVH-NV-CSV-1275', 'SACH-NVH-NV-CSV-1276', 'SACH-NVH-NV-CSV-1277');
