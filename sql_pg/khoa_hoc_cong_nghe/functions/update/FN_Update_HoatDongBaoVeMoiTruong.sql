-- =============================================
-- Function: FN_Update_HoatDongBaoVeMoiTruong
-- Mô tả: Cập nhật hoạt động bảo vệ môi trường theo mã nhiệm vụ BVMT
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_HoatDongBaoVeMoiTruong(
    p_ID INT,
    p_MaNhiemVuBVMT VARCHAR(36) DEFAULT NULL,
    p_TenNhiemVuBVMT VARCHAR(255) DEFAULT NULL,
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
    v_ID INT;
    v_BatDau DATE;
    v_KetThuc DATE;
BEGIN
    IF NOT EXISTS(SELECT 1 FROM HoatDongBaoVeMoiTruong WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    IF p_ThoiGianBatDau IS NOT NULL AND TRIM(p_ThoiGianBatDau) != '' THEN
        v_BatDau := TO_DATE(TRIM(p_ThoiGianBatDau), 'DD/MM/YYYY');
    END IF;
    IF p_ThoiGianKetThuc IS NOT NULL AND TRIM(p_ThoiGianKetThuc) != '' THEN
        v_KetThuc := TO_DATE(TRIM(p_ThoiGianKetThuc), 'DD/MM/YYYY');
    END IF;

    UPDATE HoatDongBaoVeMoiTruong SET
        MaNhiemVuBVMT = COALESCE(p_MaNhiemVuBVMT, MaNhiemVuBVMT),
        TenNhiemVuBVMT = COALESCE(p_TenNhiemVuBVMT, TenNhiemVuBVMT),
        MaCapQuanLy = COALESCE(p_MaCapQuanLy, MaCapQuanLy),
        MaCoQuanChuQuan = COALESCE(p_MaCoQuanChuQuan, MaCoQuanChuQuan),
        CoQuanChuTri = COALESCE(p_CoQuanChuTri, CoQuanChuTri),
        MaLoaiNhiemVu = COALESCE(p_MaLoaiNhiemVu, MaLoaiNhiemVu),
        TongKinhPhi = COALESCE(p_TongKinhPhi, TongKinhPhi),
        MaNguonKinhPhi = COALESCE(p_MaNguonKinhPhi, MaNguonKinhPhi),
        ThoiGianBatDau = COALESCE(v_BatDau, ThoiGianBatDau),
        ThoiGianKetThuc = COALESCE(v_KetThuc, ThoiGianKetThuc),
        DanhGiaKetQua = COALESCE(p_DanhGiaKetQua, DanhGiaKetQua),
        SanPhamChinh = COALESCE(p_SanPhamChinh, SanPhamChinh),
        DonViLuuTru = COALESCE(p_DonViLuuTru, DonViLuuTru),
        MaTinhTrangNhiemVu = COALESCE(p_MaTinhTrangNhiemVu, MaTinhTrangNhiemVu),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID
    RETURNING ID INTO v_ID;
    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
