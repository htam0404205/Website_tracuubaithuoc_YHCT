package com.example.websiteyhct.controller.admin;

import com.example.websiteyhct.dto.BaiThuocForm;
import com.example.websiteyhct.entity.BaiThuoc;
import com.example.websiteyhct.entity.ThanhPhanBaiThuoc;
import com.example.websiteyhct.entity.TheLamSang;
import com.example.websiteyhct.entity.VanBanNguon;
import com.example.websiteyhct.entity.ViThuoc;
import com.example.websiteyhct.repository.BaiThuocRepository;
import com.example.websiteyhct.repository.BenhDanhRepository;
import com.example.websiteyhct.repository.ThanhPhanBaiThuocRepository;
import com.example.websiteyhct.repository.TheLamSangRepository;
import com.example.websiteyhct.repository.VanBanNguonRepository;
import com.example.websiteyhct.repository.ViThuocRepository;
import com.example.websiteyhct.service.TraCuuService;
import com.example.websiteyhct.service.NhatKyLienKetService;
import com.example.websiteyhct.service.CongThucService;
import java.security.Principal;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDateTime;
import java.text.Normalizer;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Optional;

@Controller
public class AdminBaiThuocController {

    private final BaiThuocRepository baiThuocRepo;
    private final TheLamSangRepository theLamSangRepo;
    private final BenhDanhRepository benhDanhRepo;
    private final VanBanNguonRepository vanBanRepo;
    private final ThanhPhanBaiThuocRepository thanhPhanRepo;
    private final ViThuocRepository viThuocRepo;
    private final TraCuuService traCuuService;
    private final NhatKyLienKetService nhatKyLienKet;
    private final CongThucService congThuc;

    public AdminBaiThuocController(BaiThuocRepository baiThuocRepo,
                                  TheLamSangRepository theLamSangRepo,
                                  BenhDanhRepository benhDanhRepo,
                                  VanBanNguonRepository vanBanRepo,
                                  ThanhPhanBaiThuocRepository thanhPhanRepo,
                                  ViThuocRepository viThuocRepo,
                                  TraCuuService traCuuService, NhatKyLienKetService nhatKyLienKet,
                                  CongThucService congThuc) {
        this.baiThuocRepo = baiThuocRepo;
        this.theLamSangRepo = theLamSangRepo;
        this.benhDanhRepo = benhDanhRepo;
        this.vanBanRepo = vanBanRepo;
        this.thanhPhanRepo = thanhPhanRepo;
        this.viThuocRepo = viThuocRepo;
        this.traCuuService = traCuuService;
        this.nhatKyLienKet = nhatKyLienKet;
        this.congThuc = congThuc;
    }

    @GetMapping("/admin/bai-thuoc")
    public String danhSach(@RequestParam(defaultValue = "") String keyword,
                           @RequestParam(defaultValue = "") String maBenhDanh,
                           @RequestParam(defaultValue = "") String maTheLamSang,
                           @RequestParam(defaultValue = "0") int page,
                           @RequestParam(defaultValue = "10") int size,
                           Model model) {
        int pageSize = TraCuuService.chuanHoaKichThuocTrang(size);
        Page<BaiThuoc> trang = baiThuocRepo.timKiemAdmin(
                keyword.trim(), maBenhDanh, maTheLamSang,
                PageRequest.of(Math.max(0, page), pageSize, Sort.by("id").descending())
        );

        model.addAttribute("page", trang);
        model.addAttribute("keyword", keyword);
        model.addAttribute("paramBenhDanh", maBenhDanh);
        model.addAttribute("paramTheLamSang", maTheLamSang);
        model.addAttribute("size", pageSize);
        model.addAttribute("dsBenhDanh", traCuuService.luaChonBenhDanh());
        model.addAttribute("dsTheLamSang", traCuuService.luaChonTheLamSang());
        return "admin/baithuoc/list";
    }

    @GetMapping("/admin/bai-thuoc/new")
    public String taoMoi(Model model) {
        model.addAttribute("form", new BaiThuocForm());
        model.addAttribute("theLamSangList", luaChonTheLamSang(null));
        model.addAttribute("vanBanList", vanBanRepo.findAll());
        return "admin/baithuoc/form";
    }

    @GetMapping("/admin/bai-thuoc/{id}/edit")
    public String chinhSua(@PathVariable Long id, Model model, RedirectAttributes ra) {
        Optional<BaiThuoc> opt = baiThuocRepo.findById(id);
        if (opt.isEmpty()) {
            ra.addFlashAttribute("flashError", "Không tìm thấy bài thuốc ID: " + id);
            return "redirect:/admin/bai-thuoc";
        }

        BaiThuoc b = opt.get();
        BaiThuocForm form = new BaiThuocForm(
                b.getId(),
                b.getMaBaiThuoc(),
                b.getTenBaiThuoc(),
                b.getTheLamSang() != null ? b.getTheLamSang().getMaTheLamSang() : null,
                b.getVanBan() != null ? b.getVanBan().getId() : null,
                b.getTrangBatDau(),
                b.getTrangKetThuc()
        );

        model.addAttribute("form", form);
        model.addAttribute("theLamSangList", luaChonTheLamSang(form.getMaTheLamSang()));
        model.addAttribute("vanBanList", vanBanRepo.findAll());
        model.addAttribute("thanhPhanList", thanhPhanRepo.findByBaiThuoc_IdOrderByViTri(id));
        model.addAttribute("viThuocList", viThuocRepo.findAll(Sort.by("tenViThuoc")));
        model.addAttribute("coCongThuc", congThuc.daCaiDat());
        model.addAttribute("cacPhuong", congThuc.danhSach(id));
        return "admin/baithuoc/form";
    }

    @PostMapping("/admin/bai-thuoc/{id}/cong-thuc")
    public String luuCongThuc(@PathVariable Long id, @RequestParam int viTri, @RequestParam String ten,
                              @RequestParam String thanhPhan, @RequestParam(defaultValue = "") String trang,
                              RedirectAttributes ra) {
        if (!baiThuocRepo.existsById(id) || !congThuc.daCaiDat()) {
            ra.addFlashAttribute("flashError", "Không tìm thấy bài hoặc chưa cài đặt công thức.");
            return "redirect:/admin/bai-thuoc";
        }
        ra.addFlashAttribute("congThucViTri", viTri);
        if (congThuc.luu(id, viTri, ten, thanhPhan, trang)) {
            ra.addFlashAttribute("congThucThongBao", "Đã lưu " + ten.strip() + ".");
            return "redirect:/admin/bai-thuoc/" + id + "/edit#luu-phuong-" + viTri;
        } else {
            ra.addFlashAttribute("congThucLoi",
                    "Chưa lưu được. Kiểm tra tên phương và nhập ít nhất một thành phần, tối đa ba cột mỗi dòng.");
            ra.addFlashAttribute("congThucNhap", new CongThucService.Phuong(viTri, ten, thanhPhan, trang));
        }
        return "redirect:/admin/bai-thuoc/" + id + "/edit#luu-phuong-" + viTri;
    }

    private List<TheLamSang> luaChonTheLamSang(String maDangLuu) {
        record NhanThe(String benhDanh, String theLamSang) {}
        var luaChon = new LinkedHashMap<NhanThe, TheLamSang>();
        for (TheLamSang the : theLamSangRepo.findAllByOrderByTenTheLamSangAsc()) {
            String benh = the.getBenhDanh() == null ? "" : the.getBenhDanh().getTenBenhDanh();
            var nhan = new NhanThe(chuanHoaNhan(benh), chuanHoaNhan(the.getTenTheLamSang()));
            luaChon.merge(nhan, the, (hienTai, ungVien) -> {
                if (hienTai.getMaTheLamSang().equals(maDangLuu)) return hienTai;
                if (ungVien.getMaTheLamSang().equals(maDangLuu)) return ungVien;
                return hienTai.getMaTheLamSang().compareTo(ungVien.getMaTheLamSang()) <= 0 ? hienTai : ungVien;
            });
        }
        return List.copyOf(luaChon.values());
    }

    private static String chuanHoaNhan(String nhan) {
        return Normalizer.normalize(nhan, Normalizer.Form.NFC)
                .replaceAll("(?U)\\s+", " ").strip().toLowerCase(Locale.ROOT);
    }

    @PostMapping("/admin/bai-thuoc")
    public String luuBaiThuoc(@ModelAttribute BaiThuocForm form, RedirectAttributes ra) {
        BaiThuoc b;
        if (form.getMaBaiThuocDungChung() != null) {
            b = baiThuocRepo.findById(form.getMaBaiThuocDungChung()).orElse(null);
            if (b == null) {
                ra.addFlashAttribute("flashError", "Không tìm thấy bài thuốc để cập nhật");
                return "redirect:/admin/bai-thuoc";
            }
            b.setNgayCapNhat(LocalDateTime.now());
        } else {
            b = new BaiThuoc();
            long nextId = baiThuocRepo.layMaBaiThuocTiepTheo();
            b.setId(nextId);
            b.setMaBaiThuoc("BT-THEM-" + nextId);
            b.setNgayTao(LocalDateTime.now());
            b.setNgayCapNhat(LocalDateTime.now());
        }

        b.setTenBaiThuoc(form.getTenBaiThuoc());

        if (form.getMaTheLamSang() != null && !form.getMaTheLamSang().isBlank()) {
            TheLamSang tls = theLamSangRepo.findById(form.getMaTheLamSang()).orElse(null);
            b.setTheLamSang(tls);
        }

        if (form.getMaVanBan() != null) {
            VanBanNguon vb = vanBanRepo.findById(form.getMaVanBan()).orElse(null);
            b.setVanBan(vb);
        } else {
            b.setVanBan(null);
        }

        b.setTrangBatDau(form.getTrangBatDau());
        b.setTrangKetThuc(form.getTrangKetThuc());

        baiThuocRepo.save(b);
        traCuuService.lamMoiCache();
        ra.addFlashAttribute("thongBao", "Đã lưu thành công bài thuốc " + b.getTenBaiThuoc());
        return "redirect:/admin/bai-thuoc";
    }

    @PostMapping("/admin/bai-thuoc/{id}/delete")
    public String xoaBaiThuoc(@PathVariable Long id, RedirectAttributes ra) {
        List<ThanhPhanBaiThuoc> tps = thanhPhanRepo.findByBaiThuoc_IdOrderByViTri(id);
        if (!tps.isEmpty()) {
            thanhPhanRepo.deleteAll(tps);
        }
        baiThuocRepo.deleteById(id);
        traCuuService.lamMoiCache();
        ra.addFlashAttribute("thongBao", "Đã xóa bài thuốc thành công");
        return "redirect:/admin/bai-thuoc";
    }

    @PostMapping("/admin/bai-thuoc/{id}/thanh-phan")
    public String themThanhPhan(@PathVariable Long id,
                                @RequestParam Integer viTri,
                                @RequestParam String tenGoc,
                                @RequestParam(required = false) String tenViThuoc,
                                jakarta.servlet.http.HttpServletRequest request, RedirectAttributes ra) {
        if (tenViThuoc != null && !tenViThuoc.isBlank() && !request.isUserInRole("ADMIN")) {
            throw new org.springframework.security.access.AccessDeniedException("Chỉ Admin được liên kết vị thuốc");
        }
        BaiThuoc b = baiThuocRepo.findById(id).orElse(null);
        if (b == null) {
            ra.addFlashAttribute("flashError", "Không tìm thấy bài thuốc");
            return "redirect:/admin/bai-thuoc";
        }

        ThanhPhanBaiThuoc tp = new ThanhPhanBaiThuoc();
        tp.setBaiThuoc(b);
        tp.setViTri(viTri != null ? viTri : 1);
        tp.setTenGoc(tenGoc.trim());

        if (tenViThuoc != null && !tenViThuoc.isBlank()) {
            Optional<ViThuoc> vtOpt = viThuocRepo.findFirstByTenViThuoc(tenViThuoc.trim());
            if (vtOpt.isPresent()) {
                tp.setViThuoc(vtOpt.get());
                tp.setTrangThai("EXACT");
            } else {
                tp.setViThuoc(null);
                tp.setTrangThai("NOT_FOUND");
            }
        } else {
            tp.setViThuoc(null);
            tp.setTrangThai("NOT_FOUND");
        }

        thanhPhanRepo.save(tp);
        traCuuService.lamMoiCache();
        ra.addFlashAttribute("thongBao", "Đã thêm thành phần: " + tenGoc);
        return "redirect:/admin/bai-thuoc/" + id + "/edit";
    }

    @PostMapping("/admin/bai-thuoc/{id}/thanh-phan/{tpId}/sua")
    public String suaThanhPhan(@PathVariable Long id, @PathVariable Long tpId,
                               @RequestParam(required = false) Long maViThuoc,
                               Principal principal, RedirectAttributes ra) {
        String redirect = "redirect:/admin/bai-thuoc/" + id + "/edit#thanh-phan";
        ViThuoc viThuoc = maViThuoc == null ? null : viThuocRepo.findById(maViThuoc).orElse(null);
        if (viThuoc == null) {
            ra.addFlashAttribute("flashError", "Hãy chọn vị thuốc có trong danh mục");
            return redirect;
        }
        if (!nhatKyLienKet.luu(tpId, id, viThuoc, principal.getName())) {
            ra.addFlashAttribute("flashError", "Không tìm thấy thành phần trong bài thuốc này");
            return redirect;
        }
        traCuuService.lamMoiCache();
        ra.addFlashAttribute("thongBao", "Đã liên kết vị thuốc " + viThuoc.getTenViThuoc());
        return redirect;
    }

    @PostMapping("/admin/bai-thuoc/{id}/thanh-phan/{tpId}/delete")
    public String xoaThanhPhan(@PathVariable Long id, @PathVariable Long tpId, RedirectAttributes ra) {
        if (thanhPhanRepo.xoaTheoBaiThuoc(tpId, id) == 0) {
            ra.addFlashAttribute("flashError", "Không tìm thấy thành phần trong bài thuốc này");
            return "redirect:/admin/bai-thuoc/" + id + "/edit";
        }
        traCuuService.lamMoiCache();
        ra.addFlashAttribute("thongBao", "Đã xóa thành phần bài thuốc");
        return "redirect:/admin/bai-thuoc/" + id + "/edit";
    }
}
