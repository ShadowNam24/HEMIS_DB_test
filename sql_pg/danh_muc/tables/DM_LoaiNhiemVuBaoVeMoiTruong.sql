-- =============================================
-- Bảng: DM_LoaiNhiemVuBaoVeMoiTruong (Danh mục Loại nhiệm vụ bảo vệ môi trường)
-- Mô tả: Lưu trữ danh mục loại nhiệm vụ bảo vệ môi trường
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiNhiemVuBaoVeMoiTruong (
    Ma VARCHAR(50) PRIMARY KEY,
    TenLoaiNhiemVu VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiNhiemVuBaoVeMoiTruong (Ma, TenLoaiNhiemVu) VALUES 
('1', 'Nhiệm vụ chuyên môn'),
('2', 'Nhiệm vụ tập huấn'),
('3', 'Nhiệm vụ tuyên truyền');
