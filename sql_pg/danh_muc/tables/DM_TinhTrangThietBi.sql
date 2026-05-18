-- =============================================
-- Bảng: DM_TinhTrangThietBi (Danh mục Tình trạng thiết bị)
-- Mô tả: Lưu trữ danh mục tình trạng thiết bị
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TinhTrangThietBi (
    Ma VARCHAR(10) PRIMARY KEY,
    Ten VARCHAR(100) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TinhTrangThietBi (Ma, Ten) VALUES
('01', 'Hiện đại'),
('02', 'Trung bình'),
('03', 'Lạc hậu');
