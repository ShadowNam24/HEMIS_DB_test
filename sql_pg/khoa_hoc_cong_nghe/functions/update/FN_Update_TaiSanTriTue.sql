-- =============================================
-- Function: FN_Update_TaiSanTriTue
-- Mô tả: Cập nhật tài sản trí tuệ theo mã giải pháp sáng chế
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_TaiSanTriTue(
    p_ID INT,
    p_MaGiaiPhapSangChe VARCHAR(36) DEFAULT NULL,
    p_MaNhiemVuKHCN VARCHAR(36) DEFAULT NULL,
    p_TenTaiSanTriTue VARCHAR(255) DEFAULT NULL,
    p_ToChucCapBangGiayChungNhan VARCHAR(255) DEFAULT NULL,
    p_MaLoaiTaiSanTriTue VARCHAR(50) DEFAULT NULL,
    p_NamDuocCapBang INT DEFAULT NULL,
    p_ToChucCapBang VARCHAR(255) DEFAULT NULL,
    p_SoBang VARCHAR(50) DEFAULT NULL,
    p_NgayCap VARCHAR(10) DEFAULT NULL,
    p_QuyetDinhCapBang VARCHAR(255) DEFAULT NULL,
    p_CongBoBang VARCHAR(255) DEFAULT NULL,
    p_SoDon VARCHAR(50) DEFAULT NULL,
    p_NgayNopDon VARCHAR(10) DEFAULT NULL,
    p_NamDuocChapNhanDonHopLe INT DEFAULT NULL,
    p_IPC VARCHAR(50) DEFAULT NULL,
    p_ChuSoHuu VARCHAR(255) DEFAULT NULL,
    p_TacGiaSangChe VARCHAR(255) DEFAULT NULL,
    p_TomTatNoiDung TEXT DEFAULT NULL,
    p_NguoiChuTri VARCHAR(255) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
    v_NgayCap DATE;
    v_NgayNopDon DATE;
BEGIN
    IF NOT EXISTS(SELECT 1 FROM TaiSanTriTue WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayCap IS NOT NULL AND TRIM(p_NgayCap) != '' THEN
        v_NgayCap := TO_DATE(TRIM(p_NgayCap), 'DD/MM/YYYY');
    END IF;
    IF p_NgayNopDon IS NOT NULL AND TRIM(p_NgayNopDon) != '' THEN
        v_NgayNopDon := TO_DATE(TRIM(p_NgayNopDon), 'DD/MM/YYYY');
    END IF;

    UPDATE TaiSanTriTue SET
        MaGiaiPhapSangChe = COALESCE(p_MaGiaiPhapSangChe, MaGiaiPhapSangChe),
        MaNhiemVuKHCN = COALESCE(p_MaNhiemVuKHCN, MaNhiemVuKHCN),
        TenTaiSanTriTue = COALESCE(p_TenTaiSanTriTue, TenTaiSanTriTue),
        ToChucCapBangGiayChungNhan = COALESCE(p_ToChucCapBangGiayChungNhan, ToChucCapBangGiayChungNhan),
        MaLoaiTaiSanTriTue = COALESCE(p_MaLoaiTaiSanTriTue, MaLoaiTaiSanTriTue),
        NamDuocCapBang = COALESCE(p_NamDuocCapBang, NamDuocCapBang),
        ToChucCapBang = COALESCE(p_ToChucCapBang, ToChucCapBang),
        SoBang = COALESCE(p_SoBang, SoBang),
        NgayCap = COALESCE(v_NgayCap, NgayCap),
        QuyetDinhCapBang = COALESCE(p_QuyetDinhCapBang, QuyetDinhCapBang),
        CongBoBang = COALESCE(p_CongBoBang, CongBoBang),
        SoDon = COALESCE(p_SoDon, SoDon),
        NgayNopDon = COALESCE(v_NgayNopDon, NgayNopDon),
        NamDuocChapNhanDonHopLe = COALESCE(p_NamDuocChapNhanDonHopLe, NamDuocChapNhanDonHopLe),
        IPC = COALESCE(p_IPC, IPC),
        ChuSoHuu = COALESCE(p_ChuSoHuu, ChuSoHuu),
        TacGiaSangChe = COALESCE(p_TacGiaSangChe, TacGiaSangChe),
        TomTatNoiDung = COALESCE(p_TomTatNoiDung, TomTatNoiDung),
        NguoiChuTri = COALESCE(p_NguoiChuTri, NguoiChuTri),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID
    RETURNING ID INTO v_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
