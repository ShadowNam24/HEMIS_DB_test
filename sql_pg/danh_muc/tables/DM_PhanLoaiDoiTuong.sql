-- =============================================
-- Bảng: DM_PhanLoaiDoiTuong (Danh mục Phân loại đối tượng)
-- Mô tả: Lưu trữ danh mục phân loại đối tượng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_PhanLoaiDoiTuong (
    Ma INT PRIMARY KEY,
    TenPhanLoai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_PhanLoaiDoiTuong (Ma, TenPhanLoai) VALUES
(1, 'Cơ sở'),
(2, 'Cán bộ'),
(3, 'Người học');
