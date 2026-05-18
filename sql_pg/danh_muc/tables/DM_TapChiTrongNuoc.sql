-- =============================================
-- Bảng: DM_TapChiTrongNuoc (Danh mục Tạp chí trong nước)
-- Mô tả: Lưu trữ danh mục tạp chí trong nước
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TapChiTrongNuoc (
    Ma VARCHAR(50) PRIMARY KEY,
    TenLoaiTapChiTrongNuoc VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TapChiTrongNuoc (Ma, TenLoaiTapChiTrongNuoc) VALUES 
('1', 'Được Hội đồng GSNN tính điểm'),
('2', 'Không được HĐGSNN tính điểm'),
('3', 'Thuộc danh mục Web of science'),
('4', 'Scopus'),
('5', 'ACI'),
('6', 'Khác');
