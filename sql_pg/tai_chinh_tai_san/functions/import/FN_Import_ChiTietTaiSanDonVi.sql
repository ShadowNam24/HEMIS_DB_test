-- =============================================
-- Function: FN_Import_ChiTietTaiSanDonVi
-- Mô tả: Import chi tiết tài sản đơn vị (VI. CTTSDV)
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ChiTietTaiSanDonVi(
    p_MaLoaiTaiSan VARCHAR(50),
    p_MaTaiSan VARCHAR(50),
    p_TenTaiSan VARCHAR(500),
    p_MaTinhTrang VARCHAR(10),
    p_NguyenGia DECIMAL(18,2) DEFAULT NULL,
    p_MaChuSoHuu VARCHAR(10) DEFAULT NULL,
    p_MaTrangThaiSuDung INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaLoaiTaiSan IS NULL OR TRIM(p_MaLoaiTaiSan) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiTaiSan|Mã loại tài sản không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaTaiSan IS NULL OR TRIM(p_MaTaiSan) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaTaiSan|Mã tài sản không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenTaiSan IS NULL OR TRIM(p_TenTaiSan) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenTaiSan|Tên tài sản không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaTinhTrang IS NULL OR TRIM(p_MaTinhTrang) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaTinhTrang|Mã tình trạng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: TaiSanDonVi =====
    IF NOT EXISTS (SELECT 1 FROM TaiSanDonVi WHERE MaLoaiTaiSan = p_MaLoaiTaiSan) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiTaiSan|Không tìm thấy loại tài sản: ''' || p_MaLoaiTaiSan || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: DM_TinhTrangThietBi =====
    IF NOT EXISTS (SELECT 1 FROM DM_TinhTrangThietBi WHERE Ma = p_MaTinhTrang) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrang|Mã tình trạng ''' || p_MaTinhTrang || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: DM_ChuSoHuu (optional) =====
    IF p_MaChuSoHuu IS NOT NULL AND TRIM(p_MaChuSoHuu) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM DM_ChuSoHuu WHERE Ma = p_MaChuSoHuu) THEN
            RETURN QUERY SELECT ('ERROR|MaChuSoHuu|Mã chủ sở hữu ''' || p_MaChuSoHuu || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    -- ===== VALIDATE FK: DM_TrangThaiSuDung (optional) =====
    IF p_MaTrangThaiSuDung IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_TrangThaiSuDung WHERE Ma = p_MaTrangThaiSuDung) THEN
            RETURN QUERY SELECT ('ERROR|MaTrangThaiSuDung|Mã trạng thái sử dụng ''' || p_MaTrangThaiSuDung || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== UPSERT (theo MaLoaiTaiSan + MaTaiSan) =====
    IF EXISTS (SELECT 1 FROM ChiTietTaiSanDonVi WHERE MaLoaiTaiSan = p_MaLoaiTaiSan AND MaTaiSan = p_MaTaiSan) THEN
        UPDATE ChiTietTaiSanDonVi SET
            TenTaiSan = p_TenTaiSan,
            NguyenGia = p_NguyenGia,
            MaTinhTrang = p_MaTinhTrang,
            MaChuSoHuu = p_MaChuSoHuu,
            MaTrangThaiSuDung = p_MaTrangThaiSuDung,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaLoaiTaiSan = p_MaLoaiTaiSan AND MaTaiSan = p_MaTaiSan;
        
        SELECT ID INTO v_ID FROM ChiTietTaiSanDonVi WHERE MaLoaiTaiSan = p_MaLoaiTaiSan AND MaTaiSan = p_MaTaiSan;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO ChiTietTaiSanDonVi (MaLoaiTaiSan, MaTaiSan, TenTaiSan, NguyenGia, MaTinhTrang, MaChuSoHuu, MaTrangThaiSuDung)
        VALUES (p_MaLoaiTaiSan, p_MaTaiSan, p_TenTaiSan, p_NguyenGia, p_MaTinhTrang, p_MaChuSoHuu, p_MaTrangThaiSuDung)
        RETURNING ID INTO v_ID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
