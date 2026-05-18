-- =============================================
-- Master Script: Tạo Database Module Người Học
-- PostgreSQL Version
-- Yêu cầu: Phải chạy init_danh_muc.sql trước!
-- =============================================

\set ON_ERROR_STOP on

\echo '============================================='
\echo 'HEMIS Data Warehouse - Module Nguoi Hoc'
\echo '============================================='
\echo ''

-- ============================================
-- BƯỚC 1: TẠO BẢNG CHÍNH NGUOIHOC
-- ============================================

\echo 'Buoc 1: Tao cac table...'

\i sql_pg/nguoi_hoc/tables/NguoiHoc.sql
\i sql_pg/nguoi_hoc/tables/HocTapSinhVien.sql
\i sql_pg/nguoi_hoc/tables/HocTapHocVien.sql
\i sql_pg/nguoi_hoc/tables/HocTapNghienCuuSinh.sql
\i sql_pg/nguoi_hoc/tables/GiaoDucTheChat.sql
\i sql_pg/nguoi_hoc/tables/ViPham.sql
\i sql_pg/nguoi_hoc/tables/HocBong.sql
\i sql_pg/nguoi_hoc/tables/ViecLamSauTotNghiep.sql
\i sql_pg/nguoi_hoc/tables/KhenThuong.sql
\i sql_pg/nguoi_hoc/tables/KyLuat.sql
\i sql_pg/nguoi_hoc/tables/VayTinDung.sql

-- ============================================
-- BƯỚC 2: TẠO FUNCTIONS (IMPORT)
-- ============================================

\echo 'Buoc 2: Tao cac function import...'

\i sql_pg/nguoi_hoc/functions/import/FN_Import_ThongTinChung.sql
\i sql_pg/nguoi_hoc/functions/import/FN_Import_HocTapSinhVien.sql
\i sql_pg/nguoi_hoc/functions/import/FN_Import_HocTapHocVien.sql
\i sql_pg/nguoi_hoc/functions/import/FN_Import_HocTapNghienCuuSinh.sql
\i sql_pg/nguoi_hoc/functions/import/FN_Import_GiaoDucTheChat.sql
\i sql_pg/nguoi_hoc/functions/import/FN_Import_ViPham.sql
\i sql_pg/nguoi_hoc/functions/import/FN_Import_HocBong.sql
\i sql_pg/nguoi_hoc/functions/import/FN_Import_ViecLamSauTotNghiep.sql
\i sql_pg/nguoi_hoc/functions/import/FN_Import_KhenThuong.sql
\i sql_pg/nguoi_hoc/functions/import/FN_Import_KyLuat.sql
\i sql_pg/nguoi_hoc/functions/import/FN_Import_VayTinDung.sql

-- ============================================
-- BƯỚC 3: TẠO FUNCTIONS (UPDATE)
-- ============================================

\echo 'Buoc 3: Tao cac function update...'

\i sql_pg/nguoi_hoc/functions/update/FN_Update_ThongTinChung.sql
\i sql_pg/nguoi_hoc/functions/update/FN_Update_HocTapSinhVien.sql
\i sql_pg/nguoi_hoc/functions/update/FN_Update_HocTapHocVien.sql
\i sql_pg/nguoi_hoc/functions/update/FN_Update_HocTapNghienCuuSinh.sql
\i sql_pg/nguoi_hoc/functions/update/FN_Update_GiaoDucTheChat.sql
\i sql_pg/nguoi_hoc/functions/update/FN_Update_ViPham.sql
\i sql_pg/nguoi_hoc/functions/update/FN_Update_HocBong.sql
\i sql_pg/nguoi_hoc/functions/update/FN_Update_ViecLamSauTotNghiep.sql
\i sql_pg/nguoi_hoc/functions/update/FN_Update_KhenThuong.sql
\i sql_pg/nguoi_hoc/functions/update/FN_Update_KyLuat.sql
\i sql_pg/nguoi_hoc/functions/update/FN_Update_VayTinDung.sql

-- ============================================
-- BƯỚC 4: TẠO FUNCTIONS (DELETE)
-- ============================================

\echo 'Buoc 4: Tao cac function delete...'

\i sql_pg/nguoi_hoc/functions/delete/FN_Delete_ThongTinChung.sql
\i sql_pg/nguoi_hoc/functions/delete/FN_Delete_HocTapSinhVien.sql
\i sql_pg/nguoi_hoc/functions/delete/FN_Delete_HocTapHocVien.sql
\i sql_pg/nguoi_hoc/functions/delete/FN_Delete_HocTapNghienCuuSinh.sql
\i sql_pg/nguoi_hoc/functions/delete/FN_Delete_GiaoDucTheChat.sql
\i sql_pg/nguoi_hoc/functions/delete/FN_Delete_ViPham.sql
\i sql_pg/nguoi_hoc/functions/delete/FN_Delete_HocBong.sql
\i sql_pg/nguoi_hoc/functions/delete/FN_Delete_ViecLamSauTotNghiep.sql
\i sql_pg/nguoi_hoc/functions/delete/FN_Delete_KhenThuong.sql
\i sql_pg/nguoi_hoc/functions/delete/FN_Delete_KyLuat.sql
\i sql_pg/nguoi_hoc/functions/delete/FN_Delete_VayTinDung.sql

-- ============================================
-- BƯỚC 5: TẠO VIEWS
-- ============================================

\echo 'Buoc 5: Tao cac view...'

\i sql_pg/nguoi_hoc/views/V_ThongTinChung.sql
\i sql_pg/nguoi_hoc/views/V_HocTapSinhVien.sql
\i sql_pg/nguoi_hoc/views/V_HocTapHocVien.sql
\i sql_pg/nguoi_hoc/views/V_HocTapNghienCuuSinh.sql
\i sql_pg/nguoi_hoc/views/V_GiaoDucTheChat.sql
\i sql_pg/nguoi_hoc/views/V_ViPham.sql
\i sql_pg/nguoi_hoc/views/V_HocBong.sql
\i sql_pg/nguoi_hoc/views/V_ViecLamSauTotNghiep.sql
\i sql_pg/nguoi_hoc/views/V_KhenThuong.sql
\i sql_pg/nguoi_hoc/views/V_KyLuat.sql
\i sql_pg/nguoi_hoc/views/V_VayTinDung.sql

-- ============================================
-- HOÀN THÀNH
-- ============================================

\echo ''
\echo '[OK] Hoan thanh module Nguoi Hoc! (11 tables, 33 functions, 11 views)'
