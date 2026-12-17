package com.example.websiteyhct.repository;


import com.example.websiteyhct.entity.ViThuoc;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface ViThuocRepository extends JpaRepository<ViThuoc,Long> {
    @Query(value = "SELECT NEXT VALUE FOR dbo.Seq_ViThuoc", nativeQuery = true)
    long layMaViThuocTiepTheo();

    @Query("select v from ViThuoc v where v.tenViThuoc like concat('%', :q, '%')")
    Page<ViThuoc> timTheoTen(@Param("q") String q, Pageable pageable);

    @Query("""
        select v from ViThuoc v
        where (:q = ''
          or locate(collate(replace(lower(:q), function('nchar' as String, 273), 'd') as Latin1_General_100_CI_AI),
                    collate(replace(lower(v.tenViThuoc), function('nchar' as String, 273), 'd') as Latin1_General_100_CI_AI)) > 0
          or locate(collate(:q as Latin1_General_100_CI_AI), collate(v.maDuocLieu as Latin1_General_100_CI_AI)) > 0
          or locate(collate(:q as Latin1_General_100_CI_AI), collate(v.tenKhoaHocDuocLieu as Latin1_General_100_CI_AI)) > 0
          or locate(collate(:q as Latin1_General_100_CI_AI), collate(v.tenKhoaHocNguon as Latin1_General_100_CI_AI)) > 0)
          and (:chuCai = '' or v.tenViThuoc like concat(:chuCai, '%'))
    """)
    Page<ViThuoc> timTheoTenVaChuCai(@Param("q") String q, @Param("chuCai") String chuCai, Pageable pageable);

    java.util.Optional<ViThuoc> findFirstByTenViThuoc(String tenViThuoc);

    @Query("""
        select v from ViThuoc v
        where (:kw = '' or v.tenViThuoc like concat('%', :kw, '%') or v.maDuocLieu like concat('%', :kw, '%'))
          and (:nguon = '' 
               or (:nguon = 'nam' and v.nguonGocNam = 'N')
               or (:nguon = 'bac' and v.nguonGocBac = 'B'))
    """)
    Page<ViThuoc> timKiemAdmin(@Param("kw") String kw, @Param("nguon") String nguon, Pageable pageable);
}
