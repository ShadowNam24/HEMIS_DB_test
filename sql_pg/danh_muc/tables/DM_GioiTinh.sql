-- =============================================
-- Bảng: DM_GioiTinh (Danh mục Giới tính)
-- Mô tả: Lưu trữ danh mục giới tính
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_GioiTinh (
    Ma VARCHAR(2) PRIMARY KEY,
    TenGioiTinh VARCHAR(50) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_GioiTinh (Ma, TenGioiTinh) VALUES 
('01', 'Nam'),
('02', 'Nữ');
