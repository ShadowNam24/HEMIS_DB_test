-- =============================================
-- Bảng: DM_NguonKinhPhiKHCN (Danh mục Nguồn kinh phí khoa học công nghệ)
-- Mô tả: Lưu trữ danh mục nguồn kinh phí khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_NguonKinhPhiKHCN (
    Ma VARCHAR(50) PRIMARY KEY,
    TenNguonKinhPhi VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_NguonKinhPhiKHCN (Ma, TenNguonKinhPhi) VALUES 
('01', 'Ngân sách nhà nước'),
('02', 'Kinh phí của tổ chức chủ trì'),
('03', 'Khác');
