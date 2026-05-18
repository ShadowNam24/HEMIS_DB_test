-- =============================================
-- Bảng: DM_TrinhDoDaoTao (Danh mục Trình độ đào tạo)
-- Mô tả: Lưu trữ danh mục trình độ đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrinhDoDaoTao (
    Ma INT PRIMARY KEY,
    TenTrinhDo VARCHAR(50) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrinhDoDaoTao (Ma, TenTrinhDo) VALUES 
(1, 'Sơ cấp I'),
(8, 'Sơ cấp II'),
(9, 'Sơ cấp III'),
(2, 'Trung cấp'),
(3, 'Cao đẳng'),
(4, 'Đại học'),
(5, 'Thạc sĩ'),
(6, 'Tiến sĩ'),
(7, 'Tiến sĩ khoa học');
