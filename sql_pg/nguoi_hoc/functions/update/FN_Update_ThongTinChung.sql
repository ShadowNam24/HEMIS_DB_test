-- =============================================
-- Function: FN_Update_ThongTinChung
-- Mô tả: Cập nhật thông tin chung người học theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_ThongTinChung(
    -- Tham so bat buoc
    p_NguoiHocID INT,
    -- Cac truong co the cap nhat
    p_HoVaTen VARCHAR(200) DEFAULT NULL,
    p_NgaySinh VARCHAR(10) DEFAULT NULL,
    p_MaGioiTinh VARCHAR(2) DEFAULT NULL,
    p_SoCCCD VARCHAR(20) DEFAULT NULL,
    p_MaQuocTich VARCHAR(10) DEFAULT NULL,
    p_MaDanToc INT DEFAULT NULL,
    p_Email VARCHAR(100) DEFAULT NULL,
    p_DienThoai VARCHAR(20) DEFAULT NULL,
    p_SoSoBaoHiem VARCHAR(50) DEFAULT NULL,
    p_MaTonGiao VARCHAR(2) DEFAULT NULL,
    p_MaLoaiKhuyetTat VARCHAR(2) DEFAULT NULL,
    p_MaTinhThuongTru INT DEFAULT NULL,
    p_MaXaPhuongThuongTru INT DEFAULT NULL,
    p_NoiSinh VARCHAR(500) DEFAULT NULL,
    p_QueQuan VARCHAR(500) DEFAULT NULL,
    p_NgayVaoDoan VARCHAR(10) DEFAULT NULL,
    p_NgayVaoDang VARCHAR(10) DEFAULT NULL,
    p_NgayVaoDangChinhThuc VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgaySinhDate DATE := NULL;
    v_NgayVaoDoanDate DATE := NULL;
    v_NgayVaoDangDate DATE := NULL;
    v_NgayVaoDangChinhThucDate DATE := NULL;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM NguoiHoc WHERE ID = p_NguoiHocID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgaySinh IS NOT NULL AND p_NgaySinh != '' THEN
        v_NgaySinhDate := TO_DATE(p_NgaySinh, 'DD/MM/YYYY');
    END IF;
    
    IF p_NgayVaoDoan IS NOT NULL AND p_NgayVaoDoan != '' THEN
        v_NgayVaoDoanDate := TO_DATE(p_NgayVaoDoan, 'DD/MM/YYYY');
    END IF;
    
    IF p_NgayVaoDang IS NOT NULL AND p_NgayVaoDang != '' THEN
        v_NgayVaoDangDate := TO_DATE(p_NgayVaoDang, 'DD/MM/YYYY');
    END IF;
    
    IF p_NgayVaoDangChinhThuc IS NOT NULL AND p_NgayVaoDangChinhThuc != '' THEN
        v_NgayVaoDangChinhThucDate := TO_DATE(p_NgayVaoDangChinhThuc, 'DD/MM/YYYY');
    END IF;

    UPDATE NguoiHoc SET
        HoVaTen = COALESCE(p_HoVaTen, HoVaTen),
        NgaySinh = COALESCE(v_NgaySinhDate, NgaySinh),
        MaGioiTinh = COALESCE(p_MaGioiTinh, MaGioiTinh),
        SoCCCD = COALESCE(p_SoCCCD, SoCCCD),
        Email = COALESCE(p_Email, Email),
        DienThoai = COALESCE(p_DienThoai, DienThoai),
        SoSoBaoHiem = COALESCE(p_SoSoBaoHiem, SoSoBaoHiem),
        MaQuocTich = COALESCE(p_MaQuocTich, MaQuocTich),
        MaDanToc = COALESCE(p_MaDanToc, MaDanToc),
        MaTonGiao = COALESCE(p_MaTonGiao, MaTonGiao),
        MaLoaiKhuyetTat = COALESCE(p_MaLoaiKhuyetTat, MaLoaiKhuyetTat),
        MaTinhThuongTru = COALESCE(p_MaTinhThuongTru, MaTinhThuongTru),
        MaXaPhuongThuongTru = COALESCE(p_MaXaPhuongThuongTru, MaXaPhuongThuongTru),
        NoiSinh = COALESCE(p_NoiSinh, NoiSinh),
        QueQuan = COALESCE(p_QueQuan, QueQuan),
        NgayVaoDoan = COALESCE(v_NgayVaoDoanDate, NgayVaoDoan),
        NgayVaoDang = COALESCE(v_NgayVaoDangDate, NgayVaoDang),
        NgayVaoDangChinhThuc = COALESCE(v_NgayVaoDangChinhThucDate, NgayVaoDangChinhThuc),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_NguoiHocID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_NguoiHocID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
