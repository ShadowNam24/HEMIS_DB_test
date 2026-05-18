-- =============================================
-- View: V_ThanhPhanDoanCongTac
-- Mô tả: Hiển thị thông tin thành phần tham gia đoàn công tác
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ThanhPhanDoanCongTac AS
SELECT 
    tp.ID,
    tp.MaDoanCongTac,
    tp.SoCCCD AS MaCanBo,
    vt.TenVaiTro AS VaiTroThamGia
FROM ThanhPhanDoanCongTac tp
INNER JOIN DoanCongTac dc ON tp.MaDoanCongTac = dc.MaDoanCongTac
INNER JOIN CanBo cb ON tp.SoCCCD = cb.SoCCCD
LEFT JOIN DM_VaiTroThamGiaDoanCongTac vt ON tp.MaVaiTroThamGia = vt.Ma;
