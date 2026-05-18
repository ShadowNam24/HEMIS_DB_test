-- =============================================
-- Bảng: DM_LoaiHopDong (Danh mục Loại hợp đồng)
-- Mô tả: Lưu trữ danh mục loại hợp đồng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiHopDong (
    Ma VARCHAR(10) PRIMARY KEY,
    TenLoai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiHopDong (Ma, TenLoai) VALUES
('01', 'HĐLĐ không xác định thời hạn'),
('02', 'HĐLĐ xác định thời hạn'),
('03', 'Hợp đồng theo nghị định 68');
