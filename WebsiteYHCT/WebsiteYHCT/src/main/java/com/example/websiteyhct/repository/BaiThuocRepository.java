package com.example.websiteyhct.repository;

import com.example.websiteyhct.entity.BaiThuoc;

import org.springframework.data.domain.Page;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import org.springframework.data.domain.Pageable;

import java.util.List;
import java.util.Optional;

public interface BaiThuocRepository extends JpaRepository<BaiThuoc, Long> {
        // Short Vietnamese terms such as "ho" need exact accents and word boundaries.
        String DIEU_KIEN_TEN = """
                          and (:q = '' or
                               (length(:q) <= 2 and locate(
                                   collate(concat(' ', :q, ' ') as Vietnamese_100_CI_AS),
                                   collate(concat(' ', function('translate' as String, b.tenBaiThuoc, '.,:;!?()/–—-', '            '), ' ') as Vietnamese_100_CI_AS)) > 0)
                               or (length(:q) > 2 and locate(
                                   collate(replace(lower(:q), function('nchar' as String, 273), 'd') as Latin1_General_100_CI_AI),
                                   collate(replace(lower(b.tenBaiThuoc), function('nchar' as String, 273), 'd') as Latin1_General_100_CI_AI)) > 0))
                        """;

        @Query(value = "SELECT NEXT VALUE FOR dbo.Seq_BaiThuoc", nativeQuery = true)
        long layMaBaiThuocTiepTheo();

        @EntityGraph(attributePaths = { "theLamSang", "theLamSang.benhDanh" })
        @Query("""
                        select b from BaiThuoc b
                        left join b.theLamSang tls
                        left join tls.benhDanh bd
                        where (exists (select 1 from ThanhPhanBaiThuoc tp where tp.baiThuoc = b)
                               or b.maBaiThuoc like 'SACH-NVH-NV-%')
                        """ + DIEU_KIEN_TEN + """
                          and (:benh = '' or bd.tenBenhDanh = :benh or bd.maBenhDanh = :benh)
                          and (:the = ''  or tls.tenTheLamSang = :the or tls.maTheLamSang = :the)
                        """)
        Page<BaiThuoc> timKiem(@Param("q") String q,
                        @Param("benh") String benh,
                        @Param("the") String the,
                        Pageable pageable);

        @EntityGraph(attributePaths = { "theLamSang", "theLamSang.benhDanh" })
        @Query("""
                        select b from BaiThuoc b
                        left join b.theLamSang tls
                        left join tls.benhDanh bd
                        where (exists (select 1 from ThanhPhanBaiThuoc tp where tp.baiThuoc = b)
                               or b.maBaiThuoc like 'SACH-NVH-NV-%')
                        """ + DIEU_KIEN_TEN + """
                          and (:benh = '' or bd.tenBenhDanh = :benh or bd.maBenhDanh = :benh)
                          and (:the = ''  or tls.tenTheLamSang = :the or tls.maTheLamSang = :the)
                          and (:tp = '' or exists (select 1 from ThanhPhanBaiThuoc t
                                left join t.viThuoc v
                                where t.baiThuoc = b and (
                                    locate(collate(replace(lower(:tp), function('nchar' as String, 273), 'd') as Latin1_General_100_CI_AI),
                                           collate(replace(lower(t.tenGoc), function('nchar' as String, 273), 'd') as Latin1_General_100_CI_AI)) > 0
                                    or locate(collate(replace(lower(:tp), function('nchar' as String, 273), 'd') as Latin1_General_100_CI_AI),
                                              collate(replace(lower(v.tenViThuoc), function('nchar' as String, 273), 'd') as Latin1_General_100_CI_AI)) > 0
                                    or v.maDuocLieu = :tp))
                                or ((b.maBaiThuoc like 'SACH-NVH-NV-%'
                                     or locate(function('nchar' as String, 10), b.thanhPhanNguyenVan) > 0)
                                    and locate(collate(replace(lower(:tp), function('nchar' as String, 273), 'd') as Latin1_General_100_CI_AI),
                                               collate(replace(lower(b.thanhPhanNguyenVan), function('nchar' as String, 273), 'd') as Latin1_General_100_CI_AI)) > 0))
                        """)
        Page<BaiThuoc> khamPha(@Param("q") String q, @Param("benh") String benh,
                        @Param("the") String the, @Param("tp") String tp, Pageable pageable);

        @Query("select count(b) from BaiThuoc b where b.maBaiThuoc like 'SACH-NVH-NV-%' or exists (select 1 from ThanhPhanBaiThuoc tp where tp.baiThuoc = b)")
        long countCongKhai();

        @Override
        @EntityGraph(attributePaths = { "theLamSang", "theLamSang.benhDanh", "vanBan" })
        Optional<BaiThuoc> findById(Long id);

        @EntityGraph(attributePaths = { "theLamSang", "theLamSang.benhDanh" })
        @Query("""
                        select b from BaiThuoc b
                        where b.theLamSang.maTheLamSang = :maTheLamSang
                          and b.id <> :id
                          and exists (select 1 from ThanhPhanBaiThuoc tp where tp.baiThuoc = b)
                        order by b.tenBaiThuoc asc
                        """)
        List<BaiThuoc> findLienQuanCongKhai(@Param("maTheLamSang") String maTheLamSang,
                        @Param("id") Long id, Pageable pageable);

        @EntityGraph(attributePaths = { "theLamSang", "theLamSang.benhDanh", "vanBan" })
        @Query("""
            select b from BaiThuoc b
            left join b.theLamSang tls
            left join tls.benhDanh bd
            where (:kw = '' or b.tenBaiThuoc like concat('%', :kw, '%') or b.maBaiThuoc like concat('%', :kw, '%'))
              and (:benh = '' or bd.tenBenhDanh = :benh or bd.maBenhDanh = :benh)
              and (:the = '' or tls.tenTheLamSang = :the or tls.maTheLamSang = :the)
        """)
        Page<BaiThuoc> timKiemAdmin(@Param("kw") String kw, @Param("benh") String benh, @Param("the") String the, Pageable pageable);

        @Query(value = """
            select b from BaiThuoc b
            where (:kw = '' or b.tenBaiThuoc like concat('%', :kw, '%') or b.maBaiThuoc like concat('%', :kw, '%'))
            order by case
                when exists (select 1 from ThanhPhanBaiThuoc tp where tp.baiThuoc = b) then 0
                when trim(b.thanhPhanNguyenVan) <> '' then 1
                else 2 end, b.id desc
            """, countQuery = """
            select count(b) from BaiThuoc b
            where (:kw = '' or b.tenBaiThuoc like concat('%', :kw, '%') or b.maBaiThuoc like concat('%', :kw, '%'))
            """)
        Page<BaiThuoc> timKiemQuanLyThanhPhan(@Param("kw") String kw, Pageable pageable);

        @EntityGraph(attributePaths = { "theLamSang", "theLamSang.benhDanh" })
        @Query("select b from BaiThuoc b order by b.id asc")
        List<BaiThuoc> findGanDay(Pageable pageable);
}
