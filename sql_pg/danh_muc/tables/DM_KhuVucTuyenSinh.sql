-- =============================================
-- Bảng: DM_KhuVucTuyenSinh (Danh mục Khu vực tuyển sinh)
-- Mô tả: Lưu trữ danh mục khu vực tuyển sinh
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_KhuVucTuyenSinh (
    Ma INT PRIMARY KEY,
    TenKhuVuc VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_KhuVucTuyenSinh (Ma, TenKhuVuc) VALUES 
(1, 'Khu vực 1'),
(2, 'Khu vực 2'),
(3, 'Khu vực 2 - NT'),
(4, 'Khu vực 3');
