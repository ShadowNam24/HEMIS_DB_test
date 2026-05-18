-- =============================================
-- Bảng: DM_HoGiaDinhChinhSach (Danh mục Hộ gia đình chính sách)
-- Mô tả: Lưu trữ danh mục loại hộ gia đình chính sách
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HoGiaDinhChinhSach (
    Ma INT PRIMARY KEY,
    TenLoaiHo VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HoGiaDinhChinhSach (Ma, TenLoaiHo) VALUES 
(1, 'Hộ nghèo'),
(2, 'Hộ cận nghèo'),
(3, 'Hộ đặc biệt khó khăn'),
(4, 'Hộ gia đình là người dân tộc thiểu số'),
(5, 'Hộ gia đình có người là thương binh, bệnh binh, người có công với cách mạng'),
(6, 'Hộ gia đình bị ảnh hưởng bởi chất độc màu da cam do chiến tranh để lại');
