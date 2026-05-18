-- =============================================
-- Bảng: DM_BacLuong (Danh mục Bậc lương)
-- Mô tả: Lưu trữ danh mục bậc lương
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_BacLuong (
    Ma INT PRIMARY KEY,
    TenBac VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_BacLuong (Ma, TenBac) VALUES
(1, 'Bậc 1'),
(2, 'Bậc 2'),
(3, 'Bậc 3'),
(4, 'Bậc 4'),
(5, 'Bậc 5'),
(6, 'Bậc 6'),
(7, 'Bậc 7'),
(8, 'Bậc 8'),
(9, 'Bậc 9'),
(10, 'Bậc 10'),
(11, 'Bậc 11'),
(12, 'Bậc 12');
