-- =============================================
-- Bảng: DM_TapChiKhoaHocQuocTe (Danh mục Tạp chí khoa học quốc tế)
-- Mô tả: Lưu trữ danh mục tạp chí khoa học quốc tế
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TapChiKhoaHocQuocTe (
    Ma VARCHAR(50) PRIMARY KEY,
    TenLoaiTapChiQuocTe VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TapChiKhoaHocQuocTe (Ma, TenLoaiTapChiQuocTe) VALUES 
('01', 'Thuộc danh mục Web of science'),
('02', 'Scopus'),
('03', 'ACI'),
('04', 'Khác');
