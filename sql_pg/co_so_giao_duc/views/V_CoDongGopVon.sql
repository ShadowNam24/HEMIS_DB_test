-- =============================================
-- View: V_CoDongGopVon
-- Mô tả: Hiển thị danh sách cổ đông góp vốn
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_CoDongGopVon AS
SELECT 
    ID,
    TenCaNhanToChuc,
    SoCCCD,
    DiaChi,
    TyLeGopVon,
    TO_CHAR(NgayGopVon, 'DD/MM/YYYY') AS NgayGopVon
FROM CoDongGopVon;
