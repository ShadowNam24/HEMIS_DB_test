-- =============================================
-- Bảng: DM_PhanLoaiDoanVaoRa (Danh mục Phân loại đoàn vào ra)
-- Mô tả: Lưu trữ danh mục phân loại đoàn vào ra
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_PhanLoaiDoanVaoRa (
    Ma INT PRIMARY KEY,
    TenPhanLoai VARCHAR(100) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_PhanLoaiDoanVaoRa (Ma, TenPhanLoai) VALUES 
(1, 'Đoàn ra'),
(2, 'Đoàn vào');
