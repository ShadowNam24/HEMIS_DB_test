-- =============================================
-- Bảng: DM_TaiLieu (Danh mục Tài liệu)
-- Mô tả: Lưu trữ danh mục loại tài liệu (Điện tử, Giấy)
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TaiLieu (
    Ma VARCHAR(50) PRIMARY KEY,
    TenLoaiTaiLieu VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TaiLieu (Ma, TenLoaiTaiLieu) VALUES 
('1', 'Điện tử'),
('2', 'Giấy');
