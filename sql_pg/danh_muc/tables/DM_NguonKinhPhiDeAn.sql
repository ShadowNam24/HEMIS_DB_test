-- =============================================
-- Bảng: DM_NguonKinhPhiDeAn (Danh mục Nguồn kinh phí đề án)
-- Mô tả: Lưu trữ danh mục nguồn kinh phí đề án
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_NguonKinhPhiDeAn (
    Ma INT PRIMARY KEY,
    TenNguonKinhPhi VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_NguonKinhPhiDeAn (Ma, TenNguonKinhPhi) VALUES 
(1, 'Ngân sách Nhà nước'),
(2, 'Ngân sách của Bộ'),
(3, 'Ngân sách của cơ sở'),
(4, 'ODA');
