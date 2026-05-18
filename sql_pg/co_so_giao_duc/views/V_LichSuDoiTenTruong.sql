-- =============================================
-- View: V_LichSuDoiTenTruong
-- Mô tả: Hiển thị thông tin lịch sử đổi tên trường
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_LichSuDoiTenTruong AS
SELECT 
    lsdt.ID,
    lsdt.TenTruongCu,
    lsdt.TenTruongCuTiengAnh,
    lsdt.SoQuyetDinhDoiTen,
    TO_CHAR(lsdt.NgayKyQuyetDinhDoiTen, 'DD/MM/YYYY') AS NgayKyQuyetDinhDoiTen
FROM LichSuDoiTenTruong lsdt;
