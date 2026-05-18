-- =============================================
-- Bảng: DM_LoaiKhuyetTat (Danh mục Loại khuyết tật)
-- Mô tả: Lưu trữ danh mục loại khuyết tật
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiKhuyetTat (
    Ma VARCHAR(2) PRIMARY KEY,
    TenLoaiKhuyetTat VARCHAR(100) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiKhuyetTat (Ma, TenLoaiKhuyetTat) VALUES 
('01', 'Khuyết tật vận động'),
('02', 'Khuyết tật nghe nói'),
('03', 'Khuyết tật nhìn'),
('04', 'Khuyết tật thần kinh tâm thần'),
('05', 'Khuyết tật trí tuệ'),
('06', 'Khuyết tật khác');
