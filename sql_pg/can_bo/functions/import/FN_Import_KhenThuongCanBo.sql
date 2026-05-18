-- =============================================
-- Function: FN_Import_KhenThuongCanBo
-- Mô tả: Import khen thưởng cán bộ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_KhenThuongCanBo(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaLoaiThiDuaGiaiThuong INT,
    p_MaThiDuaGiaiThuong INT,
    p_SoQDKhenThuong VARCHAR(100),
    p_MaPhuongThucKhenThuong INT,
    p_NamKhenThuong INT,
    p_MaCapKhenThuong INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_KhenThuongCanBoID INT;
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
    
    INSERT INTO KhenThuongCanBo (CanBoID, MaLoaiThiDuaGiaiThuong, MaThiDuaGiaiThuong, SoQDKhenThuong, MaPhuongThucKhenThuong, NamKhenThuong, MaCapKhenThuong)
    VALUES (v_CanBoID, p_MaLoaiThiDuaGiaiThuong, p_MaThiDuaGiaiThuong, p_SoQDKhenThuong, p_MaPhuongThucKhenThuong, p_NamKhenThuong, p_MaCapKhenThuong)
    RETURNING ID INTO v_KhenThuongCanBoID;
    
    RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_KhenThuongCanBoID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
