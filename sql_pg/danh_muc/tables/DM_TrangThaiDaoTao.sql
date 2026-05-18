-- =============================================
-- Bảng: DM_TrangThaiDaoTao (Danh mục Trạng thái đào tạo)
-- Mô tả: Lưu trữ danh mục trạng thái đào tạo ngành
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrangThaiDaoTao (
    Ma INT PRIMARY KEY,
    TenTrangThai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrangThaiDaoTao (Ma, TenTrangThai) VALUES
(1, 'Đang đào tạo'),
(2, 'Dừng đào tạo'),
(3, 'Dừng tuyển sinh (vẫn đang đào tạo)');
