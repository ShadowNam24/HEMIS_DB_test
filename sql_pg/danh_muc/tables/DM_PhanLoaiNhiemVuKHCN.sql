-- =============================================
-- Bảng: DM_PhanLoaiNhiemVuKHCN (Danh mục Phân loại nhiệm vụ khoa học công nghệ)
-- Mô tả: Lưu trữ danh mục phân loại nhiệm vụ khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_PhanLoaiNhiemVuKHCN (
    Ma VARCHAR(50) PRIMARY KEY,
    TenPhanLoaiNhiemVu VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_PhanLoaiNhiemVuKHCN (Ma, TenPhanLoaiNhiemVu) VALUES 
('1', 'Chương trình KHCN'),
('2', 'Đề tài KHCN'),
('3', 'Đề án KHCN'),
('4', 'Dự án SXTN'),
('5', 'Dự án tạp chí'),
('6', 'Dự án duy tu'),
('7', 'Dự án TCNLNC'),
('8', 'Khác');
