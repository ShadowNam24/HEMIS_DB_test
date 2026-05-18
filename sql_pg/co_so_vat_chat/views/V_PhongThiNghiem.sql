-- =============================================
-- View: V_PhongThiNghiem
-- Mô tả: Hiển thị thông tin phòng thí nghiệm
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_PhongThiNghiem AS
SELECT 
    ptn.ID,
    ptn.MaCongTrinhCSVC,
    lptn.Ten AS LoaiPhongThiNghiem,
    lvdt.TenLinhVuc AS PhucVuNganh,
    ptn.MucDoDapUngNhuCauNCKH,
    ptn.NamDuaVaoSuDung
FROM PhongThiNghiem ptn
LEFT JOIN DM_LoaiPhongThiNghiem lptn ON ptn.MaLoaiPhongThiNghiem = lptn.Ma
LEFT JOIN DM_LinhVucDaoTao lvdt ON ptn.MaLinhVucDaoTao = lvdt.Ma;
