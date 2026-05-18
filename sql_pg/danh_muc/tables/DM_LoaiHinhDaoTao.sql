-- =============================================
-- Bảng: DM_LoaiHinhDaoTao (Danh mục Loại hình đào tạo)
-- Mô tả: Lưu trữ danh mục loại hình đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiHinhDaoTao (
    Ma INT PRIMARY KEY,
    TenLoaiHinh VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiHinhDaoTao (Ma, TenLoaiHinh) VALUES 
(1, 'Chính quy'),
(2, 'Vừa làm vừa học'),
(3, 'Đào tạo từ xa theo phương thức thư tín'),
(4, 'Đào tạo từ xa theo phương thức Phát thanh – Truyền hình'),
(5, 'Đào tạo từ xa theo phương thức mạng máy tính'),
(6, 'Đào tạo từ xa theo phương thức kết hợp'),
(7, 'Liên thông chính quy TC – ĐH'),
(8, 'Liên thông chính quy CĐ – ĐH'),
(9, 'Liên thông VLVH TC – ĐH'),
(10, 'Liên thông VLVH CĐ – ĐH'),
(11, 'Liên thông chính quy đối với người có văn bằng đại học'),
(12, 'Liên thông VLVH đối với người có văn bằng đại học'),
(13, 'Liên kết VLVH'),
(14, 'Liên kết liên thông TC - ĐH VLVH'),
(15, 'Liên kết liên thông CĐ - ĐH VLVH'),
(16, 'Đào tạo đối với người đã có văn bằng tốt nghiệp từ trình độ đại học trở lên'),
(17, 'Liên thông chính quy TC - CĐ'),
(18, 'Liên thông VLVH TC - CĐ');
