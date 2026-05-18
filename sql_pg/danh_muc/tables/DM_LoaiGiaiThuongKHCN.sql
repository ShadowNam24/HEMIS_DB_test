-- =============================================
-- Bảng: DM_LoaiGiaiThuongKHCN (Danh mục Loại giải thưởng khoa học công nghệ)
-- Mô tả: Lưu trữ danh mục loại giải thưởng khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiGiaiThuongKHCN (
    Ma VARCHAR(50) PRIMARY KEY,
    TenLoaiGiaiThuong VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiGiaiThuongKHCN (Ma, TenLoaiGiaiThuong) VALUES 
('01', 'Giải thưởng Hồ Chí Minh'),
('02', 'Giải thưởng Nhà nước'),
('03', 'Giải thưởng Kovalevskaia'),
('04', 'Giải thưởng Sáng tạo KHCN Việt Nam'),
('05', 'Giải thưởng KHCN dành cho giảng viên trẻ'),
('06', 'Giải thưởng KHCN dành cho sinh viên'),
('07', 'Giải thưởng khác');
