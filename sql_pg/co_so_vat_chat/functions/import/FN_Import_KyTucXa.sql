-- =============================================
-- Function: FN_Import_KyTucXa
-- Mô tả: Import thông tin kí túc xá
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_KyTucXa(
    p_MaKyTucXa VARCHAR(50),
    p_MaHinhThucSoHuu INT DEFAULT NULL,
    p_TongSoChoO INT DEFAULT NULL,
    p_TongDienTich DECIMAL(18, 2) DEFAULT NULL,
    p_MaTinhTrangCSVC INT DEFAULT NULL,
    p_SoPhongOChoSinhVien INT DEFAULT NULL,
    p_NamDuaVaoSuDung INT DEFAULT NULL,
    p_MaTinhTrangSuDung INT DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_DiaChi VARCHAR(255) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_KyTucXaID INT;
    v_ExportResult VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaKyTucXa IS NULL OR TRIM(p_MaKyTucXa) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaKyTucXa|Mã kí túc xá không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== VALIDATE FK =====
    IF p_MaHinhThucSoHuu IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_HinhThucSoHuu WHERE Ma = p_MaHinhThucSoHuu) THEN
        RETURN QUERY SELECT ('ERROR|MaHinhThucSoHuu|Mã hình thức sở hữu ''' || p_MaHinhThucSoHuu || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaTinhTrangSuDung IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiSuDungCSVC WHERE Ma = p_MaTinhTrangSuDung) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangSuDung|Mã trạng thái sử dụng ''' || p_MaTinhTrangSuDung || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaTinhTrangCSVC IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TinhTrangCSVC WHERE Ma = p_MaTinhTrangCSVC) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangCSVC|Mã tình trạng CSVC ''' || p_MaTinhTrangCSVC || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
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
    IF EXISTS (SELECT 1 FROM KyTucXa WHERE MaKyTucXa = p_MaKyTucXa) THEN
        UPDATE KyTucXa SET
            MaHinhThucSoHuu = COALESCE(p_MaHinhThucSoHuu, MaHinhThucSoHuu),
            NamDuaVaoSuDung = COALESCE(p_NamDuaVaoSuDung, NamDuaVaoSuDung),
            DiaChi = COALESCE(p_DiaChi, DiaChi),
            MaTinhTrangSuDung = COALESCE(p_MaTinhTrangSuDung, MaTinhTrangSuDung),
            NgayChuyenTrangThai = COALESCE(p_NgayChuyenTrangThai, NgayChuyenTrangThai),
            TongSoChoO = COALESCE(p_TongSoChoO, TongSoChoO),
            TongDienTich = COALESCE(p_TongDienTich, TongDienTich),
            MaTinhTrangCSVC = COALESCE(p_MaTinhTrangCSVC, MaTinhTrangCSVC),
            SoPhongO = COALESCE(p_SoPhongOChoSinhVien, SoPhongO),
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaKyTucXa = p_MaKyTucXa;
        
        SELECT ID INTO v_KyTucXaID FROM KyTucXa WHERE MaKyTucXa = p_MaKyTucXa;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO KyTucXa (
            MaKyTucXa, MaHinhThucSoHuu, NamDuaVaoSuDung, DiaChi,
            MaTinhTrangSuDung, NgayChuyenTrangThai, TongSoChoO,
            TongDienTich, MaTinhTrangCSVC, SoPhongO
        ) VALUES (
            p_MaKyTucXa, p_MaHinhThucSoHuu, p_NamDuaVaoSuDung, p_DiaChi,
            p_MaTinhTrangSuDung, p_NgayChuyenTrangThai, p_TongSoChoO,
            p_TongDienTich, p_MaTinhTrangCSVC, p_SoPhongOChoSinhVien
        )
        RETURNING ID INTO v_KyTucXaID;
        v_ExportResult := 'INSERTED';
    END IF;

    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_KyTucXaID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
