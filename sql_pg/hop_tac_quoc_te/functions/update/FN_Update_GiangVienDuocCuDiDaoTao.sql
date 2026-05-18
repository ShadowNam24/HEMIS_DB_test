-- =============================================
-- Function: FN_Update_GiangVienDuocCuDiDaoTao
-- Mô tả: Cập nhật giảng viên được cử đi đào tạo theo ID
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_GiangVienDuocCuDiDaoTao(
    p_ID INT,
    p_ThoiGianBatDau VARCHAR(10) DEFAULT NULL,
    p_ThoiGianKetThuc VARCHAR(10) DEFAULT NULL,
    p_MaHinhThucThamGia INT DEFAULT NULL,
    p_MaQuocGiaDen VARCHAR(10) DEFAULT NULL,
    p_TenCoSoGiaoDucNuocNgoai VARCHAR(500) DEFAULT NULL,
    p_MaTinhTrang INT DEFAULT NULL,
    p_MaNguonKinhPhi INT DEFAULT NULL,
    p_SoCCCD VARCHAR(20) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianBatDauDate DATE := NULL;
    v_ThoiGianKetThucDate DATE := NULL;
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM GiangVienDuocCuDiDaoTao WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF p_MaHinhThucThamGia IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_HinhThucThamGiaGVDuocCuDiDaoTao WHERE Ma = p_MaHinhThucThamGia) THEN
        RETURN QUERY SELECT ('ERROR|MaHinhThucThamGia|Mã hình thức ''' || p_MaHinhThucThamGia || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaTinhTrang IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TinhTrangGiaoVienHTQT WHERE Ma = p_MaTinhTrang) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrang|Mã tình trạng ''' || p_MaTinhTrang || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaNguonKinhPhi IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_NguonKinhPhiGiaoVienHTQT WHERE Ma = p_MaNguonKinhPhi) THEN
        RETURN QUERY SELECT ('ERROR|MaNguonKinhPhi|Mã nguồn kinh phí ''' || p_MaNguonKinhPhi || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaQuocGiaDen IS NOT NULL AND TRIM(p_MaQuocGiaDen) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM DM_QuocTich WHERE Ma = p_MaQuocGiaDen) THEN
            RETURN QUERY SELECT ('ERROR|MaQuocGiaDen|Mã quốc gia ''' || p_MaQuocGiaDen || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    IF p_SoCCCD IS NOT NULL AND TRIM(p_SoCCCD) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM CanBo WHERE SoCCCD = p_SoCCCD) THEN
            RETURN QUERY SELECT ('ERROR|SoCCCD|Cán bộ với CCCD ''' || p_SoCCCD || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== DATE CONVERSION =====
    IF p_ThoiGianBatDau IS NOT NULL AND TRIM(p_ThoiGianBatDau) != '' THEN
        BEGIN
            v_ThoiGianBatDauDate := TO_DATE(p_ThoiGianBatDau, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|ThoiGianBatDau|Định dạng ngày không hợp lệ'::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_ThoiGianKetThuc IS NOT NULL AND TRIM(p_ThoiGianKetThuc) != '' THEN
        BEGIN
            v_ThoiGianKetThucDate := TO_DATE(p_ThoiGianKetThuc, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|ThoiGianKetThuc|Định dạng ngày không hợp lệ'::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE GiangVienDuocCuDiDaoTao SET
        ThoiGianBatDau = COALESCE(v_ThoiGianBatDauDate, ThoiGianBatDau),
        ThoiGianKetThuc = COALESCE(v_ThoiGianKetThucDate, ThoiGianKetThuc),
        MaHinhThucThamGia = COALESCE(p_MaHinhThucThamGia, MaHinhThucThamGia),
        MaQuocGiaDen = COALESCE(p_MaQuocGiaDen, MaQuocGiaDen),
        TenCoSoGiaoDucNuocNgoai = COALESCE(p_TenCoSoGiaoDucNuocNgoai, TenCoSoGiaoDucNuocNgoai),
        MaTinhTrang = COALESCE(p_MaTinhTrang, MaTinhTrang),
        MaNguonKinhPhi = COALESCE(p_MaNguonKinhPhi, MaNguonKinhPhi),
        SoCCCD = COALESCE(p_SoCCCD, SoCCCD),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
