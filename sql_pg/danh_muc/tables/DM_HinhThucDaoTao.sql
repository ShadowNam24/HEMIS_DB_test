-- =============================================
-- Bảng: DM_HinhThucDaoTao (Danh mục Hình thức đào tạo)
-- Mô tả: Lưu trữ danh mục hình thức đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HinhThucDaoTao (
    Ma VARCHAR(10) PRIMARY KEY,
    TenHinhThuc VARCHAR(100) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HinhThucDaoTao (Ma, TenHinhThuc) VALUES 
('CQ', 'Chính quy'),
('VHVL', 'Vừa làm - Vừa học'),
('DTTX', 'Đào tạo từ xa');
