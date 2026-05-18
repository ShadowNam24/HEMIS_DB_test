-- =============================================
-- Bảng: DM_CapHoiNghi (Danh mục Cấp hội nghị)
-- Mô tả: Lưu trữ danh mục cấp hội nghị
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_CapHoiNghi (
    Ma INT PRIMARY KEY,
    TenCapHoiNghi VARCHAR(100) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_CapHoiNghi (Ma, TenCapHoiNghi) VALUES 
(1, 'Trường'),
(2, 'Bộ'),
(3, 'Quốc gia'),
(4, 'Khu vực'),
(5, 'Thế giới');
