-- =============================================
-- Bảng: DM_LoaiLienKet (Danh mục Loại liên kết)
-- Mô tả: Lưu trữ danh mục loại liên kết
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiLienKet (
    Ma VARCHAR(2) PRIMARY KEY,
    TenLienKet VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiLienKet (Ma, TenLienKet) VALUES
('01', 'Liên kết đào tạo GDQPAN'),
('02', 'Liên kết đào tạo HTQT'),
('03', 'Liên kết đào tạo NCKH');
