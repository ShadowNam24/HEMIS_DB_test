-- =============================================
-- Function: FN_Import_BaiBaoKhoaHoc
-- Mô tả: Import bài báo khoa học
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_BaiBaoKhoaHoc(
    p_MaBaiBao VARCHAR(36),
    p_TenBaiBao VARCHAR(500),
    p_MaPhanLoaiBaiBao VARCHAR(50),
    p_NamCongBo INT,
    p_MaNhiemVuKHCN VARCHAR(36) DEFAULT NULL,
    p_TenTapChi VARCHAR(500) DEFAULT NULL,
    p_GhiChuDuongDan VARCHAR(500) DEFAULT NULL,
    p_MaTapChiTrongNuoc VARCHAR(50) DEFAULT NULL,
    p_MaTapChiQuocTe VARCHAR(50) DEFAULT NULL,
    p_MaXepHangQ VARCHAR(50) DEFAULT NULL,
    p_TapSo INT DEFAULT NULL,
    p_Trang INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_MaBaiBao IS NULL OR TRIM(p_MaBaiBao) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaBaiBao|Mã bài báo không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_TenBaiBao IS NULL OR TRIM(p_TenBaiBao) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenBaiBao|Tên bài báo không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaPhanLoaiBaiBao IS NULL OR TRIM(p_MaPhanLoaiBaiBao) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaPhanLoaiBaiBao|Mã phân loại bài báo không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NamCongBo IS NULL THEN
        RETURN QUERY SELECT 'ERROR|NamCongBo|Năm công bố không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== VALIDATE FK =====
    IF p_MaNhiemVuKHCN IS NOT NULL AND TRIM(p_MaNhiemVuKHCN) != '' THEN
        IF NOT EXISTS(SELECT 1 FROM NhiemVuKHCN WHERE MaNhiemVu = p_MaNhiemVuKHCN) THEN
            RETURN QUERY SELECT ('ERROR|MaNhiemVuKHCN|Mã nhiệm vụ ''' || p_MaNhiemVuKHCN || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    IF p_MaTapChiTrongNuoc IS NOT NULL AND TRIM(p_MaTapChiTrongNuoc) != '' THEN
        IF NOT EXISTS(SELECT 1 FROM DM_TapChiTrongNuoc WHERE Ma = p_MaTapChiTrongNuoc) THEN
            RETURN QUERY SELECT ('ERROR|MaTapChiTrongNuoc|Mã tạp chí ''' || p_MaTapChiTrongNuoc || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    IF p_MaTapChiQuocTe IS NOT NULL AND TRIM(p_MaTapChiQuocTe) != '' THEN
        IF NOT EXISTS(SELECT 1 FROM DM_TapChiKhoaHocQuocTe WHERE Ma = p_MaTapChiQuocTe) THEN
            RETURN QUERY SELECT ('ERROR|MaTapChiQuocTe|Mã tạp chí quốc tế ''' || p_MaTapChiQuocTe || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    IF p_MaXepHangQ IS NOT NULL AND TRIM(p_MaXepHangQ) != '' THEN
        IF NOT EXISTS(SELECT 1 FROM DM_XepHangQ WHERE Ma = p_MaXepHangQ) THEN
            RETURN QUERY SELECT ('ERROR|MaXepHangQ|Mã xếp hạng Q ''' || p_MaXepHangQ || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    IF NOT EXISTS(SELECT 1 FROM DM_PhanLoaiBaiBaoKhoaHoc WHERE Ma = p_MaPhanLoaiBaiBao) THEN
        RETURN QUERY SELECT ('ERROR|MaPhanLoaiBaiBao|Mã phân loại ''' || p_MaPhanLoaiBaiBao || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM BaiBaoKhoaHoc WHERE MaBaiBao = p_MaBaiBao) THEN
        UPDATE BaiBaoKhoaHoc SET
            MaNhiemVuKHCN = p_MaNhiemVuKHCN,
            TenBaiBao = p_TenBaiBao,
            TenTapChi = p_TenTapChi,
            GhiChuDuongDan = p_GhiChuDuongDan,
            MaTapChiTrongNuoc = p_MaTapChiTrongNuoc,
            MaTapChiQuocTe = p_MaTapChiQuocTe,
            MaXepHangQ = p_MaXepHangQ,
            MaPhanLoaiBaiBao = p_MaPhanLoaiBaiBao,
            TapSo = p_TapSo,
            Trang = p_Trang,
            NamCongBo = p_NamCongBo,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaBaiBao = p_MaBaiBao
        RETURNING ID INTO v_ID;

        RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
    ELSE
        INSERT INTO BaiBaoKhoaHoc(
            MaBaiBao, MaNhiemVuKHCN, TenBaiBao, TenTapChi, GhiChuDuongDan,
            MaTapChiTrongNuoc, MaTapChiQuocTe, MaXepHangQ, MaPhanLoaiBaiBao,
            TapSo, Trang, NamCongBo
        ) VALUES (
            p_MaBaiBao, p_MaNhiemVuKHCN, p_TenBaiBao, p_TenTapChi, p_GhiChuDuongDan,
            p_MaTapChiTrongNuoc, p_MaTapChiQuocTe, p_MaXepHangQ, p_MaPhanLoaiBaiBao,
            p_TapSo, p_Trang, p_NamCongBo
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
