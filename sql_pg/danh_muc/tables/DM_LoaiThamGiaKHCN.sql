-- =============================================
-- Bảng: DM_LoaiThamGiaKHCN (Danh mục Loại tham gia khoa học công nghệ)
-- Mô tả: Lưu trữ danh mục loại tham gia khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiThamGiaKHCN (
    Ma VARCHAR(50) PRIMARY KEY,
    TenLoaiThamGia VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiThamGiaKHCN (Ma, TenLoaiThamGia) VALUES 
('1', 'Tài sản trí tuệ'),
('2', 'Chuyển giao công nghệ và đào tạo'),
('3', 'Bài báo khoa học đã công bố'),
('4', 'Sách xuất bản'),
('5', 'Giải thưởng KHCN'),
('6', 'Tạp chí khoa học'),
('7', 'Nhóm nghiên cứu mạnh'),
('8', 'Doanh nghiệp khoa học công nghệ'),
('9', 'Hoạt động bảo vệ môi trường'),
('10', 'Nhiệm vụ khoa học công nghệ');
