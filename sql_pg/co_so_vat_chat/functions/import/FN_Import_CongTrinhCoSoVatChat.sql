-- =============================================
-- Function: FN_Import_CongTrinhCoSoVatChat
-- Mô tả: Import thông tin công trình cơ sở vật chất
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_CongTrinhCoSoVatChat(
    -- Tham số đầu vào - nhận trực tiếp mã
    p_MaCongTrinh VARCHAR(50),
    p_TenCongTrinh VARCHAR(255),
    p_MaLoaiCongTrinhCSVC INT DEFAULT NULL,
    p_MaMucDichSuDungCSVC INT DEFAULT NULL,
    p_DoiTuongSuDung VARCHAR(255) DEFAULT NULL,
    p_DienTichSanXayDung DECIMAL(18, 2) DEFAULT NULL,
    p_VonBanDau DECIMAL(18, 2) DEFAULT NULL,
    p_VonDauTu DECIMAL(18, 2) DEFAULT NULL,
    p_MaTinhTrangCSVC INT DEFAULT NULL,
    p_MaHinhThucSoHuu INT DEFAULT NULL,
    p_MaLuaChon_CongTrinhTrongNha INT DEFAULT NULL,
    p_SoPhongOCongVuChoCBGD INT DEFAULT NULL,
    p_SoChoOChoCBGD INT DEFAULT NULL,
    p_NamDuaVaoSuDung INT DEFAULT NULL,
    p_MaTinhTrangSuDung INT DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_DiaChi VARCHAR(255) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CongTrinhID INT;
    v_ExportResult VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaCongTrinh IS NULL OR TRIM(p_MaCongTrinh) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaCongTrinh|Mã công trình không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_TenCongTrinh IS NULL OR TRIM(p_TenCongTrinh) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenCongTrinh|Tên công trình không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaLoaiCongTrinhCSVC IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiCongTrinhCSVC|Loại công trình bắt buộc nhập hoặc không tồn tại trong danh mục'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaMucDichSuDungCSVC IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaMucDichSuDungCSVC|Mục đích sử dụng bắt buộc nhập hoặc không tồn tại trong danh mục'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_DienTichSanXayDung IS NULL THEN
        RETURN QUERY SELECT 'ERROR|DienTichSanXayDung|Diện tích sàn xây dựng bắt buộc nhập'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaTinhTrangSuDung IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaTinhTrangSuDung|Trạng thái sử dụng bắt buộc nhập hoặc không tồn tại trong danh mục'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaTinhTrangCSVC IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaTinhTrangCSVC|Tình trạng CSVC bắt buộc nhập hoặc không tồn tại trong danh mục'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaHinhThucSoHuu IS NULL THEN
        RETURN QUERY SELECT 'ERROR|MaHinhThucSoHuu|Hình thức sở hữu bắt buộc nhập hoặc không tồn tại trong danh mục'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== VALIDATE FK =====
    IF p_MaLoaiCongTrinhCSVC IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LoaiCongTrinhCSVC WHERE Ma = p_MaLoaiCongTrinhCSVC) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiCongTrinhCSVC|Mã loại công trình ''' || p_MaLoaiCongTrinhCSVC || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaMucDichSuDungCSVC IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_MucDichSuDungCSVC WHERE Ma = p_MaMucDichSuDungCSVC) THEN
        RETURN QUERY SELECT ('ERROR|MaMucDichSuDungCSVC|Mã mục đích sử dụng ''' || p_MaMucDichSuDungCSVC || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaTinhTrangSuDung IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiSuDungCSVC WHERE Ma = p_MaTinhTrangSuDung) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangSuDung|Mã trạng thái sử dụng ''' || p_MaTinhTrangSuDung || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaTinhTrangCSVC IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TinhTrangCSVC WHERE Ma = p_MaTinhTrangCSVC) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangCSVC|Mã tình trạng CSVC ''' || p_MaTinhTrangCSVC || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaHinhThucSoHuu IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_HinhThucSoHuu WHERE Ma = p_MaHinhThucSoHuu) THEN
        RETURN QUERY SELECT ('ERROR|MaHinhThucSoHuu|Mã hình thức sở hữu ''' || p_MaHinhThucSoHuu || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaLuaChon_CongTrinhTrongNha IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LuaChon WHERE Ma = p_MaLuaChon_CongTrinhTrongNha) THEN
        RETURN QUERY SELECT ('ERROR|MaLuaChon_CongTrinhTrongNha|Mã lựa chọn ''' || p_MaLuaChon_CongTrinhTrongNha || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    -- ===== SAFE DATE CONVERSIONS =====
    IF p_NgayChuyenTrangThai IS NOT NULL AND TRIM(p_NgayChuyenTrangThai) != '' THEN
        BEGIN
            PERFORM TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayChuyenTrangThai|Định dạng ngày không hợp lệ: ' || p_NgayChuyenTrangThai || '. Yêu cầu dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM CongTrinhCoSoVatChat WHERE MaCongTrinh = p_MaCongTrinh) THEN
        UPDATE CongTrinhCoSoVatChat SET
            TenCongTrinh = p_TenCongTrinh,
            MaLoaiCongTrinhCSVC = COALESCE(p_MaLoaiCongTrinhCSVC, MaLoaiCongTrinhCSVC),
            MaMucDichSuDungCSVC = COALESCE(p_MaMucDichSuDungCSVC, MaMucDichSuDungCSVC),
            DoiTuongSuDung = COALESCE(p_DoiTuongSuDung, DoiTuongSuDung),
            DienTichSanXayDung = COALESCE(p_DienTichSanXayDung, DienTichSanXayDung),
            NamDuaVaoSuDung = COALESCE(p_NamDuaVaoSuDung, NamDuaVaoSuDung),
            DiaChi = COALESCE(p_DiaChi, DiaChi),
            MaTinhTrangSuDung = COALESCE(p_MaTinhTrangSuDung, MaTinhTrangSuDung),
            NgayChuyenTrangThai = COALESCE(p_NgayChuyenTrangThai, NgayChuyenTrangThai),
            VonBanDau = COALESCE(p_VonBanDau, VonBanDau),
            VonDauTu = COALESCE(p_VonDauTu, VonDauTu),
            MaTinhTrangCSVC = COALESCE(p_MaTinhTrangCSVC, MaTinhTrangCSVC),
            MaHinhThucSoHuu = COALESCE(p_MaHinhThucSoHuu, MaHinhThucSoHuu),
            MaLuaChon_CongTrinhTrongNha = COALESCE(p_MaLuaChon_CongTrinhTrongNha, MaLuaChon_CongTrinhTrongNha),
            SoPhongOCongVuChoCBGD = COALESCE(p_SoPhongOCongVuChoCBGD, SoPhongOCongVuChoCBGD),
            SoChoOChoCBGD = COALESCE(p_SoChoOChoCBGD, SoChoOChoCBGD),
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaCongTrinh = p_MaCongTrinh;
        
        SELECT ID INTO v_CongTrinhID FROM CongTrinhCoSoVatChat WHERE MaCongTrinh = p_MaCongTrinh;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO CongTrinhCoSoVatChat (
            MaCongTrinh, TenCongTrinh, MaLoaiCongTrinhCSVC, MaMucDichSuDungCSVC,
            DoiTuongSuDung, DienTichSanXayDung, NamDuaVaoSuDung, DiaChi,
            MaTinhTrangSuDung, NgayChuyenTrangThai, VonBanDau, VonDauTu,
            MaTinhTrangCSVC, MaHinhThucSoHuu, MaLuaChon_CongTrinhTrongNha,
            SoPhongOCongVuChoCBGD, SoChoOChoCBGD
        ) VALUES (
            p_MaCongTrinh, p_TenCongTrinh, p_MaLoaiCongTrinhCSVC, p_MaMucDichSuDungCSVC,
            p_DoiTuongSuDung, p_DienTichSanXayDung, p_NamDuaVaoSuDung, p_DiaChi,
            p_MaTinhTrangSuDung, p_NgayChuyenTrangThai, p_VonBanDau, p_VonDauTu,
            p_MaTinhTrangCSVC, p_MaHinhThucSoHuu, p_MaLuaChon_CongTrinhTrongNha,
            p_SoPhongOCongVuChoCBGD, p_SoChoOChoCBGD
        )
        RETURNING ID INTO v_CongTrinhID;
        v_ExportResult := 'INSERTED';
    END IF;

    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_CongTrinhID;

EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
