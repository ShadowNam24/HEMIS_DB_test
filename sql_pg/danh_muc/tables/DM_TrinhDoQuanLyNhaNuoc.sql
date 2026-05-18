-- =============================================
-- Bảng: DM_TrinhDoQuanLyNhaNuoc (Danh mục Trình độ quản lý Nhà nước)
-- Mô tả: Lưu trữ danh mục trình độ quản lý Nhà nước
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrinhDoQuanLyNhaNuoc (
    Ma VARCHAR(10) PRIMARY KEY,
    TenTrinhDo VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrinhDoQuanLyNhaNuoc (Ma, TenTrinhDo) VALUES
('01', 'Chứng chỉ bồi dưỡng cán sự'),
('02', 'Chuyên viên'),
('03', 'Chuyên viên chính'),
('04', 'Chuyên viên cao cấp');
