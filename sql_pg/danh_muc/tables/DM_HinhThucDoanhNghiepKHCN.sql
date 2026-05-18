-- =============================================
-- Bảng: DM_HinhThucDoanhNghiepKHCN (Danh mục Hình thức doanh nghiệp KHCN)
-- Mô tả: Lưu trữ danh mục hình thức doanh nghiệp KHCN
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HinhThucDoanhNghiepKHCN (
    Ma VARCHAR(50) PRIMARY KEY,
    TenHinhThucDoanhNghiep VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HinhThucDoanhNghiepKHCN (Ma, TenHinhThucDoanhNghiep) VALUES 
('1', 'Doanh nghiệp'),
('2', 'Doanh nghiệp KHCN'),
('3', 'Liên doanh'),
('4', 'Liên kết');
