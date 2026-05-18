-- =============================================
-- Bảng: DM_LoaiQuyetDinh (Danh mục Loại quyết định)
-- Mô tả: Lưu trữ danh mục loại quyết định
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiQuyetDinh (
    Ma INT PRIMARY KEY,
    TenLoai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiQuyetDinh (Ma, TenLoai) VALUES
(1, 'Bộ quyết định'),
(2, 'Trường công nhận');
