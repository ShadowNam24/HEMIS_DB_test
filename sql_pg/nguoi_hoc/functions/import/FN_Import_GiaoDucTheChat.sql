-- =============================================
-- Function: FN_Import_GiaoDucTheChat
-- Mô tả: Import kết quả giáo dục thể chất
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_GiaoDucTheChat(
    p_HoTen VARCHAR(200),
    p_SoCCCD VARCHAR(20),
    p_KetQuaHocTap VARCHAR(500) DEFAULT NULL,
    p_TieuChuanDanhGiaXepLoai VARCHAR(500) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_NguoiHocID INT;
    v_HoTenDB VARCHAR(200);
    v_ExportResult VARCHAR(20);
    v_GiaoDucTheChatID INT;
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_SoCCCD IS NULL OR TRIM(p_SoCCCD) = '' THEN
        RETURN QUERY SELECT 'ERROR|SoCCCD|Số CCCD không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE FK: NguoiHoc =====
    SELECT ID, HoVaTen INTO v_NguoiHocID, v_HoTenDB FROM NguoiHoc WHERE SoCCCD = p_SoCCCD;
    IF v_NguoiHocID IS NULL THEN
        RETURN QUERY SELECT ('ERROR|SoCCCD|Không tìm thấy người học với CCCD: ''' || p_SoCCCD || '''')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== VALIDATE: Đối chiếu họ tên =====
    IF p_HoTen IS NOT NULL AND v_HoTenDB != p_HoTen THEN
        RETURN QUERY SELECT ('ERROR|HoTen|Họ tên không khớp! CCCD ' || p_SoCCCD || ' có họ tên "' || v_HoTenDB || '" trong hệ thống, nhưng file Excel ghi "' || p_HoTen || '"')::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    
    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM GiaoDucTheChat WHERE NguoiHocID = v_NguoiHocID) THEN
        UPDATE GiaoDucTheChat SET
            KetQuaHocTap = p_KetQuaHocTap,
            TieuChuanDanhGiaXepLoai = p_TieuChuanDanhGiaXepLoai,
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE NguoiHocID = v_NguoiHocID;
        
        SELECT ID INTO v_GiaoDucTheChatID FROM GiaoDucTheChat WHERE NguoiHocID = v_NguoiHocID;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO GiaoDucTheChat (NguoiHocID, KetQuaHocTap, TieuChuanDanhGiaXepLoai)
        VALUES (v_NguoiHocID, p_KetQuaHocTap, p_TieuChuanDanhGiaXepLoai)
        RETURNING ID INTO v_GiaoDucTheChatID;
        v_ExportResult := 'INSERTED';
    END IF;
    
    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_GiaoDucTheChatID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
