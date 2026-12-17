IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'Use YHCT_ThuSach.', 1;
SET XACT_ABORT ON;
BEGIN TRANSACTION;

IF OBJECT_ID(N'dbo.CongThucBaiThuoc', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.CongThucBaiThuoc (
        MaBaiThuocDungChung bigint NOT NULL,
        ViTri int NOT NULL CHECK (ViTri BETWEEN 1 AND 999),
        Ten nvarchar(120) NOT NULL,
        ThanhPhan nvarchar(max) NOT NULL,
        TrangNguon nvarchar(80) NOT NULL,
        PRIMARY KEY (MaBaiThuocDungChung, ViTri),
        FOREIGN KEY (MaBaiThuocDungChung) REFERENCES dbo.BaiThuoc(MaBaiThuocDungChung) ON DELETE CASCADE
    );
END;

DECLARE @Bai bigint = (SELECT MaBaiThuocDungChung FROM dbo.BaiThuoc WHERE MaBaiThuoc = N'SACH-NVH-TM-017');
IF @Bai IS NULL THROW 50002, 'Sample recipe not found.', 1;

INSERT dbo.CongThucBaiThuoc (MaBaiThuocDungChung, ViTri, Ten, ThanhPhan, TrangNguon)
SELECT @Bai, v.ViTri, CONCAT(N'Phương ', v.ViTri), v.ThanhPhan, N'PDF trang 207 · trang in 209'
FROM (VALUES
    (1, N'Lá tre | 20 | g
Kim ngân | 12 | g
Gạo nếp sao vàng | 12 | g
Đậu đen sao xém | 12 | g'),
    (2, N'Đậu cọc rào | 12 | g
Vỏ khế | 8 | g
Cam thảo dây | 8 | g
Rau dệu | 12 | g'),
    (3, N'Rau diếp cá | 50 | g
Tổ tò vò nướng chín | 1 | cái')
) v(ViTri, ThanhPhan)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.CongThucBaiThuoc c WITH (UPDLOCK, HOLDLOCK)
    WHERE c.MaBaiThuocDungChung = @Bai AND c.ViTri = v.ViTri
);
COMMIT TRANSACTION;
