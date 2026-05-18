-- =============================================
-- Bảng: DM_ViTriLamViec (Danh mục Vị trí làm việc)
-- Mô tả: Lưu trữ danh mục vị trí làm việc của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_ViTriLamViec (
    Ma INT PRIMARY KEY,
    TenViTri VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_ViTriLamViec (Ma, TenViTri) VALUES
(1, 'Cán bộ quản lý'),
(2, 'Cán bộ hành chính, nghiệp vụ'),
(3, 'Nhân viên'),
(4, 'Giảng viên'),
(5, 'Nghiên cứu viên'),
(6, 'Khác');