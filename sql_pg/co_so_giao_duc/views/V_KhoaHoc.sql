-- =============================================
-- View: V_KhoaHoc
-- Mô tả: Hiển thị thông tin khóa học
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_KhoaHoc AS
SELECT 
    kh.ID,
    kh.TuNam,
    kh.DenNam
FROM KhoaHoc kh;
