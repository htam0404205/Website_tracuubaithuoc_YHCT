package com.example.websiteyhct.controller;

import com.example.websiteyhct.service.TraCuuService;
import com.example.websiteyhct.service.CongThucService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Pattern;

@Controller
public class BaiThuocController {

    private static final Pattern BAT_DAU_PHUONG = Pattern.compile(
            "(?im)^\\h*(Phương\\h+\\d+)\\h*[.:]\\h*");

    private final TraCuuService service;
    private final CongThucService congThuc;

    public BaiThuocController(TraCuuService service, CongThucService congThuc) {
        this.service = service;
        this.congThuc = congThuc;
    }

    @GetMapping("/bai-thuoc/{id}")
    public String chiTiet(@PathVariable("id") Long id, Model model) {
        var baiThuoc = service.chiTietBaiThuoc(id);
        model.addAttribute("bt", baiThuoc);
        var cacPhuong = congThuc.danhSach(id);
        model.addAttribute("cacPhuong", cacPhuong);
        model.addAttribute("phuongNguyenVan", cacPhuong.isEmpty()
                ? tachPhuongNguyenVan(baiThuoc.thanhPhanNguyenVan()) : List.of());
        return "bai-thuoc-chi-tiet";
    }

    private static List<PhuongNguyenVan> tachPhuongNguyenVan(String noiDung) {
        if (noiDung == null) {
            return List.of();
        }
        var muc = BAT_DAU_PHUONG.matcher(noiDung);
        if (!muc.find() || !noiDung.substring(0, muc.start()).isBlank()) {
            return List.of();
        }

        var phuong = new ArrayList<PhuongNguyenVan>();
        do {
            String ten = muc.group(1);
            int batDau = muc.end();
            boolean conPhuong = muc.find();
            String thanhPhan = noiDung.substring(batDau, conPhuong ? muc.start() : noiDung.length()).strip();
            if (thanhPhan.isBlank()) {
                return List.of();
            }
            phuong.add(lapBangPhuong(ten, thanhPhan));
            if (!conPhuong) {
                return phuong.size() > 1 ? phuong : List.of();
            }
        } while (true);
    }

    private static PhuongNguyenVan lapBangPhuong(String ten, String noiDung) {
        var ghiChu = Pattern.compile("(?iu)\\.\\s+(?=Sách ghi\\b|Ghi chú\\b)").matcher(noiDung);
        boolean coGhiChu = ghiChu.find();
        String danhSach = coGhiChu ? noiDung.substring(0, ghiChu.start()) : noiDung;
        String ghiChuNguon = coGhiChu ? noiDung.substring(ghiChu.end()).strip() : "";

        var dong = new ArrayList<String>();
        int trongNgoac = 0;
        int batDau = 0;
        for (int i = 0; i < danhSach.length(); i++) {
            char kyTu = danhSach.charAt(i);
            if (kyTu == '(' || kyTu == '[') trongNgoac++;
            if ((kyTu == ')' || kyTu == ']') && trongNgoac > 0) trongNgoac--;
            if (trongNgoac == 0 && (kyTu == ',' || kyTu == ';' || kyTu == '\n')
                    && !(kyTu == ',' && i > 0 && i + 1 < danhSach.length()
                         && Character.isDigit(danhSach.charAt(i - 1))
                         && Character.isDigit(danhSach.charAt(i + 1)))
                    && !(kyTu == ',' && danhSach.substring(i + 1).stripLeading().matches(
                            "(?is)^(?:hoặc\\s|lá,\\s*rễ\\s|rễ\\s).*"))) {
                String muc = danhSach.substring(batDau, i).strip();
                if (!muc.isEmpty()) dong.add(muc);
                batDau = i + 1;
            }
        }
        String cuoi = danhSach.substring(batDau).strip();
        if (!cuoi.isEmpty()) dong.add(cuoi);
        return new PhuongNguyenVan(ten, List.copyOf(dong), ghiChuNguon);
    }

    public record PhuongNguyenVan(String ten, List<String> thanhPhan, String ghiChu) {}
}
