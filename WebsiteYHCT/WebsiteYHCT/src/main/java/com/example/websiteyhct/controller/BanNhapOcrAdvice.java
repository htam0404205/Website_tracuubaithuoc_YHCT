package com.example.websiteyhct.controller;

import com.example.websiteyhct.controller.admin.AdminBaiThuocController;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;

@ControllerAdvice(assignableTypes = {
        TrangChuController.class, AdminBaiThuocController.class, OcrThuSachController.class
})
public class BanNhapOcrAdvice {

    private final JdbcTemplate jdbc;

    public BanNhapOcrAdvice(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    @ModelAttribute("coBanNhapOcr")
    public boolean coBanNhapOcr() {
        return Boolean.TRUE.equals(jdbc.queryForObject("""
                SELECT CAST(CASE WHEN DB_NAME() = N'YHCT_ThuSach'
                    AND OBJECT_ID(N'dbo.MucOcrThuSach', N'U') IS NOT NULL THEN 1 ELSE 0 END AS bit)
                """, Boolean.class));
    }
}
