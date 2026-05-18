-- =============================================
-- View: V_ChucDanhKhoaHocCanBo
-- Mô tả: Hiển thị thông tin chức danh khoa học
-- PostgreSQL Version
-- =============================================

CREATE OR REPLACE VIEW V_ChucDanhKhoaHocCanBo AS
SELECT 
    cdkh.ID,
    cb.Ho || ' ' || cb.Ten AS HoVaTen,
    cb.SoCCCD,
    cdkh_dm.TenChucDanh AS ChucDanhKhoaHoc,
    lqd.TenLoai AS ThamQuyenQuyetDinh,
    cdkh.SoQuyetDinh,
    TO_CHAR(cdkh.NgayQuyetDinh, 'DD/MM/YYYY') AS NgayQuyetDinh
FROM ChucDanhKhoaHocCanBo cdkh
INNER JOIN CanBo cb ON cdkh.CanBoID = cb.ID
LEFT JOIN DM_ChucDanhKhoaHoc cdkh_dm ON cdkh.MaChucDanhKhoaHoc = cdkh_dm.Ma
LEFT JOIN DM_LoaiQuyetDinh lqd ON cdkh.MaThamQuyenQuyetDinh = lqd.Ma;
