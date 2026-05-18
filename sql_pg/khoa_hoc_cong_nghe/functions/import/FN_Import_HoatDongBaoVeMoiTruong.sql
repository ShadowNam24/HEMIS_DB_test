-- =============================================
-- Function: FN_Import_HoatDongBaoVeMoiTruong
-- Mô tả: Import hoạt động bảo vệ môi trường
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_HoatDongBaoVeMoiTruong(
    p_MaNhiemVuBVMT VARCHAR(36),
    p_TenNhiemVuBVMT VARCHAR(255),
    p_MaCapQuanLy VARCHAR(50) DEFAULT NULL,
    p_MaCoQuanChuQuan VARCHAR(50) DEFAULT NULL,
    p_CoQuanChuTri VARCHAR(255) DEFAULT NULL,
    p_MaLoaiNhiemVu VARCHAR(50) DEFAULT NULL,
    p_TongKinhPhi NUMERIC DEFAULT NULL,
    p_MaNguonKinhPhi VARCHAR(50) DEFAULT NULL,
    p_ThoiGianBatDau VARCHAR(10) DEFAULT NULL,
    p_ThoiGianKetThuc VARCHAR(10) DEFAULT NULL,
    p_DanhGiaKetQua VARCHAR(50) DEFAULT NULL,
    p_SanPhamChinh VARCHAR(500) DEFAULT NULL,
    p_DonViLuuTru VARCHAR(255) DEFAULT NULL,
    p_MaTinhTrangNhiemVu VARCHAR(50) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_BatDau DATE;
    v_KetThuc DATE;
    v_NewID INT;
BEGIN
    IF p_MaNhiemVuBVMT IS NULL OR TRIM(p_MaNhiemVuBVMT) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaNhiemVuBVMT|Mã nhiệm vụ BVMT không được để trống'::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_TenNhiemVuBVMT IS NULL OR TRIM(p_TenNhiemVuBVMT) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenNhiemVuBVMT|Tên nhiệm vụ không được để trống'::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    IF p_MaCapQuanLy IS NOT NULL AND NOT EXISTS(SELECT 1 FROM DM_PhanCapNhiemVuKHCN WHERE Ma = p_MaCapQuanLy) THEN
        RETURN QUERY SELECT ('ERROR|MaCapQuanLy|Mã cấp quản lý ''' || p_MaCapQuanLy || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaCoQuanChuQuan IS NOT NULL AND NOT EXISTS(SELECT 1 FROM DM_CoQuanChuQuan WHERE Ma = p_MaCoQuanChuQuan) THEN
        RETURN QUERY SELECT ('ERROR|MaCoQuanChuQuan|Mã cơ quan chủ quản ''' || p_MaCoQuanChuQuan || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaLoaiNhiemVu IS NOT NULL AND NOT EXISTS(SELECT 1 FROM DM_LoaiNhiemVuBaoVeMoiTruong WHERE Ma = p_MaLoaiNhiemVu) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiNhiemVu|Mã loại nhiệm vụ ''' || p_MaLoaiNhiemVu || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaNguonKinhPhi IS NOT NULL AND NOT EXISTS(SELECT 1 FROM DM_NguonKinhPhiKHCN WHERE Ma = p_MaNguonKinhPhi) THEN
        RETURN QUERY SELECT ('ERROR|MaNguonKinhPhi|Mã nguồn kinh phí ''' || p_MaNguonKinhPhi || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaTinhTrangNhiemVu IS NOT NULL AND NOT EXISTS(SELECT 1 FROM DM_TinhTrangNhiemVuKHCN WHERE Ma = p_MaTinhTrangNhiemVu) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangNhiemVu|Mã tình trạng nhiệm vụ ''' || p_MaTinhTrangNhiemVu || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    IF p_ThoiGianBatDau IS NOT NULL AND TRIM(p_ThoiGianBatDau) != '' THEN
        BEGIN
            v_BatDau := to_date(TRIM(p_ThoiGianBatDau), 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|ThoiGianBatDau|Định dạng ngày không hợp lệ. Vui lòng nhập DD/MM/YYYY'::VARCHAR(1000), NULL::INT; RETURN;
        END;
    END IF;
    IF p_ThoiGianKetThuc IS NOT NULL AND TRIM(p_ThoiGianKetThuc) != '' THEN
        BEGIN
            v_KetThuc := to_date(TRIM(p_ThoiGianKetThuc), 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT 'ERROR|ThoiGianKetThuc|Định dạng ngày không hợp lệ. Vui lòng nhập DD/MM/YYYY'::VARCHAR(1000), NULL::INT; RETURN;
        END;
    END IF;

    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM HoatDongBaoVeMoiTruong WHERE MaNhiemVuBVMT = p_MaNhiemVuBVMT) THEN
        UPDATE HoatDongBaoVeMoiTruong SET
            TenNhiemVuBVMT = p_TenNhiemVuBVMT,
            MaCapQuanLy = p_MaCapQuanLy,
            MaCoQuanChuQuan = p_MaCoQuanChuQuan,
            CoQuanChuTri = p_CoQuanChuTri,
            MaLoaiNhiemVu = p_MaLoaiNhiemVu,
            TongKinhPhi = p_TongKinhPhi,
            MaNguonKinhPhi = p_MaNguonKinhPhi,
            ThoiGianBatDau = v_BatDau,
            ThoiGianKetThuc = v_KetThuc,
            DanhGiaKetQua = p_DanhGiaKetQua,
            SanPhamChinh = p_SanPhamChinh,
            DonViLuuTru = p_DonViLuuTru,
            MaTinhTrangNhiemVu = p_MaTinhTrangNhiemVu,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaNhiemVuBVMT = p_MaNhiemVuBVMT
        RETURNING ID INTO v_NewID;

        RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_NewID;
    ELSE
        INSERT INTO HoatDongBaoVeMoiTruong(
            MaNhiemVuBVMT, TenNhiemVuBVMT, MaCapQuanLy, MaCoQuanChuQuan,
            CoQuanChuTri, MaLoaiNhiemVu, TongKinhPhi, MaNguonKinhPhi,
            ThoiGianBatDau, ThoiGianKetThuc, DanhGiaKetQua, SanPhamChinh,
            DonViLuuTru, MaTinhTrangNhiemVu, CreatedAt
        ) VALUES (
            p_MaNhiemVuBVMT, p_TenNhiemVuBVMT, p_MaCapQuanLy, p_MaCoQuanChuQuan,
            p_CoQuanChuTri, p_MaLoaiNhiemVu, p_TongKinhPhi, p_MaNguonKinhPhi,
            v_BatDau, v_KetThuc, p_DanhGiaKetQua, p_SanPhamChinh,
            p_DonViLuuTru, p_MaTinhTrangNhiemVu, CURRENT_TIMESTAMP
        ) RETURNING ID INTO v_NewID;

        RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_NewID;
    END IF;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
