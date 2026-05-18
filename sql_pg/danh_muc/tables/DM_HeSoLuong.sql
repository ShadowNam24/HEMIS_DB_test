-- =============================================
-- Bảng: DM_HeSoLuong (Danh mục Hệ số lương)
-- Mô tả: Lưu trữ danh mục hệ số lương
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HeSoLuong (
    Ma INT PRIMARY KEY,
    HeSo VARCHAR(20) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HeSoLuong (Ma, HeSo) VALUES
(1, '2,34'),
(2, '2,67'),
(3, '3,00'),
(4, '3,33'),
(5, '3,66'),
(6, '3,99'),
(7, '4,32'),
(8, '4,4'),
(9, '4,65'),
(10, '4,74'),
(11, '4,98'),
(12, '5,08'),
(13, '5,42'),
(14, '5,76'),
(15, '6,1'),
(16, '6,2'),
(17, '6,44'),
(18, '6,56'),
(19, '6,78'),
(20, '6,92'),
(21, '7,28'),
(22, '7,64'),
(23, '8');
