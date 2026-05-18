-- =============================================
-- View: V_LoaiThuChi
-- Mô tả: Hiển thị thông tin loại thu chi (I. LTC)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_LoaiThuChi AS
SELECT 
    ltc.ID,
    ltc.MaLoaiThuChi,
    plt.Ten AS PhanLoai,
    ltc.TenLoaiThuChi,
    ltc.MoTa
FROM LoaiThuChi ltc
LEFT JOIN DM_PhanLoaiThu plt ON ltc.MaPhanLoai = plt.Ma;
