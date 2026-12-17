package com.example.websiteyhct.service;

import com.example.websiteyhct.entity.ViThuoc;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.time.LocalDate;

@Service
public class NhatKyLienKetService {
    private final JdbcTemplate jdbc;

    public NhatKyLienKetService(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    private record LienKet(Long idVi, String tenVi, String maVi, String maBai,
                           String tenGoc, String trangThai) {}

    @Transactional
    public boolean luu(Long id, Long baiId, ViThuoc vi, String taiKhoan) {
        return luu(id, baiId, vi, taiKhoan, null);
    }

    @Transactional
    public boolean luu(Long id, Long baiId, ViThuoc vi, String taiKhoan, String nguoiDeXuat) {
        List<LienKet> rows = jdbc.query("""
            SELECT tp.MaDungChungViThuoc, v.TenViThuoc, v.MaDuocLieu, b.MaBaiThuoc, tp.TenGoc, tp.TrangThai
            FROM dbo.ThanhPhanBaiThuoc tp WITH (UPDLOCK, HOLDLOCK)
            JOIN dbo.BaiThuoc b ON b.MaBaiThuocDungChung = tp.MaBaiThuocDungChung
            LEFT JOIN dbo.ViThuoc v ON v.MaDungChung = tp.MaDungChungViThuoc
            WHERE tp.Id = ? AND (? IS NULL OR tp.MaBaiThuocDungChung = ?)
            """, (rs, n) -> new LienKet(rs.getObject(1, Long.class), rs.getString(2), rs.getString(3),
                rs.getString(4), rs.getString(5), rs.getString(6)), id, baiId, baiId);
        if (rows.isEmpty()) return false;
        LienKet cu = rows.getFirst();
        Long maMoi = vi == null ? null : vi.getMaDungChung();
        String trangThai = vi == null ? "REVIEW" : "MANUAL";
        if (Objects.equals(cu.idVi(), maMoi) && trangThai.equals(cu.trangThai())) return true;

        jdbc.update("UPDATE dbo.ThanhPhanBaiThuoc SET MaDungChungViThuoc = ?, TrangThai = ? WHERE Id = ?",
                maMoi, trangThai, id);
        jdbc.update("""
            INSERT dbo.NhatKyHeThong (HanhDong, TenBang, KhoaChinhBanGhi, TomTat, NoiDungCu, NoiDungMoi)
            VALUES ('APPROVE_MAPPING', 'ThanhPhanBaiThuoc', ?, ?,
                (SELECT CAST(? AS bigint) AS idVi, CAST(? AS nvarchar(300)) AS tenVi,
                        CAST(? AS nvarchar(100)) AS maVi FOR JSON PATH, WITHOUT_ARRAY_WRAPPER),
                (SELECT CAST(? AS bigint) AS idVi, CAST(? AS nvarchar(300)) AS tenVi,
                        CAST(? AS nvarchar(100)) AS maVi, CAST(? AS nvarchar(128)) AS taiKhoan,
                        CAST(? AS nvarchar(60)) AS maBai, CAST(? AS nvarchar(300)) AS tenGoc,
                        CAST(? AS nvarchar(128)) AS nguoiDeXuat
                        FOR JSON PATH, WITHOUT_ARRAY_WRAPPER))
            """, id.toString(), cu.tenGoc(), cu.idVi(), cu.tenVi(), cu.maVi(),
                maMoi, vi == null ? null : vi.getTenViThuoc(), vi == null ? null : vi.getMaDuocLieu(),
                taiKhoan, cu.maBai(), cu.tenGoc(), nguoiDeXuat);
        return true;
    }

    public List<Map<String, Object>> danhSach(String maBai, LocalDate tuNgay, LocalDate denNgay) {
        return jdbc.queryForList("""
            SELECT TOP (100) DATEADD(hour, 7, ThoiGian) AS ThoiGian,
                JSON_VALUE(NoiDungMoi, '$.taiKhoan') AS TaiKhoan,
                JSON_VALUE(NoiDungMoi, '$.nguoiDeXuat') AS NguoiDeXuat,
                JSON_VALUE(NoiDungMoi, '$.maBai') AS MaBai,
                JSON_VALUE(NoiDungMoi, '$.tenGoc') AS TenGoc,
                JSON_VALUE(CASE WHEN ISJSON(NoiDungCu) = 1 THEN NoiDungCu END, '$.tenVi') AS ViCu,
                JSON_VALUE(NoiDungMoi, '$.tenVi') AS ViMoi,
                JSON_VALUE(CASE WHEN ISJSON(NoiDungCu) = 1 THEN NoiDungCu END, '$.maVi') AS MaCu,
                JSON_VALUE(NoiDungMoi, '$.maVi') AS MaMoi
            FROM dbo.NhatKyHeThong
            WHERE TenBang = 'ThanhPhanBaiThuoc' AND HanhDong = 'APPROVE_MAPPING'
              AND JSON_VALUE(CASE WHEN ISJSON(NoiDungMoi) = 1 THEN NoiDungMoi END, '$.taiKhoan') IS NOT NULL
              AND (? = '' OR CHARINDEX(?, JSON_VALUE(CASE WHEN ISJSON(NoiDungMoi) = 1 THEN NoiDungMoi END, '$.maBai')) > 0)
              AND (CAST(? AS date) IS NULL OR ThoiGian >= DATEADD(hour, -7, CAST(? AS datetime2)))
              AND (CAST(? AS date) IS NULL OR ThoiGian < DATEADD(hour, 17, CAST(? AS datetime2)))
            ORDER BY MaNhatKy DESC
            """, maBai, maBai, tuNgay, tuNgay, denNgay, denNgay);
    }
}
