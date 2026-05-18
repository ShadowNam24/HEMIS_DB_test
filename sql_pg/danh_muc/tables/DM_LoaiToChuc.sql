-- =============================================
-- Bảng: DM_LoaiToChuc (Danh mục Loại tổ chức)
-- Mô tả: Lưu trữ danh mục loại tổ chức cho module Hợp tác doanh nghiệp
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiToChuc (
    Ma INT PRIMARY KEY,
    TenLoai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiToChuc (Ma, TenLoai) VALUES
(1, 'Trường đại học, Cao đẳng'),
(2, 'Liên doanh'),
(3, 'Bưu điện'),
(4, 'Ngân hàng'),
(5, 'Doanh nghiệp'),
(6, 'Doanh nghiệp KH&CN'),
(7, 'Nhà hàng khách sạn'),
(8, 'Khu du lịch'),
(9, 'Sở'),
(10, 'Tổ chức quốc tế'),
(11, 'Tổ chức trung gian của thị trường KHCN');
