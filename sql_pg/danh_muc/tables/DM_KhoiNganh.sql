-- =============================================
-- Bảng: DM_KhoiNganh (Danh mục Khối ngành)
-- Mô tả: Lưu trữ danh mục khối ngành
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_KhoiNganh (
    Ma VARCHAR(10) PRIMARY KEY,
    TenKhoiNganh VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_KhoiNganh (Ma, TenKhoiNganh) VALUES
('I', 'Khối ngành I'),
('II', 'Khối ngành II'),
('III', 'Khối ngành III'),
('IV', 'Khối ngành IV'),
('V', 'Khối ngành V'),
('VI', 'Khối ngành VI'),
('VII', 'Khối ngành VII');
