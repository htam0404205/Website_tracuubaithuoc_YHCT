package com.example.websiteyhct.controller.admin;

import com.example.websiteyhct.entity.ThanhPhanBaiThuoc;
import com.example.websiteyhct.entity.ViThuoc;
import com.example.websiteyhct.repository.ThanhPhanBaiThuocRepository;
import com.example.websiteyhct.repository.BaiThuocRepository;
import com.example.websiteyhct.repository.ViThuocRepository;
import com.example.websiteyhct.service.TraCuuService;
import com.example.websiteyhct.service.NhatKyLienKetService;
import java.security.Principal;
import java.time.LocalDate;
import java.util.List;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Optional;
import java.util.HashMap;

@Controller
public class AdminLienKetController {

    private final ThanhPhanBaiThuocRepository thanhPhanRepo;
    private final ViThuocRepository viThuocRepo;
    private final TraCuuService traCuuService;
    private final BaiThuocRepository baiThuocRepo;
    private final NhatKyLienKetService nhatKyLienKet;

    public AdminLienKetController(ThanhPhanBaiThuocRepository thanhPhanRepo,
                                  ViThuocRepository viThuocRepo,
                                  TraCuuService traCuuService,
                                  BaiThuocRepository baiThuocRepo, NhatKyLienKetService nhatKyLienKet) {
        this.thanhPhanRepo = thanhPhanRepo;
        this.viThuocRepo = viThuocRepo;
        this.traCuuService = traCuuService;
        this.baiThuocRepo = baiThuocRepo;
        this.nhatKyLienKet = nhatKyLienKet;
    }

    @GetMapping("/admin/nhat-ky")
    public String nhatKy(@RequestParam(defaultValue = "") String maBai,
                         @RequestParam(required = false) LocalDate tuNgay,
                         @RequestParam(required = false) LocalDate denNgay, Model model) {
        model.addAttribute("maBai", maBai);
        model.addAttribute("tuNgay", tuNgay);
        model.addAttribute("denNgay", denNgay);
        if (tuNgay != null && denNgay != null && tuNgay.isAfter(denNgay)) {
            model.addAttribute("loi", "Ngày bắt đầu phải trước hoặc bằng ngày kết thúc.");
            model.addAttribute("lichSu", List.of());
        } else {
            model.addAttribute("lichSu", nhatKyLienKet.danhSach(maBai.trim(), tuNgay, denNgay));
        }
        return "admin/lienket/nhat-ky";
    }

    @GetMapping(value = "/admin/lien-ket", params = "!filter")
    public String danhSachTheoBai(@RequestParam(defaultValue = "") String keyword,
                                @RequestParam(defaultValue = "0") int page,
                                @RequestParam(defaultValue = "10") int size, Model model) {
        int pageSize = TraCuuService.chuanHoaKichThuocTrang(size);
        var trang = baiThuocRepo.timKiemQuanLyThanhPhan(keyword.trim(),
                PageRequest.of(Math.max(0, page), pageSize));
        var ids = trang.getContent().stream().map(bai -> bai.getId()).toList();
        var soThanhPhan = new HashMap<Long, Long>();
        if (!ids.isEmpty()) {
            for (Object[] row : thanhPhanRepo.demTheoBai(ids)) {
                soThanhPhan.put((Long) row[0], (Long) row[1]);
            }
        }
        model.addAttribute("page", trang);
        model.addAttribute("keyword", keyword);
        model.addAttribute("size", pageSize);
        model.addAttribute("soThanhPhan", soThanhPhan);
        return "admin/lienket/list";
    }

    @GetMapping(value = "/admin/lien-ket", params = "filter")
    public String review(@RequestParam(defaultValue = "") String keyword,
                         @RequestParam(defaultValue = "review") String filter,
                         @RequestParam(defaultValue = "0") int page,
                         @RequestParam(defaultValue = "10") int size,
                         Model model) {
        int pageSize = TraCuuService.chuanHoaKichThuocTrang(size);
        Page<ThanhPhanBaiThuoc> trang = thanhPhanRepo.timKiemReview(
                keyword.trim(), filter,
                PageRequest.of(Math.max(0, page), pageSize)
        );

        model.addAttribute("page", trang);
        model.addAttribute("keyword", keyword);
        model.addAttribute("filter", filter);
        model.addAttribute("size", pageSize);
        model.addAttribute("viThuocNames", traCuuService.danhSachTenViThuoc());
        return "admin/lienket/review";
    }

    @PostMapping("/admin/lien-ket/{id}")
    public String capNhatLienKet(@PathVariable Long id,
                                 @RequestParam(required = false) String tenViThuoc,
                                 @RequestParam(defaultValue = "") String keyword,
                                 @RequestParam(defaultValue = "0") int page,
                                 @RequestParam(defaultValue = "10") int size,
                                 @RequestParam(defaultValue = "all") String filter,
                                 Principal principal, RedirectAttributes ra) {
        int pageSize = TraCuuService.chuanHoaKichThuocTrang(size);
        Optional<ThanhPhanBaiThuoc> opt = thanhPhanRepo.findById(id);
        ra.addAttribute("keyword", keyword);
        ra.addAttribute("page", Math.max(0, page));
        ra.addAttribute("size", pageSize);
        ra.addAttribute("filter", filter);
        if (opt.isEmpty()) {
            ra.addFlashAttribute("loi", "Không tìm thấy thành phần ID: " + id);
            return "redirect:/admin/lien-ket";
        }

        ThanhPhanBaiThuoc tp = opt.get();
        ViThuoc viMoi = null;
        if (tenViThuoc != null && !tenViThuoc.isBlank()) {
            Optional<ViThuoc> vtOpt = viThuocRepo.findFirstByTenViThuoc(tenViThuoc.trim());
            if (vtOpt.isPresent()) {
                viMoi = vtOpt.get();
                ra.addFlashAttribute("thongBao", "Đã khớp thành phần \"" + tp.getTenGoc() + "\" với vị thuốc \"" + vtOpt.get().getTenViThuoc() + "\"");
            } else {
                ra.addFlashAttribute("loi", "Không tìm thấy vị thuốc \"" + tenViThuoc + "\" trong danh mục");
                return "redirect:/admin/lien-ket";
            }
        } else {
            ra.addFlashAttribute("thongBao", "Đã đưa thành phần \"" + tp.getTenGoc() + "\" về hàng chờ duyệt");
        }

        if (!nhatKyLienKet.luu(id, null, viMoi, principal.getName())) {
            ra.getFlashAttributes().remove("thongBao");
            ra.addFlashAttribute("loi", "Không tìm thấy thành phần ID: " + id);
            return "redirect:/admin/lien-ket";
        }
        traCuuService.lamMoiCache();
        return "redirect:/admin/lien-ket";
    }
}
