-- =============================================
-- HEMIS Data Warehouse - Module Chương trình đào tạo
-- PostgreSQL Version
-- =============================================

\echo '============================================='
\echo 'HEMIS Data Warehouse - Module Chuong Trinh Dao Tao'
\echo '============================================='
\echo ''

-- ============================================
-- BƯỚC 1: TẠO CÁC BẢNG DỮ LIỆU
-- ============================================
\echo 'Buoc 1: Tao cac table...'

-- Bảng chính
\i sql_pg/chuong_trinh_dao_tao/tables/ChuongTrinhDaoTao.sql

-- Bảng chi tiết (phụ thuộc vào bảng chính)
\i sql_pg/chuong_trinh_dao_tao/tables/NamApDung.sql
\i sql_pg/chuong_trinh_dao_tao/tables/QuyetDinhCapPhep.sql
\i sql_pg/chuong_trinh_dao_tao/tables/ThongTinKiemDinh.sql
\i sql_pg/chuong_trinh_dao_tao/tables/GiaHan.sql
\i sql_pg/chuong_trinh_dao_tao/tables/NgonNguGiangDay.sql

-- ============================================
-- BƯỚC 2: TẠO CÁC HÀM
-- ============================================
\echo 'Buoc 2: Tao cac function...'

-- Import functions
\i sql_pg/chuong_trinh_dao_tao/functions/import/FN_Import_ChuongTrinhDaoTao.sql
\i sql_pg/chuong_trinh_dao_tao/functions/import/FN_Import_NamApDung.sql
\i sql_pg/chuong_trinh_dao_tao/functions/import/FN_Import_QuyetDinhCapPhep.sql
\i sql_pg/chuong_trinh_dao_tao/functions/import/FN_Import_ThongTinKiemDinh.sql
\i sql_pg/chuong_trinh_dao_tao/functions/import/FN_Import_GiaHan.sql
\i sql_pg/chuong_trinh_dao_tao/functions/import/FN_Import_NgonNguGiangDay.sql

\i sql_pg/chuong_trinh_dao_tao/functions/update/FN_Update_ChuongTrinhDaoTao.sql
\i sql_pg/chuong_trinh_dao_tao/functions/update/FN_Update_NamApDung.sql
\i sql_pg/chuong_trinh_dao_tao/functions/update/FN_Update_QuyetDinhCapPhep.sql
\i sql_pg/chuong_trinh_dao_tao/functions/update/FN_Update_ThongTinKiemDinh.sql
\i sql_pg/chuong_trinh_dao_tao/functions/update/FN_Update_GiaHan.sql
\i sql_pg/chuong_trinh_dao_tao/functions/update/FN_Update_NgonNguGiangDay.sql

\i sql_pg/chuong_trinh_dao_tao/functions/delete/FN_Delete_ChuongTrinhDaoTao.sql
\i sql_pg/chuong_trinh_dao_tao/functions/delete/FN_Delete_NamApDung.sql
\i sql_pg/chuong_trinh_dao_tao/functions/delete/FN_Delete_QuyetDinhCapPhep.sql
\i sql_pg/chuong_trinh_dao_tao/functions/delete/FN_Delete_ThongTinKiemDinh.sql
\i sql_pg/chuong_trinh_dao_tao/functions/delete/FN_Delete_GiaHan.sql
\i sql_pg/chuong_trinh_dao_tao/functions/delete/FN_Delete_NgonNguGiangDay.sql

-- ============================================
-- BƯỚC 3: TẠO CÁC VIEW
-- ============================================
\echo 'Buoc 3: Tao cac view...'

\i sql_pg/chuong_trinh_dao_tao/views/V_ChuongTrinhDaoTao.sql
\i sql_pg/chuong_trinh_dao_tao/views/V_NamApDung.sql
\i sql_pg/chuong_trinh_dao_tao/views/V_QuyetDinhCapPhep.sql
\i sql_pg/chuong_trinh_dao_tao/views/V_ThongTinKiemDinh.sql
\i sql_pg/chuong_trinh_dao_tao/views/V_GiaHan.sql
\i sql_pg/chuong_trinh_dao_tao/views/V_NgonNguGiangDay.sql

-- ============================================
-- HOÀN THÀNH
-- ============================================

\echo ''
\echo '[OK] Hoan thanh module Chuong Trinh Dao Tao! (6 tables, 18 functions, 6 views)'
