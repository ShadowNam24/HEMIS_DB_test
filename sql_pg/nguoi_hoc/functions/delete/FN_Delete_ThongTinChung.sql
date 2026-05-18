-- =============================================
-- Function: FN_Delete_ThongTinChung
-- Mô tả: Xóa thông tin người học theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_ThongTinChung(
    p_NguoiHocID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM NguoiHoc WHERE ID = p_NguoiHocID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM HocTapSinhVien WHERE HocTapSinhVien.NguoiHocID = p_NguoiHocID;
    DELETE FROM HocTapHocVien WHERE HocTapHocVien.NguoiHocID = p_NguoiHocID;
    DELETE FROM HocTapNghienCuuSinh WHERE HocTapNghienCuuSinh.NguoiHocID = p_NguoiHocID;
    DELETE FROM GiaoDucTheChat WHERE GiaoDucTheChat.NguoiHocID = p_NguoiHocID;
    DELETE FROM ViPham WHERE ViPham.NguoiHocID = p_NguoiHocID;
    DELETE FROM HocBong WHERE HocBong.NguoiHocID = p_NguoiHocID;
    DELETE FROM ViecLamSauTotNghiep WHERE ViecLamSauTotNghiep.NguoiHocID = p_NguoiHocID;
    DELETE FROM KhenThuong WHERE KhenThuong.NguoiHocID = p_NguoiHocID;
    DELETE FROM KyLuat WHERE KyLuat.NguoiHocID = p_NguoiHocID;
    DELETE FROM VayTinDung WHERE VayTinDung.NguoiHocID = p_NguoiHocID;

    DELETE FROM NguoiHoc WHERE ID = p_NguoiHocID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_NguoiHocID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
