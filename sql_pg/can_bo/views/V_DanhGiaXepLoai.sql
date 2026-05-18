-- =============================================
-- View: V_DanhGiaXepLoai
-- Mô tả: Hiển thị thông tin đánh giá xếp loại
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_DanhGiaXepLoai AS
SELECT 
    dgxl.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    dgccvc.TenDanhGia AS DanhGia,
    dgxl.NamDanhGia
FROM DanhGiaXepLoai dgxl
INNER JOIN CanBo cb ON dgxl.CanBoID = cb.ID
LEFT JOIN DM_DanhGiaCongChucVienChuc dgccvc ON dgxl.MaDanhGia = dgccvc.Ma;
