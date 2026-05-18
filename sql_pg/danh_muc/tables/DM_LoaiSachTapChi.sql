-- =============================================
-- Bảng: DM_LoaiSachTapChi (Danh mục Loại sách/tạp chí)
-- Mô tả: Lưu trữ danh mục loại sách/tạp chí
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiSachTapChi (
    Ma VARCHAR(50) PRIMARY KEY,
    TenLoaiSachTapChi VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiSachTapChi (Ma, TenLoaiSachTapChi) VALUES 
('1', 'Chuyên khảo'),
('2', 'Tham khảo'),
('3', 'Giáo trình'),
('4', 'Tài liệu hướng dẫn'),
('5', 'Khác');
