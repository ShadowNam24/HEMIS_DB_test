-- =============================================
-- Bảng: DM_NgoaiNgu (Danh mục Ngoại ngữ)
-- Mô tả: Lưu trữ danh mục ngoại ngữ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_NgoaiNgu (
    Ma VARCHAR(10) PRIMARY KEY,
    TenNgoaiNgu VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_NgoaiNgu (Ma, TenNgoaiNgu) VALUES
('en', 'Tiếng Anh'),
('de', 'Tiếng Đức'),
('fr', 'Tiếng Pháp'),
('jp', 'Tiếng Nhật'),
('cn', 'Tiếng Trung Quốc'),
('ru', 'Tiếng Nga'),
('kr', 'Tiếng Hàn Quốc'),
('vn', 'Tiếng Việt'),
('nnk', 'Ngoại ngữ khác');
