-- =============================================
-- Bảng: DM_SangCheGiaiPhap (Danh mục Sáng chế giải pháp)
-- Mô tả: Lưu trữ danh mục sáng chế giải pháp
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_SangCheGiaiPhap (
    Ma VARCHAR(50) PRIMARY KEY,
    TenLoaiGiaiPhap VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_SangCheGiaiPhap (Ma, TenLoaiGiaiPhap) VALUES 
('1', 'Sáng chế'),
('2', 'Giải pháp hữu ích');
