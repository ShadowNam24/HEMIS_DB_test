-- =============================================
-- Script: init_can_bo.sql
-- Mô tả: Khởi tạo tất cả tables cho module Cán Bộ
-- PostgreSQL Version
-- =============================================

\echo '============================================='
\echo 'HEMIS Data Warehouse - Module Can Bo'
\echo '============================================='
\echo ''

-- =============================================
-- BƯỚC 1: TẠO BẢNG CHÍNH
-- =============================================
\echo 'Buoc 1: Tao cac table...'

\i sql_pg/can_bo/tables/CanBo.sql
\i sql_pg/can_bo/tables/DonViCongTac.sql
\i sql_pg/can_bo/tables/GiaoVienQPAN.sql
\i sql_pg/can_bo/tables/GiangVienNuocNgoai.sql
\i sql_pg/can_bo/tables/LinhVucNghienCuuCanBo.sql
\i sql_pg/can_bo/tables/QuaTrinhCongTac.sql
\i sql_pg/can_bo/tables/NganhGiangDay.sql
\i sql_pg/can_bo/tables/TrinhDoTiengDanToc.sql
\i sql_pg/can_bo/tables/DonViThinhGiang.sql
\i sql_pg/can_bo/tables/PhuCap.sql
\i sql_pg/can_bo/tables/DienBienLuong.sql
\i sql_pg/can_bo/tables/QuaTrinhDaoTao.sql
\i sql_pg/can_bo/tables/BoiDuongTapHuan.sql
\i sql_pg/can_bo/tables/HuongDanHocVien.sql
\i sql_pg/can_bo/tables/KhenThuongCanBo.sql
\i sql_pg/can_bo/tables/KyLuatCanBo.sql
\i sql_pg/can_bo/tables/DanhGiaXepLoai.sql
\i sql_pg/can_bo/tables/HopDongLaoDong.sql
\i sql_pg/can_bo/tables/HopDongThinhGiang.sql
\i sql_pg/can_bo/tables/DoiTuongChinhSachCanBo.sql
\i sql_pg/can_bo/tables/ChucDanhKhoaHocCanBo.sql
\i sql_pg/can_bo/tables/NganhDungTenGiangDay.sql

-- =============================================
-- BƯỚC 2: TẠO CÁC VIEW
-- =============================================
\echo 'Buoc 2: Tao cac view...'

\i sql_pg/can_bo/views/V_CanBo.sql
\i sql_pg/can_bo/views/V_DonViCongTac.sql
\i sql_pg/can_bo/views/V_GiaoVienQPAN.sql
\i sql_pg/can_bo/views/V_GiangVienNuocNgoai.sql
\i sql_pg/can_bo/views/V_LinhVucNghienCuuCanBo.sql
\i sql_pg/can_bo/views/V_QuaTrinhCongTac.sql
\i sql_pg/can_bo/views/V_NganhGiangDay.sql
\i sql_pg/can_bo/views/V_TrinhDoTiengDanToc.sql
\i sql_pg/can_bo/views/V_DonViThinhGiang.sql
\i sql_pg/can_bo/views/V_PhuCap.sql
\i sql_pg/can_bo/views/V_DienBienLuong.sql
\i sql_pg/can_bo/views/V_QuaTrinhDaoTao.sql
\i sql_pg/can_bo/views/V_BoiDuongTapHuan.sql
\i sql_pg/can_bo/views/V_HuongDanHocVien.sql
\i sql_pg/can_bo/views/V_KhenThuongCanBo.sql
\i sql_pg/can_bo/views/V_KyLuatCanBo.sql
\i sql_pg/can_bo/views/V_DanhGiaXepLoai.sql
\i sql_pg/can_bo/views/V_HopDongLaoDong.sql
\i sql_pg/can_bo/views/V_HopDongThinhGiang.sql
\i sql_pg/can_bo/views/V_DoiTuongChinhSachCanBo.sql
\i sql_pg/can_bo/views/V_ChucDanhKhoaHocCanBo.sql
\i sql_pg/can_bo/views/V_NganhDungTenGiangDay.sql

-- =============================================
-- BƯỚC 3: TẠO CÁC FUNCTION IMPORT
-- =============================================
\echo 'Buoc 3: Tao cac function import...'

\i sql_pg/can_bo/functions/import/FN_Import_CanBo.sql
\i sql_pg/can_bo/functions/import/FN_Import_DonViCongTac.sql
\i sql_pg/can_bo/functions/import/FN_Import_GiaoVienQPAN.sql
\i sql_pg/can_bo/functions/import/FN_Import_GiangVienNuocNgoai.sql
\i sql_pg/can_bo/functions/import/FN_Import_LinhVucNghienCuuCanBo.sql
\i sql_pg/can_bo/functions/import/FN_Import_QuaTrinhCongTac.sql
\i sql_pg/can_bo/functions/import/FN_Import_NganhGiangDay.sql
\i sql_pg/can_bo/functions/import/FN_Import_TrinhDoTiengDanToc.sql
\i sql_pg/can_bo/functions/import/FN_Import_DonViThinhGiang.sql
\i sql_pg/can_bo/functions/import/FN_Import_PhuCap.sql
\i sql_pg/can_bo/functions/import/FN_Import_DienBienLuong.sql
\i sql_pg/can_bo/functions/import/FN_Import_QuaTrinhDaoTao.sql
\i sql_pg/can_bo/functions/import/FN_Import_BoiDuongTapHuan.sql
\i sql_pg/can_bo/functions/import/FN_Import_HuongDanHocVien.sql
\i sql_pg/can_bo/functions/import/FN_Import_KhenThuongCanBo.sql
\i sql_pg/can_bo/functions/import/FN_Import_KyLuatCanBo.sql
\i sql_pg/can_bo/functions/import/FN_Import_DanhGiaXepLoai.sql
\i sql_pg/can_bo/functions/import/FN_Import_HopDongLaoDong.sql
\i sql_pg/can_bo/functions/import/FN_Import_HopDongThinhGiang.sql
\i sql_pg/can_bo/functions/import/FN_Import_DoiTuongChinhSachCanBo.sql
\i sql_pg/can_bo/functions/import/FN_Import_ChucDanhKhoaHocCanBo.sql
\i sql_pg/can_bo/functions/import/FN_Import_NganhDungTenGiangDay.sql

-- =============================================
-- BƯỚC 4: TẠO CÁC FUNCTION UPDATE
-- =============================================
\echo 'Buoc 4: Tao cac function update...'

\i sql_pg/can_bo/functions/update/FN_Update_CanBo.sql
\i sql_pg/can_bo/functions/update/FN_Update_DonViCongTac.sql
\i sql_pg/can_bo/functions/update/FN_Update_GiaoVienQPAN.sql
\i sql_pg/can_bo/functions/update/FN_Update_GiangVienNuocNgoai.sql
\i sql_pg/can_bo/functions/update/FN_Update_LinhVucNghienCuuCanBo.sql
\i sql_pg/can_bo/functions/update/FN_Update_QuaTrinhCongTac.sql
\i sql_pg/can_bo/functions/update/FN_Update_NganhGiangDay.sql
\i sql_pg/can_bo/functions/update/FN_Update_TrinhDoTiengDanToc.sql
\i sql_pg/can_bo/functions/update/FN_Update_DonViThinhGiang.sql
\i sql_pg/can_bo/functions/update/FN_Update_PhuCap.sql
\i sql_pg/can_bo/functions/update/FN_Update_DienBienLuong.sql
\i sql_pg/can_bo/functions/update/FN_Update_QuaTrinhDaoTao.sql
\i sql_pg/can_bo/functions/update/FN_Update_BoiDuongTapHuan.sql
\i sql_pg/can_bo/functions/update/FN_Update_HuongDanHocVien.sql
\i sql_pg/can_bo/functions/update/FN_Update_KhenThuongCanBo.sql
\i sql_pg/can_bo/functions/update/FN_Update_KyLuatCanBo.sql
\i sql_pg/can_bo/functions/update/FN_Update_DanhGiaXepLoai.sql
\i sql_pg/can_bo/functions/update/FN_Update_HopDongLaoDong.sql
\i sql_pg/can_bo/functions/update/FN_Update_HopDongThinhGiang.sql
\i sql_pg/can_bo/functions/update/FN_Update_DoiTuongChinhSachCanBo.sql
\i sql_pg/can_bo/functions/update/FN_Update_ChucDanhKhoaHocCanBo.sql
\i sql_pg/can_bo/functions/update/FN_Update_NganhDungTenGiangDay.sql

-- =============================================
-- BƯỚC 5: TẠO CÁC FUNCTION DELETE
-- =============================================
\echo 'Buoc 5: Tao cac function delete...'

\i sql_pg/can_bo/functions/delete/FN_Delete_CanBo.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_DonViCongTac.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_GiaoVienQPAN.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_GiangVienNuocNgoai.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_LinhVucNghienCuuCanBo.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_QuaTrinhCongTac.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_NganhGiangDay.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_TrinhDoTiengDanToc.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_DonViThinhGiang.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_PhuCap.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_DienBienLuong.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_QuaTrinhDaoTao.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_BoiDuongTapHuan.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_HuongDanHocVien.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_KhenThuongCanBo.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_KyLuatCanBo.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_DanhGiaXepLoai.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_HopDongLaoDong.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_HopDongThinhGiang.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_DoiTuongChinhSachCanBo.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_ChucDanhKhoaHocCanBo.sql
\i sql_pg/can_bo/functions/delete/FN_Delete_NganhDungTenGiangDay.sql

-- ============================================
-- HOÀN THÀNH
-- ============================================

\echo ''
\echo '[OK] Hoan thanh module Can Bo! (22 tables, 66 functions, 22 views)'
