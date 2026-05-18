-- =============================================
-- Function: FN_Import_GiaiThuongKHCN
-- Mô tả: Import giải thưởng KHCN
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_GiaiThuongKHCN(
    p_MaGiaiThuong VARCHAR(36),
    p_MaLoaiGiaiThuong VARCHAR(50),
    p_MaMucGiaiThuong VARCHAR(50) DEFAULT NULL,
    p_CoQuanToChuc VARCHAR(255) DEFAULT NULL,
    p_CoQuanBanHanhQuyetDinh VARCHAR(255) DEFAULT NULL,
    p_TenDeTaiCongTrinh VARCHAR(255) DEFAULT NULL,
    p_TenDonViDuocTraoGiai VARCHAR(255) DEFAULT NULL,
    p_QuyetDinhCapBangKhen VARCHAR(255) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
BEGIN
    IF p_MaGiaiThuong IS NULL OR TRIM(p_MaGiaiThuong) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaGiaiThuong|Mã giải thưởng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaLoaiGiaiThuong IS NULL OR TRIM(p_MaLoaiGiaiThuong) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiGiaiThuong|Mã loại giải thưởng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF NOT EXISTS(SELECT 1 FROM DM_LoaiGiaiThuongKHCN WHERE Ma = p_MaLoaiGiaiThuong) THEN
        RETURN QUERY SELECT 'ERROR|MaLoaiGiaiThuong|Mã loại giải thưởng không tồn tại'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaMucGiaiThuong IS NOT NULL AND TRIM(p_MaMucGiaiThuong) != '' AND NOT EXISTS(SELECT 1 FROM DM_MucGiaiThuongKHCN WHERE Ma = p_MaMucGiaiThuong) THEN
        RETURN QUERY SELECT 'ERROR|MaMucGiaiThuong|Mã mức giải thưởng không tồn tại'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM GiaiThuongKHCN WHERE MaGiaiThuong = p_MaGiaiThuong) THEN
        UPDATE GiaiThuongKHCN SET
            MaLoaiGiaiThuong = p_MaLoaiGiaiThuong,
            MaMucGiaiThuong = p_MaMucGiaiThuong,
            CoQuanToChuc = p_CoQuanToChuc,
            CoQuanBanHanhQuyetDinh = p_CoQuanBanHanhQuyetDinh,
            TenDeTaiCongTrinh = p_TenDeTaiCongTrinh,
            TenDonViDuocTraoGiai = p_TenDonViDuocTraoGiai,
            QuyetDinhCapBangKhen = p_QuyetDinhCapBangKhen,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaGiaiThuong = p_MaGiaiThuong
        RETURNING ID INTO v_ID;

        RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
    ELSE
        INSERT INTO GiaiThuongKHCN(
            MaGiaiThuong, MaLoaiGiaiThuong, MaMucGiaiThuong, CoQuanToChuc, CoQuanBanHanhQuyetDinh,
            TenDeTaiCongTrinh, TenDonViDuocTraoGiai, QuyetDinhCapBangKhen
        ) VALUES (
            p_MaGiaiThuong, p_MaLoaiGiaiThuong, p_MaMucGiaiThuong, p_CoQuanToChuc, p_CoQuanBanHanhQuyetDinh,
            p_TenDeTaiCongTrinh, p_TenDonViDuocTraoGiai, p_QuyetDinhCapBangKhen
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
