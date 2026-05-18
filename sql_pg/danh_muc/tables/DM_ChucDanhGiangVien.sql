-- =============================================
-- Bảng: DM_ChucDanhGiangVien (Danh mục Chức danh giảng viên)
-- Mô tả: Lưu trữ danh mục chức danh giảng viên
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_ChucDanhGiangVien (
    Ma INT PRIMARY KEY,
    TenChucDanh VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_ChucDanhGiangVien (Ma, TenChucDanh) VALUES
(1, 'Giáo sư'),
(2, 'Phó giáo sư'),
(3, 'Giảng viên chính'),
(4, 'Giảng viên'),
(5, 'Trợ giảng');
