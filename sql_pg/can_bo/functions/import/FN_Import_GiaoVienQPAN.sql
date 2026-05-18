-- =============================================
-- Function: FN_Import_GiaoVienQPAN
-- Mô tả: Import thông tin giáo viên QPAN
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_GiaoVienQPAN(
    p_HoVaTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_NamBatDauBietPhai INT,
    p_MaLoaiGVQuocPhong INT,
    p_SoNamBietPhai INT DEFAULT NULL,
    p_MaDaoTaoGDQPAN INT DEFAULT NULL,
    p_MaQuanHam VARCHAR(10) DEFAULT NULL,
    p_SoTruongCongTac VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_CanBoID INT;
    v_HoVaTenDB VARCHAR(200);
    v_ExportResult VARCHAR(20);
    v_GiaoVienQPANID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: CanBo =====
    SELECT ID, Ho || ' ' || Ten INTO v_CanBoID, v_HoVaTenDB FROM CanBo WHERE SoCCCD = p_SoCCCD;
    IF v_CanBoID IS NULL THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Không tìm thấy cán bộ với CCCD: ''' || p_SoCCCD || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE: Đối chiếu họ tên =====
    IF p_HoVaTen IS NOT NULL AND v_HoVaTenDB != p_HoVaTen THEN
        RETURN QUERY SELECT ('ERROR|HoVaTen|Họ tên không khớp! CCCD ' || p_SoCCCD || ' có họ tên "' || v_HoVaTenDB || '"')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FKs =====
    IF p_MaLoaiGVQuocPhong IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LoaiGiangVienQuocPhong WHERE Ma = p_MaLoaiGVQuocPhong) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiGVQuocPhong|Mã loại GV quốc phòng ' || p_MaLoaiGVQuocPhong || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaDaoTaoGDQPAN IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_DaoTaoGDQPAN WHERE Ma = p_MaDaoTaoGDQPAN) THEN
        RETURN QUERY SELECT ('ERROR|MaDaoTaoGDQPAN|Mã đào tạo GDQPAN ' || p_MaDaoTaoGDQPAN || ' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    IF p_MaQuanHam IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_QuanHam WHERE Ma = p_MaQuanHam) THEN
        RETURN QUERY SELECT ('ERROR|MaQuanHam|Mã quân hàm ''' || p_MaQuanHam || ''' không tồn tại')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT (1 cán bộ chỉ có 1 record) =====
    IF EXISTS (SELECT 1 FROM GiaoVienQPAN WHERE CanBoID = v_CanBoID) THEN
        UPDATE GiaoVienQPAN SET
            NamBatDauBietPhai = p_NamBatDauBietPhai, SoNamBietPhai = p_SoNamBietPhai,
            MaLoaiGVQuocPhong = p_MaLoaiGVQuocPhong, MaDaoTaoGDQPAN = p_MaDaoTaoGDQPAN,
            MaQuanHam = p_MaQuanHam, SoTruongCongTac = p_SoTruongCongTac,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE CanBoID = v_CanBoID;
        
        SELECT ID INTO v_GiaoVienQPANID FROM GiaoVienQPAN WHERE CanBoID = v_CanBoID;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO GiaoVienQPAN (CanBoID, NamBatDauBietPhai, SoNamBietPhai, MaLoaiGVQuocPhong, MaDaoTaoGDQPAN, MaQuanHam, SoTruongCongTac)
        VALUES (v_CanBoID, p_NamBatDauBietPhai, p_SoNamBietPhai, p_MaLoaiGVQuocPhong, p_MaDaoTaoGDQPAN, p_MaQuanHam, p_SoTruongCongTac)
        RETURNING ID INTO v_GiaoVienQPANID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_GiaoVienQPANID;
EXCEPTION
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
