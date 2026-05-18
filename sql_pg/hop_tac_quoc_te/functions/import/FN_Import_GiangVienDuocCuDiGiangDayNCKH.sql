-- =============================================
-- Function: FN_Import_GiangVienDuocCuDiGiangDayNCKH
-- Mô tả: Import thông tin giảng viên được cử đi giảng dạy, NCKH
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_GiangVienDuocCuDiGiangDayNCKH(
    p_MaCanBo VARCHAR(20),
    p_MaQuocGiaDen VARCHAR(10),
    p_TenCoSoGiaoDucNuocNgoai VARCHAR(500),
    p_MaHinhThucThamGia INT DEFAULT NULL,
    p_ThoiGianBatDau VARCHAR(10) DEFAULT NULL,
    p_ThoiGianKetThuc VARCHAR(10) DEFAULT NULL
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
    
    IF p_MaQuocGiaDen IS NULL OR TRIM(p_MaQuocGiaDen) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaQuocGiaDen|Mã quốc gia đến không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenCoSoGiaoDucNuocNgoai IS NULL OR TRIM(p_TenCoSoGiaoDucNuocNgoai) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenCoSoGiaoDucNuocNgoai|Tên cơ sở giáo dục nước ngoài không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF NOT EXISTS (SELECT 1 FROM CanBo WHERE SoCCCD = p_MaCanBo) THEN
        RETURN QUERY SELECT ('ERROR|MaCanBo|Không tìm thấy cán bộ: ''' || p_MaCanBo || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_QuocTich WHERE Ma = p_MaQuocGiaDen) THEN
        RETURN QUERY SELECT ('ERROR|MaQuocGiaDen|Mã quốc gia ''' || p_MaQuocGiaDen || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaHinhThucThamGia IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_HinhThucThamGiaGVDuocCuDiDaoTao WHERE Ma = p_MaHinhThucThamGia) THEN
        RETURN QUERY SELECT ('ERROR|MaHinhThucThamGia|Mã hình thức ''' || p_MaHinhThucThamGia || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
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
    INSERT INTO GiangVienDuocCuDiGiangDayNCKH (
        SoCCCD, MaHinhThucThamGia, MaQuocGiaDen, TenCoSoGiaoDucNuocNgoai,
        ThoiGianBatDau, ThoiGianKetThuc
    )
    VALUES (
        p_MaCanBo, p_MaHinhThucThamGia, p_MaQuocGiaDen, p_TenCoSoGiaoDucNuocNgoai,
        v_ThoiGianBatDauDate, v_ThoiGianKetThucDate
    )
    RETURNING ID INTO v_ID;

    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
