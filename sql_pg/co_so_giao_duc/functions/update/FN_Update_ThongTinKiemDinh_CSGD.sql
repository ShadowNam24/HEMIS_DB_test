-- =============================================
-- Function: FN_Update_ThongTinKiemDinh_CSGD
-- Mô tả: Cập nhật thông tin kiểm định cơ sở giáo dục theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ThongTinKiemDinh_CSGD(
    p_ID INT,
    p_MaToChucKiemDinh VARCHAR(50) DEFAULT NULL,
    p_MaKetQuaKiemDinh VARCHAR(2) DEFAULT NULL,
    p_SoQuyetDinhKiemDinh VARCHAR(100) DEFAULT NULL,
    p_NgayCapChungNhanKiemDinh VARCHAR(10) DEFAULT NULL,
    p_ThoiHanKiemDinh VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayCapChungNhanKiemDinhDate DATE := NULL;
    v_ThoiHanKiemDinhDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ThongTinKiemDinh_CSGD WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate FKs
    IF p_MaToChucKiemDinh IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_ToChucKiemDinh WHERE Ma = p_MaToChucKiemDinh) THEN
        RETURN QUERY SELECT ('ERROR|MaToChucKiemDinh|Mã tổ chức kiểm định ''' || p_MaToChucKiemDinh || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaKetQuaKiemDinh IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_KetQuaKiemDinh WHERE Ma = p_MaKetQuaKiemDinh) THEN
        RETURN QUERY SELECT ('ERROR|MaKetQuaKiemDinh|Mã kết quả kiểm định ''' || p_MaKetQuaKiemDinh || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayCapChungNhanKiemDinh IS NOT NULL AND p_NgayCapChungNhanKiemDinh != '' THEN
        BEGIN
            v_NgayCapChungNhanKiemDinhDate := TO_DATE(p_NgayCapChungNhanKiemDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayCapChungNhanKiemDinh|Định dạng ngày cấp chứng nhận không hợp lệ: ''' || p_NgayCapChungNhanKiemDinh || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_ThoiHanKiemDinh IS NOT NULL AND p_ThoiHanKiemDinh != '' THEN
        BEGIN
            v_ThoiHanKiemDinhDate := TO_DATE(p_ThoiHanKiemDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|ThoiHanKiemDinh|Định dạng thời hạn không hợp lệ: ''' || p_ThoiHanKiemDinh || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE ThongTinKiemDinh_CSGD SET
        MaToChucKiemDinh = COALESCE(p_MaToChucKiemDinh, MaToChucKiemDinh),
        MaKetQuaKiemDinh = COALESCE(p_MaKetQuaKiemDinh, MaKetQuaKiemDinh),
        SoQuyetDinhKiemDinh = COALESCE(p_SoQuyetDinhKiemDinh, SoQuyetDinhKiemDinh),
        NgayCapChungNhanKiemDinh = COALESCE(v_NgayCapChungNhanKiemDinhDate, NgayCapChungNhanKiemDinh),
        ThoiHanKiemDinh = COALESCE(v_ThoiHanKiemDinhDate, ThoiHanKiemDinh),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
