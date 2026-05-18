-- =============================================
-- Bảng: DM_LoaiBoiDuong (Danh mục Loại bồi dưỡng)
-- Mô tả: Lưu trữ danh mục loại bồi dưỡng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiBoiDuong (
    Ma VARCHAR(10) PRIMARY KEY,
    TenLoaiBoiDuong VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiBoiDuong (Ma, TenLoaiBoiDuong) VALUES
('01', 'Cán bộ quản lý giáo dục'),
('02', 'Nghiệp vụ quản lý'),
('03', 'Nghiệp vụ sư phạm'),
('04', 'Tiêu chuẩn chức danh nghề nghiệp');
