-- =============================================
-- Function: FN_Import_CoDongGopVon
-- Mô tả: Import thông tin cổ đông góp vốn
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_CoDongGopVon(
    p_TenCaNhanToChuc VARCHAR(200),
    p_TyLeGopVon DECIMAL(5,2),
    p_SoCCCD VARCHAR(20) DEFAULT NULL,
    p_DiaChi VARCHAR(500) DEFAULT NULL,
    p_NgayGopVon VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayGopVonDate DATE := NULL;
    v_RecordID INT;
    v_Result VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_TenCaNhanToChuc IS NULL OR TRIM(p_TenCaNhanToChuc) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenCaNhanToChuc|Tên cá nhân/tổ chức không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TyLeGopVon IS NULL THEN
        RETURN QUERY SELECT 'ERROR|TyLeGopVon|Tỷ lệ góp vốn không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== DATE CONVERSIONS =====
    IF p_NgayGopVon IS NOT NULL AND TRIM(p_NgayGopVon) != '' THEN
        BEGIN
            v_NgayGopVonDate := TO_DATE(p_NgayGopVon, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayGopVon|Định dạng ngày góp vốn không hợp lệ: ''' || p_NgayGopVon || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    -- ===== UPSERT LOGIC =====
    IF EXISTS (SELECT 1 FROM CoDongGopVon WHERE TenCaNhanToChuc = p_TenCaNhanToChuc) THEN
        UPDATE CoDongGopVon SET
            SoCCCD = p_SoCCCD,
            DiaChi = p_DiaChi,
            TyLeGopVon = p_TyLeGopVon,
            NgayGopVon = v_NgayGopVonDate,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE TenCaNhanToChuc = p_TenCaNhanToChuc;
        
        SELECT ID INTO v_RecordID FROM CoDongGopVon WHERE TenCaNhanToChuc = p_TenCaNhanToChuc;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO CoDongGopVon (
            TenCaNhanToChuc, SoCCCD, DiaChi, TyLeGopVon, NgayGopVon
        ) VALUES (
            p_TenCaNhanToChuc, p_SoCCCD, p_DiaChi, p_TyLeGopVon, v_NgayGopVonDate
        )
        RETURNING ID INTO v_RecordID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_RecordID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
