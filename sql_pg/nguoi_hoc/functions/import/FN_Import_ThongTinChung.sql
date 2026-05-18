-- =============================================
-- Function: FN_Import_ThongTinChung
-- Mô tả: Import thông tin chung người học
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ThongTinChung(
    p_HoVaTen VARCHAR(200),
    p_NgaySinh VARCHAR(10),
    p_MaGioiTinh VARCHAR(2),                   -- Mã giới tính từ DM_GioiTinh
    p_SoCCCD VARCHAR(20),                      -- CCCD/Hộ chiếu (bắt buộc, unique)
    p_MaQuocTich VARCHAR(10),                  -- Mã quốc tịch từ DM_QuocTich
    p_MaDanToc INT,                            -- Mã dân tộc từ DM_DanToc
    p_Email VARCHAR(100) DEFAULT NULL,
    p_DienThoai VARCHAR(20) DEFAULT NULL,
    p_SoSoBaoHiem VARCHAR(50) DEFAULT NULL,
    p_MaTonGiao VARCHAR(2) DEFAULT NULL,       -- Mã tôn giáo từ DM_TonGiao
    p_MaLoaiKhuyetTat VARCHAR(2) DEFAULT NULL, -- Mã loại khuyết tật từ DM_LoaiKhuyetTat
    p_MaTinhThuongTru INT DEFAULT NULL,        -- ID tỉnh/thành phố từ DM_TinhThanhPho
    p_MaXaPhuongThuongTru INT DEFAULT NULL,    -- ID xã/phường từ DM_XaPhuong
    p_NoiSinh VARCHAR(500) DEFAULT NULL,
    p_QueQuan VARCHAR(500) DEFAULT NULL,
    p_NgayVaoDoan VARCHAR(10) DEFAULT NULL,
    p_NgayVaoDang VARCHAR(10) DEFAULT NULL,
    p_NgayVaoDangChinhThuc VARCHAR(10) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NgaySinhDate DATE;
    v_NgayVaoDoanDate DATE := NULL;
    v_NgayVaoDangDate DATE := NULL;
    v_NgayVaoDangChinhThucDate DATE := NULL;
    v_NguoiHocID INT;
    v_Result VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED FIELDS =====
    IF p_HoVaTen IS NULL OR TRIM(p_HoVaTen) = '' THEN
        RETURN QUERY SELECT 'ERROR|HoVaTen|Họ và tên không được để trống'::VARCHAR(1000), NULL::INT;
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
    
    -- ===== VALIDATE FK: MaGioiTinh =====
    IF p_MaGioiTinh IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_GioiTinh WHERE Ma = p_MaGioiTinh) THEN
            RETURN QUERY SELECT ('ERROR|MaGioiTinh|Mã giới tính ''' || p_MaGioiTinh || ''' không tồn tại trong DM_GioiTinh')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== VALIDATE FK: MaQuocTich =====
    IF p_MaQuocTich IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_QuocTich WHERE Ma = p_MaQuocTich) THEN
            RETURN QUERY SELECT ('ERROR|MaQuocTich|Mã quốc tịch ''' || p_MaQuocTich || ''' không tồn tại trong DM_QuocTich')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== VALIDATE FK: MaDanToc =====
    IF p_MaDanToc IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_DanToc WHERE Ma = p_MaDanToc) THEN
            RETURN QUERY SELECT ('ERROR|MaDanToc|Mã dân tộc ' || p_MaDanToc || ' không tồn tại trong DM_DanToc')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== VALIDATE FK: MaTonGiao (optional) =====
    IF p_MaTonGiao IS NOT NULL AND TRIM(p_MaTonGiao) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM DM_TonGiao WHERE Ma = p_MaTonGiao) THEN
            RETURN QUERY SELECT ('ERROR|MaTonGiao|Mã tôn giáo ''' || p_MaTonGiao || ''' không tồn tại trong DM_TonGiao')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== VALIDATE FK: MaLoaiKhuyetTat (optional) =====
    IF p_MaLoaiKhuyetTat IS NOT NULL AND TRIM(p_MaLoaiKhuyetTat) != '' THEN
        IF NOT EXISTS (SELECT 1 FROM DM_LoaiKhuyetTat WHERE Ma = p_MaLoaiKhuyetTat) THEN
            RETURN QUERY SELECT ('ERROR|MaLoaiKhuyetTat|Mã loại khuyết tật ''' || p_MaLoaiKhuyetTat || ''' không tồn tại trong DM_LoaiKhuyetTat')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== VALIDATE FK: MaTinhThuongTru (optional) =====
    IF p_MaTinhThuongTru IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_TinhThanhPho WHERE ID = p_MaTinhThuongTru) THEN
            RETURN QUERY SELECT ('ERROR|MaTinhThuongTru|ID tỉnh/thành phố ' || p_MaTinhThuongTru || ' không tồn tại trong DM_TinhThanhPho')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== VALIDATE FK: MaXaPhuongThuongTru (optional) =====
    IF p_MaXaPhuongThuongTru IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_XaPhuong WHERE ID = p_MaXaPhuongThuongTru) THEN
            RETURN QUERY SELECT ('ERROR|MaXaPhuongThuongTru|ID xã/phường ' || p_MaXaPhuongThuongTru || ' không tồn tại trong DM_XaPhuong')::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;

    -- ===== VALIDATE VALIDITY: MaXaPhuongThuongTru must belong to MaTinhThuongTru =====
    IF p_MaTinhThuongTru IS NOT NULL AND p_MaXaPhuongThuongTru IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM DM_XaPhuong WHERE ID = p_MaXaPhuongThuongTru AND TinhThanhPhoID = p_MaTinhThuongTru) THEN
            RETURN QUERY SELECT ('ERROR|MaXaPhuongThuongTru|Xã/phường ' || p_MaXaPhuongThuongTru || ' không thuộc tỉnh/thành phố ' || p_MaTinhThuongTru)::VARCHAR(1000), NULL::INT;
            RETURN;
        END IF;
    END IF;
    
    -- ===== SAFE DATE CONVERSION =====
    BEGIN
        v_NgaySinhDate := TO_DATE(p_NgaySinh, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|NgaySinh|Định dạng ngày sinh không hợp lệ: ''' || p_NgaySinh || '''. Yêu cầu: dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
        RETURN;
    END;
    
    IF p_NgayVaoDoan IS NOT NULL AND TRIM(p_NgayVaoDoan) != '' THEN
        BEGIN
            v_NgayVaoDoanDate := TO_DATE(p_NgayVaoDoan, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayVaoDoan|Định dạng ngày vào Đoàn không hợp lệ: ''' || p_NgayVaoDoan || '''. Yêu cầu: dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayVaoDang IS NOT NULL AND TRIM(p_NgayVaoDang) != '' THEN
        BEGIN
            v_NgayVaoDangDate := TO_DATE(p_NgayVaoDang, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayVaoDang|Định dạng ngày vào Đảng không hợp lệ: ''' || p_NgayVaoDang || '''. Yêu cầu: dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    IF p_NgayVaoDangChinhThuc IS NOT NULL AND TRIM(p_NgayVaoDangChinhThuc) != '' THEN
        BEGIN
            v_NgayVaoDangChinhThucDate := TO_DATE(p_NgayVaoDangChinhThuc, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayVaoDangChinhThuc|Định dạng ngày vào Đảng chính thức không hợp lệ: ''' || p_NgayVaoDangChinhThuc || '''. Yêu cầu: dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;
    
    -- ===== UPSERT LOGIC =====
    IF EXISTS (SELECT 1 FROM NguoiHoc WHERE SoCCCD = p_SoCCCD) THEN
        UPDATE NguoiHoc SET
            HoVaTen = p_HoVaTen,
            NgaySinh = v_NgaySinhDate,
            MaGioiTinh = p_MaGioiTinh,
            Email = p_Email,
            DienThoai = p_DienThoai,
            SoSoBaoHiem = p_SoSoBaoHiem,
            MaQuocTich = p_MaQuocTich,
            MaDanToc = p_MaDanToc,
            MaTonGiao = p_MaTonGiao,
            MaLoaiKhuyetTat = p_MaLoaiKhuyetTat,
            MaTinhThuongTru = p_MaTinhThuongTru,
            MaXaPhuongThuongTru = p_MaXaPhuongThuongTru,
            NoiSinh = p_NoiSinh,
            QueQuan = p_QueQuan,
            NgayVaoDoan = v_NgayVaoDoanDate,
            NgayVaoDang = v_NgayVaoDangDate,
            NgayVaoDangChinhThuc = v_NgayVaoDangChinhThucDate,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE SoCCCD = p_SoCCCD;
        
        SELECT ID INTO v_NguoiHocID FROM NguoiHoc WHERE SoCCCD = p_SoCCCD;
        v_Result := 'UPDATED';
    ELSE
        INSERT INTO NguoiHoc (
            HoVaTen, NgaySinh, MaGioiTinh, Email, DienThoai, SoCCCD,
            SoSoBaoHiem, MaQuocTich, MaDanToc, MaTonGiao,
            MaLoaiKhuyetTat, MaTinhThuongTru,
            MaXaPhuongThuongTru, NoiSinh, QueQuan, NgayVaoDoan,
            NgayVaoDang, NgayVaoDangChinhThuc
        ) VALUES (
            p_HoVaTen, v_NgaySinhDate, p_MaGioiTinh, p_Email, p_DienThoai, p_SoCCCD,
            p_SoSoBaoHiem, p_MaQuocTich, p_MaDanToc, p_MaTonGiao,
            p_MaLoaiKhuyetTat, p_MaTinhThuongTru,
            p_MaXaPhuongThuongTru, p_NoiSinh, p_QueQuan, v_NgayVaoDoanDate,
            v_NgayVaoDangDate, v_NgayVaoDangChinhThucDate
        )
        RETURNING ID INTO v_NguoiHocID;
        v_Result := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_Result::VARCHAR(1000), v_NguoiHocID;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu (Email hoặc CCCD đã tồn tại): ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
