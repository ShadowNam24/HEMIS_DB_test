-- =============================================
-- Function: FN_Update_HoiThaoHoiNghi
-- Mô tả: Cập nhật hội thảo/hội nghị theo mã
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_HoiThaoHoiNghi(
    p_ID INT,
    p_MaHoiThaoHoiNghi VARCHAR(50) DEFAULT NULL,
    p_TenHoiNghiHoiThao VARCHAR(500) DEFAULT NULL,
    p_CoQuanCapPhep VARCHAR(500) DEFAULT NULL,
    p_MucTieu TEXT DEFAULT NULL,
    p_NoiDung TEXT DEFAULT NULL,
    p_SoLuongDaiBieu INT DEFAULT NULL,
    p_SoLuongDaiBieuQuocTe INT DEFAULT NULL,
    p_ThoiGianToChuc VARCHAR(10) DEFAULT NULL,
    p_DiaDiemToChuc VARCHAR(500) DEFAULT NULL,
    p_MaNguonKinhPhi INT DEFAULT NULL,
    p_DonViChuTri VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianToChucDate DATE := NULL;
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM HoiThaoHoiNghi WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF p_MaNguonKinhPhi IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_NguonKinhPhiHTQT WHERE Ma = p_MaNguonKinhPhi) THEN
        RETURN QUERY SELECT ('ERROR|MaNguonKinhPhi|Mã nguồn kinh phí ''' || p_MaNguonKinhPhi || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== DATE CONVERSION =====
    IF p_ThoiGianToChuc IS NOT NULL AND TRIM(p_ThoiGianToChuc) != '' THEN
        BEGIN
            v_ThoiGianToChucDate := TO_DATE(p_ThoiGianToChuc, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|ThoiGianToChuc|Định dạng ngày không hợp lệ'::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE HoiThaoHoiNghi SET
        MaHoiThaoHoiNghi = COALESCE(p_MaHoiThaoHoiNghi, MaHoiThaoHoiNghi),
        TenHoiNghiHoiThao = COALESCE(p_TenHoiNghiHoiThao, TenHoiNghiHoiThao),
        CoQuanCapPhep = COALESCE(p_CoQuanCapPhep, CoQuanCapPhep),
        MucTieu = COALESCE(p_MucTieu, MucTieu),
        NoiDung = COALESCE(p_NoiDung, NoiDung),
        SoLuongDaiBieu = COALESCE(p_SoLuongDaiBieu, SoLuongDaiBieu),
        SoLuongDaiBieuQuocTe = COALESCE(p_SoLuongDaiBieuQuocTe, SoLuongDaiBieuQuocTe),
        ThoiGianToChuc = COALESCE(v_ThoiGianToChucDate, ThoiGianToChuc),
        DiaDiemToChuc = COALESCE(p_DiaDiemToChuc, DiaDiemToChuc),
        MaNguonKinhPhi = COALESCE(p_MaNguonKinhPhi, MaNguonKinhPhi),
        DonViChuTri = COALESCE(p_DonViChuTri, DonViChuTri),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
