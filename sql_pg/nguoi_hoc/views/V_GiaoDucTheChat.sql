-- =============================================
-- View: V_GiaoDucTheChat
-- Mô tả: Hiển thị thông tin giáo dục thể chất
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_GiaoDucTheChat AS
SELECT 
    gdtc.ID,
    nh.HoVaTen,
    nh.SoCCCD,
    gdtc.KetQuaHocTap,
    gdtc.TieuChuanDanhGiaXepLoai
FROM GiaoDucTheChat gdtc
INNER JOIN NguoiHoc nh ON gdtc.NguoiHocID = nh.ID;
