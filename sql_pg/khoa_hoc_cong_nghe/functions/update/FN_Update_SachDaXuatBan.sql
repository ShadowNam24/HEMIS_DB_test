-- =============================================
-- Function: FN_Update_SachDaXuatBan
-- Mô tả: Cập nhật sách đã xuất bản theo mã sách
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_SachDaXuatBan(
    p_ID INT,
    p_MaSach VARCHAR(36) DEFAULT NULL,
    p_MaNhiemVuKHCN VARCHAR(36) DEFAULT NULL,
    p_TenSach VARCHAR(255) DEFAULT NULL,
    p_MaLoaiSach VARCHAR(50) DEFAULT NULL,
    p_MaChuanISBN VARCHAR(50) DEFAULT NULL,
    p_SoTrang INT DEFAULT NULL,
    p_NhaXuatBan VARCHAR(255) DEFAULT NULL,
    p_NamXuatBan INT DEFAULT NULL,
    p_NamViet INT DEFAULT NULL,
    p_MaDangTaiLieu VARCHAR(50) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
BEGIN
    IF NOT EXISTS(SELECT 1 FROM SachDaXuatBan WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    UPDATE SachDaXuatBan SET
        MaSach = COALESCE(p_MaSach, MaSach),
        MaNhiemVuKHCN = COALESCE(p_MaNhiemVuKHCN, MaNhiemVuKHCN),
        TenSach = COALESCE(p_TenSach, TenSach),
        MaLoaiSach = COALESCE(p_MaLoaiSach, MaLoaiSach),
        MaChuanISBN = COALESCE(p_MaChuanISBN, MaChuanISBN),
        SoTrang = COALESCE(p_SoTrang, SoTrang),
        NhaXuatBan = COALESCE(p_NhaXuatBan, NhaXuatBan),
        NamXuatBan = COALESCE(p_NamXuatBan, NamXuatBan),
        NamViet = COALESCE(p_NamViet, NamViet),
        MaDangTaiLieu = COALESCE(p_MaDangTaiLieu, MaDangTaiLieu),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID
    RETURNING ID INTO v_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
