-- =============================================
-- Function: FN_Import_DoanCongTac
-- Mô tả: Import thông tin đoàn công tác
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DoanCongTac(
    p_MaDoanCongTac VARCHAR(50),
    p_MaPhanLoaiDoanVaoRa INT,
    p_TenDoanCongTac VARCHAR(500),
    p_MaQuocGiaDoanDuocCu VARCHAR(10),
    p_ThoiGianBatDau VARCHAR(10),
    p_SoQuyetDinh VARCHAR(100) DEFAULT NULL,
    p_NgayQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_ThoiGianKetThuc VARCHAR(10) DEFAULT NULL,
    p_MucDichCongTac TEXT DEFAULT NULL,
    p_KetQuaCongTac TEXT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianBatDauDate DATE;
    v_ThoiGianKetThucDate DATE := NULL;
    v_NgayQuyetDinhDate DATE := NULL;
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaDoanCongTac IS NULL OR TRIM(p_MaDoanCongTac) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaDoanCongTac|Mã đoàn công tác không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaPhanLoaiDoanVaoRa IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaPhanLoaiDoanVaoRa|Mã phân loại đoàn vào/ra không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenDoanCongTac IS NULL OR TRIM(p_TenDoanCongTac) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenDoanCongTac|Tên đoàn công tác không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaQuocGiaDoanDuocCu IS NULL OR TRIM(p_MaQuocGiaDoanDuocCu) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaQuocGiaDoanDuocCu|Mã quốc gia không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_ThoiGianBatDau IS NULL OR TRIM(p_ThoiGianBatDau) = '' THEN
        RETURN QUERY SELECT 'ERROR|ThoiGianBatDau|Thời gian bắt đầu không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK =====
    IF NOT EXISTS (SELECT 1 FROM DM_PhanLoaiDoanVaoRa WHERE Ma = p_MaPhanLoaiDoanVaoRa) THEN
        RETURN QUERY SELECT ('ERROR|MaPhanLoaiDoanVaoRa|Mã phân loại ''' || p_MaPhanLoaiDoanVaoRa || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM DM_QuocTich WHERE Ma = p_MaQuocGiaDoanDuocCu) THEN
        RETURN QUERY SELECT ('ERROR|MaQuocGiaDoanDuocCu|Mã quốc gia ''' || p_MaQuocGiaDoanDuocCu || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== DATE CONVERSION =====
    BEGIN
        v_ThoiGianBatDauDate := TO_DATE(p_ThoiGianBatDau, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT 'ERROR|ThoiGianBatDau|Định dạng ngày không hợp lệ'::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    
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
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM DoanCongTac WHERE MaDoanCongTac = p_MaDoanCongTac) THEN
        UPDATE DoanCongTac SET
            MaPhanLoaiDoanVaoRa = p_MaPhanLoaiDoanVaoRa,
            TenDoanCongTac = p_TenDoanCongTac,
            SoQuyetDinh = COALESCE(p_SoQuyetDinh, SoQuyetDinh),
            NgayQuyetDinh = COALESCE(v_NgayQuyetDinhDate, NgayQuyetDinh),
            MaQuocGiaDoanDuocCu = p_MaQuocGiaDoanDuocCu,
            ThoiGianBatDau = v_ThoiGianBatDauDate,
            ThoiGianKetThuc = COALESCE(v_ThoiGianKetThucDate, ThoiGianKetThuc),
            MucDichCongTac = COALESCE(p_MucDichCongTac, MucDichCongTac),
            KetQuaCongTac = COALESCE(p_KetQuaCongTac, KetQuaCongTac),
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaDoanCongTac = p_MaDoanCongTac;
        
        SELECT ID INTO v_ID FROM DoanCongTac WHERE MaDoanCongTac = p_MaDoanCongTac;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO DoanCongTac (
            MaDoanCongTac, MaPhanLoaiDoanVaoRa, TenDoanCongTac, SoQuyetDinh,
            NgayQuyetDinh, MaQuocGiaDoanDuocCu, ThoiGianBatDau, ThoiGianKetThuc,
            MucDichCongTac, KetQuaCongTac
        )
        VALUES (
            p_MaDoanCongTac, p_MaPhanLoaiDoanVaoRa, p_TenDoanCongTac, p_SoQuyetDinh,
            v_NgayQuyetDinhDate, p_MaQuocGiaDoanDuocCu, v_ThoiGianBatDauDate, v_ThoiGianKetThucDate,
            p_MucDichCongTac, p_KetQuaCongTac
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
