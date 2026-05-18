-- =============================================
-- Bảng: DM_TrangThaiThucHienKHCN (Danh mục Trạng thái thực hiện khoa học công nghệ)
-- Mô tả: Lưu trữ danh mục trạng thái thực hiện khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrangThaiThucHienKHCN (
    Ma VARCHAR(50) PRIMARY KEY,
    TenTrangThaiThucHien VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrangThaiThucHienKHCN (Ma, TenTrangThaiThucHien) VALUES 
('1', 'Đề xuất'),
('2', 'Đang thực hiện'),
('3', 'Đã nghiệm thu'),
('4', 'Đã đưa vào ứng dụng/chuyển giao'),
('5', 'Đã thanh lý');
