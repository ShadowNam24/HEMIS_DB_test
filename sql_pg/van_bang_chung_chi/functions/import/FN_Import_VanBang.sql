-- =============================================
-- Function: FN_Import_VanBang
-- Mô tả: Import / Upsert dữ liệu văn bằng chứng chỉ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_VanBang(
    p_SoCCCD VARCHAR(50),
    p_HoVaTen VARCHAR(255),
    p_TenVanBang VARCHAR(255),
    p_MaChuongTrinhDaoTao VARCHAR(50),
    p_NamTotNghiep INT,
    p_MaLoaiTotNghiep VARCHAR(2),
    p_SoQuyetDinhCongNhanTotNghiep VARCHAR(100),
    p_NgayQuyetDinhCongNhanTotNghiep VARCHAR(10),
    p_SoHieuVanBang VARCHAR(100),
    p_SoVaoSoGocCapVanBang VARCHAR(100),
    p_TenDonViCapBang VARCHAR(255) DEFAULT NULL,
    p_NgayCap VARCHAR(10) DEFAULT NULL,
    p_SoQuyetDinhThanhLapHoiDong VARCHAR(100) DEFAULT NULL,
    p_NgayBaoVe VARCHAR(10) DEFAULT NULL,
    p_LinkFileScan VARCHAR(1000) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayCapDate TIMESTAMP;
    v_NgayQuyetDinhDate TIMESTAMP;
    v_NgayBaoVeDate TIMESTAMP;
    v_ID INT;
    v_Result VARCHAR(50);
BEGIN
    -- 1. Validate required fields
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF p_HoVaTen IS NULL OR TRIM(p_HoVaTen) = '' THEN RETURN QUERY SELECT 'ERROR|HoVaTen|Họ và tên không được để trống'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF p_TenVanBang IS NULL OR TRIM(p_TenVanBang) = '' THEN RETURN QUERY SELECT 'ERROR|TenVanBang|Tên văn bằng không được để trống'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF p_MaChuongTrinhDaoTao IS NULL THEN RETURN QUERY SELECT 'ERROR|MaChuongTrinhDaoTao|Mã chương trình đào tạo không được để trống'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF p_NamTotNghiep IS NULL THEN RETURN QUERY SELECT 'ERROR|NamTotNghiep|Năm tốt nghiệp không được để trống'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF p_MaLoaiTotNghiep IS NULL OR TRIM(p_MaLoaiTotNghiep) = '' THEN RETURN QUERY SELECT 'ERROR|MaLoaiTotNghiep|Mã loại tốt nghiệp không được để trống'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF p_SoQuyetDinhCongNhanTotNghiep IS NULL OR TRIM(p_SoQuyetDinhCongNhanTotNghiep) = '' THEN RETURN QUERY SELECT 'ERROR|SoQuyetDinhCongNhanTotNghiep|Số quyết định công nhận tốt nghiệp không được để trống'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF p_NgayQuyetDinhCongNhanTotNghiep IS NULL OR TRIM(p_NgayQuyetDinhCongNhanTotNghiep) = '' THEN RETURN QUERY SELECT 'ERROR|NgayQuyetDinhCongNhanTotNghiep|Ngày quyết định công nhận tốt nghiệp không được để trống'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF p_SoHieuVanBang IS NULL OR TRIM(p_SoHieuVanBang) = '' THEN RETURN QUERY SELECT 'ERROR|SoHieuVanBang|Số hiệu văn bằng không được để trống'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF p_SoVaoSoGocCapVanBang IS NULL OR TRIM(p_SoVaoSoGocCapVanBang) = '' THEN RETURN QUERY SELECT 'ERROR|SoVaoSoGocCapVanBang|Số vào sổ gốc cấp văn bằng không được để trống'::VARCHAR(1000), NULL::INT; RETURN; END IF;

    -- 2. Validate FK MaChuongTrinhDaoTao
    IF NOT EXISTS (SELECT 1 FROM ChuongTrinhDaoTao WHERE MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaChuongTrinhDaoTao|Mã chương trình đào tạo ''' || p_MaChuongTrinhDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- 3. Validate FK MaLoaiTotNghiep
    IF NOT EXISTS (SELECT 1 FROM DM_LoaiTotNghiep WHERE Ma = p_MaLoaiTotNghiep) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiTotNghiep|Mã loại tốt nghiệp ''' || p_MaLoaiTotNghiep || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- 4. Safe Date Conversion
    BEGIN
        IF p_NgayCap IS NOT NULL AND TRIM(p_NgayCap) != '' THEN v_NgayCapDate := TO_DATE(p_NgayCap, 'DD/MM/YYYY')::TIMESTAMP; END IF;
        IF p_NgayQuyetDinhCongNhanTotNghiep IS NOT NULL AND TRIM(p_NgayQuyetDinhCongNhanTotNghiep) != '' THEN v_NgayQuyetDinhDate := TO_DATE(p_NgayQuyetDinhCongNhanTotNghiep, 'DD/MM/YYYY')::TIMESTAMP; END IF;
        IF p_NgayBaoVe IS NOT NULL AND TRIM(p_NgayBaoVe) != '' THEN v_NgayBaoVeDate := TO_DATE(p_NgayBaoVe, 'DD/MM/YYYY')::TIMESTAMP; END IF;
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT 'ERROR|DateFormat|Định dạng ngày không hợp lệ. Yêu cầu: DD/MM/YYYY'::VARCHAR(1000), NULL::INT;
        RETURN;
    END;

    -- 5. UPSERT logic (based on SoHieuVanBang)
    IF EXISTS (SELECT 1 FROM VanBang WHERE SoHieuVanBang = p_SoHieuVanBang) THEN
        UPDATE VanBang SET
            SoCCCD = p_SoCCCD,
            HoVaTen = p_HoVaTen,
            TenVanBang = p_TenVanBang,
            MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao,
            TenDonViCapBang = p_TenDonViCapBang,
            NgayCap = v_NgayCapDate,
            NamTotNghiep = p_NamTotNghiep,
            MaLoaiTotNghiep = p_MaLoaiTotNghiep,
            SoQuyetDinhCongNhanTotNghiep = p_SoQuyetDinhCongNhanTotNghiep,
            NgayQuyetDinhCongNhanTotNghiep = v_NgayQuyetDinhDate,
            SoVaoSoGocCapVanBang = p_SoVaoSoGocCapVanBang,
            SoQuyetDinhThanhLapHoiDong = p_SoQuyetDinhThanhLapHoiDong,
            NgayBaoVe = v_NgayBaoVeDate,
            LinkFileScan = p_LinkFileScan,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE SoHieuVanBang = p_SoHieuVanBang;
        SELECT ID INTO v_ID FROM VanBang WHERE SoHieuVanBang = p_SoHieuVanBang;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO VanBang (
            SoCCCD, HoVaTen, TenVanBang, MaChuongTrinhDaoTao, TenDonViCapBang, 
            NgayCap, NamTotNghiep, MaLoaiTotNghiep, SoQuyetDinhCongNhanTotNghiep, 
            NgayQuyetDinhCongNhanTotNghiep, SoHieuVanBang, SoVaoSoGocCapVanBang, 
            SoQuyetDinhThanhLapHoiDong, NgayBaoVe, LinkFileScan
        )
        VALUES (
            p_SoCCCD, p_HoVaTen, p_TenVanBang, p_MaChuongTrinhDaoTao, p_TenDonViCapBang, 
            v_NgayCapDate, p_NamTotNghiep, p_MaLoaiTotNghiep, p_SoQuyetDinhCongNhanTotNghiep, 
            v_NgayQuyetDinhDate, p_SoHieuVanBang, p_SoVaoSoGocCapVanBang, 
            p_SoQuyetDinhThanhLapHoiDong, v_NgayBaoVeDate, p_LinkFileScan
        )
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
