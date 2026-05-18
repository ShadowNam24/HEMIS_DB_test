-- =============================================
-- Function: FN_Update_DoanCongTac
-- Mô tả: Cập nhật đoàn công tác theo mã
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_DoanCongTac(
    p_ID INT,
    p_MaDoanCongTac VARCHAR(50) DEFAULT NULL,
    p_MaPhanLoaiDoanVaoRa INT DEFAULT NULL,
    p_TenDoanCongTac VARCHAR(500) DEFAULT NULL,
    p_SoQuyetDinh VARCHAR(100) DEFAULT NULL,
    p_NgayQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_MaQuocGiaDoanDuocCu VARCHAR(10) DEFAULT NULL,
    p_ThoiGianBatDau VARCHAR(10) DEFAULT NULL,
    p_ThoiGianKetThuc VARCHAR(10) DEFAULT NULL,
    p_MucDichCongTac TEXT DEFAULT NULL,
    p_KetQuaCongTac TEXT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianBatDauDate DATE := NULL;
    v_ThoiGianKetThucDate DATE := NULL;
    v_NgayQuyetDinhDate DATE := NULL;
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DoanCongTac WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF p_MaPhanLoaiDoanVaoRa IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_PhanLoaiDoanVaoRa WHERE Ma = p_MaPhanLoaiDoanVaoRa) THEN
        RETURN QUERY SELECT ('ERROR|MaPhanLoaiDoanVaoRa|Mã phân loại ''' || p_MaPhanLoaiDoanVaoRa || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaQuocGiaDoanDuocCu IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_QuocTich WHERE Ma = p_MaQuocGiaDoanDuocCu) THEN
        RETURN QUERY SELECT ('ERROR|MaQuocGiaDoanDuocCu|Mã quốc gia ''' || p_MaQuocGiaDoanDuocCu || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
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
    
    IF p_NgayQuyetDinh IS NOT NULL AND TRIM(p_NgayQuyetDinh) != '' THEN
        BEGIN
            v_NgayQuyetDinhDate := TO_DATE(p_NgayQuyetDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|NgayQuyetDinh|Định dạng ngày không hợp lệ'::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE DoanCongTac SET
        MaDoanCongTac = COALESCE(p_MaDoanCongTac, MaDoanCongTac),
        MaPhanLoaiDoanVaoRa = COALESCE(p_MaPhanLoaiDoanVaoRa, MaPhanLoaiDoanVaoRa),
        TenDoanCongTac = COALESCE(p_TenDoanCongTac, TenDoanCongTac),
        SoQuyetDinh = COALESCE(p_SoQuyetDinh, SoQuyetDinh),
        NgayQuyetDinh = COALESCE(v_NgayQuyetDinhDate, NgayQuyetDinh),
        MaQuocGiaDoanDuocCu = COALESCE(p_MaQuocGiaDoanDuocCu, MaQuocGiaDoanDuocCu),
        ThoiGianBatDau = COALESCE(v_ThoiGianBatDauDate, ThoiGianBatDau),
        ThoiGianKetThuc = COALESCE(v_ThoiGianKetThucDate, ThoiGianKetThuc),
        MucDichCongTac = COALESCE(p_MucDichCongTac, MucDichCongTac),
        KetQuaCongTac = COALESCE(p_KetQuaCongTac, KetQuaCongTac),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
