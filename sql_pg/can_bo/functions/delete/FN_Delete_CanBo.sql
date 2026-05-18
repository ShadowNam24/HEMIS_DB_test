-- =============================================
-- Function: FN_Delete_CanBo
-- Mô tả: Xóa thông tin cán bộ và tất cả dữ liệu liên quan theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Delete_CanBo(
    p_CanBoID INT
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF NOT EXISTS (SELECT 1 FROM CanBo WHERE ID = p_CanBoID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    DELETE FROM BoiDuongTapHuan WHERE CanBoID = p_CanBoID;
    DELETE FROM ChucDanhKhoaHocCanBo WHERE CanBoID = p_CanBoID;
    DELETE FROM DanhGiaXepLoai WHERE CanBoID = p_CanBoID;
    DELETE FROM DienBienLuong WHERE CanBoID = p_CanBoID;
    DELETE FROM DoiTuongChinhSachCanBo WHERE CanBoID = p_CanBoID;
    DELETE FROM DonViCongTac WHERE CanBoID = p_CanBoID;
    DELETE FROM DonViThinhGiang WHERE CanBoID = p_CanBoID;
    DELETE FROM GiangVienNuocNgoai WHERE CanBoID = p_CanBoID;
    DELETE FROM GiaoVienQPAN WHERE CanBoID = p_CanBoID;
    DELETE FROM HopDongLaoDong WHERE CanBoID = p_CanBoID;
    DELETE FROM HopDongThinhGiang WHERE CanBoID = p_CanBoID;
    DELETE FROM HuongDanHocVien WHERE CanBoID = p_CanBoID;
    DELETE FROM KhenThuongCanBo WHERE CanBoID = p_CanBoID;
    DELETE FROM KyLuatCanBo WHERE CanBoID = p_CanBoID;
    DELETE FROM LinhVucNghienCuuCanBo WHERE CanBoID = p_CanBoID;
    DELETE FROM NganhDungTenGiangDay WHERE CanBoID = p_CanBoID;
    DELETE FROM NganhGiangDay WHERE CanBoID = p_CanBoID;
    DELETE FROM PhuCap WHERE CanBoID = p_CanBoID;
    DELETE FROM QuaTrinhCongTac WHERE CanBoID = p_CanBoID;
    DELETE FROM QuaTrinhDaoTao WHERE CanBoID = p_CanBoID;
    DELETE FROM TrinhDoTiengDanToc WHERE CanBoID = p_CanBoID;

    DELETE FROM CanBo WHERE ID = p_CanBoID;

    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_CanBoID;
EXCEPTION
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
