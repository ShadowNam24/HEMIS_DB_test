-- =============================================
-- Function: FN_Import_ToaNha
-- Mô tả: Import danh sách tòa nhà
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ToaNha(
    p_MaToaNha VARCHAR(50),
    p_TenToaNha VARCHAR(255),
    p_DienTichXayDung DECIMAL(18, 2) DEFAULT NULL,
    p_TongDienTichSanXayDung DECIMAL(18, 2) DEFAULT NULL,
    p_SoTang INT DEFAULT NULL,
    p_NamDuaVaoSuDung INT DEFAULT NULL,
    p_MaHinhThucSoHuu INT DEFAULT NULL,
    p_DiaChi VARCHAR(255) DEFAULT NULL,
    p_MaTinhTrangSuDung INT DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ToaNhaID INT;
    v_ExportResult VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaToaNha IS NULL OR TRIM(p_MaToaNha) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaToaNha|Mã tòa nhà không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_TenToaNha IS NULL OR TRIM(p_TenToaNha) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenToaNha|Tên tòa nhà không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== VALIDATE FK =====
    IF p_MaHinhThucSoHuu IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_HinhThucSoHuu WHERE Ma = p_MaHinhThucSoHuu) THEN
        RETURN QUERY SELECT ('ERROR|MaHinhThucSoHuu|Mã hình thức sở hữu ''' || p_MaHinhThucSoHuu || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaTinhTrangSuDung IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiSuDungCSVC WHERE Ma = p_MaTinhTrangSuDung) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangSuDung|Mã trạng thái sử dụng ''' || p_MaTinhTrangSuDung || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    -- ===== SAFE DATE CONVERSIONS =====
    IF p_NgayChuyenTrangThai IS NOT NULL AND TRIM(p_NgayChuyenTrangThai) != '' THEN
        BEGIN
            PERFORM TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayChuyenTrangThai|Định dạng ngày không hợp lệ. Yêu cầu dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM ToaNha WHERE MaToaNha = p_MaToaNha) THEN
        UPDATE ToaNha SET
            TenToaNha = COALESCE(p_TenToaNha, TenToaNha),
            DienTichXayDung = COALESCE(p_DienTichXayDung, DienTichXayDung),
            TongDienTichSanXayDung = COALESCE(p_TongDienTichSanXayDung, TongDienTichSanXayDung),
            SoTang = COALESCE(p_SoTang, SoTang),
            NamDuaVaoSuDung = COALESCE(p_NamDuaVaoSuDung, NamDuaVaoSuDung),
            MaHinhThucSoHuu = COALESCE(p_MaHinhThucSoHuu, MaHinhThucSoHuu),
            DiaChi = COALESCE(p_DiaChi, DiaChi),
            MaTinhTrangSuDung = COALESCE(p_MaTinhTrangSuDung, MaTinhTrangSuDung),
            NgayChuyenTrangThai = COALESCE(p_NgayChuyenTrangThai, NgayChuyenTrangThai),
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaToaNha = p_MaToaNha;
        
        SELECT ID INTO v_ToaNhaID FROM ToaNha WHERE MaToaNha = p_MaToaNha;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO ToaNha (
            MaToaNha, TenToaNha, DienTichXayDung, TongDienTichSanXayDung,
            SoTang, NamDuaVaoSuDung, MaHinhThucSoHuu, DiaChi,
            MaTinhTrangSuDung, NgayChuyenTrangThai
        ) VALUES (
            p_MaToaNha, p_TenToaNha, p_DienTichXayDung, p_TongDienTichSanXayDung,
            p_SoTang, p_NamDuaVaoSuDung, p_MaHinhThucSoHuu, p_DiaChi,
            p_MaTinhTrangSuDung, p_NgayChuyenTrangThai
        )
        RETURNING ID INTO v_ToaNhaID;
        v_ExportResult := 'INSERTED';
    END IF;

    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_ToaNhaID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
