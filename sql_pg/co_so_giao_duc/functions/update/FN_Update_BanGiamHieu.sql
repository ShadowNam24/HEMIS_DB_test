-- =============================================
-- Function: FN_Update_BanGiamHieu
-- Mô tả: Cập nhật thông tin thành viên Ban giám hiệu theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_BanGiamHieu(
    p_ID INT,
    p_SoCCCD VARCHAR(20) DEFAULT NULL,
    p_MaChucVu INT DEFAULT NULL,
    p_SoQuyetDinhThanhLap VARCHAR(100) DEFAULT NULL,
    p_NgayRaQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_NoiBanHanhQuyetDinh VARCHAR(200) DEFAULT NULL,
    p_ThoiHanChucVu VARCHAR(100) DEFAULT NULL,
    p_MaTrangThaiLamViec INT DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayRaQuyetDinhDate DATE := NULL;
    v_NgayChuyenTrangThaiDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM BanGiamHieu WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate FKs
    IF p_SoCCCD IS NOT NULL AND NOT EXISTS (SELECT 1 FROM CanBo WHERE SoCCCD = p_SoCCCD) THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Số CCCD không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaChucVu IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_ChucVuCoQuanCongTac WHERE Ma = p_MaChucVu) THEN
        RETURN QUERY SELECT ('ERROR|MaChucVu|Mã chức vụ không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaTrangThaiLamViec IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiLamViec WHERE Ma = p_MaTrangThaiLamViec) THEN
        RETURN QUERY SELECT ('ERROR|MaTrangThaiLamViec|Mã trạng thái làm việc không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayRaQuyetDinh IS NOT NULL AND TRIM(p_NgayRaQuyetDinh) != '' THEN
        BEGIN
            v_NgayRaQuyetDinhDate := TO_DATE(p_NgayRaQuyetDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayRaQuyetDinh|Định dạng ngày ra quyết định không hợp lệ')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    IF p_NgayChuyenTrangThai IS NOT NULL AND TRIM(p_NgayChuyenTrangThai) != '' THEN
        BEGIN
            v_NgayChuyenTrangThaiDate := TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayChuyenTrangThai|Định dạng ngày chuyển trạng thái không hợp lệ')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE BanGiamHieu SET
        SoCCCD = COALESCE(p_SoCCCD, SoCCCD),
        MaChucVu = COALESCE(p_MaChucVu, MaChucVu),
        SoQuyetDinhThanhLap = COALESCE(p_SoQuyetDinhThanhLap, SoQuyetDinhThanhLap),
        NgayRaQuyetDinh = COALESCE(v_NgayRaQuyetDinhDate, NgayRaQuyetDinh),
        NoiBanHanhQuyetDinh = COALESCE(p_NoiBanHanhQuyetDinh, NoiBanHanhQuyetDinh),
        ThoiHanChucVu = COALESCE(p_ThoiHanChucVu, ThoiHanChucVu),
        MaTrangThaiLamViec = COALESCE(p_MaTrangThaiLamViec, MaTrangThaiLamViec),
        NgayChuyenTrangThai = COALESCE(v_NgayChuyenTrangThaiDate, NgayChuyenTrangThai),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
