-- =============================================
-- Bảng: DM_HinhThucChuyenGiaoCongNghe (Danh mục Hình thức chuyển giao công nghệ)
-- Mô tả: Lưu trữ danh mục hình thức chuyển giao công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HinhThucChuyenGiaoCongNghe (
    Ma VARCHAR(50) PRIMARY KEY,
    TenHinhThuc VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HinhThucChuyenGiaoCongNghe (Ma, TenHinhThuc) VALUES 
('1', 'Độc lập'),
('2', 'Trong dự án hoặc hợp đồng'),
('3', 'Khác');
