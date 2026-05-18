-- =============================================
-- Function: FN_Import_DoiTuongThamGiaKHCN
-- Mô tả: Import đối tượng tham gia KHCN
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_DoiTuongThamGiaKHCN(
    p_MaLoaiThamGia VARCHAR(50),
    p_MaLoaiThamGiaChiTiet VARCHAR(50),
    p_MaDoiTuongThamGia VARCHAR(50),
    p_MaVaiTro VARCHAR(50),
    p_MaPhanLoai VARCHAR(50)
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NewID INT;
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_MaLoaiThamGia IS NULL OR TRIM(p_MaLoaiThamGia) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiThamGia|Mã loại tham gia không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaLoaiThamGiaChiTiet IS NULL OR TRIM(p_MaLoaiThamGiaChiTiet) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiThamGiaChiTiet|Mã loại tham gia chi tiết không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaDoiTuongThamGia IS NULL OR TRIM(p_MaDoiTuongThamGia) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaDoiTuongThamGia|Mã đối tượng tham gia không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaVaiTro IS NULL OR TRIM(p_MaVaiTro) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaVaiTro|Mã vai trò không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaPhanLoai IS NULL OR TRIM(p_MaPhanLoai) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaPhanLoai|Mã phân loại không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== VALIDATE FK =====
    IF NOT EXISTS(SELECT 1 FROM DM_LoaiThamGiaKHCN WHERE Ma = p_MaLoaiThamGia) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiThamGia|Mã ''' || p_MaLoaiThamGia || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF NOT EXISTS(SELECT 1 FROM DM_VaiTroThamGia WHERE Ma = p_MaVaiTro) THEN
        RETURN QUERY SELECT ('ERROR|MaVaiTro|Mã ''' || p_MaVaiTro || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF NOT EXISTS(SELECT 1 FROM DM_PhanLoaiDoiTuongKHCN WHERE Ma = p_MaPhanLoai) THEN
        RETURN QUERY SELECT ('ERROR|MaPhanLoai|Mã ''' || p_MaPhanLoai || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE LOGICAL REF: CanBo OR NguoiHoc (via CCCD) =====
    IF NOT EXISTS(SELECT 1 FROM CanBo WHERE SoCCCD = p_MaDoiTuongThamGia) AND 
       NOT EXISTS(SELECT 1 FROM NguoiHoc WHERE SoCCCD = p_MaDoiTuongThamGia) THEN
        RETURN QUERY SELECT ('ERROR|MaDoiTuongThamGia|Mã đối tượng (CCCD) ''' || p_MaDoiTuongThamGia || ''' không tìm thấy trong danh sách Cán bộ hoặc Người học')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM DoiTuongThamGiaKHCN WHERE MaDoiTuongThamGia = p_MaDoiTuongThamGia) THEN
        UPDATE DoiTuongThamGiaKHCN SET
            MaLoaiThamGia = p_MaLoaiThamGia,
            MaLoaiThamGiaChiTiet = p_MaLoaiThamGiaChiTiet,
            MaVaiTro = p_MaVaiTro,
            MaPhanLoai = p_MaPhanLoai,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaDoiTuongThamGia = p_MaDoiTuongThamGia
        RETURNING ID INTO v_NewID;

        RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_NewID;
    ELSE
        INSERT INTO DoiTuongThamGiaKHCN(
            MaLoaiThamGia, MaLoaiThamGiaChiTiet, MaDoiTuongThamGia, MaVaiTro, MaPhanLoai
        ) VALUES (
            p_MaLoaiThamGia, p_MaLoaiThamGiaChiTiet, p_MaDoiTuongThamGia, p_MaVaiTro, p_MaPhanLoai
        ) RETURNING ID INTO v_NewID;

        RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_NewID;
    END IF;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
