-- =============================================
-- Function: FN_Update_LichSuDoiTenTruong
-- Mô tả: Cập nhật thông tin lịch sử đổi tên trường theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_LichSuDoiTenTruong(
    p_ID INT,
    p_TenTruongCu VARCHAR(500) DEFAULT NULL,
    p_TenTruongCuTiengAnh VARCHAR(500) DEFAULT NULL,
    p_SoQuyetDinhDoiTen VARCHAR(100) DEFAULT NULL,
    p_NgayKyQuyetDinhDoiTen VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayKyQuyetDinhDoiTenDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM LichSuDoiTenTruong WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayKyQuyetDinhDoiTen IS NOT NULL AND p_NgayKyQuyetDinhDoiTen != '' THEN
        BEGIN
            v_NgayKyQuyetDinhDoiTenDate := TO_DATE(p_NgayKyQuyetDinhDoiTen, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayKyQuyetDinhDoiTen|Định dạng ngày ký quyết định không hợp lệ: ''' || p_NgayKyQuyetDinhDoiTen || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE LichSuDoiTenTruong SET
        TenTruongCu = COALESCE(p_TenTruongCu, TenTruongCu),
        TenTruongCuTiengAnh = COALESCE(p_TenTruongCuTiengAnh, TenTruongCuTiengAnh),
        SoQuyetDinhDoiTen = COALESCE(p_SoQuyetDinhDoiTen, SoQuyetDinhDoiTen),
        NgayKyQuyetDinhDoiTen = COALESCE(v_NgayKyQuyetDinhDoiTenDate, NgayKyQuyetDinhDoiTen),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
