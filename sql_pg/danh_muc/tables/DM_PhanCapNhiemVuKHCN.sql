-- =============================================
-- Bảng: DM_PhanCapNhiemVuKHCN (Danh mục Phân cấp nhiệm vụ khoa học công nghệ)
-- Mô tả: Lưu trữ danh mục phân cấp nhiệm vụ khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_PhanCapNhiemVuKHCN (
    Ma VARCHAR(50) PRIMARY KEY,
    TenPhanCap VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_PhanCapNhiemVuKHCN (Ma, TenPhanCap) VALUES 
('01', 'Cấp Quốc gia'),
('02', 'Cấp Bộ'),
('03', 'Cấp Cơ sở'),
('04', 'Cấp Tỉnh/thành phố'),
('05', 'Khác');
