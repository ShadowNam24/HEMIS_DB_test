-- =============================================
-- Master Script: Tạo Database Module Hợp tác quốc tế
-- PostgreSQL Version
-- Yêu cầu: Phải chạy init_danh_muc.sql trước!
-- =============================================

\set ON_ERROR_STOP on

\echo '============================================='
\echo 'HEMIS Data Warehouse - Module Hop Tac Quoc Te'
\echo '============================================='
\echo ''

-- ============================================
-- BƯỚC 1: TẠO CÁC TABLE
-- ============================================

\echo 'Buoc 1: Tao cac table...'

\i sql_pg/hop_tac_quoc_te/tables/ToChucHopTacQuocTe.sql
\i sql_pg/hop_tac_quoc_te/tables/ThongTinHopTacVoiToChuc.sql
\i sql_pg/hop_tac_quoc_te/tables/DoanCongTac.sql
\i sql_pg/hop_tac_quoc_te/tables/ThanhPhanDoanCongTac.sql
\i sql_pg/hop_tac_quoc_te/tables/LuuHocSinh.sql
\i sql_pg/hop_tac_quoc_te/tables/GiangVienDuocCuDiDaoTao.sql
\i sql_pg/hop_tac_quoc_te/tables/GiangVienDuocCuDiGiangDayNCKH.sql
\i sql_pg/hop_tac_quoc_te/tables/HoiThaoHoiNghi.sql
\i sql_pg/hop_tac_quoc_te/tables/ThoaThuanHopTacQuocTe.sql
\i sql_pg/hop_tac_quoc_te/tables/DeAnDuAnChuongTrinh.sql

-- ============================================
-- BƯỚC 2: TẠO FUNCTIONS (IMPORT)
-- ============================================

\echo 'Buoc 2: Tao cac function import...'

\i sql_pg/hop_tac_quoc_te/functions/import/FN_Import_ToChucHopTacQuocTe.sql
\i sql_pg/hop_tac_quoc_te/functions/import/FN_Import_ThongTinHopTacVoiToChuc.sql
\i sql_pg/hop_tac_quoc_te/functions/import/FN_Import_DoanCongTac.sql
\i sql_pg/hop_tac_quoc_te/functions/import/FN_Import_ThanhPhanDoanCongTac.sql
\i sql_pg/hop_tac_quoc_te/functions/import/FN_Import_LuuHocSinh.sql
\i sql_pg/hop_tac_quoc_te/functions/import/FN_Import_GiangVienDuocCuDiDaoTao.sql
\i sql_pg/hop_tac_quoc_te/functions/import/FN_Import_GiangVienDuocCuDiGiangDayNCKH.sql
\i sql_pg/hop_tac_quoc_te/functions/import/FN_Import_HoiThaoHoiNghi.sql
\i sql_pg/hop_tac_quoc_te/functions/import/FN_Import_ThoaThuanHopTacQuocTe.sql
\i sql_pg/hop_tac_quoc_te/functions/import/FN_Import_DeAnDuAnChuongTrinh.sql

-- ============================================
-- BƯỚC 3: TẠO FUNCTIONS (UPDATE)
-- ============================================

\echo 'Buoc 3: Tao cac function update...'

\i sql_pg/hop_tac_quoc_te/functions/update/FN_Update_ToChucHopTacQuocTe.sql
\i sql_pg/hop_tac_quoc_te/functions/update/FN_Update_ThongTinHopTacVoiToChuc.sql
\i sql_pg/hop_tac_quoc_te/functions/update/FN_Update_DoanCongTac.sql
\i sql_pg/hop_tac_quoc_te/functions/update/FN_Update_ThanhPhanDoanCongTac.sql
\i sql_pg/hop_tac_quoc_te/functions/update/FN_Update_LuuHocSinh.sql
\i sql_pg/hop_tac_quoc_te/functions/update/FN_Update_GiangVienDuocCuDiDaoTao.sql
\i sql_pg/hop_tac_quoc_te/functions/update/FN_Update_GiangVienDuocCuDiGiangDayNCKH.sql
\i sql_pg/hop_tac_quoc_te/functions/update/FN_Update_HoiThaoHoiNghi.sql
\i sql_pg/hop_tac_quoc_te/functions/update/FN_Update_ThoaThuanHopTacQuocTe.sql
\i sql_pg/hop_tac_quoc_te/functions/update/FN_Update_DeAnDuAnChuongTrinh.sql

-- ============================================
-- BƯỚC 4: TẠO FUNCTIONS (DELETE)
-- ============================================

\echo 'Buoc 4: Tao cac function delete...'

\i sql_pg/hop_tac_quoc_te/functions/delete/FN_Delete_ToChucHopTacQuocTe.sql
\i sql_pg/hop_tac_quoc_te/functions/delete/FN_Delete_ThongTinHopTacVoiToChuc.sql
\i sql_pg/hop_tac_quoc_te/functions/delete/FN_Delete_DoanCongTac.sql
\i sql_pg/hop_tac_quoc_te/functions/delete/FN_Delete_ThanhPhanDoanCongTac.sql
\i sql_pg/hop_tac_quoc_te/functions/delete/FN_Delete_LuuHocSinh.sql
\i sql_pg/hop_tac_quoc_te/functions/delete/FN_Delete_GiangVienDuocCuDiDaoTao.sql
\i sql_pg/hop_tac_quoc_te/functions/delete/FN_Delete_GiangVienDuocCuDiGiangDayNCKH.sql
\i sql_pg/hop_tac_quoc_te/functions/delete/FN_Delete_HoiThaoHoiNghi.sql
\i sql_pg/hop_tac_quoc_te/functions/delete/FN_Delete_ThoaThuanHopTacQuocTe.sql
\i sql_pg/hop_tac_quoc_te/functions/delete/FN_Delete_DeAnDuAnChuongTrinh.sql

-- ============================================
-- BƯỚC 5: TẠO VIEWS
-- ============================================

\echo 'Buoc 5: Tao cac view...'

\i sql_pg/hop_tac_quoc_te/views/V_ToChucHopTacQuocTe.sql
\i sql_pg/hop_tac_quoc_te/views/V_ThongTinHopTacVoiToChuc.sql
\i sql_pg/hop_tac_quoc_te/views/V_DoanCongTac.sql
\i sql_pg/hop_tac_quoc_te/views/V_ThanhPhanDoanCongTac.sql
\i sql_pg/hop_tac_quoc_te/views/V_LuuHocSinh.sql
\i sql_pg/hop_tac_quoc_te/views/V_GiangVienDuocCuDiDaoTao.sql
\i sql_pg/hop_tac_quoc_te/views/V_GiangVienDuocCuDiGiangDayNCKH.sql
\i sql_pg/hop_tac_quoc_te/views/V_HoiThaoHoiNghi.sql
\i sql_pg/hop_tac_quoc_te/views/V_ThoaThuanHopTacQuocTe.sql
\i sql_pg/hop_tac_quoc_te/views/V_DeAnDuAnChuongTrinh.sql

-- ============================================
-- HOÀN THÀNH
-- ============================================

\echo ''
\echo '[OK] Hoan thanh module Hop Tac Quoc Te! (10 tables, 30 functions, 10 views)'
