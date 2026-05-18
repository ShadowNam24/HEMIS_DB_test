-- =============================================
-- Function: FN_Import_ThietBiPhongThiNghiemThucHanh
-- Mô tả: Import thông tin thiết bị
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ThietBiPhongThiNghiemThucHanh(
    p_MaThietBi VARCHAR(50),
    p_MaCongTrinhCSVC VARCHAR(50),
    p_TenThietBi VARCHAR(255) DEFAULT NULL,
    p_NamSanXuat INT DEFAULT NULL,
    p_MaQuocTich VARCHAR(10) DEFAULT NULL,
    p_HangSanXuat VARCHAR(255) DEFAULT NULL,
    p_SoLuongThietBiCungLoai INT DEFAULT NULL,
    p_NamDuaVaoSuDung INT DEFAULT NULL,
    p_MaTinhTrangSuDung INT DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThietBiID INT;
    v_ExportResult VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaThietBi IS NULL OR TRIM(p_MaThietBi) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaThietBi|Mã thiết bị không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== VALIDATE FK =====
    IF NOT EXISTS (SELECT 1 FROM CongTrinhCoSoVatChat WHERE MaCongTrinh = p_MaCongTrinhCSVC) THEN
        RETURN QUERY SELECT ('ERROR|MaCongTrinhCSVC|Mã công trình CSVC ''' || p_MaCongTrinhCSVC || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaTinhTrangSuDung IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiSuDungCSVC WHERE Ma = p_MaTinhTrangSuDung) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangSuDung|Mã trạng thái sử dụng ''' || p_MaTinhTrangSuDung || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaQuocTich IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_QuocTich WHERE Ma = p_MaQuocTich) THEN
        RETURN QUERY SELECT ('ERROR|MaQuocTich|Mã quốc tịch (xuất xứ) ''' || p_MaQuocTich || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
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
    IF EXISTS (SELECT 1 FROM ThietBiPhongThiNghiemThucHanh WHERE MaThietBi = p_MaThietBi) THEN
        UPDATE ThietBiPhongThiNghiemThucHanh SET
            MaCongTrinhCSVC = COALESCE(p_MaCongTrinhCSVC, MaCongTrinhCSVC),
            TenThietBi = COALESCE(p_TenThietBi, TenThietBi),
            SoLuongThietBiCungLoai = COALESCE(p_SoLuongThietBiCungLoai, SoLuongThietBiCungLoai),
            NamDuaVaoSuDung = COALESCE(p_NamDuaVaoSuDung, NamDuaVaoSuDung),
            MaTinhTrangSuDung = COALESCE(p_MaTinhTrangSuDung, MaTinhTrangSuDung),
            NgayChuyenTrangThai = COALESCE(p_NgayChuyenTrangThai, NgayChuyenTrangThai),
            NamSanXuat = COALESCE(p_NamSanXuat, NamSanXuat),
            MaQuocTich = COALESCE(p_MaQuocTich, MaQuocTich),
            HangSanXuat = COALESCE(p_HangSanXuat, HangSanXuat),
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaThietBi = p_MaThietBi;
        
        SELECT ID INTO v_ThietBiID FROM ThietBiPhongThiNghiemThucHanh WHERE MaThietBi = p_MaThietBi;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO ThietBiPhongThiNghiemThucHanh (
            MaThietBi, MaCongTrinhCSVC, TenThietBi, SoLuongThietBiCungLoai,
            NamDuaVaoSuDung, MaTinhTrangSuDung, NgayChuyenTrangThai,
            NamSanXuat, MaQuocTich, HangSanXuat
        ) VALUES (
            p_MaThietBi, p_MaCongTrinhCSVC, p_TenThietBi, p_SoLuongThietBiCungLoai,
            p_NamDuaVaoSuDung, p_MaTinhTrangSuDung, p_NgayChuyenTrangThai,
            p_NamSanXuat, p_MaQuocTich, p_HangSanXuat
        )
        RETURNING ID INTO v_ThietBiID;
        v_ExportResult := 'INSERTED';
    END IF;

    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_ThietBiID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
