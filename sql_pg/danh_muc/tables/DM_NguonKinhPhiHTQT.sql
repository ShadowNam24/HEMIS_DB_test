-- =============================================
-- Bảng: DM_NguonKinhPhiHTQT (Danh mục Nguồn kinh phí hợp tác quốc tế)
-- Mô tả: Lưu trữ danh mục nguồn kinh phí hợp tác quốc tế
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_NguonKinhPhiHTQT (
    Ma INT PRIMARY KEY,
    TenNguonKinhPhi VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_NguonKinhPhiHTQT (Ma, TenNguonKinhPhi) VALUES 
(1, 'Ngân sách nhà nước'),
(3, 'Kinh phí của tổ chức chủ trì'),
(4, 'Khác');
