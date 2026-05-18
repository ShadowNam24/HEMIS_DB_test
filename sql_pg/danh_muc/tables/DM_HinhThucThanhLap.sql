-- =============================================
-- Bảng: DM_HinhThucThanhLap (Danh mục Hình thức thành lập)
-- Mô tả: Lưu trữ danh mục hình thức thành lập cơ sở
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HinhThucThanhLap (
    Ma INT PRIMARY KEY,
    TenHinhThuc VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HinhThucThanhLap (Ma, TenHinhThuc) VALUES
(1, 'Thành lập mới'),
(2, 'Nâng cấp'),
(3, 'Sáp nhập'),
(4, 'Chia'),
(5, 'Tách');
