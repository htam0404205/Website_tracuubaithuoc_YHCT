package com.example.websiteyhct.controller;

import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;

@Controller
public class OcrThuSachController {

    private static final int PAGE_SIZE = 30;
    private static final String FILTER = """
            FROM dbo.MucOcrThuSach
            WHERE CHARINDEX(?, TieuDeOcr COLLATE Latin1_General_100_CI_AI) > 0 OR ? = N''
            """;

    private final JdbcTemplate jdbc;

    public OcrThuSachController(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    @GetMapping({"/bai-thuoc/ban-nhap-ocr", "/ban-thu/ocr"})
    public String xemOcr(@RequestParam(defaultValue = "") String q,
                        @RequestParam(defaultValue = "0") int page,
                        @ModelAttribute("coBanNhapOcr") boolean coBanNhapOcr, Model model) {
        if (!coBanNhapOcr) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        }

        String keyword = q.strip();
        int total = jdbc.queryForObject("SELECT COUNT(*) " + FILTER, Integer.class, keyword, keyword);
        int pages = Math.max(1, (total + PAGE_SIZE - 1) / PAGE_SIZE);
        int current = Math.clamp(page, 0, pages - 1);
        var rows = jdbc.query("SELECT TrangPdf, SoMucOcr, TieuDeOcr " + FILTER + """
                ORDER BY ThuTu OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
                """, (rs, index) -> new MucOcr(rs.getInt("TrangPdf"),
                rs.getString("SoMucOcr"), rs.getString("TieuDeOcr")),
                keyword, keyword, current * PAGE_SIZE, PAGE_SIZE);
        model.addAttribute("rows", rows);
        model.addAttribute("q", keyword);
        model.addAttribute("total", total);
        model.addAttribute("current", current);
        model.addAttribute("pages", pages);
        return "ocr-thu-sach";
    }

    public record MucOcr(int trangPdf, String soMuc, String tieuDe) {}
}
