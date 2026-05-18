-- =============================================
-- Function: FN_Import_HoiThaoHoiNghi
-- Mô tả: Import thông tin hội thảo/hội nghị
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_HoiThaoHoiNghi(
    p_MaHoiThaoHoiNghi VARCHAR(50),
    p_TenHoiNghiHoiThao VARCHAR(500),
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
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaHoiThaoHoiNghi IS NULL OR TRIM(p_MaHoiThaoHoiNghi) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaHoiThaoHoiNghi|Mã hội thảo/hội nghị không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenHoiNghiHoiThao IS NULL OR TRIM(p_TenHoiNghiHoiThao) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenHoiNghiHoiThao|Tên hội nghị/hội thảo không được để trống'::VARCHAR(1000), NULL::INT;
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
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM HoiThaoHoiNghi WHERE MaHoiThaoHoiNghi = p_MaHoiThaoHoiNghi) THEN
        UPDATE HoiThaoHoiNghi SET
            TenHoiNghiHoiThao = p_TenHoiNghiHoiThao,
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
        WHERE MaHoiThaoHoiNghi = p_MaHoiThaoHoiNghi;
        
        SELECT ID INTO v_ID FROM HoiThaoHoiNghi WHERE MaHoiThaoHoiNghi = p_MaHoiThaoHoiNghi;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO HoiThaoHoiNghi (
            MaHoiThaoHoiNghi, TenHoiNghiHoiThao, CoQuanCapPhep, MucTieu, NoiDung,
            SoLuongDaiBieu, SoLuongDaiBieuQuocTe, ThoiGianToChuc, DiaDiemToChuc,
            MaNguonKinhPhi, DonViChuTri
        )
        VALUES (
            p_MaHoiThaoHoiNghi, p_TenHoiNghiHoiThao, p_CoQuanCapPhep, p_MucTieu, p_NoiDung,
            p_SoLuongDaiBieu, p_SoLuongDaiBieuQuocTe, v_ThoiGianToChucDate, p_DiaDiemToChuc,
            p_MaNguonKinhPhi, p_DonViChuTri
        )
        RETURNING ID INTO v_ID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
