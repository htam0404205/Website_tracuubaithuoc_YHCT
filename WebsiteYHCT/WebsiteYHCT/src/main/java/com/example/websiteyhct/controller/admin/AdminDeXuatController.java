package com.example.websiteyhct.controller.admin;

import com.example.websiteyhct.service.DeXuatLienKetService;
import com.example.websiteyhct.service.TraCuuService;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.security.Principal;

@Controller
public class AdminDeXuatController {
    private final DeXuatLienKetService deXuat;
    private final TraCuuService traCuu;

    public AdminDeXuatController(DeXuatLienKetService deXuat, TraCuuService traCuu) {
        this.deXuat = deXuat;
        this.traCuu = traCuu;
    }

    @PostMapping("/admin/bai-thuoc/{bai}/thanh-phan/{id}/de-xuat")
    public String gui(@PathVariable long bai, @PathVariable long id, @RequestParam long maViThuoc,
                      Principal principal, RedirectAttributes redirect) {
        if (deXuat.gui(bai, id, maViThuoc, principal.getName())) {
            redirect.addFlashAttribute("thongBao", "Đã gửi đề xuất cho Admin.");
        } else {
            redirect.addFlashAttribute("loi", "Không thể gửi đề xuất. Hãy kiểm tra vị đã chọn và đề xuất đang chờ.");
        }
        return "redirect:/admin/bai-thuoc/" + bai + "/edit";
    }

    @GetMapping("/admin/de-xuat")
    public String danhSach(Principal principal, HttpServletRequest request, Model model) {
        model.addAttribute("deXuatList", deXuat.danhSach(principal.getName(), request.isUserInRole("ADMIN")));
        return "admin/lienket/de-xuat";
    }

    @PostMapping("/admin/de-xuat/{id}")
    public String xuLy(@PathVariable long id, @RequestParam boolean duyet,
                       @RequestParam(defaultValue = "") String lyDo,
                       Principal principal, RedirectAttributes redirect) {
        String ghiChu = lyDo.strip();
        if (ghiChu.length() > 300 || (!duyet && ghiChu.isEmpty())) {
            redirect.addFlashAttribute("loi", "Nhập lý do trả lại, tối đa 300 ký tự.");
        } else if (deXuat.xuLy(id, duyet, principal.getName(), ghiChu)) {
            if (duyet) traCuu.lamMoiCache();
            redirect.addFlashAttribute("thongBao", duyet ? "Đã duyệt và cập nhật liên kết." : "Đã trả lại đề xuất.");
        } else {
            redirect.addFlashAttribute("loi", "Đề xuất đã được xử lý hoặc liên kết đã đổi. Kiểm tra lại trước khi duyệt.");
        }
        return "redirect:/admin/de-xuat";
    }
}
