-- =============================================
-- Bảng: DM_LoaiTotNghiep (Danh mục Loại tốt nghiệp)
-- Mô tả: Lưu trữ danh mục loại tốt nghiệp
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiTotNghiep (
    Ma VARCHAR(2) PRIMARY KEY,
    TenLoaiTotNghiep VARCHAR(50) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiTotNghiep (Ma, TenLoaiTotNghiep) VALUES 
('01', 'Xuất sắc'),
('02', 'Giỏi'),
('03', 'Khá'),
('04', 'Trung bình'),
('05', 'Trung bình khá'),
('06', 'Sau đại học');
