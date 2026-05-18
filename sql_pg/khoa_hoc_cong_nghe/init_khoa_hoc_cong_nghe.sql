-- =============================================
-- Script: init_khoa_hoc_cong_nghe.sql
-- Mô tả: Khởi tạo tất cả tables, functions, views cho module Khoa học công nghệ
-- PostgreSQL Version
-- =============================================

\echo '============================================='
\echo 'HEMIS Data Warehouse - Module Khoa Hoc Cong Nghe'
\echo '============================================='
\echo ''

-- =============================================
-- BƯỚC 1: TẠO CÁC BẢNG
-- =============================================
\echo 'Buoc 1: Tao cac table...'

\i sql_pg/khoa_hoc_cong_nghe/tables/NhiemVuKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/tables/TaiSanTriTue.sql
\i sql_pg/khoa_hoc_cong_nghe/tables/ChuyenGiaoCongNgheVaDaoTao.sql
\i sql_pg/khoa_hoc_cong_nghe/tables/BaiBaoKhoaHoc.sql
\i sql_pg/khoa_hoc_cong_nghe/tables/SachDaXuatBan.sql
\i sql_pg/khoa_hoc_cong_nghe/tables/HoatDongBaoVeMoiTruong.sql
\i sql_pg/khoa_hoc_cong_nghe/tables/GiaiThuongKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/tables/TapChiKhoaHoc.sql
\i sql_pg/khoa_hoc_cong_nghe/tables/NhomNghienCuuManh.sql
\i sql_pg/khoa_hoc_cong_nghe/tables/DoanhNghiepKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/tables/DoiTuongThamGiaKHCN.sql

-- =============================================
-- BƯỚC 2: TẠO CÁC FUNCTION
-- =============================================
\echo 'Buoc 2: Tao cac function...'

-- Import functions
\i sql_pg/khoa_hoc_cong_nghe/functions/import/FN_Import_NhiemVuKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/import/FN_Import_TaiSanTriTue.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/import/FN_Import_ChuyenGiaoCongNgheVaDaoTao.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/import/FN_Import_BaiBaoKhoaHoc.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/import/FN_Import_SachDaXuatBan.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/import/FN_Import_HoatDongBaoVeMoiTruong.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/import/FN_Import_GiaiThuongKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/import/FN_Import_TapChiKhoaHoc.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/import/FN_Import_NhomNghienCuuManh.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/import/FN_Import_DoanhNghiepKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/import/FN_Import_DoiTuongThamGiaKHCN.sql

\i sql_pg/khoa_hoc_cong_nghe/functions/update/FN_Update_NhiemVuKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/update/FN_Update_TaiSanTriTue.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/update/FN_Update_ChuyenGiaoCongNgheVaDaoTao.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/update/FN_Update_BaiBaoKhoaHoc.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/update/FN_Update_SachDaXuatBan.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/update/FN_Update_HoatDongBaoVeMoiTruong.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/update/FN_Update_GiaiThuongKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/update/FN_Update_TapChiKhoaHoc.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/update/FN_Update_NhomNghienCuuManh.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/update/FN_Update_DoanhNghiepKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/update/FN_Update_DoiTuongThamGiaKHCN.sql

\i sql_pg/khoa_hoc_cong_nghe/functions/delete/FN_Delete_NhiemVuKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/delete/FN_Delete_TaiSanTriTue.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/delete/FN_Delete_ChuyenGiaoCongNgheVaDaoTao.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/delete/FN_Delete_BaiBaoKhoaHoc.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/delete/FN_Delete_SachDaXuatBan.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/delete/FN_Delete_HoatDongBaoVeMoiTruong.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/delete/FN_Delete_GiaiThuongKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/delete/FN_Delete_TapChiKhoaHoc.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/delete/FN_Delete_NhomNghienCuuManh.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/delete/FN_Delete_DoanhNghiepKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/functions/delete/FN_Delete_DoiTuongThamGiaKHCN.sql

-- =============================================
-- BƯỚC 3: TẠO CÁC VIEW
-- =============================================
\echo 'Buoc 3: Tao cac view...'

\i sql_pg/khoa_hoc_cong_nghe/views/V_NhiemVuKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/views/V_TaiSanTriTue.sql
\i sql_pg/khoa_hoc_cong_nghe/views/V_ChuyenGiaoCongNgheVaDaoTao.sql
\i sql_pg/khoa_hoc_cong_nghe/views/V_BaiBaoKhoaHoc.sql
\i sql_pg/khoa_hoc_cong_nghe/views/V_SachDaXuatBan.sql
\i sql_pg/khoa_hoc_cong_nghe/views/V_HoatDongBaoVeMoiTruong.sql
\i sql_pg/khoa_hoc_cong_nghe/views/V_GiaiThuongKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/views/V_TapChiKhoaHoc.sql
\i sql_pg/khoa_hoc_cong_nghe/views/V_NhomNghienCuuManh.sql
\i sql_pg/khoa_hoc_cong_nghe/views/V_DoanhNghiepKHCN.sql
\i sql_pg/khoa_hoc_cong_nghe/views/V_DoiTuongThamGiaKHCN.sql

-- =============================================
-- HOÀN THÀNH
-- =============================================

\echo ''
\echo '[OK] Hoan thanh module Khoa Hoc Cong Nghe! (11 tables, 33 functions, 11 views)'
