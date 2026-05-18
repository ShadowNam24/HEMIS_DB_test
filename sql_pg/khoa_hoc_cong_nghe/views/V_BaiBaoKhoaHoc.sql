-- =============================================
-- View: V_BaiBaoKhoaHoc
-- Mô tả: Hiển thị thông tin bài báo khoa học đã công bố
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_BaiBaoKhoaHoc AS
SELECT 
    bb.ID,
    bb.MaNhiemVuKHCN,
    bb.MaBaiBao AS MaBaiBaoKhoaHoc,
    bb.TenBaiBao AS TenBaiBaoKhoaHoc,
    bb.TenTapChi,
    tctn.TenLoaiTapChiTrongNuoc AS TapChiTrongNuoc,
    tcqt.TenLoaiTapChiQuocTe AS TapChiQuocTe,
    xhq.TenXepHangQ AS XepHangQ,
    bb.GhiChuDuongDan AS GhiChuDuongDanBaiBao,
    bb.TapSo,
    bb.Trang,
    bb.NamCongBo,
    plbb.TenPhanLoaiBaiBao AS PhanLoaiBaiBao
FROM BaiBaoKhoaHoc bb
LEFT JOIN DM_TapChiTrongNuoc tctn ON bb.MaTapChiTrongNuoc = tctn.Ma
LEFT JOIN DM_TapChiKhoaHocQuocTe tcqt ON bb.MaTapChiQuocTe = tcqt.Ma
LEFT JOIN DM_XepHangQ xhq ON bb.MaXepHangQ = xhq.Ma
LEFT JOIN DM_PhanLoaiBaiBaoKhoaHoc plbb ON bb.MaPhanLoaiBaiBao = plbb.Ma;
