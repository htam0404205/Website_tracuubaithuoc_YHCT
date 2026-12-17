package com.example.websiteyhct.controller;

import com.example.websiteyhct.service.TraCuuService;
import com.example.websiteyhct.service.CongThucService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class BaiThuocController {

    private final TraCuuService service;
    private final CongThucService congThuc;

    public BaiThuocController(TraCuuService service, CongThucService congThuc) {
        this.service = service;
        this.congThuc = congThuc;
    }

    @GetMapping("/bai-thuoc/{id}")
    public String chiTiet(@PathVariable Long id, Model model) {
        model.addAttribute("bt", service.chiTietBaiThuoc(id));
        model.addAttribute("cacPhuong", congThuc.danhSach(id));
        return "bai-thuoc-chi-tiet";
    }
}
