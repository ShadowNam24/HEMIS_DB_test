-- =============================================
-- Function: FN_Import_ThuVienTrungTamHocLieu
-- Mô tả: Import thông tin thư viện
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_ThuVienTrungTamHocLieu(
    p_MaThuvienVaTrungTamHocLieu VARCHAR(50),
    p_TenThuvienVaTrungTamHocLieu VARCHAR(255),
    p_NamDuaVaoSuDung INT DEFAULT NULL,
    p_DienTich DECIMAL(18, 2) DEFAULT NULL,
    p_DienTichPhongDoc DECIMAL(18, 2) DEFAULT NULL,
    p_SoPhongDoc INT DEFAULT NULL,
    p_SoLuongMayTinh INT DEFAULT NULL,
    p_SoLuongChoNgoiDocSach INT DEFAULT NULL,
    p_SoLuongSach INT DEFAULT NULL,
    p_SoLuongTapChi INT DEFAULT NULL,
    p_SoLuongSachDienTu INT DEFAULT NULL,
    p_SoLuongTapChiDienTu INT DEFAULT NULL,
    p_SoLuongThuVienLienKetTrongNuoc INT DEFAULT NULL,
    p_SoLuongThuVienDienTuLienKetNuocNgoai INT DEFAULT NULL,
    p_MaTinhTrangCSVC INT DEFAULT NULL,
    p_MaHinhThucSoHuu INT DEFAULT NULL,
    p_SoLuongDauSach INT DEFAULT NULL,
    p_SoLuongDauTapChi INT DEFAULT NULL,
    p_SoLuongDauSachDienTu INT DEFAULT NULL,
    p_SoLuongDauTapChiDienTu INT DEFAULT NULL,
    p_MaTinhTrangSuDung INT DEFAULT NULL,
    p_NgayChuyenTrangThai VARCHAR(10) DEFAULT NULL,
    p_SoDauSachDienTuCoTruyCapTrucTuyen INT DEFAULT NULL,
    p_SoDauSachCoBanIn INT DEFAULT NULL,
    p_SoBanSachInCoTheMuonTrucTiep INT DEFAULT NULL,
    p_DiaChi VARCHAR(255) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
    v_ThuVienID INT;
    v_ExportResult VARCHAR(20);
BEGIN
    -- ===== VALIDATE REQUIRED =====
    IF p_MaThuvienVaTrungTamHocLieu IS NULL OR TRIM(p_MaThuvienVaTrungTamHocLieu) = '' THEN
        RETURN QUERY SELECT 'ERROR|MaThuvienVaTrungTamHocLieu|Mã thư viện không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;
    IF p_TenThuvienVaTrungTamHocLieu IS NULL OR TRIM(p_TenThuvienVaTrungTamHocLieu) = '' THEN
        RETURN QUERY SELECT 'ERROR|TenThuvienVaTrungTamHocLieu|Tên thư viện không được để trống'::VARCHAR(1000), NULL::INT;
        RETURN;
    END IF;

    -- ===== VALIDATE FK =====
    IF p_MaTinhTrangSuDung IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TrangThaiSuDungCSVC WHERE Ma = p_MaTinhTrangSuDung) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangSuDung|Mã trạng thái sử dụng ''' || p_MaTinhTrangSuDung || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaTinhTrangCSVC IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_TinhTrangCSVC WHERE Ma = p_MaTinhTrangCSVC) THEN
        RETURN QUERY SELECT ('ERROR|MaTinhTrangCSVC|Mã tình trạng CSVC ''' || p_MaTinhTrangCSVC || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF p_MaHinhThucSoHuu IS NOT NULL AND NOT EXISTS (SELECT 1 FROM DM_HinhThucSoHuu WHERE Ma = p_MaHinhThucSoHuu) THEN
        RETURN QUERY SELECT ('ERROR|MaHinhThucSoHuu|Mã hình thức sở hữu ''' || p_MaHinhThucSoHuu || ''' không tồn tại')::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    -- ===== SAFE DATE CONVERSIONS =====
    IF p_NgayChuyenTrangThai IS NOT NULL AND TRIM(p_NgayChuyenTrangThai) != '' THEN
        BEGIN
            PERFORM TO_DATE(p_NgayChuyenTrangThai, 'DD/MM/YYYY');
        EXCEPTION WHEN OTHERS THEN
            RETURN QUERY SELECT ('ERROR|NgayChuyenTrangThai|Định dạng ngày không hợp lệ. Yêu cầu dd/MM/yyyy')::VARCHAR(1000), NULL::INT;
            RETURN;
        END;
    END IF;

    -- ===== UPSERT =====
    IF EXISTS (SELECT 1 FROM ThuVienTrungTamHocLieu WHERE MaThuvienVaTrungTamHocLieu = p_MaThuvienVaTrungTamHocLieu) THEN
        UPDATE ThuVienTrungTamHocLieu SET
            TenThuvienVaTrungTamHocLieu = COALESCE(p_TenThuvienVaTrungTamHocLieu, TenThuvienVaTrungTamHocLieu),
            NamDuaVaoSuDung = COALESCE(p_NamDuaVaoSuDung, NamDuaVaoSuDung),
            DiaChi = COALESCE(p_DiaChi, DiaChi),
            MaTinhTrangSuDung = COALESCE(p_MaTinhTrangSuDung, MaTinhTrangSuDung),
            NgayChuyenTrangThai = COALESCE(p_NgayChuyenTrangThai, NgayChuyenTrangThai),
            DienTich = COALESCE(p_DienTich, DienTich),
            DienTichPhongDoc = COALESCE(p_DienTichPhongDoc, DienTichPhongDoc),
            SoPhongDoc = COALESCE(p_SoPhongDoc, SoPhongDoc),
            SoLuongMayTinh = COALESCE(p_SoLuongMayTinh, SoLuongMayTinh),
            SoLuongChoNgoiDocSach = COALESCE(p_SoLuongChoNgoiDocSach, SoLuongChoNgoiDocSach),
            MaTinhTrangCSVC = COALESCE(p_MaTinhTrangCSVC, MaTinhTrangCSVC),
            MaHinhThucSoHuu = COALESCE(p_MaHinhThucSoHuu, MaHinhThucSoHuu),
            SoLuongSach = COALESCE(p_SoLuongSach, SoLuongSach),
            SoLuongTapChi = COALESCE(p_SoLuongTapChi, SoLuongTapChi),
            SoLuongSachDienTu = COALESCE(p_SoLuongSachDienTu, SoLuongSachDienTu),
            SoLuongTapChiDienTu = COALESCE(p_SoLuongTapChiDienTu, SoLuongTapChiDienTu),
            SoLuongThuVienLienKetTrongNuoc = COALESCE(p_SoLuongThuVienLienKetTrongNuoc, SoLuongThuVienLienKetTrongNuoc),
            SoLuongThuVienDienTuLienKetNuocNgoai = COALESCE(p_SoLuongThuVienDienTuLienKetNuocNgoai, SoLuongThuVienDienTuLienKetNuocNgoai),
            SoLuongDauSach = COALESCE(p_SoLuongDauSach, SoLuongDauSach),
            SoLuongDauTapChi = COALESCE(p_SoLuongDauTapChi, SoLuongDauTapChi),
            SoLuongDauSachDienTu = COALESCE(p_SoLuongDauSachDienTu, SoLuongDauSachDienTu),
            SoLuongDauTapChiDienTu = COALESCE(p_SoLuongDauTapChiDienTu, SoLuongDauTapChiDienTu),
            SoDauSachDienTuCoTruyCapTrucTuyen = COALESCE(p_SoDauSachDienTuCoTruyCapTrucTuyen, SoDauSachDienTuCoTruyCapTrucTuyen),
            SoDauSachCoBanIn = COALESCE(p_SoDauSachCoBanIn, SoDauSachCoBanIn),
            SoBanSachInCoTheMuonTrucTiep = COALESCE(p_SoBanSachInCoTheMuonTrucTiep, SoBanSachInCoTheMuonTrucTiep),
            UpdatedAt = CURRENT_TIMESTAMP
        WHERE MaThuvienVaTrungTamHocLieu = p_MaThuvienVaTrungTamHocLieu;
        
        SELECT ID INTO v_ThuVienID FROM ThuVienTrungTamHocLieu WHERE MaThuvienVaTrungTamHocLieu = p_MaThuvienVaTrungTamHocLieu;
        v_ExportResult := 'UPDATED';
    ELSE
        INSERT INTO ThuVienTrungTamHocLieu (
            MaThuvienVaTrungTamHocLieu, TenThuvienVaTrungTamHocLieu, NamDuaVaoSuDung, DiaChi,
            MaTinhTrangSuDung, NgayChuyenTrangThai, DienTich, DienTichPhongDoc,
            SoPhongDoc, SoLuongMayTinh, SoLuongChoNgoiDocSach, MaTinhTrangCSVC,
            MaHinhThucSoHuu, SoLuongSach, SoLuongTapChi, SoLuongSachDienTu,
            SoLuongTapChiDienTu, SoLuongThuVienLienKetTrongNuoc, SoLuongThuVienDienTuLienKetNuocNgoai,
            SoLuongDauSach, SoLuongDauTapChi, SoLuongDauSachDienTu, SoLuongDauTapChiDienTu,
            SoDauSachDienTuCoTruyCapTrucTuyen, SoDauSachCoBanIn, SoBanSachInCoTheMuonTrucTiep
        ) VALUES (
            p_MaThuvienVaTrungTamHocLieu, p_TenThuvienVaTrungTamHocLieu, p_NamDuaVaoSuDung, p_DiaChi,
            p_MaTinhTrangSuDung, p_NgayChuyenTrangThai, p_DienTich, p_DienTichPhongDoc,
            p_SoPhongDoc, p_SoLuongMayTinh, p_SoLuongChoNgoiDocSach, p_MaTinhTrangCSVC,
            p_MaHinhThucSoHuu, p_SoLuongSach, p_SoLuongTapChi, p_SoLuongSachDienTu,
            p_SoLuongTapChiDienTu, p_SoLuongThuVienLienKetTrongNuoc, p_SoLuongThuVienDienTuLienKetNuocNgoai,
            p_SoLuongDauSach, p_SoLuongDauTapChi, p_SoLuongDauSachDienTu, p_SoLuongDauTapChiDienTu,
            p_SoDauSachDienTuCoTruyCapTrucTuyen, p_SoDauSachCoBanIn, p_SoBanSachInCoTheMuonTrucTiep
        )
        RETURNING ID INTO v_ThuVienID;
        v_ExportResult := 'INSERTED';
    END IF;

    RETURN QUERY SELECT v_ExportResult::VARCHAR(1000), v_ThuVienID;
EXCEPTION
    WHEN unique_violation THEN RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END;
$$ LANGUAGE plpgsql;
