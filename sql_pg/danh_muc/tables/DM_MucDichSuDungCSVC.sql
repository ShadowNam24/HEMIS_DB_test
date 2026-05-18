-- =============================================
-- Bảng: DM_MucDichSuDungCSVC (Danh mục Mục đích sử dụng cơ sở vật chất)
-- Mô tả: Lưu trữ danh mục mục đích sử dụng cơ sở vật chất
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_MucDichSuDungCSVC (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(255) NOT NULL,
    TenTiengAnh VARCHAR(255) NULL,
    GhiChu TEXT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_MucDichSuDungCSVC (Ma, Ten) VALUES 
(1, 'Hiệu bộ - hành chính'),
(2, 'Phục vụ chức năng khác'),
(3, 'Phục vụ GDQPAN'),
(4, 'Phục vụ giảng dạy'),
(5, 'Phục vụ thể thao trường'),
(6, 'Phục vụ thí nghiệm'),
(7, 'Phục vụ thực hành');
