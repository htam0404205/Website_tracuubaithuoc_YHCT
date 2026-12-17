SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;

IF OBJECT_ID('dbo.DeXuatLienKet', 'U') IS NULL
CREATE TABLE dbo.DeXuatLienKet (
    Id bigint IDENTITY PRIMARY KEY,
    ThanhPhanId bigint NOT NULL,
    ViCu bigint NULL,
    ViMoi bigint NOT NULL,
    NguoiGui nvarchar(128) NOT NULL,
    NguoiXuLy nvarchar(128) NULL,
    TrangThai varchar(16) NOT NULL DEFAULT 'PENDING',
    NgayGui datetime2 NOT NULL DEFAULT SYSUTCDATETIME(),
    NgayXuLy datetime2 NULL,
    LyDo nvarchar(300) NULL
);
IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE object_id = OBJECT_ID('dbo.DeXuatLienKet') AND name = 'UX_DeXuatLienKet_ChoDuyet')
CREATE UNIQUE INDEX UX_DeXuatLienKet_ChoDuyet ON dbo.DeXuatLienKet(ThanhPhanId) WHERE TrangThai = 'PENDING';
