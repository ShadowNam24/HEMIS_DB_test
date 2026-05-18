-- =============================================
-- Bảng: DM_HangThuongBinh (Danh mục Hạng thương binh)
-- Mô tả: Lưu trữ danh mục hạng thương binh
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HangThuongBinh (
    Ma INT PRIMARY KEY,
    TenHang VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HangThuongBinh (Ma, TenHang) VALUES
(1, '1/4'),
(2, '2/4'),
(3, '3/4'),
(4, '4/4');
