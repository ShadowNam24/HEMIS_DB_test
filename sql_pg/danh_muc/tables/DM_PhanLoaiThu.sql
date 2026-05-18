-- =============================================
-- Bảng: DM_PhanLoaiThu (Danh mục Phân loại thu)
-- Mô tả: Lưu trữ danh mục phân loại các khoản thu
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_PhanLoaiThu (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_PhanLoaiThu (Ma, Ten) VALUES
(1, '1. Thu từ ngân sách'),
(2, '2. Thu từ lệ phí'),
(3, '3. Thu từ Học phí chính quy'),
(4, '4. Thu từ Học phí không chính quy'),
(5, '5. Thu từ nguồn khác'),
(6, '6. Khoản chi');