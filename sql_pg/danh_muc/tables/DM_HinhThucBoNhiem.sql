-- =============================================
-- Bảng: DM_HinhThucBoNhiem (Danh mục Hình thức bổ nhiệm)
-- Mô tả: Lưu trữ danh mục hình thức bổ nhiệm
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HinhThucBoNhiem (
    Ma INT PRIMARY KEY,
    TenHinhThuc VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HinhThucBoNhiem (Ma, TenHinhThuc) VALUES
(1, 'Trường quyết định'),
(2, 'Bộ công nhận');
