-- =============================================
-- Bảng: DM_TrangThaiHopDong (Danh mục Trạng thái hợp đồng)
-- Mô tả: Lưu trữ danh mục trạng thái hợp đồng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrangThaiHopDong (
    Ma VARCHAR(50) PRIMARY KEY,
    TenTrangThaiHopDong VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrangThaiHopDong (Ma, TenTrangThaiHopDong) VALUES 
('1', 'Có hiệu lực'),
('2', 'Hết hiệu lực'),
('3', 'Vô hiệu lực');
