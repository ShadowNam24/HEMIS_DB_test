-- =============================================
-- Bảng: DM_NguonKinhPhiLuuHocSinh (Danh mục Nguồn kinh phí lưu học sinh)
-- Mô tả: Lưu trữ danh mục nguồn kinh phí lưu học sinh
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_NguonKinhPhiLuuHocSinh (
    Ma INT PRIMARY KEY,
    TenNguonKinhPhi VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_NguonKinhPhiLuuHocSinh (Ma, TenNguonKinhPhi) VALUES 
(1, 'Thuộc hiệp định'),
(2, 'Không thuộc hiệp định');
