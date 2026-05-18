-- =============================================
-- Bảng: DM_ChucDanhHoiDong (Danh mục Chức danh hội đồng)
-- Mô tả: Lưu trữ danh mục chức danh hội đồng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_ChucDanhHoiDong (
    Ma INT PRIMARY KEY,
    TenChucDanh VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_ChucDanhHoiDong (Ma, TenChucDanh) VALUES
(1, 'Chủ tịch'),
(2, 'Phó chủ tịch'),
(3, 'Phó chủ tịch thường trực'),
(4, 'Ủy viên'),
(5, 'Thư ký');
