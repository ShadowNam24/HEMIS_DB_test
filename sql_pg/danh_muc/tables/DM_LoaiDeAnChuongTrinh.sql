-- =============================================
-- Bảng: DM_LoaiDeAnChuongTrinh
-- Mô tả: Lưu trữ danh mục loại đề án chương trình
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiDeAnChuongTrinh (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(255) NOT NULL,
    TenTiengAnh VARCHAR(255) NULL,
    GhiChu TEXT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiDeAnChuongTrinh (Ma, Ten) VALUES 
(1, 'Các chương trình, dự án'),
(2, 'Dự án liên doanh, liên kết, PPP'),
(3, 'Vốn đầu tư ODA');
