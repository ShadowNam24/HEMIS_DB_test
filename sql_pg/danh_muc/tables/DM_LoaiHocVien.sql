-- =============================================
-- Bảng: DM_LoaiHocVien (Danh mục loại học viên)
-- Mô tả: Lưu trữ loại học viên
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiHocVien (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(100) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiHocVien (Ma, Ten) VALUES
(1, 'Sinh viên'),
(2, 'Nghiên cứu sinh'),
(3, 'Học viên');
