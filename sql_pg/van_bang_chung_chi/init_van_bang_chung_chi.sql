-- =============================================
-- Master Script: Tạo Database Module Văn bằng chứng chỉ
-- PostgreSQL Version
-- =============================================

\set ON_ERROR_STOP on

\echo '============================================='
\echo 'HEMIS Data Warehouse - Module Van bang chung chi'
\echo '============================================='
\echo ''

-- ============================================
-- BƯỚC 1: TẠO BẢNG CHÍNH
-- ============================================

\echo 'Buoc 1: Tao cac table...'

\i sql_pg/van_bang_chung_chi/tables/VanBang.sql

-- ============================================
-- BƯỚC 2: TẠO FUNCTIONS
-- ============================================

\echo 'Buoc 2: Tao cac function...'

\i sql_pg/van_bang_chung_chi/functions/import/FN_Import_VanBang.sql
\i sql_pg/van_bang_chung_chi/functions/update/FN_Update_VanBang.sql
\i sql_pg/van_bang_chung_chi/functions/delete/FN_Delete_VanBang.sql

-- ============================================
-- BƯỚC 3: TẠO VIEWS
-- ============================================

\echo 'Buoc 3: Tao cac view...'

\i sql_pg/van_bang_chung_chi/views/V_VanBang.sql

-- ============================================
-- HOÀN THÀNH
-- ============================================

\echo ''
\echo '[OK] Hoan thanh module Van bang chung chi! (1 table, 3 functions, 1 view)'
