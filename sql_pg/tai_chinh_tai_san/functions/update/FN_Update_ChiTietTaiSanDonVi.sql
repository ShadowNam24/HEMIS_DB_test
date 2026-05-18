-- =============================================
-- Function: FN_Update_ChiTietTaiSanDonVi
-- Mô tả: Cập nhật chi tiết tài sản đơn vị theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ChiTietTaiSanDonVi(
    p_ID INT,
    p_MaLoaiTaiSan VARCHAR(50) DEFAULT NULL,
    p_MaTaiSan VARCHAR(50) DEFAULT NULL,
    p_TenTaiSan VARCHAR(500) DEFAULT NULL,
    p_NguyenGia DECIMAL(18,2) DEFAULT NULL,
    p_MaTinhTrang VARCHAR(10) DEFAULT NULL,
    p_MaChuSoHuu VARCHAR(10) DEFAULT NULL,
    p_MaTrangThaiSuDung INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF NOT EXISTS (SELECT 1 FROM ChiTietTaiSanDonVi WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy bản ghi'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaLoaiTaiSan IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM TaiSanDonVi WHERE MaLoaiTaiSan = p_MaLoaiTaiSan) THEN
            RETURN QUERY SELECT ('ERROR|MaLoaiTaiSan|Không tìm thấy loại tài sản với mã: ''' || p_MaLoaiTaiSan || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    IF p_MaTinhTrang IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_TinhTrangThietBi WHERE Ma = p_MaTinhTrang) THEN
            RETURN QUERY SELECT ('ERROR|MaTinhTrang|Không tìm thấy tình trạng với mã: ''' || p_MaTinhTrang || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    IF p_MaChuSoHuu IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_ChuSoHuu WHERE Ma = p_MaChuSoHuu) THEN
            RETURN QUERY SELECT ('ERROR|MaChuSoHuu|Không tìm thấy chủ sở hữu với mã: ''' || p_MaChuSoHuu || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    IF p_MaTrangThaiSuDung IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_TrangThaiSuDung WHERE Ma = p_MaTrangThaiSuDung) THEN
            RETURN QUERY SELECT ('ERROR|MaTrangThaiSuDung|Không tìm thấy trạng thái sử dụng với mã: ' || p_MaTrangThaiSuDung)::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    UPDATE ChiTietTaiSanDonVi SET
        MaLoaiTaiSan = COALESCE(p_MaLoaiTaiSan, MaLoaiTaiSan),
        MaTaiSan = COALESCE(p_MaTaiSan, MaTaiSan),
        TenTaiSan = COALESCE(p_TenTaiSan, TenTaiSan),
        NguyenGia = COALESCE(p_NguyenGia, NguyenGia),
        MaTinhTrang = COALESCE(p_MaTinhTrang, MaTinhTrang),
        MaChuSoHuu = COALESCE(p_MaChuSoHuu, MaChuSoHuu),
        MaTrangThaiSuDung = COALESCE(p_MaTrangThaiSuDung, MaTrangThaiSuDung),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;
    
    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique|Vi phạm ràng buộc duy nhất: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
