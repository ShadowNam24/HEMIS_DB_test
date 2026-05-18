-- =============================================
-- Bảng: DM_ChucDanhKhoaHoc (Danh mục Chức danh khoa học)
-- Mô tả: Lưu trữ danh mục chức danh khoa học
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_ChucDanhKhoaHoc (
    Ma INT PRIMARY KEY,
    TenChucDanh VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_ChucDanhKhoaHoc (Ma, TenChucDanh) VALUES
(1, 'Giáo sư'),
(2, 'Phó giáo sư'),
(3, 'Viện sĩ'),
(4, 'Tiến sĩ');
