-- =============================================
-- HEMIS Data Warehouse - Module Cơ sở giáo dục
-- PostgreSQL Version
-- =============================================

\echo '============================================='
\echo 'HEMIS Data Warehouse - Module Co So Giao Duc'
\echo '============================================='
\echo ''

-- ============================================
-- BƯỚC 1: TẠO CÁC BẢNG DỮ LIỆU
-- ============================================
\echo 'Buoc 1: Tao cac table...'

\i sql_pg/co_so_giao_duc/tables/LichSuDoiTenTruong.sql
\i sql_pg/co_so_giao_duc/tables/DauMoiLienHe.sql
\i sql_pg/co_so_giao_duc/tables/KhoaHoc.sql
\i sql_pg/co_so_giao_duc/tables/CoCauToChuc.sql
\i sql_pg/co_so_giao_duc/tables/VanBanTuChu.sql
\i sql_pg/co_so_giao_duc/tables/ThongTinKiemDinh.sql
\i sql_pg/co_so_giao_duc/tables/ThiDuaKhenThuong.sql
\i sql_pg/co_so_giao_duc/tables/DonViLienKetDaoTao.sql
\i sql_pg/co_so_giao_duc/tables/HoiDongTruong.sql
\i sql_pg/co_so_giao_duc/tables/BanGiamHieu.sql
\i sql_pg/co_so_giao_duc/tables/BanKiemSoat.sql
\i sql_pg/co_so_giao_duc/tables/HoiDongKhoaHocDaoTao.sql
\i sql_pg/co_so_giao_duc/tables/CoDongGopVon.sql

-- ============================================
-- BƯỚC 2: TẠO CÁC FUNCTION
-- ============================================
\echo 'Buoc 2: Tao cac function...'

-- Import functions
\i sql_pg/co_so_giao_duc/functions/import/FN_Import_LichSuDoiTenTruong.sql
\i sql_pg/co_so_giao_duc/functions/import/FN_Import_DauMoiLienHe.sql
\i sql_pg/co_so_giao_duc/functions/import/FN_Import_KhoaHoc.sql
\i sql_pg/co_so_giao_duc/functions/import/FN_Import_CoCauToChuc.sql
\i sql_pg/co_so_giao_duc/functions/import/FN_Import_VanBanTuChu.sql
\i sql_pg/co_so_giao_duc/functions/import/FN_Import_ThongTinKiemDinh_CSGD.sql
\i sql_pg/co_so_giao_duc/functions/import/FN_Import_ThiDuaKhenThuong.sql
\i sql_pg/co_so_giao_duc/functions/import/FN_Import_DonViLienKetDaoTao.sql
\i sql_pg/co_so_giao_duc/functions/import/FN_Import_HoiDongTruong.sql
\i sql_pg/co_so_giao_duc/functions/import/FN_Import_BanGiamHieu.sql
\i sql_pg/co_so_giao_duc/functions/import/FN_Import_BanKiemSoat.sql
\i sql_pg/co_so_giao_duc/functions/import/FN_Import_HoiDongKhoaHocDaoTao.sql
\i sql_pg/co_so_giao_duc/functions/import/FN_Import_CoDongGopVon.sql

\i sql_pg/co_so_giao_duc/functions/update/FN_Update_LichSuDoiTenTruong.sql
\i sql_pg/co_so_giao_duc/functions/update/FN_Update_DauMoiLienHe.sql
\i sql_pg/co_so_giao_duc/functions/update/FN_Update_KhoaHoc.sql
\i sql_pg/co_so_giao_duc/functions/update/FN_Update_CoCauToChuc.sql
\i sql_pg/co_so_giao_duc/functions/update/FN_Update_VanBanTuChu.sql
\i sql_pg/co_so_giao_duc/functions/update/FN_Update_ThongTinKiemDinh_CSGD.sql
\i sql_pg/co_so_giao_duc/functions/update/FN_Update_ThiDuaKhenThuong.sql
\i sql_pg/co_so_giao_duc/functions/update/FN_Update_DonViLienKetDaoTao.sql
\i sql_pg/co_so_giao_duc/functions/update/FN_Update_HoiDongTruong.sql
\i sql_pg/co_so_giao_duc/functions/update/FN_Update_BanGiamHieu.sql
\i sql_pg/co_so_giao_duc/functions/update/FN_Update_BanKiemSoat.sql
\i sql_pg/co_so_giao_duc/functions/update/FN_Update_HoiDongKhoaHocDaoTao.sql
\i sql_pg/co_so_giao_duc/functions/update/FN_Update_CoDongGopVon.sql

\i sql_pg/co_so_giao_duc/functions/delete/FN_Delete_LichSuDoiTenTruong.sql
\i sql_pg/co_so_giao_duc/functions/delete/FN_Delete_DauMoiLienHe.sql
\i sql_pg/co_so_giao_duc/functions/delete/FN_Delete_KhoaHoc.sql
\i sql_pg/co_so_giao_duc/functions/delete/FN_Delete_CoCauToChuc.sql
\i sql_pg/co_so_giao_duc/functions/delete/FN_Delete_VanBanTuChu.sql
\i sql_pg/co_so_giao_duc/functions/delete/FN_Delete_ThongTinKiemDinh_CSGD.sql
\i sql_pg/co_so_giao_duc/functions/delete/FN_Delete_ThiDuaKhenThuong.sql
\i sql_pg/co_so_giao_duc/functions/delete/FN_Delete_DonViLienKetDaoTao.sql
\i sql_pg/co_so_giao_duc/functions/delete/FN_Delete_HoiDongTruong.sql
\i sql_pg/co_so_giao_duc/functions/delete/FN_Delete_BanGiamHieu.sql
\i sql_pg/co_so_giao_duc/functions/delete/FN_Delete_BanKiemSoat.sql
\i sql_pg/co_so_giao_duc/functions/delete/FN_Delete_HoiDongKhoaHocDaoTao.sql
\i sql_pg/co_so_giao_duc/functions/delete/FN_Delete_CoDongGopVon.sql

-- ============================================
-- BƯỚC 3: TẠO CÁC VIEW DỮ LIỆU
-- ============================================
\echo 'Buoc 3: Tao cac view...'

\i sql_pg/co_so_giao_duc/views/V_LichSuDoiTenTruong.sql
\i sql_pg/co_so_giao_duc/views/V_DauMoiLienHe.sql
\i sql_pg/co_so_giao_duc/views/V_KhoaHoc.sql
\i sql_pg/co_so_giao_duc/views/V_CoCauToChuc.sql
\i sql_pg/co_so_giao_duc/views/V_VanBanTuChu.sql
\i sql_pg/co_so_giao_duc/views/V_ThongTinKiemDinh.sql
\i sql_pg/co_so_giao_duc/views/V_ThiDuaKhenThuong.sql
\i sql_pg/co_so_giao_duc/views/V_DonViLienKetDaoTao.sql
\i sql_pg/co_so_giao_duc/views/V_HoiDongTruong.sql
\i sql_pg/co_so_giao_duc/views/V_BanGiamHieu.sql
\i sql_pg/co_so_giao_duc/views/V_BanKiemSoat.sql
\i sql_pg/co_so_giao_duc/views/V_HoiDongKhoaHocDaoTao.sql
\i sql_pg/co_so_giao_duc/views/V_CoDongGopVon.sql

-- ============================================
-- HOÀN THÀNH
-- ============================================

\echo ''
\echo '[OK] Hoan thanh module Co So Giao Duc! (13 tables, 39 functions, 13 views)'
