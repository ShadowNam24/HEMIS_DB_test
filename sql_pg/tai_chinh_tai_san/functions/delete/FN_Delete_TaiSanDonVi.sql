-- =============================================
-- Function: FN_Delete_TaiSanDonVi
-- Mô tả: Xóa tài sản đơn vị theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_TaiSanDonVi(p_ID INT)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM TaiSanDonVi WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    DELETE FROM ChiTietTaiSanDonVi WHERE MaLoaiTaiSan = (SELECT MaLoaiTaiSan FROM TaiSanDonVi WHERE ID = p_ID);
    DELETE FROM TaiSanDonVi WHERE ID = p_ID;
    
    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
