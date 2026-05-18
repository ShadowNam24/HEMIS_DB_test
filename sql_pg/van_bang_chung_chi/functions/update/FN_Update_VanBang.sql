-- =============================================
-- Function: FN_Update_VanBang
-- Mô tả: Cập nhật thông tin văn bằng chứng chỉ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_VanBang(
    p_ID INT,
    p_SoCCCD VARCHAR(50) DEFAULT NULL,
    p_HoVaTen VARCHAR(255) DEFAULT NULL,
    p_TenVanBang VARCHAR(255) DEFAULT NULL,
    p_MaChuongTrinhDaoTao VARCHAR(50) DEFAULT NULL,
    p_TenDonViCapBang VARCHAR(255) DEFAULT NULL,
    p_NgayCap VARCHAR(10) DEFAULT NULL,
    p_NamTotNghiep INT DEFAULT NULL,
    p_MaLoaiTotNghiep VARCHAR(2) DEFAULT NULL,
    p_SoQuyetDinhCongNhanTotNghiep VARCHAR(100) DEFAULT NULL,
    p_NgayQuyetDinhCongNhanTotNghiep VARCHAR(10) DEFAULT NULL,
    p_SoHieuVanBang VARCHAR(100) DEFAULT NULL,
    p_SoVaoSoGocCapVanBang VARCHAR(100) DEFAULT NULL,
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
BEGIN
    -- 1. Check existence
    IF p_ID IS NULL THEN RETURN QUERY SELECT 'ERROR|ID|ID không được để trống'::VARCHAR(1000), NULL::INT; RETURN; END IF;
    IF NOT EXISTS (SELECT 1 FROM VanBang WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'ERROR|ID|Không tìm thấy văn bằng'::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    -- 2. Validate FK MaChuongTrinhDaoTao if provided
    IF p_MaChuongTrinhDaoTao IS NOT NULL AND TRIM(p_MaChuongTrinhDaoTao) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM ChuongTrinhDaoTao WHERE MaChuongTrinhDaoTao = p_MaChuongTrinhDaoTao) THEN
            RETURN QUERY SELECT ('ERROR|MaChuongTrinhDaoTao|Mã chương trình đào tạo ''' || p_MaChuongTrinhDaoTao || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    -- 3. Validate FK MaLoaiTotNghiep if provided
    IF p_MaLoaiTotNghiep IS NOT NULL AND TRIM(p_MaLoaiTotNghiep) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LoaiTotNghiep WHERE Ma = p_MaLoaiTotNghiep) THEN
            RETURN QUERY SELECT ('ERROR|MaLoaiTotNghiep|Mã loại tốt nghiệp ''' || p_MaLoaiTotNghiep || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    -- 4. Date conversion if provided
    BEGIN
        IF p_NgayCap IS NOT NULL AND TRIM(p_NgayCap) != '' THEN v_NgayCapDate := TO_DATE(p_NgayCap, 'DD/MM/YYYY')::TIMESTAMP; END IF;
        IF p_NgayQuyetDinhCongNhanTotNghiep IS NOT NULL AND TRIM(p_NgayQuyetDinhCongNhanTotNghiep) != '' THEN v_NgayQuyetDinhDate := TO_DATE(p_NgayQuyetDinhCongNhanTotNghiep, 'DD/MM/YYYY')::TIMESTAMP; END IF;
        IF p_NgayBaoVe IS NOT NULL AND TRIM(p_NgayBaoVe) != '' THEN v_NgayBaoVeDate := TO_DATE(p_NgayBaoVe, 'DD/MM/YYYY')::TIMESTAMP; END IF;
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT 'ERROR|DateFormat|Định dạng ngày không hợp lệ. Yêu cầu: DD/MM/YYYY'::VARCHAR(1000), NULL::INT;
        RETURN;
    END;

    -- 5. Update fields using COALESCE
    UPDATE VanBang SET
        SoCCCD = COALESCE(p_SoCCCD, SoCCCD),
        HoVaTen = COALESCE(p_HoVaTen, HoVaTen),
        TenVanBang = COALESCE(p_TenVanBang, TenVanBang),
        MaChuongTrinhDaoTao = COALESCE(p_MaChuongTrinhDaoTao, MaChuongTrinhDaoTao),
        TenDonViCapBang = COALESCE(p_TenDonViCapBang, TenDonViCapBang),
        NgayCap = COALESCE(v_NgayCapDate, NgayCap),
        NamTotNghiep = COALESCE(p_NamTotNghiep, NamTotNghiep),
        MaLoaiTotNghiep = COALESCE(p_MaLoaiTotNghiep, MaLoaiTotNghiep),
        SoQuyetDinhCongNhanTotNghiep = COALESCE(p_SoQuyetDinhCongNhanTotNghiep, SoQuyetDinhCongNhanTotNghiep),
        NgayQuyetDinhCongNhanTotNghiep = COALESCE(v_NgayQuyetDinhDate, NgayQuyetDinhCongNhanTotNghiep),
        SoHieuVanBang = COALESCE(p_SoHieuVanBang, SoHieuVanBang),
        SoVaoSoGocCapVanBang = COALESCE(p_SoVaoSoGocCapVanBang, SoVaoSoGocCapVanBang),
        SoQuyetDinhThanhLapHoiDong = COALESCE(p_SoQuyetDinhThanhLapHoiDong, SoQuyetDinhThanhLapHoiDong),
        NgayBaoVe = COALESCE(v_NgayBaoVeDate, NgayBaoVe),
        LinkFileScan = COALESCE(p_LinkFileScan, LinkFileScan),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
