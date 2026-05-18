-- =============================================
-- Function: FN_Import_NhiemVuKHCN
-- Mô tả: Import nhiệm vụ KHCN
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_NhiemVuKHCN(
    p_MaNhiemVu VARCHAR(36),
    p_TenNhiemVu VARCHAR(255),
    p_MaCapQuanLy VARCHAR(50),
    p_MaPhanLoaiNhiemVu VARCHAR(50),
    p_ThoiGianBatDau VARCHAR(10),
    p_MaCoQuanChuQuan VARCHAR(50) DEFAULT NULL,
    p_CoQuanChuTri VARCHAR(255) DEFAULT NULL,
    p_NguoiChuTri VARCHAR(255) DEFAULT NULL,
    p_ThuocNhiemVu VARCHAR(255) DEFAULT NULL,
    p_MaLinhVucNghienCuu INT DEFAULT NULL,
    p_TongKinhPhi NUMERIC DEFAULT NULL,
    p_MaNguonKinhPhi VARCHAR(50) DEFAULT NULL,
    p_ThoiGianKetThuc VARCHAR(10) DEFAULT NULL,
    p_DanhGiaKetQua VARCHAR(500) DEFAULT NULL,
    p_SanPhamChinh VARCHAR(500) DEFAULT NULL,
    p_MaTinhTrangNhiemVu VARCHAR(50) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ID INT;
    v_BatDau DATE;
    v_KetThuc DATE;
BEGIN
    IF p_MaNhiemVu IS NULL OR TRIM(p_MaNhiemVu) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaNhiemVu|Mã nhiệm vụ không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_TenNhiemVu IS NULL OR TRIM(p_TenNhiemVu) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenNhiemVu|Tên nhiệm vụ không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaCapQuanLy IS NULL OR TRIM(p_MaCapQuanLy) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaCapQuanLy|Mã cấp quản lý không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaPhanLoaiNhiemVu IS NULL OR TRIM(p_MaPhanLoaiNhiemVu) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaPhanLoaiNhiemVu|Mã phân loại nhiệm vụ không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF NOT EXISTS(SELECT 1 FROM DM_PhanCapNhiemVuKHCN WHERE Ma = p_MaCapQuanLy) THEN
        RETURN QUERY SELECT 'ERROR|MaCapQuanLy|Mã cấp quản lý không tồn tại'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaCoQuanChuQuan IS NOT NULL AND TRIM(p_MaCoQuanChuQuan) != '' THEN
        IF NOT EXISTS(SELECT 1 FROM DM_CoQuanChuQuan WHERE Ma = p_MaCoQuanChuQuan) THEN
            RETURN QUERY SELECT 'ERROR|MaCoQuanChuQuan|Mã cơ quan chủ quản không tồn tại'::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    IF NOT EXISTS(SELECT 1 FROM DM_PhanLoaiNhiemVuKHCN WHERE Ma = p_MaPhanLoaiNhiemVu) THEN
        RETURN QUERY SELECT 'ERROR|MaPhanLoaiNhiemVu|Mã phân loại nhiệm vụ không tồn tại'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaLinhVucNghienCuu IS NOT NULL AND NOT EXISTS(SELECT 1 FROM DM_LinhVucNghienCuu WHERE Ma = p_MaLinhVucNghienCuu) THEN
        RETURN QUERY SELECT 'ERROR|MaLinhVucNghienCuu|Mã lĩnh vực không tồn tại'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaNguonKinhPhi IS NOT NULL AND TRIM(p_MaNguonKinhPhi) != '' AND NOT EXISTS(SELECT 1 FROM DM_NguonKinhPhiKHCN WHERE Ma = p_MaNguonKinhPhi) THEN
        RETURN QUERY SELECT 'ERROR|MaNguonKinhPhi|Mã nguồn kinh phí không tồn tại'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_MaTinhTrangNhiemVu IS NOT NULL AND TRIM(p_MaTinhTrangNhiemVu) != '' AND NOT EXISTS(SELECT 1 FROM DM_TinhTrangNhiemVuKHCN WHERE Ma = p_MaTinhTrangNhiemVu) THEN
        RETURN QUERY SELECT 'ERROR|MaTinhTrangNhiemVu|Mã tình trạng nhiệm vụ không tồn tại'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    BEGIN
        v_BatDau := TO_DATE(TRIM(p_ThoiGianBatDau), 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT 'ERROR|ThoiGianBatDau|Định dạng ngày không hợp lệ. Vui lòng nhập DD/MM/YYYY'::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    IF p_ThoiGianKetThuc IS NOT NULL AND TRIM(p_ThoiGianKetThuc) != '' THEN
        BEGIN
            v_KetThuc := TO_DATE(TRIM(p_ThoiGianKetThuc), 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|ThoiGianKetThuc|Định dạng ngày không hợp lệ. Vui lòng nhập DD/MM/YYYY'::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM NhiemVuKHCN WHERE MaNhiemVu = p_MaNhiemVu) THEN
        UPDATE NhiemVuKHCN SET
            TenNhiemVu = p_TenNhiemVu,
            MaCapQuanLy = p_MaCapQuanLy,
            MaCoQuanChuQuan = p_MaCoQuanChuQuan,
            CoQuanChuTri = p_CoQuanChuTri,
            NguoiChuTri = p_NguoiChuTri,
            MaPhanLoaiNhiemVu = p_MaPhanLoaiNhiemVu,
            ThuocNhiemVu = p_ThuocNhiemVu,
            MaLinhVucNghienCuu = p_MaLinhVucNghienCuu,
            TongKinhPhi = p_TongKinhPhi,
            MaNguonKinhPhi = p_MaNguonKinhPhi,
            ThoiGianBatDau = v_BatDau,
            ThoiGianKetThuc = v_KetThuc,
            DanhGiaKetQua = p_DanhGiaKetQua,
            SanPhamChinh = p_SanPhamChinh,
            MaTinhTrangNhiemVu = p_MaTinhTrangNhiemVu,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaNhiemVu = p_MaNhiemVu
        RETURNING ID INTO v_ID;

        RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
    ELSE
        INSERT INTO NhiemVuKHCN(
            MaNhiemVu, TenNhiemVu, MaCapQuanLy, MaCoQuanChuQuan, CoQuanChuTri, NguoiChuTri,
            MaPhanLoaiNhiemVu, ThuocNhiemVu, MaLinhVucNghienCuu, TongKinhPhi, MaNguonKinhPhi,
            ThoiGianBatDau, ThoiGianKetThuc, DanhGiaKetQua, SanPhamChinh, MaTinhTrangNhiemVu
        ) VALUES (
            p_MaNhiemVu, p_TenNhiemVu, p_MaCapQuanLy, p_MaCoQuanChuQuan, p_CoQuanChuTri, p_NguoiChuTri,
            p_MaPhanLoaiNhiemVu, p_ThuocNhiemVu, p_MaLinhVucNghienCuu, p_TongKinhPhi, p_MaNguonKinhPhi,
            v_BatDau, v_KetThuc, p_DanhGiaKetQua, p_SanPhamChinh, p_MaTinhTrangNhiemVu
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
