-- Extend the isolated pilot only after its first ten entries have been loaded.
IF DB_NAME() <> N'YHCT_ThuSach'
    THROW 50001, 'This script requires database YHCT_ThuSach.', 1;

SET NOCOUNT ON;
SET XACT_ABORT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
BEGIN TRANSACTION;

DECLARE @TenSach nvarchar(500) = N'Toa thuốc Đông y cổ truyền Việt Nam';
DECLARE @MaSach int = (SELECT MaVanBan FROM dbo.VanBanNguon WHERE LoaiNguon = 'SACH' AND TenVanBan = @TenSach);
IF @MaSach IS NULL OR NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc WHERE MaVanBan = @MaSach AND MaBaiThuoc = N'SACH-NVH-HS-010')
    THROW 50002, 'The initial book pilot is missing.', 1;

DECLARE @Toa TABLE (
    SoToa int PRIMARY KEY,
    TrangBatDau int NOT NULL,
    TrangKetThuc int NOT NULL,
    TenHienThi nvarchar(300) NOT NULL,
    ThanhPhanJson nvarchar(max) NOT NULL
);

INSERT @Toa VALUES
    (11, 18, 18, N'Suyễn máu I', N'["Thằn lằn","Nhũ hương"]'),
    (12, 18, 18, N'Suyễn máu II', N'["Mạch môn","Bách hợp","Thiên môn","Cát cánh","Thảo liền","Đương qui","Tô diệp","Bạch thược","Trần bì","Tất bát","Thục địa","Hoàng cầm","Tô tử"]'),
    (13, 18, 18, N'Suyễn lâu năm I', N'["Bồ bồ"]'),
    (14, 18, 18, N'Suyễn lâu năm II', N'["Bí đao","É tía","Rễ lá lốt"]'),
    (15, 18, 19, N'Suyễn lâu năm III', N'["Sa sâm","Bối mẫu","Thục qui","Trạch tả","Quế","Phục linh","Bạch truật","Cam thảo","Khương","Hoài sơn","Bách bộ"]'),
    (16, 19, 19, N'Suyễn nhiệt', N'["Huỳnh liên","Huỳnh bá","Huỳnh cầm","Đương quy","Phục linh","Bách hợp","Mạch môn","Cam thảo","Tần giao","Cát cánh","Hạnh nhân","Ngũ vị tử","Qua lâu","Ô mai"]'),
    (17, 19, 19, N'Bài thuốc chữa hen suyễn (cả người lớn và trẻ em)', N'["Lá cây hen","Lá Cúc tần","Lá Tía tô"]'),
    (18, 19, 19, N'Thuốc suyễn I', N'["Ma hoàng","Hoa cà độc dược","Hạnh nhân","Chi tử sống","Hoàng cầm","Bạch quả","Cam thảo"]'),
    (19, 19, 19, N'Thuốc trị hen và lách to', N'["Mật lợn cao khô","Đại hoàng","Cam thảo","Ké đầu ngựa"]'),
    (20, 19, 19, N'Hen trẻ em', N'["Cỏ nhọ nồi","Cây cối xay"]'),
    (22, 19, 20, N'Viên hen I', N'["Hùng hoàng","Cóc đốt tồn tính","Thạch xương bồ","Đinh hương","Đỗ xanh sao vàng","Đỗ xanh sống"]'),
    (23, 20, 20, N'Viên hen II', N'["Ba đậu","Hồ tiêu","Thần sa áo ngoài"]'),
    (25, 20, 21, N'Hen đờm khò khè khó thở', N'["Cam thảo","Cát cánh","Sinh Bạch phàn","Khô phàn","Xạ can"]'),
    (26, 21, 21, N'Ho và hen', N'["Lá Tỳ bà","Nam Chi tử (Dành dành)","Đường phèn"]'),
    (28, 22, 22, N'Thuốc suyễn II', N'["Hột cải bẹ xanh","Rau giấp cá","Mật ong"]'),
    (29, 22, 22, N'Thuốc chữa suyễn', N'["Lưu hoàng","Trứng gà","Ngô nếp","Ngô tẻ"]'),
    (30, 22, 22, N'Chữa hen lên cơn', N'["Bạch giới tử","Khinh phấn","Bạch chỉ"]'),
    (31, 22, 22, N'Bài thuốc suyễn VII', N'["Thạch tín","Phèn chua","Bán hạ","Gừng già"]'),
    (33, 23, 23, N'Suyễn có nhiều đàm', N'["Rau Tần dày lá","Lá sống đời","Đường phèn"]'),
    (35, 23, 24, N'Toa suyễn bí truyền', N'["Ngũ vị tử","Hột gà","Nhãn nhục khô"]'),
    (36, 24, 24, N'Thuốc hen I', N'["Đại hoàng","Tam nại (Địa liền)","Củ nén (Hành tăm)","Tỏi","Vỏ chuối tiêu","Than thông"]'),
    (38, 25, 25, N'Thuốc hen II', N'["Ổ con mối","Lá chanh"]'),
    (39, 25, 25, N'Thuốc hen III', N'["Thạch tín chế","Đương quy","Phèn chua phi","Phục thần","Sâm tốt","Đậu xanh sống","Viễn chí","Bạch truật","Ngũ vị tử","Mạch môn","Hùng hoàng"]'),
    (40, 25, 25, N'Bài thuốc hen suyễn', N'["Phân dơi","Cát cánh","Cam thảo","Phèn chua","Mật ong"]'),
    (41, 25, 25, N'Hen khò khè và ho đờm I', N'["Con sam","Tang bạch bì"]'),
    (42, 26, 26, N'Hen khò khè và ho đờm II', N'["Nước chanh","Nước gừng","Nước tiểu trẻ con","Sữa"]'),
    (45, 26, 26, N'Bệnh hen', N'["Vỏ ốc"]'),
    (46, 26, 26, N'Thất tình uất kết, khí xông lên thở gấp sinh ra suyễn', N'["Chỉ xác","Binh lang","Trầm hương","Ô dược"]'),
    (47, 26, 26, N'Hen suyễn khò khè, bất cứ người lớn trẻ em dùng đều công hiệu', N'["Tổ kiến","Giấy bản"]'),
    (48, 26, 26, N'Ho suyễn do đờm khí I', N'["Hạt cải củ","Hạt bồ kết","Mật ong","Nước gừng"]'),
    (49, 26, 26, N'Ho suyễn do đờm khí II', N'["Củ mài tươi","Nước mía"]'),
    (50, 27, 27, N'Ho suyễn do đờm khí III', N'["Lá thầu dầu tía","Phèn phi","Thịt lợn","Lá sen"]'),
    (51, 27, 27, N'Ho suyễn do đờm khí IV', N'["Nghệ đen","Rượu"]'),
    (53, 27, 27, N'Ho suyễn do đờm khí VI', N'["Rễ cỏ tranh tươi"]'),
    (54, 27, 27, N'Ho suyễn do đờm khí VII', N'["Ngũ vị tử","Phèn chua","Phổi lợn"]'),
    (55, 27, 27, N'Ho suyễn do đờm khí VIII', N'["Củ tỏi","Bột gạo tẻ","Nước muối"]'),
    (56, 27, 27, N'Ho suyễn do đờm khí IX', N'["Thanh hao","Mật ong"]'),
    (57, 27, 27, N'Ho suyễn do đờm khí X', N'["Trần bì","Hạt Tía tô","Chỉ xác","Hạt Đình lịch","Nam tinh","Vỏ trắng rễ dâu","Ngũ vị","Gừng"]'),
    (58, 27, 27, N'Ho suyễn do đờm khí XI', N'["Trần bì","Hột Đình lịch","Vỏ trắng rễ dâu"]'),
    (60, 27, 27, N'Phong đàm suyễn cấp', N'["Phèn phi","Bồ kết"]'),
    (61, 28, 28, N'Đờm suyễn kéo lên khò khè do ăn quá nhiều đồ béo bổ', N'["Hạt cải củ","Nước cốt gừng","Bánh chưng"]'),
    (63, 28, 28, N'Các chứng khí nghịch, ngực đầy thở gấp, ho hen, bụng đau như dùi đâm', N'["Hạt Tía tô","Trần bì","Nhục quế","Riềng ấm","Nhân sâm","Mật"]'),
    (64, 28, 28, N'Thủy khí hư thũng, nước tiểu đỏ sền mà lên cơn suyễn', N'["Trần bì","Phòng kỷ","Mộc thông","Lá tía tô","Gừng"]'),
    (66, 28, 28, N'Hen suyễn lâu năm', N'["Trứng gà","Nước tiểu trẻ em"]'),
    (67, 28, 28, N'Trẻ đàm tắc trong họng', N'["Ba đậu"]'),
    (68, 28, 28, N'Trẻ đàm nhiệt ho hen, kinh sợ, hồi hộp', N'["Bán hạ","Nam tinh","Mật bò","Bánh chưng","Gừng"]'),
    (70, 29, 29, N'Vì thất tình, xúc động lên cơn suyễn, buồn phiền không ăn được', N'["Nhân sâm","Binh lang","Trầm hương","Ô dược"]'),
    (71, 29, 29, N'Suyễn thở không nằm được, hoặc phong đờm vít lấp', N'["Bán hạ","Bồ kết","Cam thảo","Gừng tươi"]'),
    (72, 29, 29, N'Dương khí hư suyễn, tự ra mồ hôi, mồ hôi trộm, hơi thở ngắn, chóng mặt', N'["Nhân sâm","Thục phụ tử","Gừng"]'),
    (73, 29, 29, N'Suyễn thở, sắp tuyệt khí, hơi đưa lên khó thở', N'["Nhân sâm","Lá hẹ"]'),
    (74, 29, 29, N'Ho đờm, suyễn khó thở', N'["Cát cánh","Đồng tiện"]'),
    (75, 29, 29, N'Khí đưa lên, suyễn khó thở', N'["Bồng nga truật","Rượu"]'),
    (77, 29, 29, N'Suyễn thở vì ho, tứ chi quyết lạnh mồ hôi ra quá nhiều', N'["Thục địa","Ngưu tất","Mạch môn","Đại phụ tử","Ngô thù du","Ngũ vị tử","Ngũ bội tử","Bạch truật","Phục linh"]'),
    (78, 30, 30, N'Suyễn khó thở đã lâu năm', N'["Phân sâu dâu","La bạc tử","Hạnh nhân","Cam thảo","Nước gừng"]'),
    (79, 30, 30, N'Suyễn khí, thở dốc mình mẩy xanh rốc, phần trên hơi nóng, phần dưới hơi lạnh', N'["Nhân sâm","Bạch truật","Thục địa","Ngưu tất","Mạch môn","Phụ tử"]'),
    (80, 30, 30, N'Bụng to đầy và rắn, phát suyễn nằm không được', N'["Thương lục (cây vẹt)","Đại kích","Cam toại"]'),
    (81, 30, 30, N'Suyễn ho, phát sốt, tự đổ mồ hôi, mạch hư vô lực', N'["Nhân sâm","Thiên hoa phấn","Mật ong"]');

DECLARE @DaThem TABLE (MaBaiThuoc nvarchar(40) PRIMARY KEY, MaBaiThuocDungChung bigint);

INSERT dbo.BaiThuoc (MaBaiThuoc, TenBaiThuoc, ThanhPhanNguyenVan, MaVanBan, TrangBatDau, TrangKetThuc)
OUTPUT inserted.MaBaiThuoc, inserted.MaBaiThuocDungChung INTO @DaThem
SELECT code.MaBaiThuoc, t.TenHienThi,
       (SELECT STRING_AGG(CONVERT(nvarchar(max), c.value), N' | ')
               WITHIN GROUP (ORDER BY CONVERT(int, c.[key])) FROM OPENJSON(t.ThanhPhanJson) c),
       @MaSach, t.TrangBatDau, t.TrangKetThuc
FROM @Toa t
CROSS APPLY (VALUES (CONCAT(N'SACH-NVH-HS-', RIGHT(CONCAT('00', t.SoToa), 3)))) code(MaBaiThuoc)
WHERE NOT EXISTS (SELECT 1 FROM dbo.BaiThuoc b WITH (UPDLOCK, HOLDLOCK) WHERE b.MaBaiThuoc = code.MaBaiThuoc);

INSERT dbo.ThanhPhanBaiThuoc (MaBaiThuocDungChung, ViTri, TenGoc, TrangThai, UngVienReview)
SELECT b.MaBaiThuocDungChung, CONVERT(int, c.[key]) + 1, c.value, 'REVIEW', v.DanhSach
FROM @Toa t
JOIN @DaThem b ON b.MaBaiThuoc = CONCAT(N'SACH-NVH-HS-', RIGHT(CONCAT('00', t.SoToa), 3))
CROSS APPLY OPENJSON(t.ThanhPhanJson) c
OUTER APPLY (
    SELECT STRING_AGG(CONCAT(vt.MaDungChung, N':', vt.TenViThuoc), N' | ')
           WITHIN GROUP (ORDER BY vt.MaDungChung) AS DanhSach
    FROM dbo.ViThuoc vt
    WHERE vt.TenViThuoc COLLATE Latin1_General_100_CI_AS = c.value COLLATE Latin1_General_100_CI_AS
) v;

DECLARE @DaThemThanhPhan int = @@ROWCOUNT;
DECLARE @ThanhPhanDuKien int = (
    SELECT COUNT(*) FROM @Toa t
    JOIN @DaThem b ON b.MaBaiThuoc = CONCAT(N'SACH-NVH-HS-', RIGHT(CONCAT('00', t.SoToa), 3))
    CROSS APPLY OPENJSON(t.ThanhPhanJson)
);
IF @DaThemThanhPhan <> @ThanhPhanDuKien
    THROW 50003, 'The inserted ingredient count differs from the transcription.', 1;

COMMIT TRANSACTION;

SELECT (SELECT COUNT(*) FROM @DaThem) AS SoToaMoi, @DaThemThanhPhan AS SoThanhPhanMoi;
SELECT COUNT(*) AS SoToaTrongBanThu FROM dbo.BaiThuoc WHERE MaVanBan = @MaSach;
