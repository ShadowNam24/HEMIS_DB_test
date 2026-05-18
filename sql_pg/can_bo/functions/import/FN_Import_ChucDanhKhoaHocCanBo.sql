-- =============================================
-- Function: FN_Import_ChucDanhKhoaHocCanBo
-- Mô tả: Import chức danh khoa học
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ChucDanhKhoaHocCanBo(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaChucDanhKhoaHoc INT,
    p_MaThamQuyenQuyetDinh INT,
    p_SoQuyetDinh VARCHAR(100),
    p_NgayQuyetDinh VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_NgayQuyetDinhDate DATE := NULL;
    v_ChucDanhKhoaHocCanBoID INT;
BEGIN
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    SELECT ID, Ho || ' ' || Ten INTO v_CanBoID, v_HoVaTenDB FROM CanBo WHERE SoCCCD = p_SoCCCD;
    IF v_CanBoID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Không tìm thấy cán bộ'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_HoVaTen IS NOT NULL AND v_HoVaTenDB != p_HoVaTen THEN
        RETURN QUERY SELECT 'ERROR|HoVaTen|Họ tên không khớp!'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NgayQuyetDinh IS NOT NULL AND TRIM(p_NgayQuyetDinh) != '' THEN
        BEGIN v_NgayQuyetDinhDate := TO_DATE(p_NgayQuyetDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|NgayQuyetDinh|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    END IF;
    
    INSERT INTO ChucDanhKhoaHocCanBo (CanBoID, MaChucDanhKhoaHoc, MaThamQuyenQuyetDinh, SoQuyetDinh, NgayQuyetDinh)
    VALUES (v_CanBoID, p_MaChucDanhKhoaHoc, p_MaThamQuyenQuyetDinh, p_SoQuyetDinh, v_NgayQuyetDinhDate)
    RETURNING ID INTO v_ChucDanhKhoaHocCanBoID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_ChucDanhKhoaHocCanBoID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
