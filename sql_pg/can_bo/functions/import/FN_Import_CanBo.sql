-- =============================================
-- Function: FN_Import_CanBo
-- Mô tả: Import thông tin chung cán bộ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_CanBo(
    p_Ho VARCHAR(100),
    p_Ten VARCHAR(50),
    p_NgaySinh VARCHAR(10),
    p_SoCCCD VARCHAR(20),                      -- CCCD/Hộ chiếu (unique)
    p_MaGioiTinh VARCHAR(2),                   -- Mã giới tính
    p_MaQuocTich VARCHAR(10),                  -- Mã quốc tịch
    p_MaDanToc INT,                            -- Mã dân tộc
    p_MaChucVu VARCHAR(10),                    -- Mã chức vụ
    p_MaChucDanhNgheNghiep INT,                -- Mã chức danh nghề nghiệp
    p_MaTrinhDoDaoTao INT,                     -- Mã trình độ đào tạo
    p_TenNganhVanBang VARCHAR(500),            -- Tên ngành trên văn bằng
    p_MaTrangThaiCanBo INT,                    -- Mã trạng thái làm việc
    p_NgayTuyenDung VARCHAR(10),

    p_MaCanBo VARCHAR(50) DEFAULT NULL,
    p_Email VARCHAR(100) DEFAULT NULL,
    p_DienThoai VARCHAR(20) DEFAULT NULL,
    p_SoSoBaoHiem VARCHAR(50) DEFAULT NULL,
    p_MaTonGiao VARCHAR(2) DEFAULT NULL,
    p_MaTinhCuTru INT DEFAULT NULL,
    p_MaXaPhuongCuTru INT DEFAULT NULL,
    p_MaChucDanhKhoaHoc INT DEFAULT NULL,
    p_MaChucDanhGiangVien INT DEFAULT NULL,
    p_MaChucDanhNghienCuuKH VARCHAR(10) DEFAULT NULL,
    p_MaNgach VARCHAR(20) DEFAULT NULL,
    p_MaChuyenMonDaoTao VARCHAR(20) DEFAULT NULL,
    p_BacSiChuyenKhoaI VARCHAR(10) DEFAULT NULL,     -- 'Có'/'Không'
    p_BacSiChuyenKhoaII VARCHAR(10) DEFAULT NULL,    -- 'Có'/'Không'
    p_MaNgoaiNgu VARCHAR(10) DEFAULT NULL,
    p_MaKhungNangLucNN INT DEFAULT NULL,
    p_MaTrinhDoLLCT VARCHAR(10) DEFAULT NULL,
    p_MaTrinhDoQLNN VARCHAR(10) DEFAULT NULL,
    p_MaTrinhDoTinHoc VARCHAR(10) DEFAULT NULL,
    p_ChungChiSuPhamGV VARCHAR(10) DEFAULT NULL,     -- 'Có'/'Không'
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_SoQDTrangThai VARCHAR(100) DEFAULT NULL,
    p_NgayQDTrangThai VARCHAR(10) DEFAULT NULL,
    p_HinhThucChuyenDen VARCHAR(200) DEFAULT NULL,
    p_NgayKetThucTamNghi VARCHAR(10) DEFAULT NULL,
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
    v_NgaySinhDate DATE;
    v_NgayTuyenDungDate DATE;
    v_NgayChuyenTrangThaiDate DATE := NULL;
    v_NgayQDTrangThaiDate DATE := NULL;
    v_NgayKetThucTamNghiDate DATE := NULL;
    v_NgayVaoDangDate DATE := NULL;
    v_NgayVaoDangChinhThucDate DATE := NULL;
    v_NgayNhapNguDate DATE := NULL;
    v_NgayXuatNguDate DATE := NULL;
    v_GiayPhepTuNgayDate DATE := NULL;
    v_GiayPhepDenNgayDate DATE := NULL;
    v_CanBoID INT;
    v_Result VARCHAR(20);
    
    -- Boolean conversions
    v_BacSiChuyenKhoaI BOOLEAN := FALSE;
    v_BacSiChuyenKhoaII BOOLEAN := FALSE;
    v_ChungChiSuPhamGV BOOLEAN := FALSE;
    v_LaCongChuc BOOLEAN := FALSE;
    v_LaVienChuc BOOLEAN := FALSE;
    v_CoDayMacLenin BOOLEAN := FALSE;
    v_CoDaySuPham BOOLEAN := FALSE;
    v_DapUngThongTu03 BOOLEAN := FALSE;
    v_CoChoLamViecRieng BOOLEAN := FALSE;
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_Ho IS NULL OR TRIM(p_Ho) = '' THEN
        RETURN QUERY SELECT 'ERROR|Ho|Họ không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_Ten IS NULL OR TRIM(p_Ten) = '' THEN
        RETURN QUERY SELECT 'ERROR|Ten|Tên không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NgaySinh IS NULL OR TRIM(p_NgaySinh) = '' THEN
        RETURN QUERY SELECT 'ERROR|NgaySinh|Ngày sinh không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_NgayTuyenDung IS NULL OR TRIM(p_NgayTuyenDung) = '' THEN
        RETURN QUERY SELECT 'ERROR|NgayTuyenDung|Ngày tuyển dụng không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FKs =====
    IF p_MaGioiTinh IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_GioiTinh WHERE Ma = p_MaGioiTinh) THEN
        RETURN QUERY SELECT ('ERROR|MaGioiTinh|Mã giới tính ''' || p_MaGioiTinh || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaQuocTich IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_QuocTich WHERE Ma = p_MaQuocTich) THEN
        RETURN QUERY SELECT ('ERROR|MaQuocTich|Mã quốc tịch ''' || p_MaQuocTich || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaDanToc IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_DanToc WHERE Ma = p_MaDanToc) THEN
        RETURN QUERY SELECT ('ERROR|MaDanToc|Mã dân tộc ' || p_MaDanToc || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaChucVu IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_ChucVu WHERE Ma = p_MaChucVu) THEN
        RETURN QUERY SELECT ('ERROR|MaChucVu|Mã chức vụ ''' || p_MaChucVu || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaTrangThaiCanBo IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiCanBo WHERE Ma = p_MaTrangThaiCanBo) THEN
        RETURN QUERY SELECT ('ERROR|MaTrangThaiCanBo|Mã trạng thái cán bộ ' || p_MaTrangThaiCanBo || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaTrinhDoDaoTao IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrinhDoDaoTao WHERE Ma = p_MaTrinhDoDaoTao) THEN
        RETURN QUERY SELECT ('ERROR|MaTrinhDoDaoTao|Mã trình độ đào tạo ' || p_MaTrinhDoDaoTao || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaChucDanhNgheNghiep IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_ChucDanhNgheNghiep WHERE Ma = p_MaChucDanhNgheNghiep) THEN
        RETURN QUERY SELECT ('ERROR|MaChucDanhNgheNghiep|Mã chức danh nghề nghiệp ' || p_MaChucDanhNgheNghiep || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== SAFE DATE CONVERSIONS =====
    BEGIN
        v_NgaySinhDate := TO_DATE(p_NgaySinh, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|NgaySinh|Định dạng ngày sinh không hợp lệ: ''' || p_NgaySinh || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    
    BEGIN
        v_NgayTuyenDungDate := TO_DATE(p_NgayTuyenDung, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|NgayTuyenDung|Định dạng ngày tuyển dụng không hợp lệ: ''' || p_NgayTuyenDung || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    
    -- Optional dates
    IF p_NgayChuyenTrangThai IS NOT NULL AND TRIM(p_NgayChuyenTrangThai) != '' THEN
        BEGIN v_NgayChuyenTrangThaiDate := TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayChuyenTrangThai|Định dạng không hợp lệ: ''' || p_NgayChuyenTrangThai || '''')::VARCHAR(1000), NULL::INT; RETURN;
        END;
    END IF;
    
    IF p_NgayQDTrangThai IS NOT NULL AND TRIM(p_NgayQDTrangThai) != '' THEN
        BEGIN v_NgayQDTrangThaiDate := TO_DATE(p_NgayQDTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayQDTrangThai|Định dạng không hợp lệ: ''' || p_NgayQDTrangThai || '''')::VARCHAR(1000), NULL::INT; RETURN;
        END;
    END IF;
    
    IF p_NgayVaoDang IS NOT NULL AND TRIM(p_NgayVaoDang) != '' THEN
        BEGIN v_NgayVaoDangDate := TO_DATE(p_NgayVaoDang, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayVaoDang|Định dạng không hợp lệ: ''' || p_NgayVaoDang || '''')::VARCHAR(1000), NULL::INT; RETURN;
        END;
    END IF;
    
    IF p_NgayVaoDangChinhThuc IS NOT NULL AND TRIM(p_NgayVaoDangChinhThuc) != '' THEN
        BEGIN v_NgayVaoDangChinhThucDate := TO_DATE(p_NgayVaoDangChinhThuc, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayVaoDangChinhThuc|Định dạng không hợp lệ')::VARCHAR(1000), NULL::INT; RETURN;
        END;
    END IF;
    
    IF p_NgayNhapNgu IS NOT NULL AND TRIM(p_NgayNhapNgu) != '' THEN
        BEGIN v_NgayNhapNguDate := TO_DATE(p_NgayNhapNgu, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayNhapNgu|Định dạng không hợp lệ')::VARCHAR(1000), NULL::INT; RETURN;
        END;
    END IF;
    
    IF p_NgayXuatNgu IS NOT NULL AND TRIM(p_NgayXuatNgu) != '' THEN
        BEGIN v_NgayXuatNguDate := TO_DATE(p_NgayXuatNgu, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayXuatNgu|Định dạng không hợp lệ')::VARCHAR(1000), NULL::INT; RETURN;
        END;
    END IF;
    
    IF p_NgayKetThucTamNghi IS NOT NULL AND TRIM(p_NgayKetThucTamNghi) != '' THEN
        BEGIN v_NgayKetThucTamNghiDate := TO_DATE(p_NgayKetThucTamNghi, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayKetThucTamNghi|Định dạng không hợp lệ')::VARCHAR(1000), NULL::INT; RETURN;
        END;
    END IF;
    
    IF p_GiayPhepTuNgay IS NOT NULL AND TRIM(p_GiayPhepTuNgay) != '' THEN
        BEGIN v_GiayPhepTuNgayDate := TO_DATE(p_GiayPhepTuNgay, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|GiayPhepTuNgay|Định dạng không hợp lệ')::VARCHAR(1000), NULL::INT; RETURN;
        END;
    END IF;
    
    IF p_GiayPhepDenNgay IS NOT NULL AND TRIM(p_GiayPhepDenNgay) != '' THEN
        BEGIN v_GiayPhepDenNgayDate := TO_DATE(p_GiayPhepDenNgay, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|GiayPhepDenNgay|Định dạng không hợp lệ')::VARCHAR(1000), NULL::INT; RETURN;
        END;
    END IF;
    
    -- ===== BOOLEAN CONVERSIONS =====
    v_BacSiChuyenKhoaI := (UPPER(TRIM(COALESCE(p_BacSiChuyenKhoaI, ''))) = 'CÓ');
    v_BacSiChuyenKhoaII := (UPPER(TRIM(COALESCE(p_BacSiChuyenKhoaII, ''))) = 'CÓ');
    v_ChungChiSuPhamGV := (UPPER(TRIM(COALESCE(p_ChungChiSuPhamGV, ''))) = 'CÓ');
    v_LaCongChuc := (UPPER(TRIM(COALESCE(p_LaCongChuc, ''))) = 'CÓ');
    v_LaVienChuc := (UPPER(TRIM(COALESCE(p_LaVienChuc, ''))) = 'CÓ');
    v_CoDayMacLenin := (UPPER(TRIM(COALESCE(p_CoDayMacLenin, ''))) = 'CÓ');
    v_CoDaySuPham := (UPPER(TRIM(COALESCE(p_CoDaySuPham, ''))) = 'CÓ');
    v_DapUngThongTu03 := (UPPER(TRIM(COALESCE(p_DapUngThongTu03, ''))) = 'CÓ');
    v_CoChoLamViecRieng := (UPPER(TRIM(COALESCE(p_CoChoLamViecRieng, ''))) = 'CÓ');
    
    -- ===== UPSERT LOGIC =====
    IF EXISTS (SELECT 1 FROM CanBo WHERE SoCCCD = p_SoCCCD) THEN
        UPDATE CanBo SET
            Ho = p_Ho, Ten = p_Ten, NgaySinh = v_NgaySinhDate,
            MaCanBo = p_MaCanBo, MaGioiTinh = p_MaGioiTinh,
            Email = p_Email, DienThoai = p_DienThoai, SoSoBaoHiem = p_SoSoBaoHiem,
            MaQuocTich = p_MaQuocTich, MaDanToc = p_MaDanToc, MaTonGiao = p_MaTonGiao,
            MaTinhCuTru = p_MaTinhCuTru, MaXaPhuongCuTru = p_MaXaPhuongCuTru,
            MaChucVu = p_MaChucVu, MaChucDanhKhoaHoc = p_MaChucDanhKhoaHoc,
            MaChucDanhNgheNghiep = p_MaChucDanhNgheNghiep, MaChucDanhGiangVien = p_MaChucDanhGiangVien,
            MaChucDanhNghienCuuKH = p_MaChucDanhNghienCuuKH, MaNgach = p_MaNgach,
            MaTrinhDoDaoTao = p_MaTrinhDoDaoTao, MaChuyenMonDaoTao = p_MaChuyenMonDaoTao,
            TenNganhVanBang = p_TenNganhVanBang,
            BacSiChuyenKhoaI = v_BacSiChuyenKhoaI, BacSiChuyenKhoaII = v_BacSiChuyenKhoaII,
            MaNgoaiNgu = p_MaNgoaiNgu, MaKhungNangLucNN = p_MaKhungNangLucNN,
            MaTrinhDoLLCT = p_MaTrinhDoLLCT, MaTrinhDoQLNN = p_MaTrinhDoQLNN, MaTrinhDoTinHoc = p_MaTrinhDoTinHoc,
            ChungChiSuPhamGV = v_ChungChiSuPhamGV,
            MaTrangThaiCanBo = p_MaTrangThaiCanBo,
            NgayChuyenTrangThai = v_NgayChuyenTrangThaiDate, SoQDTrangThai = p_SoQDTrangThai,
            NgayQDTrangThai = v_NgayQDTrangThaiDate, HinhThucChuyenDen = p_HinhThucChuyenDen,
            NgayKetThucTamNghi = v_NgayKetThucTamNghiDate,
            NgayTuyenDung = v_NgayTuyenDungDate, CoQuanCongTac = p_CoQuanCongTac,
            NgayVaoDang = v_NgayVaoDangDate, NgayVaoDangChinhThuc = v_NgayVaoDangChinhThucDate,
            NgayNhapNgu = v_NgayNhapNguDate, NgayXuatNgu = v_NgayXuatNguDate,
            MaHangThuongBinh = p_MaHangThuongBinh, MaHoGiaDinhChinhSach = p_MaHoGiaDinhChinhSach,
            LaCongChuc = v_LaCongChuc, LaVienChuc = v_LaVienChuc,
            CoDayMacLenin = v_CoDayMacLenin, CoDaySuPham = v_CoDaySuPham,
            SoGiayPhepLaoDong = p_SoGiayPhepLaoDong,
            GiayPhepTuNgay = v_GiayPhepTuNgayDate, GiayPhepDenNgay = v_GiayPhepDenNgayDate,
            NganhThamGiaDTTX = p_NganhThamGiaDTTX, ThoiGianHoTroDTTX = p_ThoiGianHoTroDTTX,
            ThoiGianThamGiaDTTXTuan = p_ThoiGianThamGiaDTTXTuan, DiaChiHoTroDTTX = p_DiaChiHoTroDTTX,
            ThamNienCongTac = p_ThamNienCongTac, TenDoanhNghiepThinhGiang = p_TenDoanhNghiepThinhGiang,
            KinhNghiemGiangDay = p_KinhNghiemGiangDay,
            DapUngThongTu03 = v_DapUngThongTu03, CoChoLamViecRieng = v_CoChoLamViecRieng,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE SoCCCD = p_SoCCCD;
        
        SELECT ID INTO v_CanBoID FROM CanBo WHERE SoCCCD = p_SoCCCD;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO CanBo (
            Ho, Ten, NgaySinh, SoCCCD, MaCanBo, MaGioiTinh, Email, DienThoai, SoSoBaoHiem,
            MaQuocTich, MaDanToc, MaTonGiao, MaTinhCuTru, MaXaPhuongCuTru,
            MaChucVu, MaChucDanhKhoaHoc, MaChucDanhNgheNghiep, MaChucDanhGiangVien, MaChucDanhNghienCuuKH, MaNgach,
            MaTrinhDoDaoTao, MaChuyenMonDaoTao, TenNganhVanBang, BacSiChuyenKhoaI, BacSiChuyenKhoaII,
            MaNgoaiNgu, MaKhungNangLucNN, MaTrinhDoLLCT, MaTrinhDoQLNN, MaTrinhDoTinHoc, ChungChiSuPhamGV,
            MaTrangThaiCanBo, NgayChuyenTrangThai, SoQDTrangThai, NgayQDTrangThai, HinhThucChuyenDen, NgayKetThucTamNghi,
            NgayTuyenDung, CoQuanCongTac, NgayVaoDang, NgayVaoDangChinhThuc, NgayNhapNgu, NgayXuatNgu,
            MaHangThuongBinh, MaHoGiaDinhChinhSach, LaCongChuc, LaVienChuc, CoDayMacLenin, CoDaySuPham,
            SoGiayPhepLaoDong, GiayPhepTuNgay, GiayPhepDenNgay, NganhThamGiaDTTX, ThoiGianHoTroDTTX,
            ThoiGianThamGiaDTTXTuan, DiaChiHoTroDTTX, ThamNienCongTac, TenDoanhNghiepThinhGiang,
            KinhNghiemGiangDay, DapUngThongTu03, CoChoLamViecRieng
        ) VALUES (
            p_Ho, p_Ten, v_NgaySinhDate, p_SoCCCD, p_MaCanBo, p_MaGioiTinh, p_Email, p_DienThoai, p_SoSoBaoHiem,
            p_MaQuocTich, p_MaDanToc, p_MaTonGiao, p_MaTinhCuTru, p_MaXaPhuongCuTru,
            p_MaChucVu, p_MaChucDanhKhoaHoc, p_MaChucDanhNgheNghiep, p_MaChucDanhGiangVien, p_MaChucDanhNghienCuuKH, p_MaNgach,
            p_MaTrinhDoDaoTao, p_MaChuyenMonDaoTao, p_TenNganhVanBang, v_BacSiChuyenKhoaI, v_BacSiChuyenKhoaII,
            p_MaNgoaiNgu, p_MaKhungNangLucNN, p_MaTrinhDoLLCT, p_MaTrinhDoQLNN, p_MaTrinhDoTinHoc, v_ChungChiSuPhamGV,
            p_MaTrangThaiCanBo, v_NgayChuyenTrangThaiDate, p_SoQDTrangThai, v_NgayQDTrangThaiDate, p_HinhThucChuyenDen, v_NgayKetThucTamNghiDate,
            v_NgayTuyenDungDate, p_CoQuanCongTac, v_NgayVaoDangDate, v_NgayVaoDangChinhThucDate, v_NgayNhapNguDate, v_NgayXuatNguDate,
            p_MaHangThuongBinh, p_MaHoGiaDinhChinhSach, v_LaCongChuc, v_LaVienChuc, v_CoDayMacLenin, v_CoDaySuPham,
            p_SoGiayPhepLaoDong, v_GiayPhepTuNgayDate, v_GiayPhepDenNgayDate, p_NganhThamGiaDTTX, p_ThoiGianHoTroDTTX,
            p_ThoiGianThamGiaDTTXTuan, p_DiaChiHoTroDTTX, p_ThamNienCongTac, p_TenDoanhNghiepThinhGiang,
            p_KinhNghiemGiangDay, v_DapUngThongTu03, v_CoChoLamViecRieng
        )
        RETURNING ID INTO v_CanBoID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_CanBoID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu (Email, CCCD hoặc MaCanBo đã tồn tại): ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
