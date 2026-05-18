-- =============================================
-- Function: FN_Import_SachDaXuatBan
-- Mô tả: Import sách đã xuất bản
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_SachDaXuatBan(
    p_MaSach VARCHAR(36),
    p_TenSach VARCHAR(255),
    p_MaLoaiSach VARCHAR(50),
    p_MaNhiemVuKHCN VARCHAR(36) DEFAULT NULL,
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
    IF p_MaSach IS NULL OR TRIM(p_MaSach) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaSach|Mã sách không được để trống'::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_TenSach IS NULL OR TRIM(p_TenSach) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenSach|Tên sách không được để trống'::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaLoaiSach IS NULL OR TRIM(p_MaLoaiSach) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiSach|Mã loại sách không được để trống'::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    IF p_MaNhiemVuKHCN IS NOT NULL AND TRIM(p_MaNhiemVuKHCN) != '' AND NOT EXISTS(SELECT 1 FROM NhiemVuKHCN WHERE MaNhiemVu = p_MaNhiemVuKHCN) THEN
        RETURN QUERY SELECT ('ERROR|MaNhiemVuKHCN|Mã nhiệm vụ ''' || p_MaNhiemVuKHCN || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF NOT EXISTS(SELECT 1 FROM DM_LoaiSachTapChi WHERE Ma = p_MaLoaiSach) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiSach|Mã loại sách ''' || p_MaLoaiSach || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaDangTaiLieu IS NOT NULL AND TRIM(p_MaDangTaiLieu) != '' AND NOT EXISTS(SELECT 1 FROM DM_TaiLieu WHERE Ma = p_MaDangTaiLieu) THEN
        RETURN QUERY SELECT ('ERROR|MaDangTaiLieu|Mã dạng tài liệu ''' || p_MaDangTaiLieu || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM SachDaXuatBan WHERE MaSach = p_MaSach) THEN
        UPDATE SachDaXuatBan SET
            MaNhiemVuKHCN = p_MaNhiemVuKHCN,
            TenSach = p_TenSach,
            MaLoaiSach = p_MaLoaiSach,
            MaChuanISBN = p_MaChuanISBN,
            SoTrang = p_SoTrang,
            NhaXuatBan = p_NhaXuatBan,
            NamXuatBan = p_NamXuatBan,
            NamViet = p_NamViet,
            MaDangTaiLieu = p_MaDangTaiLieu,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaSach = p_MaSach
        RETURNING ID INTO v_ID;

        RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
    ELSE
        INSERT INTO SachDaXuatBan(
            MaSach, MaNhiemVuKHCN, TenSach, MaLoaiSach, MaChuanISBN,
            SoTrang, NhaXuatBan, NamXuatBan, NamViet, MaDangTaiLieu
        ) VALUES (
            p_MaSach, p_MaNhiemVuKHCN, p_TenSach, p_MaLoaiSach, p_MaChuanISBN,
            p_SoTrang, p_NhaXuatBan, p_NamXuatBan, p_NamViet, p_MaDangTaiLieu
        ) RETURNING ID INTO v_ID;

        RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_ID;
    END IF;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
