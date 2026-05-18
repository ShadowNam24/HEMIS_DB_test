-- =============================================
-- Master Script: Tạo toàn bộ bảng module Hợp tác doanh nghiệp
-- PostgreSQL Version
-- Chạy file này để tạo tất cả bảng module hop_tac_doanh_nghiep
-- =============================================

\set ON_ERROR_STOP on

\echo '============================================='
\echo 'HEMIS Data Warehouse - Module Hop Tac Doanh Nghiep'
\echo '============================================='
\echo ''

-- ============================================
-- BƯỚC 1: TẠO CÁC BẢNG
-- ============================================

\echo 'Buoc 1: Tao cac table...'

\i sql_pg/hop_tac_doanh_nghiep/tables/ToChucHopTacDoanhNghiep.sql

-- ============================================
-- BƯỚC 2: TẠO CÁC FUNCTIONS
-- ============================================

\echo 'Buoc 2: Tao cac function...'

\i sql_pg/hop_tac_doanh_nghiep/functions/import/FN_Import_ToChucHopTacDoanhNghiep.sql
\i sql_pg/hop_tac_doanh_nghiep/functions/update/FN_Update_ToChucHopTacDoanhNghiep.sql
\i sql_pg/hop_tac_doanh_nghiep/functions/delete/FN_Delete_ToChucHopTacDoanhNghiep.sql

-- ============================================
-- BƯỚC 3: TẠO CÁC VIEWS
-- ============================================

\echo 'Buoc 3: Tao cac view...'

\i sql_pg/hop_tac_doanh_nghiep/views/V_ToChucHopTacDoanhNghiep.sql

-- ============================================
-- HOÀN THÀNH
-- ============================================

\echo ''
\echo '[OK] Hoan thanh module Hop Tac Doanh Nghiep! (1 table, 3 functions, 1 view)'
