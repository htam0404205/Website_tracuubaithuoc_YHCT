package com.example.websiteyhct.dto;

public record ViThuocDong(Long id, String tenViThuoc, String maDuocLieu, String nguonGoc, String tenKhoaHoc, String boPhanDung) {
    public ViThuocDong(Long id, String tenViThuoc, String maDuocLieu, String nguonGoc, String tenKhoaHoc) {
        this(id, tenViThuoc, maDuocLieu, nguonGoc, tenKhoaHoc, "Đang cập nhật");
    }
}
