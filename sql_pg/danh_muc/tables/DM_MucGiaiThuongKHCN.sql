-- =============================================
-- Bảng: DM_MucGiaiThuongKHCN (Danh mục Mức giải thưởng khoa học công nghệ)
-- Mô tả: Lưu trữ danh mục mức giải thưởng khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_MucGiaiThuongKHCN (
    Ma VARCHAR(50) PRIMARY KEY,
    TenMucGiaiThuong VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_MucGiaiThuongKHCN (Ma, TenMucGiaiThuong) VALUES 
('01', 'Giải nhất'),
('02', 'Giải nhì'),
('03', 'Giải ba'),
('04', 'Giải khuyến khích');
