-- =============================================
-- MASTER SCRIPT: Khởi tạo toàn bộ Database HEMIS
-- PostgreSQL Version
-- Chạy file này để tạo tất cả modules
-- =============================================

\set ON_ERROR_STOP on

\echo ''
\echo '============================================='
\echo ' HEMIS DATA WAREHOUSE - Database Setup'
\echo '============================================='
\echo ''

-- ============================================
-- BƯỚC 1: TẠO DANH MỤC DÙNG CHUNG
-- ============================================

\i sql_pg/danh_muc/init_danh_muc.sql
\echo ''

-- ============================================
-- BƯỚC 2: TẠO MODULE CÁN BỘ
-- ============================================

\i sql_pg/can_bo/init_can_bo.sql
\echo ''

-- ============================================
-- BƯỚC 3: TẠO MODULE HỢP TÁC DOANH NGHIỆP
-- ============================================

\i sql_pg/hop_tac_doanh_nghiep/init_hop_tac_doanh_nghiep.sql
\echo ''

-- ============================================
-- BƯỚC 4: TẠO MODULE NGÀNH ĐÀO TẠO
-- ============================================

\i sql_pg/nganh_dao_tao/init_nganh_dao_tao.sql
\echo ''

-- ============================================
-- BƯỚC 5: TẠO MODULE KHOA HỌC CÔNG NGHỆ
-- ============================================

\i sql_pg/khoa_hoc_cong_nghe/init_khoa_hoc_cong_nghe.sql
\echo ''

-- ============================================
-- BƯỚC 6: TẠO MODULE CƠ SỞ GIÁO DỤC
-- ============================================

\i sql_pg/co_so_giao_duc/init_co_so_giao_duc.sql
\echo ''

-- ============================================
-- BƯỚC 7: TẠO MODULE CHƯƠNG TRÌNH ĐÀO TẠO
-- ============================================

\i sql_pg/chuong_trinh_dao_tao/init_chuong_trinh_dao_tao.sql
\echo ''

-- ============================================
-- BƯỚC 8: TẠO MODULE NGƯỜI HỌC
-- ============================================

\i sql_pg/nguoi_hoc/init_nguoi_hoc.sql
\echo ''

-- ============================================
-- BƯỚC 9: TẠO MODULE TÀI CHÍNH TÀI SẢN
-- ============================================

\i sql_pg/tai_chinh_tai_san/init_tai_chinh_tai_san.sql
\echo ''

-- ============================================
-- BƯỚC 10: TẠO MODULE TUYỂN SINH
-- ============================================

\i sql_pg/tuyen_sinh/init_tuyen_sinh.sql
\echo ''

-- ============================================
-- BƯỚC 11: TẠO MODULE HỢP TÁC QUỐC TẾ
-- ============================================

\i sql_pg/hop_tac_quoc_te/init_hop_tac_quoc_te.sql
\echo ''

-- ============================================
-- BƯỚC 12: TẠO MODULE VĂN BẰNG CHỨNG CHỈ
-- ============================================

\i sql_pg/van_bang_chung_chi/init_van_bang_chung_chi.sql
\echo ''

-- ============================================
-- BƯỚC 13: TẠO MODULE CƠ SỞ VẬT CHẤT
-- ============================================

\i sql_pg/co_so_vat_chat/init_co_so_vat_chat.sql
\echo ''

-- ============================================
-- HOÀN THÀNH
-- ============================================

\echo ''
\echo '============================================='
\echo ' HOAN THANH KHOI TAO DATABASE WAREHOUSE!'
\echo '============================================='
\echo ''
\echo ' Module                  | Tables | Functions | Views'
\echo ' ------------------------|--------|-----------|------'
\echo ' Danh muc                |    154 |         - |     -'
\echo ' Nguoi hoc               |     11 |        33 |    11'
\echo ' Can bo                  |     22 |        66 |    22'
\echo ' Hop tac doanh nghiep    |      1 |         3 |     1'
\echo ' Nganh dao tao           |      6 |        18 |     6'
\echo ' Khoa hoc cong nghiep    |     11 |        33 |    11'
\echo ' Co so giao duc          |     13 |        39 |    13'
\echo ' Chuong trinh dao tao    |      6 |        18 |     6'
\echo ' Tai chinh tai san       |      7 |        21 |     7'
\echo ' Tuyen sinh              |      2 |         6 |     2'
\echo ' Hop tac quoc te         |     10 |        30 |    10'
\echo ' Van bang chung chi      |      1 |         3 |     1'
\echo ' Co so vat chat          |      9 |        27 |     9'
\echo ' ------------------------|--------|-----------|------'
\echo ' TONG CONG               |    253 |       297 |    99'
\echo ''