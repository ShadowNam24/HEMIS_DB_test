-- =============================================
-- Function: FN_Delete_ChuongTrinhDaoTao
-- Mô tả: Xóa thông tin chương trình đào tạo theo ID
-- PostgreSQL Version
-- =============================================
CREATE OR REPLACE FUNCTION FN_Delete_ChuongTrinhDaoTao(p_ID INT)
RETURNS TABLE(Result VARCHAR(1000), ID INT) AS $$
#variable_conflict use_column
BEGIN
    IF p_ID IS NULL THEN
        RETURN QUERY SELECT 'ERROR|ID|ID is required'::VARCHAR(1000), NULL::INT; RETURN;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM ChuongTrinhDaoTao WHERE ChuongTrinhDaoTao.ID = p_ID) THEN
        RETURN QUERY SELECT ('ERROR|ID|Not found '||p_ID)::VARCHAR(1000), NULL::INT; RETURN;
    END IF;

    DELETE FROM GiaHan WHERE GiaHan.ChuongTrinhDaoTaoID = p_ID;
    DELETE FROM QuyetDinhCapPhep WHERE QuyetDinhCapPhep.ChuongTrinhDaoTaoID = p_ID;
    DELETE FROM ThongTinKiemDinh_CTDT WHERE ThongTinKiemDinh_CTDT.ChuongTrinhDaoTaoID = p_ID;
    DELETE FROM NamApDung WHERE NamApDung.ChuongTrinhDaoTaoID = p_ID;
    DELETE FROM NgonNguGiangDay WHERE NgonNguGiangDay.ChuongTrinhDaoTaoID = p_ID;
    DELETE FROM ChuongTrinhDaoTao WHERE ChuongTrinhDaoTao.ID = p_ID;
    RETURN QUERY SELECT 'DELETED'::VARCHAR(1000), p_ID;
EXCEPTION WHEN OTHERS THEN
    RETURN QUERY SELECT ('ERROR|system|'||SQLERRM)::VARCHAR(1000), NULL::INT; 
END;
$$ LANGUAGE plpgsql;
