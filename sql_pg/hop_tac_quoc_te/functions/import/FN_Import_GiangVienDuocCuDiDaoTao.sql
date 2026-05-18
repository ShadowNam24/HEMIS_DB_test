-- =============================================
-- Function: FN_Import_GiangVienDuocCuDiDaoTao
-- Mô tả: Import thông tin giảng viên được cử đi đào tạo
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_GiangVienDuocCuDiDaoTao(
    p_MaCanBo VARCHAR(20),
    p_MaHinhThucThamGia INT,
    p_MaTinhTrang INT,
    p_MaNguonKinhPhi INT,
    p_ThoiGianBatDau VARCHAR(10) DEFAULT NULL,
    p_ThoiGianKetThuc VARCHAR(10) DEFAULT NULL,
    p_MaQuocGiaDen VARCHAR(10) DEFAULT NULL,
    p_TenCoSoGiaoDucNuocNgoai VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianBatDauDate DATE := NULL;
    v_ThoiGianKetThucDate DATE := NULL;
    v_ID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaCanBo IS NULL OR TRIM(p_MaCanBo) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaCanBo|Mã cán bộ không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaHinhThucThamGia IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaHinhThucThamGia|Mã hình thức tham gia không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaTinhTrang IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaTinhTrang|Mã tình trạng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaNguonKinhPhi IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaNguonKinhPhi|Mã nguồn kinh phí không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF NOT EXISTS (SELECT 1 FROM CanBo WHERE SoCCCD = p_MaCanBo) THEN
        RETURN QUERY SELECT ('ERROR|MaCanBo|Không tìm thấy cán bộ: ''' || p_MaCanBo || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_HinhThucThamGiaGVDuocCuDiDaoTao WHERE Ma = p_MaHinhThucThamGia) THEN
        RETURN QUERY SELECT ('ERROR|MaHinhThucThamGia|Mã hình thức ''' || p_MaHinhThucThamGia || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_TinhTrangGiaoVienHTQT WHERE Ma = p_MaTinhTrang) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrang|Mã tình trạng ''' || p_MaTinhTrang || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_NguonKinhPhiGiaoVienHTQT WHERE Ma = p_MaNguonKinhPhi) THEN
        RETURN QUERY SELECT ('ERROR|MaNguonKinhPhi|Mã nguồn kinh phí ''' || p_MaNguonKinhPhi || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaQuocGiaDen IS NOT NULL AND TRIM(p_MaQuocGiaDen) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM DM_QuocTich WHERE Ma = p_MaQuocGiaDen) THEN
            RETURN QUERY SELECT ('ERROR|MaQuocGiaDen|Mã quốc gia ''' || p_MaQuocGiaDen || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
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
    
    -- ===== INSERT =====
    INSERT INTO GiangVienDuocCuDiDaoTao (
        SoCCCD, ThoiGianBatDau, ThoiGianKetThuc, MaHinhThucThamGia,
        MaQuocGiaDen, TenCoSoGiaoDucNuocNgoai, MaTinhTrang, MaNguonKinhPhi
    )
    VALUES (
        p_MaCanBo, v_ThoiGianBatDauDate, v_ThoiGianKetThucDate, p_MaHinhThucThamGia,
        p_MaQuocGiaDen, p_TenCoSoGiaoDucNuocNgoai, p_MaTinhTrang, p_MaNguonKinhPhi
    )
    RETURNING ID INTO v_ID;

    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
