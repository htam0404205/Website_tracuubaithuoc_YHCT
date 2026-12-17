package com.example.websiteyhct.service;

import com.example.websiteyhct.dto.*;
import com.example.websiteyhct.entity.*;
import com.example.websiteyhct.repository.*;
import jakarta.annotation.PostConstruct;
import org.springframework.data.domain.*;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;

@Service
public class TraCuuService {

    private static final int KICH_THUOC_TRANG_MAC_DINH = 10;
    private static final String CHUA_CO_BO_PHAN_DUNG = "Chưa có dữ liệu";
    private static final Set<Integer> KICH_THUOC_CHO_PHEP = Set.of(10, 20, 50, 100);

    private final BaiThuocRepository baiThuocRepo;
    private final BenhDanhRepository benhDanhRepo;
    private final TheLamSangRepository theLamSangRepo;
    private final ViThuocRepository viThuocRepo;
    private final ThanhPhanBaiThuocRepository thanhPhanRepo;

    private final Map<String, String> boPhanDungMap = new ConcurrentHashMap<>();

    private volatile List<LuaChon> cacheLuaChonBenhDanh;
    private volatile List<LuaChon> cacheLuaChonTheLamSang;
    private volatile List<String> cacheTenViThuoc;

    public static int chuanHoaKichThuocTrang(int size) {
        return KICH_THUOC_CHO_PHEP.contains(size) ? size : KICH_THUOC_TRANG_MAC_DINH;
    }

    public static int chuanHoaKichThuocTrangViThuoc(int size) {
        return switch (size) {
            case 24, 20 -> 24;
            case 48, 50 -> 48;
            case 96, 100 -> 96;
            default -> 12;
        };
    }

    public void lamMoiCache() {
        cacheLuaChonBenhDanh = null;
        cacheLuaChonTheLamSang = null;
        cacheTenViThuoc = null;
    }

    @PostConstruct
    public void napDuLieuBoPhanDung() {
        try (InputStream is = getClass().getResourceAsStream("/data/cay_thuoc_3033_tue_tinh.csv")) {
            if (is == null)
                return;
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(is, StandardCharsets.UTF_8))) {
                String line;
                boolean header = true;
                while ((line = reader.readLine()) != null) {
                    if (header) {
                        header = false;
                        continue;
                    }
                    List<String> cols = parseCsvLine(line);
                    if (cols.size() > 6) {
                        String boPhan = cols.get(6).trim();
                        if (!boPhan.isBlank() && cols.size() > 13 && !cols.get(13).isBlank()) {
                            int idxDash = boPhan.indexOf("–");
                            if (idxDash < 0)
                                idxDash = boPhan.indexOf("-");
                            String rutGon = idxDash > 0 ? boPhan.substring(0, idxDash).trim() : boPhan;
                            boPhanDungMap.merge(cols.get(13).trim(), rutGon,
                                    (cu, moi) -> cu.equalsIgnoreCase(moi) ? cu : CHUA_CO_BO_PHAN_DUNG);
                        }
                    }
                }
            }
        } catch (Exception ignored) {
        }
    }

    private static List<String> parseCsvLine(String line) {
        List<String> tokens = new ArrayList<>();
        StringBuilder sb = new StringBuilder();
        boolean inQuotes = false;
        for (int i = 0; i < line.length(); i++) {
            char c = line.charAt(i);
            if (c == '"') {
                if (inQuotes && i + 1 < line.length() && line.charAt(i + 1) == '"') {
                    sb.append('"');
                    i++;
                } else {
                    inQuotes = !inQuotes;
                }
            } else if (c == ',' && !inQuotes) {
                tokens.add(sb.toString());
                sb.setLength(0);
            } else {
                sb.append(c);
            }
        }
        tokens.add(sb.toString());
        return tokens;
    }

    public String layBoPhanDung(ViThuoc v) {
        return boPhanDungMap.getOrDefault(String.valueOf(v.getId()), CHUA_CO_BO_PHAN_DUNG);
    }

    public List<String> danhSachBoPhanDung() {
        return boPhanDungMap.values().stream()
                .filter(bp -> !CHUA_CO_BO_PHAN_DUNG.equals(bp))
                .distinct().sorted(String.CASE_INSENSITIVE_ORDER).toList();
    }

    public TraCuuService(BaiThuocRepository baiThuocRepo,
            BenhDanhRepository benhDanhRepo,
            TheLamSangRepository theLamSangRepo,
            ViThuocRepository viThuocRepo, ThanhPhanBaiThuocRepository thanhPhanRepo) {
        this.baiThuocRepo = baiThuocRepo;
        this.benhDanhRepo = benhDanhRepo;
        this.theLamSangRepo = theLamSangRepo;
        this.viThuocRepo = viThuocRepo;
        this.thanhPhanRepo = thanhPhanRepo;
    }

    @Transactional(readOnly = true)
    public Page<BaiThuocDong> timBaiThuoc(String q, String maBenhDanh, String maTheLamSang, int trang, int size) {
        String tuKhoa = (q == null) ? "" : q.trim();
        int kichThuoc = chuanHoaKichThuocTrang(size);
        Pageable pg = PageRequest.of(Math.max(trang, 0), kichThuoc, Sort.by("tenBaiThuoc").and(Sort.by("id")));
        return baiThuocRepo.timKiem(tuKhoa, maBenhDanh, maTheLamSang, pg)
                .map(b -> {
                    var tls = b.getTheLamSang();
                    String tenThe = (tls != null) ? tls.getTenTheLamSang() : "";
                    String tenBenh = (tls != null && tls.getBenhDanh() != null)
                            ? tls.getBenhDanh().getTenBenhDanh()
                            : "";
                    return new BaiThuocDong(
                            b.getId(),
                            b.getMaBaiThuoc(),
                            b.getTenBaiThuoc(),
                            tenThe,
                            tenBenh);
                });
    }

    @Transactional(readOnly = true)
    public Page<BaiThuocDong> timBaiThuoc(String q, String maBenhDanh, String maTheLamSang, int trang) {
        return timBaiThuoc(q, maBenhDanh, maTheLamSang, trang, KICH_THUOC_TRANG_MAC_DINH);
    }

    @Transactional(readOnly = true)
    public Page<ViThuocDong> timViThuoc(String q, String chuCai, String sort, int trang, int size) {
        return timViThuoc(q, chuCai, "", sort, trang, size);
    }

    @Transactional(readOnly = true)
    public Page<ViThuocDong> timViThuoc(String q, String chuCai, String boPhanDung, String sort, int trang, int size) {
        String tuKhoa = (q == null) ? "" : q.trim();
        String chu = (chuCai == null) ? "" : chuCai.trim();
        int kichThuoc = switch (size) {
            case 12, 24, 48, 96 -> size;
            default -> chuanHoaKichThuocTrang(size);
        };
        Sort s = switch (sort != null ? sort : "ten-tang") {
            case "ten-giam" -> Sort.by("tenViThuoc").descending().and(Sort.by("id"));
            case "ma" -> Sort.by("id").ascending();
            default -> Sort.by("tenViThuoc").ascending().and(Sort.by("id"));
        };
        Pageable pg = PageRequest.of(Math.max(trang, 0), kichThuoc, s);
        if (boPhanDung == null || boPhanDung.isBlank()) {
            return viThuocRepo.timTheoTenVaChuCai(tuKhoa, chu, pg).map(this::viThuocDong);
        }
        List<ViThuoc> ketQua = viThuocRepo.timTheoTenVaChuCai(tuKhoa, chu, Pageable.unpaged(s)).stream()
                .filter(v -> layBoPhanDung(v).equalsIgnoreCase(boPhanDung.strip()))
                .toList();
        int batDau = (int) Math.min(pg.getOffset(), ketQua.size());
        int ketThuc = (int) Math.min((long) batDau + kichThuoc, ketQua.size());
        return new PageImpl<>(ketQua.subList(batDau, ketThuc), pg, ketQua.size()).map(this::viThuocDong);
    }

    private ViThuocDong viThuocDong(ViThuoc v) {
        String tenKhoaHoc = v.getTenKhoaHocDuocLieu();
        if (tenKhoaHoc == null || tenKhoaHoc.isBlank()) {
            tenKhoaHoc = v.getTenKhoaHocNguon();
        }
        return new ViThuocDong(v.getId(), v.getTenViThuoc(), v.getMaDuocLieu(), nguonGoc(v),
                tenKhoaHoc, layBoPhanDung(v));
    }

    @Transactional(readOnly = true)
    public Page<ViThuocDong> timViThuoc(String q, String chuCai, String sort, int trang) {
        return timViThuoc(q, chuCai, sort, trang, KICH_THUOC_TRANG_MAC_DINH);
    }

    @Transactional(readOnly = true)
    public Page<ViThuocDong> timViThuoc(String q, int trang) {
        return timViThuoc(q, "", "ten-tang", trang, KICH_THUOC_TRANG_MAC_DINH);
    }

    @Transactional(readOnly = true)
    public List<BenhDanh> danhSachBenhDanh() {
        return benhDanhRepo.findAll(Sort.by("tenBenhDanh"));
    }

    @Transactional(readOnly = true)
    public List<TheLamSang> danhSachTheLamSang() {
        return theLamSangRepo.findAllByOrderByTenTheLamSangAsc();
    }

    @Transactional(readOnly = true)
    public long demBaiThuoc() {
        return baiThuocRepo.count();
    }

    @Transactional(readOnly = true)
    public long demBaiThuocCongKhai() {
        return baiThuocRepo.countCongKhai();
    }

    @Transactional(readOnly = true)
    public long demViThuoc() {
        return viThuocRepo.count();
    }

    @Transactional(readOnly = true)
    public long demBenhDanh() {
        return benhDanhRepo.count();
    }

    @Transactional(readOnly = true)
    public long demThanhPhan() {
        return thanhPhanRepo.count();
    }

    @Transactional(readOnly = true)
    public List<BenhDanhDong> benhDanhNoiBat(int soLuong) {
        return benhDanhRepo.noiBat(PageRequest.of(0, soLuong));
    }

    @Transactional(readOnly = true)
    public Page<BaiThuocThe> khamPha(String q, String benh, String the, String thanhPhan,
            String sort, int trang, int size) {
        int kichThuoc = chuanHoaKichThuocTrang(size);
        Pageable pg = PageRequest.of(Math.max(trang, 0), kichThuoc, sapXep(sort));
        Page<BaiThuoc> p = baiThuocRepo.khamPha(q.trim(), benh, the, thanhPhan.trim(), pg);
        return new PageImpl<>(chuyenThanhThe(p.getContent()), pg, p.getTotalElements());
    }

    @Transactional(readOnly = true)
    public Page<BaiThuocThe> khamPha(String q, String benh, String the, String thanhPhan,
            String sort, int trang) {
        return khamPha(q, benh, the, thanhPhan, sort, trang, KICH_THUOC_TRANG_MAC_DINH);
    }

    private List<BaiThuocThe> chuyenThanhThe(List<BaiThuoc> ds) {
        List<Long> ids = ds.stream().map(b -> b.getId()).toList();
        Map<Long, List<String>> tp = new HashMap<>();
        if (!ids.isEmpty()) {
            for (ThanhPhanRut r : thanhPhanRepo.rutGon(ids)) {
                tp.computeIfAbsent(r.baiThuocId(), k -> new ArrayList<>()).add(r.tenGoc());
            }
        }
        return ds.stream().map(b -> {
            List<String> t = tp.getOrDefault(b.getId(), List.of());
            String xemTruoc = String.join(" · ", t.stream().limit(4).toList()) + (t.size() > 4 ? " …" : "");
            TheLamSang the = b.getTheLamSang();
            BenhDanh benh = the == null ? null : the.getBenhDanh();
            return new BaiThuocThe(b.getId(), b.getMaBaiThuoc(), b.getTenBaiThuoc(), loaiBai(b.getMaBaiThuoc()),
                    t.size(), xemTruoc, the == null ? null : the.getTenTheLamSang(),
                    benh == null ? null : benh.getTenBenhDanh());
        }).toList();
    }

    // Chỉ nhận các giá trị sắp xếp cho phép (tránh người dùng gõ tên cột bất kỳ vào
    // URL).
    // Thêm "id" cuối cùng vì tên bài thuốc có thể trùng nhau (nhiều bài cùng tên),
    // nếu không thì phân trang bị lộn.
    private static Sort sapXep(String sort) {
        return switch (sort) {
            case "ten-giam" -> Sort.by("tenBaiThuoc").descending().and(Sort.by("id"));
            case "ma" -> Sort.by("maBaiThuoc").and(Sort.by("id"));
            default -> Sort.by("tenBaiThuoc").and(Sort.by("id"));
        };
    }

    // Suy loại bài từ đuôi mã (U62.392.5.01.CP001 -> CP)
    private static String loaiBai(String ma) {
        int i = ma.lastIndexOf('.');
        String duoi = (i >= 0 ? ma.substring(i + 1) : ma).toUpperCase().replace('Ð', 'Đ');
        if (duoi.startsWith("CP"))
            return "Bài thuốc cổ phương";
        if (duoi.startsWith("ĐP"))
            return "Đối pháp lập phương";
        if (duoi.startsWith("NP"))
            return "Nghiệm phương";
        if (duoi.startsWith("BT"))
            return "Bài thuốc tham khảo";
        if (duoi.startsWith("DN"))
            return "Đối nghiệm";
        if (duoi.startsWith("TN"))
            return "Thuốc nam";
        return "Bài thuốc";
    }

    @Transactional(readOnly = true)
    public List<LuaChon> luaChonBenhDanh() {
        List<LuaChon> cached = cacheLuaChonBenhDanh;
        if (cached != null) {
            return cached;
        }
        Map<String, LuaChon> unique = new LinkedHashMap<>();
        for (BenhDanh b : benhDanhRepo.findAll(Sort.by("tenBenhDanh"))) {
            String ten = b.getTenBenhDanh() == null ? "" : b.getTenBenhDanh().trim();
            if (!ten.isEmpty()) {
                unique.putIfAbsent(ten, new LuaChon(ten, ten, ""));
            }
        }
        cached = List.copyOf(unique.values());
        cacheLuaChonBenhDanh = cached;
        return cached;
    }

    @Transactional(readOnly = true)
    public List<LuaChon> luaChonTheLamSang() {
        List<LuaChon> cached = cacheLuaChonTheLamSang;
        if (cached != null) {
            return cached;
        }
        Map<String, LuaChon> unique = new LinkedHashMap<>();
        for (TheLamSang t : theLamSangRepo.findAllByOrderByTenTheLamSangAsc()) {
            String tenThe = t.getTenTheLamSang() == null ? "" : t.getTenTheLamSang().trim();
            String tenBenh = (t.getBenhDanh() != null && t.getBenhDanh().getTenBenhDanh() != null)
                    ? t.getBenhDanh().getTenBenhDanh().trim()
                    : "";
            if (!tenThe.isEmpty()) {
                String key = tenBenh + "|" + tenThe;
                unique.putIfAbsent(key, new LuaChon(tenThe, tenThe, tenBenh));
            }
        }
        cached = List.copyOf(unique.values());
        cacheLuaChonTheLamSang = cached;
        return cached;
    }

    @Transactional(readOnly = true)
    public List<String> danhSachTenViThuoc() {
        List<String> cached = cacheTenViThuoc;
        if (cached != null) {
            return cached;
        }
        Set<String> names = new LinkedHashSet<>();
        for (ViThuoc v : viThuocRepo.findAll(Sort.by("tenViThuoc"))) {
            if (v.getTenViThuoc() != null && !v.getTenViThuoc().isBlank()) {
                names.add(v.getTenViThuoc().trim());
            }
        }
        cached = List.copyOf(names);
        cacheTenViThuoc = cached;
        return cached;
    }

    private static final java.time.format.DateTimeFormatter NGAY = java.time.format.DateTimeFormatter
            .ofPattern("dd/MM/yyyy");

    @Transactional(readOnly = true)
    public BaiThuocChiTiet chiTietBaiThuoc(Long id) {
        BaiThuoc b = baiThuocRepo.findById(id)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Không tìm thấy bài thuốc"));
        TheLamSang t = b.getTheLamSang();
        BenhDanh bd = t == null ? null : t.getBenhDanh();

        List<ThanhPhanDong> tp = thanhPhanRepo.findByBaiThuoc_IdOrderByViTri(id).stream()
                .map(x -> new ThanhPhanDong(x.getViTri(), x.getTenGoc(), x.getTrangThai(),
                        x.getViThuoc() == null ? null : x.getViThuoc().getId(), thongTinThanhPhan(x)))
                .toList();

        VanBanNguon vb = b.getVanBan();
        String trang = null;
        if (b.getTrangBatDau() != null) {
            boolean khac = b.getTrangKetThuc() != null && !b.getTrangKetThuc().equals(b.getTrangBatDau());
            trang = khac ? b.getTrangBatDau() + "–" + b.getTrangKetThuc() : String.valueOf(b.getTrangBatDau());
        }
        String ghiChu = (b.getNgayTao() == null ? "" : "Tạo ngày " + b.getNgayTao().format(NGAY))
                + (b.getNgayCapNhat() == null ? "" : " · Cập nhật lần cuối " + b.getNgayCapNhat().format(NGAY));

        List<BaiThuocThe> lienQuan = t == null ? List.of() : chuyenThanhThe(
                baiThuocRepo.findLienQuanCongKhai(t.getMaTheLamSang(), id, PageRequest.of(0, 2)));

        String nguyenVan = b.getThanhPhanNguyenVan();
        boolean hienThiNguyenVan = b.getMaBaiThuoc().startsWith("SACH-NVH-NV-")
                || (nguyenVan != null && nguyenVan.contains("\n"));

        return new BaiThuocChiTiet(b.getId(), b.getMaBaiThuoc(), b.getTenBaiThuoc(), loaiBai(b.getMaBaiThuoc()),
                bd == null ? null : bd.getMaBenhDanh(), bd == null ? null : bd.getTenBenhDanh(),
                t == null ? null : t.getMaTheLamSang(), t == null ? null : t.getTenTheLamSang(), tp,
                hienThiNguyenVan ? nguyenVan : null,
                vb != null,
                vb == null ? null : vb.getSoHieu(),
                vb == null ? null : vb.getTenVanBan(),
                vb == null ? null : vb.getCoQuanBanHanh(),
                vb == null || vb.getNgayBanHanh() == null ? null : vb.getNgayBanHanh().format(NGAY),
                b.getNguonUrl(), trang, ghiChu, lienQuan);
    }

    private static String nguonGoc(ViThuoc v) {
        boolean nam = v.getNguonGocNam() != null && v.getNguonGocNam() == 'N';
        boolean bac = v.getNguonGocBac() != null && v.getNguonGocBac() == 'B';
        if (nam && bac)
            return "Nam, Bắc";
        if (nam)
            return "Nam";
        if (bac)
            return "Bắc";
        return "";
    }

    private static String thongTinThanhPhan(ThanhPhanBaiThuoc x) {
        ViThuoc v = x.getViThuoc();
        if (v == null) {
            return "REVIEW".equals(x.getTrangThai()) ? "Chờ duyệt mã vị thuốc"
                    : "Chưa khớp danh mục vị thuốc";
        }
        StringBuilder s = new StringBuilder();
        if (v.getTenKhoaHocNguon() != null && !v.getTenKhoaHocNguon().isBlank())
            s.append(v.getTenKhoaHocNguon());
        String ng = nguonGoc(v);
        if (!ng.isEmpty())
            s.append(s.length() > 0 ? " · " : "").append("Nguồn gốc ").append(ng);
        return s.length() > 0 ? s.toString() : "Đã khớp danh mục vị thuốc";
    }

    @Transactional(readOnly = true)
    public List<BaiThuocThe> timBaiThuocCoDungViThuoc(Long viThuocId) {
        return chuyenThanhThe(thanhPhanRepo.findBaiThuocByViThuocId(viThuocId));
    }

    @Transactional(readOnly = true)
    public List<BaiThuoc> danhSachGanDay() {
        return baiThuocRepo.findGanDay(PageRequest.of(0, 5));
    }
}
