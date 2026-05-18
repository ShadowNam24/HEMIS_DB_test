-- =============================================
-- Script: init_nganh_dao_tao.sql
-- Mô tả: Khởi tạo tất cả tables, views, functions cho module Ngành đào tạo
-- PostgreSQL Version
-- =============================================

\echo '============================================='
\echo 'HEMIS Data Warehouse - Module Nganh Dao Tao'
\echo '============================================='
\echo ''

-- =============================================
-- BƯỚC 1: TẠO CÁC BẢNG
-- =============================================
\echo 'Buoc 1: Tao cac table...'

\i sql_pg/nganh_dao_tao/tables/DanhSachNganh.sql
\i sql_pg/nganh_dao_tao/tables/ThongTinKhoiNganh.sql
\i sql_pg/nganh_dao_tao/tables/ThongTinLinhVucDaoTao.sql
\i sql_pg/nganh_dao_tao/tables/ThongTinNhomNganhDaoTao.sql
\i sql_pg/nganh_dao_tao/tables/DanhSachHinhThucDaoTao.sql
\i sql_pg/nganh_dao_tao/tables/LoaiHinhDaoTaoKhac.sql

-- =============================================
-- BƯỚC 2: TẠO CÁC VIEW
-- =============================================
\echo 'Buoc 2: Tao cac view...'

\i sql_pg/nganh_dao_tao/views/V_ThongTinKhoiNganh.sql
\i sql_pg/nganh_dao_tao/views/V_ThongTinLinhVucDaoTao.sql
\i sql_pg/nganh_dao_tao/views/V_ThongTinNhomNganhDaoTao.sql
\i sql_pg/nganh_dao_tao/views/V_DanhSachNganh.sql
\i sql_pg/nganh_dao_tao/views/V_DanhSachHinhThucDaoTao.sql
\i sql_pg/nganh_dao_tao/views/V_LoaiHinhDaoTaoKhac.sql

-- =============================================
-- BƯỚC 3: TẠO CÁC FUNCTION IMPORT
-- =============================================
\echo 'Buoc 3: Tao cac function import...'

\i sql_pg/nganh_dao_tao/functions/import/FN_Import_ThongTinKhoiNganh.sql
\i sql_pg/nganh_dao_tao/functions/import/FN_Import_ThongTinLinhVucDaoTao.sql
\i sql_pg/nganh_dao_tao/functions/import/FN_Import_ThongTinNhomNganhDaoTao.sql
\i sql_pg/nganh_dao_tao/functions/import/FN_Import_DanhSachNganh.sql
\i sql_pg/nganh_dao_tao/functions/import/FN_Import_DanhSachHinhThucDaoTao.sql
\i sql_pg/nganh_dao_tao/functions/import/FN_Import_LoaiHinhDaoTaoKhac.sql

-- =============================================
-- BƯỚC 4: TẠO CÁC FUNCTION UPDATE
-- =============================================
\echo 'Buoc 4: Tao cac function update...'

\i sql_pg/nganh_dao_tao/functions/update/FN_Update_ThongTinKhoiNganh.sql
\i sql_pg/nganh_dao_tao/functions/update/FN_Update_ThongTinLinhVucDaoTao.sql
\i sql_pg/nganh_dao_tao/functions/update/FN_Update_ThongTinNhomNganhDaoTao.sql
\i sql_pg/nganh_dao_tao/functions/update/FN_Update_DanhSachNganh.sql
\i sql_pg/nganh_dao_tao/functions/update/FN_Update_DanhSachHinhThucDaoTao.sql
\i sql_pg/nganh_dao_tao/functions/update/FN_Update_LoaiHinhDaoTaoKhac.sql

-- =============================================
-- BƯỚC 5: TẠO CÁC FUNCTION DELETE
-- =============================================
\echo 'Buoc 5: Tao cac function delete...'

\i sql_pg/nganh_dao_tao/functions/delete/FN_Delete_ThongTinKhoiNganh.sql
\i sql_pg/nganh_dao_tao/functions/delete/FN_Delete_ThongTinLinhVucDaoTao.sql
\i sql_pg/nganh_dao_tao/functions/delete/FN_Delete_ThongTinNhomNganhDaoTao.sql
\i sql_pg/nganh_dao_tao/functions/delete/FN_Delete_DanhSachNganh.sql
\i sql_pg/nganh_dao_tao/functions/delete/FN_Delete_DanhSachHinhThucDaoTao.sql
\i sql_pg/nganh_dao_tao/functions/delete/FN_Delete_LoaiHinhDaoTaoKhac.sql

-- ============================================
-- HOÀN THÀNH
-- ============================================

\echo ''
\echo '[OK] Hoan thanh module Nganh Dao Tao! (6 tables, 18 functions, 6 views)'
