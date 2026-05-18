-- =============================================
-- Function: FN_Import_ToChucHopTacDoanhNghiep
-- Mô tả: Import thông tin tổ chức hợp tác doanh nghiệp
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ToChucHopTacDoanhNghiep(
    p_MaHopTacDoanhNghiep VARCHAR(50),
    p_TenHopTacDoanhNghiep VARCHAR(500),
    p_NgayKyKet VARCHAR(10),
    p_NoiDungHopTac TEXT DEFAULT NULL,
    p_KetQuaHopTac TEXT DEFAULT NULL,
    p_MaLoaiDeAn INT DEFAULT NULL,
    p_GiaTriGiaoDichKHCN DECIMAL(18,2) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayKyKetDate DATE;
    v_ToChucHopTacID INT;
    v_Result VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_MaHopTacDoanhNghiep IS NULL OR TRIM(p_MaHopTacDoanhNghiep) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaHopTacDoanhNghiep|Mã hợp tác doanh nghiệp không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenHopTacDoanhNghiep IS NULL OR TRIM(p_TenHopTacDoanhNghiep) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenHopTacDoanhNghiep|Tên hợp tác doanh nghiệp không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NgayKyKet IS NULL OR TRIM(p_NgayKyKet) = '' THEN
        RETURN QUERY SELECT 'ERROR|NgayKyKet|Ngày ký kết không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: MaLoaiDeAn (optional) =====
    IF p_MaLoaiDeAn IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LoaiToChuc WHERE Ma = p_MaLoaiDeAn) THEN
            RETURN QUERY SELECT ('ERROR|MaLoaiDeAn|Mã loại đề án ' || p_MaLoaiDeAn || ' không tồn tại trong DM_LoaiToChuc')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== SAFE DATE CONVERSION =====
    BEGIN
        v_NgayKyKetDate := TO_DATE(p_NgayKyKet, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|NgayKyKet|Định dạng ngày ký kết không hợp lệ: ''' || p_NgayKyKet || '''. Yêu cầu: dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    
    -- ===== UPSERT LOGIC =====
    IF EXISTS (SELECT 1 FROM ToChucHopTacDoanhNghiep WHERE MaHopTacDoanhNghiep = p_MaHopTacDoanhNghiep) THEN
        UPDATE ToChucHopTacDoanhNghiep SET
            TenHopTacDoanhNghiep = p_TenHopTacDoanhNghiep,
            NoiDungHopTac = p_NoiDungHopTac,
            NgayKyKet = v_NgayKyKetDate,
            KetQuaHopTac = p_KetQuaHopTac,
            MaLoaiDeAn = p_MaLoaiDeAn,
            GiaTriGiaoDichKHCN = p_GiaTriGiaoDichKHCN,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaHopTacDoanhNghiep = p_MaHopTacDoanhNghiep;
        
        SELECT ID INTO v_ToChucHopTacID FROM ToChucHopTacDoanhNghiep WHERE MaHopTacDoanhNghiep = p_MaHopTacDoanhNghiep;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO ToChucHopTacDoanhNghiep (
            MaHopTacDoanhNghiep, TenHopTacDoanhNghiep, NoiDungHopTac,
            NgayKyKet, KetQuaHopTac, MaLoaiDeAn, GiaTriGiaoDichKHCN
        ) VALUES (
            p_MaHopTacDoanhNghiep, p_TenHopTacDoanhNghiep, p_NoiDungHopTac,
            v_NgayKyKetDate, p_KetQuaHopTac, p_MaLoaiDeAn, p_GiaTriGiaoDichKHCN
        )
        RETURNING ID INTO v_ToChucHopTacID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_ToChucHopTacID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu (Mã hợp tác DN đã tồn tại): ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
