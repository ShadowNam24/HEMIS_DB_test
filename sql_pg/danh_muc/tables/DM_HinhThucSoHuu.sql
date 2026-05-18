-- =============================================
-- Bảng: DM_HinhThucSoHuu (Danh mục Hình thức sở hữu)
-- Mô tả: Lưu trữ danh mục hình thức sở hữu
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HinhThucSoHuu (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(255) NOT NULL,
    TenTiengAnh VARCHAR(255) NULL,
    GhiChu TEXT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HinhThucSoHuu (Ma, Ten) VALUES 
(1, 'Sở hữu'),
(2, 'Thuê'),
(3, 'Mượn');
