-- =============================================
-- Bảng: DM_HinhThucDaoTaoTheoHTTS (Danh mục Hình thức đào tạo theo hệ thống tuyển sinh)
-- Mô tả: Lưu trữ danh mục hình thức đào tạo theo hệ thống tuyển sinh
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HinhThucDaoTaoTheoHTTS (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HinhThucDaoTaoTheoHTTS (Ma, Ten) VALUES 
(1, 'Đào tạo đại học chính quy'),
(2, 'Đào tạo liên thông TC - ĐH'),
(3, 'Đào tạo liên thông CĐ - ĐH'),
(4, 'Đào tạo người tốt nghiệp ĐH trở lên'),
(5, 'Đào tạo từ xa'),
(6, 'Đào tạo VLVH đại học'),
(7, 'Đào tạo VLVH liên thông TC - ĐH'),
(8, 'Đào tạo VLVH liên thông CD - ĐH'),
(9, 'Đào tạo VLVH người tốt nghiệp ĐH trở lên'),
(10, 'Đào tạo cao đẳng chính quy'),
(11, 'Đào tạo liên thông từ trung cấp lên cao đẳng'),
(12, 'Đào tạo chính quy đối với người tốt nghiệp trình độ cao đẳng'),
(13, 'Đào tạo VLVH cao đẳng'),
(14, 'Đào tạo VLVH liên thông từ trung cấp lên cao đẳng'),
(15, 'Đào tạo VLVH đối với người tốt nghiệp trình độ cao đẳng');