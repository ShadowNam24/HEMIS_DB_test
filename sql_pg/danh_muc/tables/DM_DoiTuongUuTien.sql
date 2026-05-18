-- =============================================
-- Bảng: DM_DoiTuongUuTien (Danh mục Đối tượng ưu tiên)
-- Mô tả: Lưu trữ danh mục đối tượng ưu tiên tuyển sinh
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_DoiTuongUuTien (
    Ma VARCHAR(2) PRIMARY KEY,
    TenDoiTuong VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_DoiTuongUuTien (Ma, TenDoiTuong) VALUES 
('01', 'Nhóm ưu tiên 1'),
('02', 'Nhóm ưu tiên 2');