-- =============================================
-- Function: FN_Import_TaiSanTriTue
-- Mô tả: Import tai sản trí tuệ
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE FUNCTION FN_Import_TaiSanTriTue(
	p_MaGiaiPhapSangChe VARCHAR(36),
	p_TenTaiSanTriTue VARCHAR(255),
	p_MaNhiemVuKHCN VARCHAR(36) DEFAULT NULL,
	p_ToChucCapBangGiayChungNhan VARCHAR(255) DEFAULT NULL,
	p_MaLoaiTaiSanTriTue VARCHAR(50) DEFAULT NULL,
	p_NamDuocCapBang INT DEFAULT NULL,
	p_ToChucCapBang VARCHAR(255) DEFAULT NULL,
	p_SoBang VARCHAR(50) DEFAULT NULL,
	p_NgayCap VARCHAR(10) DEFAULT NULL,
	p_QuyetDinhCapBang VARCHAR(255) DEFAULT NULL,
	p_CongBoBang VARCHAR(255) DEFAULT NULL,
	p_SoDon VARCHAR(50) DEFAULT NULL,
	p_NgayNopDon VARCHAR(10) DEFAULT NULL,
	p_NamDuocChapNhanDonHopLe INT DEFAULT NULL,
	p_IPC VARCHAR(50) DEFAULT NULL,
	p_ChuSoHuu VARCHAR(255) DEFAULT NULL,
	p_TacGiaSangChe VARCHAR(255) DEFAULT NULL,
	p_TomTatNoiDung TEXT DEFAULT NULL,
	p_NguoiChuTri VARCHAR(255) DEFAULT NULL
)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
DECLARE
	v_ID INT;
	v_NgayCap DATE;
	v_NgayNopDon DATE;
BEGIN
	IF p_MaGiaiPhapSangChe IS NULL OR TRIM(p_MaGiaiPhapSangChe) = '' THEN
		RETURN QUERY SELECT 'ERROR|MaGiaiPhapSangChe|Mã giải pháp không được để trống'::VARCHAR(1000), NULL::INT;
		RETURN;
	END IF;
	IF p_TenTaiSanTriTue IS NULL OR TRIM(p_TenTaiSanTriTue) = '' THEN
		RETURN QUERY SELECT 'ERROR|TenTaiSanTriTue|Tên tài sản trí tuệ không được để trống'::VARCHAR(1000), NULL::INT;
		RETURN;
	END IF;

	IF p_MaNhiemVuKHCN IS NOT NULL AND TRIM(p_MaNhiemVuKHCN) != '' THEN
		IF NOT EXISTS(SELECT 1 FROM NhiemVuKHCN WHERE MaNhiemVu = p_MaNhiemVuKHCN) THEN
			RETURN QUERY SELECT 'ERROR|MaNhiemVuKHCN|Mã nhiệm vụ không tồn tại'::VARCHAR(1000), NULL::INT;
			RETURN;
		END IF;
	END IF;
	IF p_MaLoaiTaiSanTriTue IS NOT NULL AND TRIM(p_MaLoaiTaiSanTriTue) != '' THEN
		IF NOT EXISTS(SELECT 1 FROM DM_LoaiTaiSanTriTue WHERE Ma = p_MaLoaiTaiSanTriTue) THEN
			RETURN QUERY SELECT 'ERROR|MaLoaiTaiSanTriTue|Mã loại tài sản trí tuệ không tồn tại'::VARCHAR(1000), NULL::INT;
			RETURN;
		END IF;
	END IF;

	IF p_NgayCap IS NOT NULL AND TRIM(p_NgayCap) != '' THEN
		BEGIN
			v_NgayCap := TO_DATE(TRIM(p_NgayCap), 'DD/MM/YYYY');
		EXCEPTION WHEN OTHERS THEN
			RETURN QUERY SELECT 'ERROR|NgayCap|Định dạng ngày không hợp lệ. Vui lòng nhập DD/MM/YYYY'::VARCHAR(1000), NULL::INT;
			RETURN;
		END;
	END IF;
	IF p_NgayNopDon IS NOT NULL AND TRIM(p_NgayNopDon) != '' THEN
		BEGIN
			v_NgayNopDon := TO_DATE(TRIM(p_NgayNopDon), 'DD/MM/YYYY');
		EXCEPTION WHEN OTHERS THEN
			RETURN QUERY SELECT 'ERROR|NgayNopDon|Định dạng ngày không hợp lệ. Vui lòng nhập DD/MM/YYYY'::VARCHAR(1000), NULL::INT;
			RETURN;
		END;
	END IF;
	-- ===== UPSERT =====
	IF EXISTS (SELECT 1 FROM TaiSanTriTue WHERE MaGiaiPhapSangChe = p_MaGiaiPhapSangChe) THEN
		UPDATE TaiSanTriTue SET
			MaNhiemVuKHCN = p_MaNhiemVuKHCN,
			TenTaiSanTriTue = p_TenTaiSanTriTue,
			ToChucCapBangGiayChungNhan = p_ToChucCapBangGiayChungNhan,
			MaLoaiTaiSanTriTue = p_MaLoaiTaiSanTriTue,
			NamDuocCapBang = p_NamDuocCapBang,
			ToChucCapBang = p_ToChucCapBang,
			SoBang = p_SoBang,
			NgayCap = v_NgayCap,
			QuyetDinhCapBang = p_QuyetDinhCapBang,
			CongBoBang = p_CongBoBang,
			SoDon = p_SoDon,
			NgayNopDon = v_NgayNopDon,
			NamDuocChapNhanDonHopLe = p_NamDuocChapNhanDonHopLe,
			IPC = p_IPC,
			ChuSoHuu = p_ChuSoHuu,
			TacGiaSangChe = p_TacGiaSangChe,
			TomTatNoiDung = p_TomTatNoiDung,
			NguoiChuTri = p_NguoiChuTri,
			UpdatedAt = CURRENT_TIMESTAMP
		WHERE MaGiaiPhapSangChe = p_MaGiaiPhapSangChe
		RETURNING ID INTO v_ID;

		RETURN QUERY SELECT 'UPDATED'::VARCHAR(1000), v_ID;
	ELSE
		INSERT INTO TaiSanTriTue(
			MaGiaiPhapSangChe, MaNhiemVuKHCN, TenTaiSanTriTue, ToChucCapBangGiayChungNhan, MaLoaiTaiSanTriTue,
			NamDuocCapBang, ToChucCapBang, SoBang, NgayCap, QuyetDinhCapBang, CongBoBang,
			SoDon, NgayNopDon, NamDuocChapNhanDonHopLe, IPC, ChuSoHuu, TacGiaSangChe, TomTatNoiDung, NguoiChuTri
		) VALUES (
			p_MaGiaiPhapSangChe, p_MaNhiemVuKHCN, p_TenTaiSanTriTue, p_ToChucCapBangGiayChungNhan, p_MaLoaiTaiSanTriTue,
			p_NamDuocCapBang, p_ToChucCapBang, p_SoBang, v_NgayCap, p_QuyetDinhCapBang, p_CongBoBang,
			p_SoDon, v_NgayNopDon, p_NamDuocChapNhanDonHopLe, p_IPC, p_ChuSoHuu, p_TacGiaSangChe, p_TomTatNoiDung, p_NguoiChuTri
		) RETURNING ID INTO v_ID;

		RETURN QUERY SELECT 'INSERTED'::VARCHAR(1000), v_ID;
	END IF;
EXCEPTION
    WHEN unique_violation THEN
        RETURN QUERY SELECT ('ERROR|unique_violation|Trùng lặp dữ liệu: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN foreign_key_violation THEN
        RETURN QUERY SELECT ('ERROR|foreign_key|Vi phạm khóa ngoại: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
    WHEN OTHERS THEN
        RETURN QUERY SELECT ('ERROR|system|Lỗi hệ thống: ' || SQLERRM)::VARCHAR(1000), NULL::INT;
END; $$ LANGUAGE plpgsql;
