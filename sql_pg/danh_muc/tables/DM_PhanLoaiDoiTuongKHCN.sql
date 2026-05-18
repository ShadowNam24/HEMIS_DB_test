-- =============================================
-- Bảng: DM_PhanLoaiDoiTuongKHCN (Danh mục Phân loại đối tượng khoa học công nghệ)
-- Mô tả: Lưu trữ danh mục phân loại đối tượng khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_PhanLoaiDoiTuongKHCN (
    Ma VARCHAR(50) PRIMARY KEY,
    TenPhanLoaiDoiTuong VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_PhanLoaiDoiTuongKHCN (Ma, TenPhanLoaiDoiTuong) VALUES 
('1', 'Đội ngũ'),
('2', 'Người học');
