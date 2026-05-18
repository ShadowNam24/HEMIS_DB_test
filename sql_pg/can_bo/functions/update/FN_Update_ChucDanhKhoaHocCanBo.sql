-- =============================================
-- Function: FN_Update_ChucDanhKhoaHocCanBo
-- Mô tả: Cập nhật thông tin chức danh khoa học theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ChucDanhKhoaHocCanBo(
    p_ChucDanhKhoaHocCanBoID INT,
    p_CanBoID INT DEFAULT NULL,
    p_MaChucDanhKhoaHoc INT DEFAULT NULL,
    p_MaThamQuyenQuyetDinh INT DEFAULT NULL,
    p_SoQuyetDinh VARCHAR(100) DEFAULT NULL,
    p_NgayQuyetDinh VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayQuyetDinhDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM ChucDanhKhoaHocCanBo WHERE ID = p_ChucDanhKhoaHocCanBoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayQuyetDinh IS NOT NULL AND p_NgayQuyetDinh != '' THEN
        BEGIN
            v_NgayQuyetDinhDate := TO_DATE(p_NgayQuyetDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayQuyetDinh|Định dạng không hợp lệ: ''' || p_NgayQuyetDinh || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE ChucDanhKhoaHocCanBo SET
        CanBoID = COALESCE(p_CanBoID, CanBoID),
        MaChucDanhKhoaHoc = COALESCE(p_MaChucDanhKhoaHoc, MaChucDanhKhoaHoc),
        MaThamQuyenQuyetDinh = COALESCE(p_MaThamQuyenQuyetDinh, MaThamQuyenQuyetDinh),
        SoQuyetDinh = COALESCE(p_SoQuyetDinh, SoQuyetDinh),
        NgayQuyetDinh = COALESCE(v_NgayQuyetDinhDate, NgayQuyetDinh),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ChucDanhKhoaHocCanBoID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ChucDanhKhoaHocCanBoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
