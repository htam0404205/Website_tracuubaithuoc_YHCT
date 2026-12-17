package com.example.websiteyhct.service;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CongThucService {
    private final JdbcTemplate jdbc;

    public CongThucService(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public record Phuong(int viTri, String ten, String thanhPhan, String trang) {
        public List<List<String>> dong() {
            return thanhPhan.lines().map(line -> List.of(line.split("\\s*\\|\\s*", -1))).toList();
        }
    }

    public boolean daCaiDat() {
        return Boolean.TRUE.equals(jdbc.queryForObject(
                "select cast(case when object_id('dbo.CongThucBaiThuoc', 'U') is null then 0 else 1 end as bit)",
                Boolean.class));
    }

    public List<Phuong> danhSach(long id) {
        if (!daCaiDat()) return List.of();
        return jdbc.query("""
                select ViTri, Ten, ThanhPhan, TrangNguon from dbo.CongThucBaiThuoc
                where MaBaiThuocDungChung = ? order by ViTri
                """, (rs, row) -> new Phuong(rs.getInt(1), rs.getString(2), rs.getString(3), rs.getString(4)), id);
    }

    public boolean luu(long id, int viTri, String ten, String thanhPhan, String trang) {
        var lines = thanhPhan.lines().filter(line -> !line.isBlank()).map(String::strip).toList();
        if (viTri < 1 || viTri > 999 || ten.isBlank() || ten.length() > 120 || trang.length() > 80
                || thanhPhan.length() > 10000 || lines.isEmpty()
                || lines.stream().anyMatch(line -> line.split("\\|", -1).length > 3
                        || line.split("\\|", -1)[0].isBlank())) {
            return false;
        }
        jdbc.update("""
                merge dbo.CongThucBaiThuoc with (holdlock) as c
                using (select ? as Ma, ? as ViTri, ? as Ten, ? as ThanhPhan, ? as Trang) as n
                on c.MaBaiThuocDungChung = n.Ma and c.ViTri = n.ViTri
                when matched then update set Ten = n.Ten, ThanhPhan = n.ThanhPhan, TrangNguon = n.Trang
                when not matched then insert (MaBaiThuocDungChung, ViTri, Ten, ThanhPhan, TrangNguon)
                    values (n.Ma, n.ViTri, n.Ten, n.ThanhPhan, n.Trang);
                """, id, viTri, ten.strip(), String.join("\n", lines), trang.strip());
        return true;
    }
}
