-- =============================================
-- Master Script: Khởi tạo Module Tuyển sinh
-- PostgreSQL Version
-- =============================================

\set ON_ERROR_STOP on

\echo '============================================='
\echo 'HEMIS Data Warehouse - Module Tuyen Sinh'
\echo '============================================='
\echo ''

-- ============================================
-- BƯỚC 1: TẠO CÁC BẢNG DỮ LIỆU
-- ============================================

\echo 'Buoc 1: Tao cac table...'

\i sql_pg/tuyen_sinh/tables/ChiTieuTuyenSinh.sql
\i sql_pg/tuyen_sinh/tables/DuLieuTrungTuyen.sql

-- ============================================
-- BƯỚC 2: TẠO CÁC VIEW
-- ============================================

\echo 'Buoc 2: Tao cac view...'

\i sql_pg/tuyen_sinh/views/V_ChiTieuTuyenSinh.sql
\i sql_pg/tuyen_sinh/views/V_DuLieuTrungTuyen.sql

-- ============================================
-- BƯỚC 3: TẠO CÁC FUNCTION IMPORT
-- ============================================

\echo 'Buoc 3: Tao cac function import...'

\i sql_pg/tuyen_sinh/functions/import/FN_Import_ChiTieuTuyenSinh.sql
\i sql_pg/tuyen_sinh/functions/import/FN_Import_DuLieuTrungTuyen.sql

-- ============================================
-- BƯỚC 4: TẠO CÁC FUNCTION UPDATE
-- ============================================

\echo 'Buoc 4: Tao cac function update...'

\i sql_pg/tuyen_sinh/functions/update/FN_Update_ChiTieuTuyenSinh.sql
\i sql_pg/tuyen_sinh/functions/update/FN_Update_DuLieuTrungTuyen.sql

-- ============================================
-- BƯỚC 5: TẠO CÁC FUNCTION DELETE
-- ============================================

\echo 'Buoc 5: Tao cac function delete...'

\i sql_pg/tuyen_sinh/functions/delete/FN_Delete_ChiTieuTuyenSinh.sql
\i sql_pg/tuyen_sinh/functions/delete/FN_Delete_DuLieuTrungTuyen.sql

-- ============================================
-- HOÀN THÀNH
-- ============================================

\echo ''
\echo '[OK] Hoan thanh module Tuyen Sinh! (2 tables, 6 functions, 2 views)'
