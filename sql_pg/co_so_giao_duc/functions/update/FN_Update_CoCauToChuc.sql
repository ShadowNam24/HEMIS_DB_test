-- =============================================
-- Function: FN_Update_CoCauToChuc
-- Mô tả: Cập nhật thông tin cơ cấu tổ chức theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_CoCauToChuc(
    p_ID INT,
    p_MaPhongBan VARCHAR(50) DEFAULT NULL,
    p_TenPhongBan VARCHAR(500) DEFAULT NULL,
    p_MaLoaiPhongBan VARCHAR(50) DEFAULT NULL,
    p_MaPhongBanCha VARCHAR(50) DEFAULT NULL,
    p_SoQuyetDinhThanhLap VARCHAR(100) DEFAULT NULL,
    p_NgayRaQuyetDinh VARCHAR(10) DEFAULT NULL,
    p_MaTrangThaiHoatDong INT DEFAULT NULL,
    p_MaDinhDanhDienTu VARCHAR(100) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgayRaQuyetDinhDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM CoCauToChuc WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate FKs
    IF p_MaLoaiPhongBan IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LoaiPhongBan WHERE Ma = p_MaLoaiPhongBan) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiPhongBan|Mã loại phòng ban ''' || p_MaLoaiPhongBan || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaTrangThaiHoatDong IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiHoatDong WHERE Ma = p_MaTrangThaiHoatDong) THEN
        RETURN QUERY SELECT ('ERROR|MaTrangThaiHoatDong|Mã trạng thái hoạt động ' || p_MaTrangThaiHoatDong || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaPhongBanCha IS NOT NULL AND TRIM(p_MaPhongBanCha) != '' AND NOT EXISTS (SELECT 1 FROM CoCauToChuc WHERE MaPhongBan = p_MaPhongBanCha) THEN
        RETURN QUERY SELECT ('ERROR|MaPhongBanCha|Mã phòng ban cha ''' || p_MaPhongBanCha || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgayRaQuyetDinh IS NOT NULL AND p_NgayRaQuyetDinh != '' THEN
        BEGIN
            v_NgayRaQuyetDinhDate := TO_DATE(p_NgayRaQuyetDinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayRaQuyetDinh|Định dạng ngày ra quyết định không hợp lệ: ''' || p_NgayRaQuyetDinh || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    UPDATE CoCauToChuc SET
        MaPhongBan = COALESCE(p_MaPhongBan, MaPhongBan),
        TenPhongBan = COALESCE(p_TenPhongBan, TenPhongBan),
        MaLoaiPhongBan = COALESCE(p_MaLoaiPhongBan, MaLoaiPhongBan),
        MaPhongBanCha = COALESCE(p_MaPhongBanCha, MaPhongBanCha),
        SoQuyetDinhThanhLap = COALESCE(p_SoQuyetDinhThanhLap, SoQuyetDinhThanhLap),
        NgayRaQuyetDinh = COALESCE(v_NgayRaQuyetDinhDate, NgayRaQuyetDinh),
        MaTrangThaiHoatDong = COALESCE(p_MaTrangThaiHoatDong, MaTrangThaiHoatDong),
        MaDinhDanhDienTu = COALESCE(p_MaDinhDanhDienTu, MaDinhDanhDienTu),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
