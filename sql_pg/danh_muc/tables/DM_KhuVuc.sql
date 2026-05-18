-- =============================================
-- Bảng: DM_KhuVuc (Danh mục Khu vực)
-- Mô tả: Lưu trữ danh mục khu vực
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_KhuVuc (
    Ma INT PRIMARY KEY,
    TenKhuVuc VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_KhuVuc (Ma, TenKhuVuc) VALUES
(1, 'Biên giới - Hải đảo'),
(2, 'Đô thị'),
(3, 'Đồng bằng'),
(4, 'Miền núi - vùng sâu');
