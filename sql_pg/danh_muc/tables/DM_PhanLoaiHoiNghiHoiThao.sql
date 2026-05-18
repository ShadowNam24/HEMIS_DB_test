-- =============================================
-- Bảng: DM_PhanLoaiHoiNghiHoiThao (Danh mục Phân loại hội nghị, hội thảo)
-- Mô tả: Lưu trữ danh mục phân loại hội nghị, hội thảo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_PhanLoaiHoiNghiHoiThao (
    Ma INT PRIMARY KEY,
    TenPhanLoai VARCHAR(100) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_PhanLoaiHoiNghiHoiThao (Ma, TenPhanLoai) VALUES 
(1, 'Hội nghị'),
(2, 'Hội thảo');
