-- =============================================
-- Master Script: Khởi tạo Module Tài chính tài sản
-- PostgreSQL Version
-- =============================================

\set ON_ERROR_STOP on

\echo '============================================='
\echo 'HEMIS Data Warehouse - Module Tai Chinh Tai San'
\echo '============================================='
\echo ''

-- ============================================
-- BƯỚC 1: TẠO CÁC BẢNG DỮ LIỆU
-- ============================================

\echo 'Buoc 1: Tao cac table...'

\i sql_pg/tai_chinh_tai_san/tables/LoaiThuChi.sql
\i sql_pg/tai_chinh_tai_san/tables/ChiTietThuChi.sql
\i sql_pg/tai_chinh_tai_san/tables/KhoanNopNganSach.sql
\i sql_pg/tai_chinh_tai_san/tables/KhoanTrichLapQuy.sql
\i sql_pg/tai_chinh_tai_san/tables/TaiSanDonVi.sql
\i sql_pg/tai_chinh_tai_san/tables/ChiTietTaiSanDonVi.sql
\i sql_pg/tai_chinh_tai_san/tables/HoatDongTaiChinh.sql

-- ============================================
-- BƯỚC 2: TẠO CÁC VIEW
-- ============================================

\echo 'Buoc 2: Tao cac view...'

\i sql_pg/tai_chinh_tai_san/views/V_LoaiThuChi.sql
\i sql_pg/tai_chinh_tai_san/views/V_ChiTietThuChi.sql
\i sql_pg/tai_chinh_tai_san/views/V_KhoanNopNganSach.sql
\i sql_pg/tai_chinh_tai_san/views/V_KhoanTrichLapQuy.sql
\i sql_pg/tai_chinh_tai_san/views/V_TaiSanDonVi.sql
\i sql_pg/tai_chinh_tai_san/views/V_ChiTietTaiSanDonVi.sql
\i sql_pg/tai_chinh_tai_san/views/V_HoatDongTaiChinh.sql

-- ============================================
-- BƯỚC 3: TẠO CÁC FUNCTION IMPORT
-- ============================================

\echo 'Buoc 3: Tao cac function import...'

\i sql_pg/tai_chinh_tai_san/functions/import/FN_Import_LoaiThuChi.sql
\i sql_pg/tai_chinh_tai_san/functions/import/FN_Import_ChiTietThuChi.sql
\i sql_pg/tai_chinh_tai_san/functions/import/FN_Import_KhoanNopNganSach.sql
\i sql_pg/tai_chinh_tai_san/functions/import/FN_Import_KhoanTrichLapQuy.sql
\i sql_pg/tai_chinh_tai_san/functions/import/FN_Import_TaiSanDonVi.sql
\i sql_pg/tai_chinh_tai_san/functions/import/FN_Import_ChiTietTaiSanDonVi.sql
\i sql_pg/tai_chinh_tai_san/functions/import/FN_Import_HoatDongTaiChinh.sql

-- ============================================
-- BƯỚC 4: TẠO CÁC FUNCTION UPDATE
-- ============================================

\echo 'Buoc 4: Tao cac function update...'

\i sql_pg/tai_chinh_tai_san/functions/update/FN_Update_LoaiThuChi.sql
\i sql_pg/tai_chinh_tai_san/functions/update/FN_Update_ChiTietThuChi.sql
\i sql_pg/tai_chinh_tai_san/functions/update/FN_Update_KhoanNopNganSach.sql
\i sql_pg/tai_chinh_tai_san/functions/update/FN_Update_KhoanTrichLapQuy.sql
\i sql_pg/tai_chinh_tai_san/functions/update/FN_Update_TaiSanDonVi.sql
\i sql_pg/tai_chinh_tai_san/functions/update/FN_Update_ChiTietTaiSanDonVi.sql
\i sql_pg/tai_chinh_tai_san/functions/update/FN_Update_HoatDongTaiChinh.sql

-- ============================================
-- BƯỚC 5: TẠO CÁC FUNCTION DELETE
-- ============================================

\echo 'Buoc 5: Tao cac function delete...'

\i sql_pg/tai_chinh_tai_san/functions/delete/FN_Delete_LoaiThuChi.sql
\i sql_pg/tai_chinh_tai_san/functions/delete/FN_Delete_ChiTietThuChi.sql
\i sql_pg/tai_chinh_tai_san/functions/delete/FN_Delete_KhoanNopNganSach.sql
\i sql_pg/tai_chinh_tai_san/functions/delete/FN_Delete_KhoanTrichLapQuy.sql
\i sql_pg/tai_chinh_tai_san/functions/delete/FN_Delete_TaiSanDonVi.sql
\i sql_pg/tai_chinh_tai_san/functions/delete/FN_Delete_ChiTietTaiSanDonVi.sql
\i sql_pg/tai_chinh_tai_san/functions/delete/FN_Delete_HoatDongTaiChinh.sql

-- ============================================
-- HOÀN THÀNH
-- ============================================

\echo ''
\echo '[OK] Hoan thanh module Tai Chinh Tai San! (7 tables, 21 functions, 7 views)'
