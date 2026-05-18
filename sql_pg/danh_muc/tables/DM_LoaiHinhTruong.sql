-- =============================================
-- Bảng: DM_LoaiHinhTruong (Danh mục Loại hình trường)
-- Mô tả: Lưu trữ danh mục loại hình trường
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiHinhTruong (
    Ma INT PRIMARY KEY,
    TenLoaiHinh VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiHinhTruong (Ma, TenLoaiHinh) VALUES
(1, 'Công lập'),
(2, 'Tư thục'),
(3, 'Dân lập'),
(4, 'Nước ngoài');
