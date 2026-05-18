-- =============================================
-- Function: FN_Update_HoiDongKhoaHocDaoTao
-- Mô tả: Cập nhật thông tin thành viên Hội đồng khoa học đào tạo theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_HoiDongKhoaHocDaoTao(
    p_ID INT,
    p_SoCCCD VARCHAR(20) DEFAULT NULL,
    p_MaChucDanhHoiDong INT DEFAULT NULL,
    p_SoQuyetDinh VARCHAR(100) DEFAULT NULL,
    p_NgayRaQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_MaTrangThaiLamViec INT DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayRaQuyetDinhDate DATE := NULL;
    v_NgayChuyenTrangThaiDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM HoiDongKhoaHocDaoTao WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate FKs
    IF p_SoCCCD IS NOT NULL AND NOT EXISTS (SELECT 1 FROM CanBo WHERE SoCCCD = p_SoCCCD) THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Số CCCD không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaChucDanhHoiDong IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_ChucDanhHoiDong WHERE Ma = p_MaChucDanhHoiDong) THEN
        RETURN QUERY SELECT ('ERROR|MaChucDanhHoiDong|Mã chức danh không tồn tại')::VARCHAR(1000), NULL::INT;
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

    -- Validate: Nếu trạng thái làm việc thay đổi, NgayChuyenTrangThai bắt buộc
    IF p_MaTrangThaiLamViec IS NOT NULL THEN
        IF EXISTS (
            SELECT 1 FROM HoiDongKhoaHocDaoTao 
            WHERE ID = p_ID 
              AND MaTrangThaiLamViec != p_MaTrangThaiLamViec
        ) THEN
            IF v_NgayChuyenTrangThaiDate IS NULL AND (p_NgayChuyenTrangThai IS NULL OR TRIM(p_NgayChuyenTrangThai) = '') THEN
                -- Kiểm tra xem trong DB đã có NgayChuyenTrangThai chưa
                IF NOT EXISTS (SELECT 1 FROM HoiDongKhoaHocDaoTao WHERE ID = p_ID AND NgayChuyenTrangThai IS NOT NULL) THEN
                    RETURN QUERY SELECT 'ERROR|NgayChuyenTrangThai|Ngày chuyển trạng thái không được để trống khi thay đổi trạng thái làm việc'::VARCHAR(1000), NULL::INT;
                    RETURN;
                END IF;
            END IF;
        END IF;
    END IF;

    UPDATE HoiDongKhoaHocDaoTao SET
        SoCCCD = COALESCE(p_SoCCCD, SoCCCD),
        MaChucDanhHoiDong = COALESCE(p_MaChucDanhHoiDong, MaChucDanhHoiDong),
        SoQuyetDinh = COALESCE(p_SoQuyetDinh, SoQuyetDinh),
        NgayRaQuyetDinh = COALESCE(v_NgayRaQuyetDinhDate, NgayRaQuyetDinh),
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
