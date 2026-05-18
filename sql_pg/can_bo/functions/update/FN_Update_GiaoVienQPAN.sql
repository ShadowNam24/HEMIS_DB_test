-- =============================================
-- Function: FN_Update_GiaoVienQPAN
-- Mô tả: Cập nhật thông tin giáo viên QPAN theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_GiaoVienQPAN(
    p_GiaoVienQPANID INT,
    p_CanBoID INT DEFAULT NULL,
    p_NamBatDauBietPhai INT DEFAULT NULL,
    p_SoNamBietPhai INT DEFAULT NULL,
    p_MaLoaiGVQuocPhong INT DEFAULT NULL,
    p_MaDaoTaoGDQPAN INT DEFAULT NULL,
    p_MaQuanHam VARCHAR(10) DEFAULT NULL,
    p_SoTruongCongTac VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM GiaoVienQPAN WHERE ID = p_GiaoVienQPANID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    UPDATE GiaoVienQPAN SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        NamBatDauBietPhai = COALESCE(p_NamBatDauBietPhai, NamBatDauBietPhai),
        SoNamBietPhai = COALESCE(p_SoNamBietPhai, SoNamBietPhai),
        MaLoaiGVQuocPhong = COALESCE(p_MaLoaiGVQuocPhong, MaLoaiGVQuocPhong),
        MaDaoTaoGDQPAN = COALESCE(p_MaDaoTaoGDQPAN, MaDaoTaoGDQPAN),
        MaQuanHam = COALESCE(p_MaQuanHam, MaQuanHam),
        SoTruongCongTac = COALESCE(p_SoTruongCongTac, SoTruongCongTac),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_GiaoVienQPANID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_GiaoVienQPANID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
