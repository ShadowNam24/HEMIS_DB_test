-- =============================================
-- Bảng: DM_HinhThucSuDung (Danh mục Hình thức sử dụng)
-- Mô tả: Lưu trữ danh mục hình thức sử dụng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HinhThucSuDung (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(255) NOT NULL,
    TenTiengAnh VARCHAR(255) NULL,
    GhiChu TEXT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HinhThucSuDung (Ma, Ten) VALUES 
(1, 'Sử dụng'),
(2, 'Thuê'),
(3, 'Mượn');
