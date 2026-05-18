-- =============================================
-- Function: FN_Update_QuaTrinhDaoTao
-- Mô tả: Cập nhật thông tin quá trình đào tạo theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_QuaTrinhDaoTao(
    p_QuaTrinhDaoTaoID INT,
    p_CanBoID INT DEFAULT NULL,
    p_MaTrinhDoDaoTao INT DEFAULT NULL,
    p_MaQuocGiaDaoTao VARCHAR(10) DEFAULT NULL,
    p_CoSoDaoTao VARCHAR(500) DEFAULT NULL,
    p_ThoiGianBatDau VARCHAR(10) DEFAULT NULL,
    p_ThoiGianKetThuc VARCHAR(10) DEFAULT NULL,
    p_NamTotNghiep INT DEFAULT NULL,
    p_MaNganhDaoTao VARCHAR(20) DEFAULT NULL,
    p_MaLoaiHinhDaoTao INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThoiGianBatDauDate DATE := NULL;
    v_ThoiGianKetThucDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM QuaTrinhDaoTao WHERE ID = p_QuaTrinhDaoTaoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_ThoiGianBatDau IS NOT NULL AND p_ThoiGianBatDau != '' THEN
        BEGIN
            v_ThoiGianBatDauDate := TO_DATE(p_ThoiGianBatDau, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|ThoiGianBatDau|Định dạng không hợp lệ: ''' || p_ThoiGianBatDau || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_ThoiGianKetThuc IS NOT NULL AND p_ThoiGianKetThuc != '' THEN
        BEGIN
            v_ThoiGianKetThucDate := TO_DATE(p_ThoiGianKetThuc, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|ThoiGianKetThuc|Định dạng không hợp lệ: ''' || p_ThoiGianKetThuc || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE QuaTrinhDaoTao SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        MaTrinhDoDaoTao = COALESCE(p_MaTrinhDoDaoTao, MaTrinhDoDaoTao),
        MaQuocGiaDaoTao = COALESCE(p_MaQuocGiaDaoTao, MaQuocGiaDaoTao),
        CoSoDaoTao = COALESCE(p_CoSoDaoTao, CoSoDaoTao),
        ThoiGianBatDau = COALESCE(v_ThoiGianBatDauDate, ThoiGianBatDau),
        ThoiGianKetThuc = COALESCE(v_ThoiGianKetThucDate, ThoiGianKetThuc),
        NamTotNghiep = COALESCE(p_NamTotNghiep, NamTotNghiep),
        MaNganhDaoTao = COALESCE(p_MaNganhDaoTao, MaNganhDaoTao),
        MaLoaiHinhDaoTao = COALESCE(p_MaLoaiHinhDaoTao, MaLoaiHinhDaoTao),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_QuaTrinhDaoTaoID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_QuaTrinhDaoTaoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
