-- =============================================
-- Bảng: DM_TrangThaiChuongTrinhDaoTao (Danh mục Trạng thái chương trình đào tạo)
-- Mô tả: Lưu trữ danh mục trạng thái chương trình đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrangThaiChuongTrinhDaoTao (
    Ma INT PRIMARY KEY,
    TenTrangThai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrangThaiChuongTrinhDaoTao (Ma, TenTrangThai) VALUES
(1, 'Đang tuyển sinh và đào tạo'),
(2, 'Dừng tuyển sinh (vẫn đang đào tạo)'),
(3, 'Chương trình mới phê duyệt chưa thực hiện tuyển sinh'),
(4, 'Khác'),
(5, 'Dừng tuyển sinh và đào tạo');
