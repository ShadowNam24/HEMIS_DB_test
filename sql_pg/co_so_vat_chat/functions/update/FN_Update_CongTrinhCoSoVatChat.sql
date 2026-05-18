-- =============================================
-- Function: FN_Update_CongTrinhCoSoVatChat
-- Mô tả: Cập nhật thông tin công trình cơ sở vật chất theo ID
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Update_CongTrinhCoSoVatChat(
    p_ID INT,
    p_MaCongTrinh VARCHAR(50) DEFAULT NULL,
    p_TenCongTrinh VARCHAR(255) DEFAULT NULL,
    p_MaLoaiCongTrinhCSVC INT DEFAULT NULL,
    p_MaMucDichSuDungCSVC INT DEFAULT NULL,
    p_DoiTuongSuDung VARCHAR(255) DEFAULT NULL,
    p_DienTichSanXayDung DECIMAL(18, 2) DEFAULT NULL,
    p_VonBanDau DECIMAL(18, 2) DEFAULT NULL,
    p_VonDauTu DECIMAL(18, 2) DEFAULT NULL,
    p_MaTinhTrangCSVC INT DEFAULT NULL,
    p_MaHinhThucSoHuu INT DEFAULT NULL,
    p_MaLuaChon_CongTrinhTrongNha INT DEFAULT NULL,
    p_SoPhongOCongVuChoCBGD INT DEFAULT NULL,
    p_SoChoOChoCBGD INT DEFAULT NULL,
    p_NamDuaVaoSuDung INT DEFAULT NULL,
    p_MaTinhTrangSuDung INT DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_DiaChi VARCHAR(255) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    -- Check existence
    IF NOT EXISTS (SELECT 1 FROM CongTrinhCoSoVatChat WHERE ID = p_ID) THEN
        RETURN QUERY SELECT 'NOT_FOUND'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- Validate FK
    IF p_MaLoaiCongTrinhCSVC IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LoaiCongTrinhCSVC WHERE Ma = p_MaLoaiCongTrinhCSVC) THEN
        RETURN QUERY SELECT ('ERROR|MaLoaiCongTrinhCSVC|Mã loại công trình ''' || p_MaLoaiCongTrinhCSVC || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaMucDichSuDungCSVC IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_MucDichSuDungCSVC WHERE Ma = p_MaMucDichSuDungCSVC) THEN
        RETURN QUERY SELECT ('ERROR|MaMucDichSuDungCSVC|Mã mục đích sử dụng ''' || p_MaMucDichSuDungCSVC || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaTinhTrangSuDung IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiSuDungCSVC WHERE Ma = p_MaTinhTrangSuDung) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangSuDung|Mã trạng thái sử dụng ''' || p_MaTinhTrangSuDung || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaTinhTrangCSVC IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TinhTrangCSVC WHERE Ma = p_MaTinhTrangCSVC) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangCSVC|Mã tình trạng CSVC ''' || p_MaTinhTrangCSVC || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaHinhThucSoHuu IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_HinhThucSoHuu WHERE Ma = p_MaHinhThucSoHuu) THEN
        RETURN QUERY SELECT ('ERROR|MaHinhThucSoHuu|Mã hình thức sở hữu ''' || p_MaHinhThucSoHuu || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaLuaChon_CongTrinhTrongNha IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_LuaChon WHERE Ma = p_MaLuaChon_CongTrinhTrongNha) THEN
        RETURN QUERY SELECT ('ERROR|MaLuaChon_CongTrinhTrongNha|Mã lựa chọn ''' || p_MaLuaChon_CongTrinhTrongNha || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    UPDATE CongTrinhCoSoVatChat SET
        MaCongTrinh = COALESCE(p_MaCongTrinh, MaCongTrinh),
        TenCongTrinh = COALESCE(p_TenCongTrinh, TenCongTrinh),
        MaLoaiCongTrinhCSVC = COALESCE(p_MaLoaiCongTrinhCSVC, MaLoaiCongTrinhCSVC),
        MaMucDichSuDungCSVC = COALESCE(p_MaMucDichSuDungCSVC, MaMucDichSuDungCSVC),
        DoiTuongSuDung = COALESCE(p_DoiTuongSuDung, DoiTuongSuDung),
        DienTichSanXayDung = COALESCE(p_DienTichSanXayDung, DienTichSanXayDung),
        NamDuaVaoSuDung = COALESCE(p_NamDuaVaoSuDung, NamDuaVaoSuDung),
        DiaChi = COALESCE(p_DiaChi, DiaChi),
        MaTinhTrangSuDung = COALESCE(p_MaTinhTrangSuDung, MaTinhTrangSuDung),
        NgayChuyenTrangThai = COALESCE(p_NgayChuyenTrangThai, NgayChuyenTrangThai),
        VonBanDau = COALESCE(p_VonBanDau, VonBanDau),
        VonDauTu = COALESCE(p_VonDauTu, VonDauTu),
        MaTinhTrangCSVC = COALESCE(p_MaTinhTrangCSVC, MaTinhTrangCSVC),
        MaHinhThucSoHuu = COALESCE(p_MaHinhThucSoHuu, MaHinhThucSoHuu),
        MaLuaChon_CongTrinhTrongNha = COALESCE(p_MaLuaChon_CongTrinhTrongNha, MaLuaChon_CongTrinhTrongNha),
        SoPhongOCongVuChoCBGD = COALESCE(p_SoPhongOCongVuChoCBGD, SoPhongOCongVuChoCBGD),
        SoChoOChoCBGD = COALESCE(p_SoChoOChoCBGD, SoChoOChoCBGD),
        UpdatedAt = CURRENT_TIMESTAMP
    WHERE ID = p_ID;

    RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), p_ID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
