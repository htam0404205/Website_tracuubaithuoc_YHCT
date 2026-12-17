package com.example.websiteyhct.controller.admin;

import com.example.websiteyhct.config.WebConfig;
import com.example.websiteyhct.dto.ViThuocForm;
import com.example.websiteyhct.entity.ViThuoc;
import com.example.websiteyhct.repository.ThanhPhanBaiThuocRepository;
import com.example.websiteyhct.repository.ViThuocRepository;
import com.example.websiteyhct.service.TraCuuService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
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
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.imageio.ImageIO;
import javax.imageio.ImageReader;
import javax.imageio.stream.ImageInputStream;
import java.awt.Color;
import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.Iterator;
import java.util.Optional;

@Controller
public class AdminViThuocController {

    private static final Logger LOGGER = LoggerFactory.getLogger(AdminViThuocController.class);
    private static final long MAX_IMAGE_BYTES = 5L * 1024 * 1024;
    private static final long MAX_IMAGE_PIXELS = 16_000_000L;

    private final ViThuocRepository viThuocRepo;
    private final ThanhPhanBaiThuocRepository thanhPhanRepo;
    private final WebConfig webConfig;
    private final TraCuuService traCuuService;

    public AdminViThuocController(ViThuocRepository viThuocRepo,
                                  ThanhPhanBaiThuocRepository thanhPhanRepo,
                                  WebConfig webConfig,
                                  TraCuuService traCuuService) {
        this.viThuocRepo = viThuocRepo;
        this.thanhPhanRepo = thanhPhanRepo;
        this.webConfig = webConfig;
        this.traCuuService = traCuuService;
    }

    @GetMapping("/admin/vi-thuoc")
    public String danhSach(@RequestParam(defaultValue = "") String keyword,
                           @RequestParam(defaultValue = "") String nguonGoc,
                           @RequestParam(defaultValue = "0") int page,
                           @RequestParam(defaultValue = "10") int size,
                           Model model) {
        int pageSize = TraCuuService.chuanHoaKichThuocTrang(size);
        Page<ViThuoc> trang = viThuocRepo.timKiemAdmin(
                keyword.trim(), nguonGoc,
                PageRequest.of(Math.max(0, page), pageSize, Sort.by("id").descending())
        );

        model.addAttribute("page", trang);
        model.addAttribute("keyword", keyword);
        model.addAttribute("nguonGoc", nguonGoc);
        model.addAttribute("size", pageSize);
        return "admin/vithuoc/list";
    }

    @GetMapping("/admin/vi-thuoc/new")
    public String taoMoi(Model model) {
        model.addAttribute("form", new ViThuocForm());
        return "admin/vithuoc/form";
    }

    @GetMapping("/admin/vi-thuoc/{id}/edit")
    public String chinhSua(@PathVariable Long id, Model model, RedirectAttributes ra) {
        Optional<ViThuoc> opt = viThuocRepo.findById(id);
        if (opt.isEmpty()) {
            ra.addFlashAttribute("flashError", "Không tìm thấy vị thuốc ID: " + id);
            return "redirect:/admin/vi-thuoc";
        }
        ViThuoc v = opt.get();
        ViThuocForm form = new ViThuocForm(
                v.getId(),
                v.getTenViThuoc(),
                v.getMaDuocLieu(),
                v.getTenKhoaHocDuocLieu(),
                v.getTenKhoaHocNguon(),
                v.getNguonGocNam(),
                v.getNguonGocBac()
        );
        model.addAttribute("form", form);
        return "admin/vithuoc/form";
    }

    @PostMapping("/admin/vi-thuoc")
    public String luuViThuoc(@ModelAttribute ViThuocForm form,
                             @RequestParam(value = "hinhAnhFile", required = false) MultipartFile hinhAnhFile,
                             RedirectAttributes ra) {
        ViThuoc v;
        BufferedImage anh = null;
        if (hinhAnhFile != null && !hinhAnhFile.isEmpty()) {
            try {
                anh = docAnh(hinhAnhFile);
            } catch (IOException e) {
                ra.addFlashAttribute("loi", "Ảnh phải là JPEG hoặc PNG hợp lệ, tối đa 5 MB và 16 triệu pixel.");
                return form.getMaDungChung() == null ? "redirect:/admin/vi-thuoc/new"
                        : "redirect:/admin/vi-thuoc/" + form.getMaDungChung() + "/edit";
            }
        }
        if (form.getMaDungChung() != null) {
            v = viThuocRepo.findById(form.getMaDungChung()).orElse(null);
            if (v == null) {
                ra.addFlashAttribute("loi", "Không tìm thấy vị thuốc để cập nhật.");
                return "redirect:/admin/vi-thuoc";
            }
        } else {
            v = new ViThuoc();
            v.setId(viThuocRepo.layMaViThuocTiepTheo());
        }

        v.setTenViThuoc(form.getTenViThuoc());
        v.setMaDuocLieu(form.getMaDuocLieu());
        v.setTenKhoaHocDuocLieu(form.getTenKhoaHocDuocLieu());
        v.setTenKhoaHocNguon(form.getTenKhoaHocNguon());
        v.setNguonGocNam(form.getNguonGocNam());
        v.setNguonGocBac(form.getNguonGocBac());

        viThuocRepo.save(v);

        if (anh != null) {
            try {
                luuAnh(v.getId(), anh);
            } catch (IOException e) {
                LOGGER.warn("Không lưu được ảnh vị thuốc {}", v.getId(), e);
                traCuuService.lamMoiCache();
                ra.addFlashAttribute("loi", "Đã lưu thông tin vị thuốc. Ảnh không cập nhật được.");
                return "redirect:/admin/vi-thuoc/" + v.getId() + "/edit";
            }
        }

        traCuuService.lamMoiCache();
        ra.addFlashAttribute("thongBao", "Đã lưu vị thuốc: " + v.getTenViThuoc());
        return "redirect:/admin/vi-thuoc/" + v.getId() + "/edit";
    }

    private BufferedImage docAnh(MultipartFile file) throws IOException {
        if (file.getSize() > MAX_IMAGE_BYTES) {
            throw new IOException("Ảnh vượt quá dung lượng cho phép");
        }
        try (InputStream input = file.getInputStream();
             ImageInputStream imageInput = ImageIO.createImageInputStream(input)) {
            if (imageInput == null) {
                throw new IOException("Không đọc được ảnh");
            }
            Iterator<ImageReader> readers = ImageIO.getImageReaders(imageInput);
            if (!readers.hasNext()) {
                throw new IOException("Không nhận diện được ảnh");
            }
            ImageReader reader = readers.next();
            try {
                String format = reader.getFormatName();
                if (!"JPEG".equalsIgnoreCase(format) && !"PNG".equalsIgnoreCase(format)) {
                    throw new IOException("Định dạng ảnh không được hỗ trợ");
                }
                reader.setInput(imageInput, true, true);
                int width = reader.getWidth(0);
                int height = reader.getHeight(0);
                if (width <= 0 || height <= 0 || (long) width * height > MAX_IMAGE_PIXELS) {
                    throw new IOException("Kích thước ảnh vượt quá giới hạn");
                }
                BufferedImage source = reader.read(0);
                BufferedImage jpeg = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);
                Graphics2D graphics = jpeg.createGraphics();
                try {
                    graphics.drawImage(source, 0, 0, Color.WHITE, null);
                } finally {
                    graphics.dispose();
                }
                return jpeg;
            } finally {
                reader.dispose();
            }
        }
    }

    private void luuAnh(Long id, BufferedImage anh) throws IOException {
        Path dir = webConfig.getViThuocUploadDir();
        Files.createDirectories(dir);
        Path tam = Files.createTempFile(dir, ".anh-", ".tmp");
        try {
            if (!ImageIO.write(anh, "JPEG", tam.toFile())) {
                throw new IOException("Không mã hóa được ảnh JPEG");
            }
            Files.move(tam, dir.resolve(id + ".jpg"), StandardCopyOption.ATOMIC_MOVE,
                    StandardCopyOption.REPLACE_EXISTING);
        } finally {
            Files.deleteIfExists(tam);
        }
    }

    @PostMapping("/admin/vi-thuoc/{id}/delete")
    public String xoaViThuoc(@PathVariable Long id, RedirectAttributes ra) {
        var dsBaiThuoc = thanhPhanRepo.findBaiThuocByViThuocId(id);
        if (!dsBaiThuoc.isEmpty()) {
            ra.addFlashAttribute("loi", "Không thể xóa vị thuốc đang được sử dụng trong " + dsBaiThuoc.size() + " bài thuốc");
            return "redirect:/admin/vi-thuoc";
        }
        viThuocRepo.deleteById(id);
        traCuuService.lamMoiCache();
        ra.addFlashAttribute("thongBao", "Đã xóa vị thuốc thành công");
        return "redirect:/admin/vi-thuoc";
    }
}
