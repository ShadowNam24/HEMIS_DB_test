-- =============================================
-- Bảng: DM_CapKhenThuong (Danh mục cấp khen thưởng)
-- Mô tả: Lưu trữ các cấp khen thưởng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_CapKhenThuong (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_CapKhenThuong (Ma, Ten) VALUES
(1, 'Chủ tịch nước'),
(2, 'Chính phủ'),
(3, 'Bộ'),
(4, 'Địa phương'),
(5, 'Cấp cơ sở');
