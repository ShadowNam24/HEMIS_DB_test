-- =============================================
-- Script: init_co_so_vat_chat.sql
-- Mô tả: Khởi tạo tất cả tables cho module Cơ sở vật chất
-- PostgreSQL Version
-- =============================================

\echo '============================================='
\echo 'HEMIS Data Warehouse - Module Co So Vat Chat'
\echo '============================================='
\echo ''

-- =============================================
-- BƯỚC 1: TẠO BẢNG CHÍNH
-- =============================================
\echo 'Buoc 1: Tao cac table...'

\i sql_pg/co_so_vat_chat/tables/DatDai.sql
\i sql_pg/co_so_vat_chat/tables/ToaNha.sql
\i sql_pg/co_so_vat_chat/tables/PhongHocGiangDuongHoiTruong.sql
\i sql_pg/co_so_vat_chat/tables/KyTucXa.sql
\i sql_pg/co_so_vat_chat/tables/CongTrinhCoSoVatChat.sql
\i sql_pg/co_so_vat_chat/tables/ThuVienTrungTamHocLieu.sql
\i sql_pg/co_so_vat_chat/tables/PhongThiNghiem.sql
\i sql_pg/co_so_vat_chat/tables/PhongXuongThucHanh.sql
\i sql_pg/co_so_vat_chat/tables/ThietBiPhongThiNghiemThucHanh.sql

-- =============================================
-- BƯỚC 2: TẠO CÁC VIEW
-- =============================================
\echo 'Buoc 2: Tao cac view...'

\i sql_pg/co_so_vat_chat/views/V_DatDai.sql
\i sql_pg/co_so_vat_chat/views/V_ToaNha.sql
\i sql_pg/co_so_vat_chat/views/V_PhongHocGiangDuongHoiTruong.sql
\i sql_pg/co_so_vat_chat/views/V_KyTucXa.sql
\i sql_pg/co_so_vat_chat/views/V_CongTrinhCoSoVatChat.sql
\i sql_pg/co_so_vat_chat/views/V_ThuVienTrungTamHocLieu.sql
\i sql_pg/co_so_vat_chat/views/V_PhongThiNghiem.sql
\i sql_pg/co_so_vat_chat/views/V_PhongXuongThucHanh.sql
\i sql_pg/co_so_vat_chat/views/V_ThietBiPhongThiNghiemThucHanh.sql

-- =============================================
-- BƯỚC 3: TẠO CÁC FUNCTION IMPORT
-- =============================================
\echo 'Buoc 3: Tao cac function import...'

\i sql_pg/co_so_vat_chat/functions/import/FN_Import_DatDai.sql
\i sql_pg/co_so_vat_chat/functions/import/FN_Import_ToaNha.sql
\i sql_pg/co_so_vat_chat/functions/import/FN_Import_PhongHocGiangDuongHoiTruong.sql
\i sql_pg/co_so_vat_chat/functions/import/FN_Import_KyTucXa.sql
\i sql_pg/co_so_vat_chat/functions/import/FN_Import_CongTrinhCoSoVatChat.sql
\i sql_pg/co_so_vat_chat/functions/import/FN_Import_ThuVienTrungTamHocLieu.sql
\i sql_pg/co_so_vat_chat/functions/import/FN_Import_PhongThiNghiem.sql
\i sql_pg/co_so_vat_chat/functions/import/FN_Import_PhongXuongThucHanh.sql
\i sql_pg/co_so_vat_chat/functions/import/FN_Import_ThietBiPhongThiNghiemThucHanh.sql

-- =============================================
-- BƯỚC 4: TẠO CÁC FUNCTION UPDATE
-- =============================================
\echo 'Buoc 4: Tao cac function update...'

\i sql_pg/co_so_vat_chat/functions/update/FN_Update_DatDai.sql
\i sql_pg/co_so_vat_chat/functions/update/FN_Update_ToaNha.sql
\i sql_pg/co_so_vat_chat/functions/update/FN_Update_PhongHocGiangDuongHoiTruong.sql
\i sql_pg/co_so_vat_chat/functions/update/FN_Update_KyTucXa.sql
\i sql_pg/co_so_vat_chat/functions/update/FN_Update_CongTrinhCoSoVatChat.sql
\i sql_pg/co_so_vat_chat/functions/update/FN_Update_ThuVienTrungTamHocLieu.sql
\i sql_pg/co_so_vat_chat/functions/update/FN_Update_PhongThiNghiem.sql
\i sql_pg/co_so_vat_chat/functions/update/FN_Update_PhongXuongThucHanh.sql
\i sql_pg/co_so_vat_chat/functions/update/FN_Update_ThietBiPhongThiNghiemThucHanh.sql

-- =============================================
-- BƯỚC 5: TẠO CÁC FUNCTION DELETE
-- =============================================
\echo 'Buoc 5: Tao cac function delete...'

\i sql_pg/co_so_vat_chat/functions/delete/FN_Delete_DatDai.sql
\i sql_pg/co_so_vat_chat/functions/delete/FN_Delete_ToaNha.sql
\i sql_pg/co_so_vat_chat/functions/delete/FN_Delete_PhongHocGiangDuongHoiTruong.sql
\i sql_pg/co_so_vat_chat/functions/delete/FN_Delete_KyTucXa.sql
\i sql_pg/co_so_vat_chat/functions/delete/FN_Delete_CongTrinhCoSoVatChat.sql
\i sql_pg/co_so_vat_chat/functions/delete/FN_Delete_ThuVienTrungTamHocLieu.sql
\i sql_pg/co_so_vat_chat/functions/delete/FN_Delete_PhongThiNghiem.sql
\i sql_pg/co_so_vat_chat/functions/delete/FN_Delete_PhongXuongThucHanh.sql
\i sql_pg/co_so_vat_chat/functions/delete/FN_Delete_ThietBiPhongThiNghiemThucHanh.sql

-- ============================================
-- HOÀN THÀNH
-- ============================================

\echo ''
\echo '[OK] Hoan thanh module Co So Vat Chat! (9 tables, 27 functions, 9 views)'
