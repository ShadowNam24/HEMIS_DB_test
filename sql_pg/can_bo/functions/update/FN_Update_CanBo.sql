-- =============================================
-- Function: FN_Update_CanBo
-- Mô tả: Cập nhật thông tin chung cán bộ theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_CanBo(
    -- Tham so bat buoc
    p_CanBoID INT,
    -- Cac truong co the cap nhat
    p_Ho VARCHAR(100) DEFAULT NULL,
    p_Ten VARCHAR(50) DEFAULT NULL,
    p_NgaySinh VARCHAR(10) DEFAULT NULL,
    p_SoCCCD VARCHAR(20) DEFAULT NULL,
    p_MaCanBo VARCHAR(50) DEFAULT NULL,
    p_MaGioiTinh VARCHAR(2) DEFAULT NULL,
    p_Email VARCHAR(100) DEFAULT NULL,
    p_DienThoai VARCHAR(20) DEFAULT NULL,
    p_SoSoBaoHiem VARCHAR(50) DEFAULT NULL,
    p_MaQuocTich VARCHAR(10) DEFAULT NULL,
    p_MaDanToc INT DEFAULT NULL,
    p_MaTonGiao VARCHAR(2) DEFAULT NULL,
    p_MaTinhCuTru INT DEFAULT NULL,
    p_MaXaPhuongCuTru INT DEFAULT NULL,
    p_MaChucVu VARCHAR(10) DEFAULT NULL,
    p_MaChucDanhKhoaHoc INT DEFAULT NULL,
    p_MaChucDanhNgheNghiep INT DEFAULT NULL,
    p_MaChucDanhGiangVien INT DEFAULT NULL,
    p_MaChucDanhNghienCuuKH VARCHAR(10) DEFAULT NULL,
    p_MaNgach VARCHAR(20) DEFAULT NULL,
    p_MaTrinhDoDaoTao INT DEFAULT NULL,
    p_MaChuyenMonDaoTao VARCHAR(20) DEFAULT NULL,
    p_TenNganhVanBang VARCHAR(500) DEFAULT NULL,
    p_BacSiChuyenKhoaI VARCHAR(10) DEFAULT NULL,     -- 'Có'/'Không'
    p_BacSiChuyenKhoaII VARCHAR(10) DEFAULT NULL,    -- 'Có'/'Không'
    p_MaNgoaiNgu VARCHAR(10) DEFAULT NULL,
    p_MaKhungNangLucNN INT DEFAULT NULL,
    p_MaTrinhDoLLCT VARCHAR(10) DEFAULT NULL,
    p_MaTrinhDoQLNN VARCHAR(10) DEFAULT NULL,
    p_MaTrinhDoTinHoc VARCHAR(10) DEFAULT NULL,
    p_ChungChiSuPhamGV VARCHAR(10) DEFAULT NULL,     -- 'Có'/'Không'
    p_MaTrangThaiCanBo INT DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_SoQDTrangThai VARCHAR(100) DEFAULT NULL,
    p_NgayQDTrangThai VARCHAR(10) DEFAULT NULL,
    p_HinhThucChuyenDen VARCHAR(200) DEFAULT NULL,
    p_NgayKetThucTamNghi VARCHAR(10) DEFAULT NULL,
    p_NgayTuyenDung VARCHAR(10) DEFAULT NULL,
    p_CoQuanCongTac VARCHAR(500) DEFAULT NULL,
    p_NgayVaoDang VARCHAR(10) DEFAULT NULL,
    p_NgayVaoDangChinhThuc VARCHAR(10) DEFAULT NULL,
    p_NgayNhapNgu VARCHAR(10) DEFAULT NULL,
    p_NgayXuatNgu VARCHAR(10) DEFAULT NULL,
    p_MaHangThuongBinh INT DEFAULT NULL,
    p_MaHoGiaDinhChinhSach INT DEFAULT NULL,
    p_LaCongChuc VARCHAR(10) DEFAULT NULL,           -- 'Có'/'Không'
    p_LaVienChuc VARCHAR(10) DEFAULT NULL,           -- 'Có'/'Không'
    p_CoDayMacLenin VARCHAR(10) DEFAULT NULL,        -- 'Có'/'Không'
    p_CoDaySuPham VARCHAR(10) DEFAULT NULL,          -- 'Có'/'Không'
    p_SoGiayPhepLaoDong VARCHAR(100) DEFAULT NULL,
    p_GiayPhepTuNgay VARCHAR(10) DEFAULT NULL,
    p_GiayPhepDenNgay VARCHAR(10) DEFAULT NULL,
    p_NganhThamGiaDTTX VARCHAR(200) DEFAULT NULL,
    p_ThoiGianHoTroDTTX VARCHAR(50) DEFAULT NULL,
    p_ThoiGianThamGiaDTTXTuan VARCHAR(50) DEFAULT NULL,
    p_DiaChiHoTroDTTX VARCHAR(500) DEFAULT NULL,
    p_ThamNienCongTac VARCHAR(50) DEFAULT NULL,
    p_TenDoanhNghiepThinhGiang VARCHAR(500) DEFAULT NULL,
    p_KinhNghiemGiangDay VARCHAR(500) DEFAULT NULL,
    p_DapUngThongTu03 VARCHAR(10) DEFAULT NULL,      -- 'Có'/'Không'
    p_CoChoLamViecRieng VARCHAR(10) DEFAULT NULL     -- 'Có'/'Không'
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgaySinhDate DATE := NULL;
    v_NgayChuyenTrangThaiDate DATE := NULL;
    v_NgayQDTrangThaiDate DATE := NULL;
    v_NgayKetThucTamNghiDate DATE := NULL;
    v_NgayTuyenDungDate DATE := NULL;
    v_NgayVaoDangDate DATE := NULL;
    v_NgayVaoDangChinhThucDate DATE := NULL;
    v_NgayNhapNguDate DATE := NULL;
    v_NgayXuatNguDate DATE := NULL;
    v_GiayPhepTuNgayDate DATE := NULL;
    v_GiayPhepDenNgayDate DATE := NULL;
    v_BacSiChuyenKhoaI BOOLEAN;
    v_BacSiChuyenKhoaII BOOLEAN;
    v_ChungChiSuPhamGV BOOLEAN;
    v_LaCongChuc BOOLEAN;
    v_LaVienChuc BOOLEAN;
    v_CoDayMacLenin BOOLEAN;
    v_CoDaySuPham BOOLEAN;
    v_DapUngThongTu03 BOOLEAN;
    v_CoChoLamViecRieng BOOLEAN;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM CanBo WHERE ID = p_CanBoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    IF p_NgaySinh IS NOT NULL AND p_NgaySinh != '' THEN
        BEGIN
            v_NgaySinhDate := TO_DATE(p_NgaySinh, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgaySinh|Định dạng ngày sinh không hợp lệ: ''' || p_NgaySinh || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayChuyenTrangThai IS NOT NULL AND p_NgayChuyenTrangThai != '' THEN
        BEGIN
            v_NgayChuyenTrangThaiDate := TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayChuyenTrangThai|Định dạng ngày chuyển trạng thái không hợp lệ: ''' || p_NgayChuyenTrangThai || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayQDTrangThai IS NOT NULL AND p_NgayQDTrangThai != '' THEN
        BEGIN
            v_NgayQDTrangThaiDate := TO_DATE(p_NgayQDTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayQDTrangThai|Định dạng ngày quyết định trạng thái không hợp lệ: ''' || p_NgayQDTrangThai || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayKetThucTamNghi IS NOT NULL AND p_NgayKetThucTamNghi != '' THEN
        BEGIN
            v_NgayKetThucTamNghiDate := TO_DATE(p_NgayKetThucTamNghi, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayKetThucTamNghi|Định dạng ngày kết thúc tạm nghỉ không hợp lệ: ''' || p_NgayKetThucTamNghi || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayTuyenDung IS NOT NULL AND p_NgayTuyenDung != '' THEN
        BEGIN
            v_NgayTuyenDungDate := TO_DATE(p_NgayTuyenDung, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayTuyenDung|Định dạng ngày tuyển dụng không hợp lệ: ''' || p_NgayTuyenDung || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayVaoDang IS NOT NULL AND p_NgayVaoDang != '' THEN
        BEGIN
            v_NgayVaoDangDate := TO_DATE(p_NgayVaoDang, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayVaoDang|Định dạng ngày vào Đảng không hợp lệ: ''' || p_NgayVaoDang || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayVaoDangChinhThuc IS NOT NULL AND p_NgayVaoDangChinhThuc != '' THEN
        BEGIN
            v_NgayVaoDangChinhThucDate := TO_DATE(p_NgayVaoDangChinhThuc, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayVaoDangChinhThuc|Định dạng ngày vào Đảng chính thức không hợp lệ: ''' || p_NgayVaoDangChinhThuc || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayNhapNgu IS NOT NULL AND p_NgayNhapNgu != '' THEN
        BEGIN
            v_NgayNhapNguDate := TO_DATE(p_NgayNhapNgu, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayNhapNgu|Định dạng ngày nhập ngũ không hợp lệ: ''' || p_NgayNhapNgu || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayXuatNgu IS NOT NULL AND p_NgayXuatNgu != '' THEN
        BEGIN
            v_NgayXuatNguDate := TO_DATE(p_NgayXuatNgu, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayXuatNgu|Định dạng ngày xuất ngũ không hợp lệ: ''' || p_NgayXuatNgu || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_GiayPhepTuNgay IS NOT NULL AND p_GiayPhepTuNgay != '' THEN
        BEGIN
            v_GiayPhepTuNgayDate := TO_DATE(p_GiayPhepTuNgay, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|GiayPhepTuNgay|Định dạng ngày cấp phép từ ngày không hợp lệ: ''' || p_GiayPhepTuNgay || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_GiayPhepDenNgay IS NOT NULL AND p_GiayPhepDenNgay != '' THEN
        BEGIN
            v_GiayPhepDenNgayDate := TO_DATE(p_GiayPhepDenNgay, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|GiayPhepDenNgay|Định dạng ngày cấp phép đến ngày không hợp lệ: ''' || p_GiayPhepDenNgay || '''')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    IF p_BacSiChuyenKhoaI IS NOT NULL THEN
        v_BacSiChuyenKhoaI := (UPPER(TRIM(p_BacSiChuyenKhoaI)) = 'CÓ');
    END IF;
    
    IF p_BacSiChuyenKhoaII IS NOT NULL THEN
        v_BacSiChuyenKhoaII := (UPPER(TRIM(p_BacSiChuyenKhoaII)) = 'CÓ');
    END IF;
    
    IF p_ChungChiSuPhamGV IS NOT NULL THEN
        v_ChungChiSuPhamGV := (UPPER(TRIM(p_ChungChiSuPhamGV)) = 'CÓ');
    END IF;
    
    IF p_LaCongChuc IS NOT NULL THEN
        v_LaCongChuc := (UPPER(TRIM(p_LaCongChuc)) = 'CÓ');
    END IF;
    
    IF p_LaVienChuc IS NOT NULL THEN
        v_LaVienChuc := (UPPER(TRIM(p_LaVienChuc)) = 'CÓ');
    END IF;
    
    IF p_CoDayMacLenin IS NOT NULL THEN
        v_CoDayMacLenin := (UPPER(TRIM(p_CoDayMacLenin)) = 'CÓ');
    END IF;
    
    IF p_CoDaySuPham IS NOT NULL THEN
        v_CoDaySuPham := (UPPER(TRIM(p_CoDaySuPham)) = 'CÓ');
    END IF;
    
    IF p_DapUngThongTu03 IS NOT NULL THEN
        v_DapUngThongTu03 := (UPPER(TRIM(p_DapUngThongTu03)) = 'CÓ');
    END IF;
    
    IF p_CoChoLamViecRieng IS NOT NULL THEN
        v_CoChoLamViecRieng := (UPPER(TRIM(p_CoChoLamViecRieng)) = 'CÓ');
    END IF;

    UPDATE CanBo SET
        Ho = COALESCE(p_Ho, Ho),
        Ten = COALESCE(p_Ten, Ten),
        NgaySinh = COALESCE(v_NgaySinhDate, NgaySinh),
        SoCCCD = COALESCE(p_SoCCCD, SoCCCD),
        MaCanBo = COALESCE(p_MaCanBo, MaCanBo),
        MaGioiTinh = COALESCE(p_MaGioiTinh, MaGioiTinh),
        Email = COALESCE(p_Email, Email),
        DienThoai = COALESCE(p_DienThoai, DienThoai),
        SoSoBaoHiem = COALESCE(p_SoSoBaoHiem, SoSoBaoHiem),
        MaQuocTich = COALESCE(p_MaQuocTich, MaQuocTich),
        MaDanToc = COALESCE(p_MaDanToc, MaDanToc),
        MaTonGiao = COALESCE(p_MaTonGiao, MaTonGiao),
        MaTinhCuTru = COALESCE(p_MaTinhCuTru, MaTinhCuTru),
        MaXaPhuongCuTru = COALESCE(p_MaXaPhuongCuTru, MaXaPhuongCuTru),
        MaChucVu = COALESCE(p_MaChucVu, MaChucVu),
        MaChucDanhKhoaHoc = COALESCE(p_MaChucDanhKhoaHoc, MaChucDanhKhoaHoc),
        MaChucDanhNgheNghiep = COALESCE(p_MaChucDanhNgheNghiep, MaChucDanhNgheNghiep),
        MaChucDanhGiangVien = COALESCE(p_MaChucDanhGiangVien, MaChucDanhGiangVien),
        MaChucDanhNghienCuuKH = COALESCE(p_MaChucDanhNghienCuuKH, MaChucDanhNghienCuuKH),
        MaNgach = COALESCE(p_MaNgach, MaNgach),
        MaTrinhDoDaoTao = COALESCE(p_MaTrinhDoDaoTao, MaTrinhDoDaoTao),
        MaChuyenMonDaoTao = COALESCE(p_MaChuyenMonDaoTao, MaChuyenMonDaoTao),
        TenNganhVanBang = COALESCE(p_TenNganhVanBang, TenNganhVanBang),
        BacSiChuyenKhoaI = COALESCE(v_BacSiChuyenKhoaI, BacSiChuyenKhoaI),
        BacSiChuyenKhoaII = COALESCE(v_BacSiChuyenKhoaII, BacSiChuyenKhoaII),
        MaNgoaiNgu = COALESCE(p_MaNgoaiNgu, MaNgoaiNgu),
        MaKhungNangLucNN = COALESCE(p_MaKhungNangLucNN, MaKhungNangLucNN),
        MaTrinhDoLLCT = COALESCE(p_MaTrinhDoLLCT, MaTrinhDoLLCT),
        MaTrinhDoQLNN = COALESCE(p_MaTrinhDoQLNN, MaTrinhDoQLNN),
        MaTrinhDoTinHoc = COALESCE(p_MaTrinhDoTinHoc, MaTrinhDoTinHoc),
        ChungChiSuPhamGV = COALESCE(v_ChungChiSuPhamGV, ChungChiSuPhamGV),
        MaTrangThaiCanBo = COALESCE(p_MaTrangThaiCanBo, MaTrangThaiCanBo),
        NgayChuyenTrangThai = COALESCE(v_NgayChuyenTrangThaiDate, NgayChuyenTrangThai),
        SoQDTrangThai = COALESCE(p_SoQDTrangThai, SoQDTrangThai),
        NgayQDTrangThai = COALESCE(v_NgayQDTrangThaiDate, NgayQDTrangThai),
        HinhThucChuyenDen = COALESCE(p_HinhThucChuyenDen, HinhThucChuyenDen),
        NgayKetThucTamNghi = COALESCE(v_NgayKetThucTamNghiDate, NgayKetThucTamNghi),
        NgayTuyenDung = COALESCE(v_NgayTuyenDungDate, NgayTuyenDung),
        CoQuanCongTac = COALESCE(p_CoQuanCongTac, CoQuanCongTac),
        NgayVaoDang = COALESCE(v_NgayVaoDangDate, NgayVaoDang),
        NgayVaoDangChinhThuc = COALESCE(v_NgayVaoDangChinhThucDate, NgayVaoDangChinhThuc),
        NgayNhapNgu = COALESCE(v_NgayNhapNguDate, NgayNhapNgu),
        NgayXuatNgu = COALESCE(v_NgayXuatNguDate, NgayXuatNgu),
        MaHangThuongBinh = COALESCE(p_MaHangThuongBinh, MaHangThuongBinh),
        MaHoGiaDinhChinhSach = COALESCE(p_MaHoGiaDinhChinhSach, MaHoGiaDinhChinhSach),
        LaCongChuc = COALESCE(v_LaCongChuc, LaCongChuc),
        LaVienChuc = COALESCE(v_LaVienChuc, LaVienChuc),
        CoDayMacLenin = COALESCE(v_CoDayMacLenin, CoDayMacLenin),
        CoDaySuPham = COALESCE(v_CoDaySuPham, CoDaySuPham),
        SoGiayPhepLaoDong = COALESCE(p_SoGiayPhepLaoDong, SoGiayPhepLaoDong),
        GiayPhepTuNgay = COALESCE(v_GiayPhepTuNgayDate, GiayPhepTuNgay),
        GiayPhepDenNgay = COALESCE(v_GiayPhepDenNgayDate, GiayPhepDenNgay),
        NganhThamGiaDTTX = COALESCE(p_NganhThamGiaDTTX, NganhThamGiaDTTX),
        ThoiGianHoTroDTTX = COALESCE(p_ThoiGianHoTroDTTX, ThoiGianHoTroDTTX),
        ThoiGianThamGiaDTTXTuan = COALESCE(p_ThoiGianThamGiaDTTXTuan, ThoiGianThamGiaDTTXTuan),
        DiaChiHoTroDTTX = COALESCE(p_DiaChiHoTroDTTX, DiaChiHoTroDTTX),
        ThamNienCongTac = COALESCE(p_ThamNienCongTac, ThamNienCongTac),
        TenDoanhNghiepThinhGiang = COALESCE(p_TenDoanhNghiepThinhGiang, TenDoanhNghiepThinhGiang),
        KinhNghiemGiangDay = COALESCE(p_KinhNghiemGiangDay, KinhNghiemGiangDay),
        DapUngThongTu03 = COALESCE(v_DapUngThongTu03, DapUngThongTu03),
        CoChoLamViecRieng = COALESCE(v_CoChoLamViecRieng, CoChoLamViecRieng),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_CanBoID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_CanBoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
