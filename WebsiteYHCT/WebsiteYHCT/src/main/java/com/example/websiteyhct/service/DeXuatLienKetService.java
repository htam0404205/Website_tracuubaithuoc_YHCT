package com.example.websiteyhct.service;

import com.example.websiteyhct.repository.ViThuocRepository;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;
import java.util.Objects;

@Service
public class DeXuatLienKetService {
    private final JdbcTemplate jdbc;
    private final ViThuocRepository viThuoc;
    private final NhatKyLienKetService nhatKy;

    public DeXuatLienKetService(JdbcTemplate jdbc, ViThuocRepository viThuoc, NhatKyLienKetService nhatKy) {
        this.jdbc = jdbc;
        this.viThuoc = viThuoc;
        this.nhatKy = nhatKy;
    }

    @Transactional
    public boolean gui(long bai, long thanhPhan, long vi, String nguoiGui) {
        return jdbc.update("""
            INSERT dbo.DeXuatLienKet (ThanhPhanId, ViCu, ViMoi, NguoiGui)
            SELECT t.Id, t.MaDungChungViThuoc, v.MaDungChung, ?
            FROM dbo.ThanhPhanBaiThuoc t WITH (UPDLOCK, HOLDLOCK)
            JOIN dbo.ViThuoc v ON v.MaDungChung = ?
            WHERE t.Id = ? AND t.MaBaiThuocDungChung = ?
              AND (t.MaDungChungViThuoc IS NULL OR t.MaDungChungViThuoc <> v.MaDungChung)
              AND NOT EXISTS (SELECT 1 FROM dbo.DeXuatLienKet d WHERE d.ThanhPhanId = t.Id AND d.TrangThai = 'PENDING')
            """, nguoiGui, vi, thanhPhan, bai) == 1;
    }

    public List<Map<String,Object>> danhSach(String nguoiGui, boolean admin) {
        return jdbc.queryForList("""
            SELECT TOP (100) d.*, t.TenGoc, b.MaBaiThuoc, cu.TenViThuoc AS TenViCu,
                   hienTai.TenViThuoc AS TenHienTai, moi.TenViThuoc AS TenViMoi, moi.MaDuocLieu
            FROM dbo.DeXuatLienKet d
            LEFT JOIN dbo.ThanhPhanBaiThuoc t ON t.Id = d.ThanhPhanId
            LEFT JOIN dbo.BaiThuoc b ON b.MaBaiThuocDungChung = t.MaBaiThuocDungChung
            LEFT JOIN dbo.ViThuoc cu ON cu.MaDungChung = d.ViCu
            LEFT JOIN dbo.ViThuoc hienTai ON hienTai.MaDungChung = t.MaDungChungViThuoc
            LEFT JOIN dbo.ViThuoc moi ON moi.MaDungChung = d.ViMoi
            WHERE (? = 1 OR d.NguoiGui = ?)
            ORDER BY CASE WHEN d.TrangThai = 'PENDING' THEN 0 ELSE 1 END, d.Id DESC
            """, admin ? 1 : 0, nguoiGui);
    }

    private record DeXuat(long thanhPhan, Long viCu, long viMoi, String nguoiGui) {}

    @Transactional
    public boolean xuLy(long id, boolean duyet, String nguoiXuLy, String lyDo) {
        var targets = jdbc.queryForList("SELECT ThanhPhanId FROM dbo.DeXuatLienKet WHERE Id = ?", Long.class, id);
        if (targets.isEmpty()) return false;
        var current = jdbc.query("""
            SELECT MaDungChungViThuoc FROM dbo.ThanhPhanBaiThuoc WITH (UPDLOCK, HOLDLOCK) WHERE Id = ?
            """, (rs, n) -> rs.getObject(1, Long.class), targets.getFirst());
        var rows = jdbc.query("""
            SELECT ThanhPhanId, ViCu, ViMoi, NguoiGui
            FROM dbo.DeXuatLienKet WITH (UPDLOCK, HOLDLOCK)
            WHERE Id = ? AND TrangThai = 'PENDING'
            """, (rs, n) -> new DeXuat(rs.getLong(1), rs.getObject(2, Long.class), rs.getLong(3), rs.getString(4)), id);
        if (rows.isEmpty()) return false;
        var deXuat = rows.getFirst();
        if (duyet) {
            var viMoi = viThuoc.findById(deXuat.viMoi());
            if (current.isEmpty() || !Objects.equals(current.getFirst(), deXuat.viCu()) || viMoi.isEmpty()) return false;
            if (!nhatKy.luu(deXuat.thanhPhan(), null, viMoi.get(), nguoiXuLy, deXuat.nguoiGui())) return false;
        }
        jdbc.update("""
            UPDATE dbo.DeXuatLienKet SET TrangThai = ?, NguoiXuLy = ?, NgayXuLy = SYSUTCDATETIME(), LyDo = ?
            WHERE Id = ?
            """, duyet ? "APPROVED" : "RETURNED", nguoiXuLy, lyDo, id);
        return true;
    }
}
