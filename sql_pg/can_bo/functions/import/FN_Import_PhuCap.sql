-- =============================================
-- Function: FN_Import_PhuCap
-- Mô tả: Import phụ cấp
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_PhuCap(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_MaBacLuong INT,
    p_NgayHuongLuong VARCHAR(10),
    p_PhuCapThuHutNghe DECIMAL(5,2) DEFAULT NULL,
    p_PhuCapThamNien DECIMAL(5,2) DEFAULT NULL,
    p_PhuCapUuDaiNghe DECIMAL(5,2) DEFAULT NULL,
    p_PhuCapChucVu DECIMAL(5,2) DEFAULT NULL,
    p_PhuCapDocHai DECIMAL(5,2) DEFAULT NULL,
    p_PhuCapKhac DECIMAL(5,2) DEFAULT NULL,
    p_PhanTramVuotKhung DECIMAL(5,2) DEFAULT NULL,
    p_MaHeSoLuong INT DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_NgayHuongLuongDate DATE;
    v_ExportResult VARCHAR(20);
    v_PhuCapID INT;
BEGIN
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    SELECT ID, Ho || ' ' || Ten INTO v_CanBoID, v_HoVaTenDB FROM CanBo WHERE SoCCCD = p_SoCCCD;
    IF v_CanBoID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Không tìm thấy cán bộ'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_HoVaTen IS NOT NULL AND v_HoVaTenDB != p_HoVaTen THEN
        RETURN QUERY SELECT 'ERROR|HoVaTen|Họ tên không khớp!'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    BEGIN v_NgayHuongLuongDate := TO_DATE(p_NgayHuongLuong, 'DD/MM/YYYY');
    EXCEPTION WHEN OTHERS THEN RETURN QUERY SELECT 'ERROR|NgayHuongLuong|Định dạng không hợp lệ'::VARCHAR(1000), NULL::INT; RETURN; END;
    
    IF EXISTS (SELECT 1 FROM PhuCap WHERE CanBoID = v_CanBoID) THEN
        UPDATE PhuCap SET
            PhuCapThuHutNghe = p_PhuCapThuHutNghe, PhuCapThamNien = p_PhuCapThamNien,
            PhuCapUuDaiNghe = p_PhuCapUuDaiNghe, PhuCapChucVu = p_PhuCapChucVu,
            PhuCapDocHai = p_PhuCapDocHai, PhuCapKhac = p_PhuCapKhac,
            MaBacLuong = p_MaBacLuong, PhanTramVuotKhung = p_PhanTramVuotKhung,
            MaHeSoLuong = p_MaHeSoLuong, NgayHuongLuong = v_NgayHuongLuongDate,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE CanBoID = v_CanBoID;
        
        SELECT ID INTO v_PhuCapID FROM PhuCap WHERE CanBoID = v_CanBoID;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO PhuCap (CanBoID, PhuCapThuHutNghe, PhuCapThamNien, PhuCapUuDaiNghe, PhuCapChucVu,
            PhuCapDocHai, PhuCapKhac, MaBacLuong, PhanTramVuotKhung, MaHeSoLuong, NgayHuongLuong)
        VALUES (v_CanBoID, p_PhuCapThuHutNghe, p_PhuCapThamNien, p_PhuCapUuDaiNghe, p_PhuCapChucVu,
            p_PhuCapDocHai, p_PhuCapKhac, p_MaBacLuong, p_PhanTramVuotKhung, p_MaHeSoLuong, v_NgayHuongLuongDate)
        RETURNING ID INTO v_PhuCapID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_PhuCapID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
