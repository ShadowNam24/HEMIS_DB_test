-- =============================================
-- Function: FN_Import_TapChiKhoaHoc
-- Mô tả: Import tạp chí khoa học
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_TapChiKhoaHoc(
    p_MaTapChi VARCHAR(36),
    p_TenTapChiTiengViet VARCHAR(255),
    p_TenTapChiTiengAnh VARCHAR(255) DEFAULT NULL,
    p_MaChuanISSN VARCHAR(50) DEFAULT NULL,
    p_MaLinhVucXuatBan INT DEFAULT NULL,
    p_MaXepLoaiTapChi VARCHAR(50) DEFAULT NULL,
    p_SoBaiBaoNam INT DEFAULT NULL,
    p_NamPhatHanh INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
BEGIN
    IF p_MaTapChi IS NULL OR TRIM(p_MaTapChi) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaTapChi|Mã tạp chí không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_TenTapChiTiengViet IS NULL OR TRIM(p_TenTapChiTiengViet) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenTapChiTiengViet|Tên tạp chí không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_MaLinhVucXuatBan IS NOT NULL THEN
        IF NOT EXISTS(SELECT 1 FROM DM_LinhVucNghienCuu WHERE Ma = p_MaLinhVucXuatBan) THEN
            RETURN QUERY SELECT 'ERROR|MaLinhVucXuatBan|Mã lĩnh vực không tồn tại'::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    IF p_MaXepLoaiTapChi IS NOT NULL AND TRIM(p_MaXepLoaiTapChi) != '' THEN
        IF NOT EXISTS(SELECT 1 FROM DM_TapChiTrongNuoc WHERE Ma = p_MaXepLoaiTapChi) THEN
            RETURN QUERY SELECT 'ERROR|MaXepLoaiTapChi|Mã xếp loại tạp chí không tồn tại'::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM TapChiKhoaHoc WHERE MaTapChi = p_MaTapChi) THEN
        UPDATE TapChiKhoaHoc SET
            TenTapChiTiengViet = p_TenTapChiTiengViet,
            TenTapChiTiengAnh = p_TenTapChiTiengAnh,
            MaChuanISSN = p_MaChuanISSN,
            MaLinhVucXuatBan = p_MaLinhVucXuatBan,
            MaXepLoaiTapChi = p_MaXepLoaiTapChi,
            SoBaiBaoNam = p_SoBaiBaoNam,
            NamPhatHanh = p_NamPhatHanh,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaTapChi = p_MaTapChi
        RETURNING ID INTO v_ID;

        RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
    ELSE
        INSERT INTO TapChiKhoaHoc(
            MaTapChi, TenTapChiTiengViet, TenTapChiTiengAnh, MaChuanISSN,
            MaLinhVucXuatBan, MaXepLoaiTapChi, SoBaiBaoNam, NamPhatHanh
        ) VALUES (
            p_MaTapChi, p_TenTapChiTiengViet, p_TenTapChiTiengAnh, p_MaChuanISSN,
            p_MaLinhVucXuatBan, p_MaXepLoaiTapChi, p_SoBaiBaoNam, p_NamPhatHanh
        ) RETURNING ID INTO v_ID;

        RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_ID;
    END IF;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
