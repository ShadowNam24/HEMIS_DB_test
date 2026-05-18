-- =============================================
-- Bảng: DM_NguonKinhPhi (Danh mục Nguồn kinh phí)
-- Mô tả: Lưu trữ danh mục nguồn kinh phí
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_NguonKinhPhi (
    Ma INT PRIMARY KEY,
    TenNguon VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_NguonKinhPhi (Ma, TenNguon) VALUES
(1, 'Nguồn ngân sách nhà nước'),
(2, 'Nguồn tài trợ, hỗ trợ của các tổ chức, cá nhân trong và ngoài nước'),
(3, 'Nguồn tài chính hợp pháp của các cơ sở giáo dục ngoài công lập');
