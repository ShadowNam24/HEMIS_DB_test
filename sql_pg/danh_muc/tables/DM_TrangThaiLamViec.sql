-- =============================================
-- Bảng: DM_TrangThaiLamViec (Danh mục Trạng thái làm việc)
-- Mô tả: Lưu trữ danh mục trạng thái làm việc (Đang làm việc, Miễn nhiệm)
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrangThaiLamViec (
    Ma INT PRIMARY KEY,
    TenTrangThai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrangThaiLamViec (Ma, TenTrangThai) VALUES
(1, 'Đang làm việc'),
(2, 'Miễn nhiệm');
