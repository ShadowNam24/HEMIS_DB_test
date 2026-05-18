-- =============================================
-- Bảng: DM_LoaiHinhCoSoDaoTao (Danh mục Loại hình cơ sở đào tạo)
-- Mô tả: Lưu trữ danh mục loại hình cơ sở đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiHinhCoSoDaoTao (
    Ma INT PRIMARY KEY,
    TenLoaiCoSo VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiHinhCoSoDaoTao (Ma, TenLoaiCoSo) VALUES
(1, 'Trụ sở chính'),
(2, 'Cơ sở đào tạo'),
(3, 'Phân hiệu/Phân viện');
