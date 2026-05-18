-- =============================================
-- Bảng: DM_DanhGiaKQNVKHCN (Danh mục Đánh giá kết quả nhiệm vụ khoa học công nghệ)
-- Mô tả: Lưu trữ danh mục đánh giá kết quả nhiệm vụ khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_DanhGiaKQNVKHCN (
    Ma VARCHAR(50) PRIMARY KEY,
    TenKetQuaDoc VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_DanhGiaKQNVKHCN (Ma, TenKetQuaDoc) VALUES 
('01', 'Xuất sắc'),
('02', 'Đạt'),
('03', 'Không đạt'),
('04', 'Tốt'),
('05', 'Khá'),
('06', 'Trung bình'),
('07', 'Không hoàn thành nhiệm vụ');
