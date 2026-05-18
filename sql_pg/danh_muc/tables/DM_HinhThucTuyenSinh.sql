-- =============================================
-- Bảng: DM_HinhThucTuyenSinh (Danh mục Hình thức tuyển sinh)
-- Mô tả: Lưu trữ danh mục hình thức tuyển sinh
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HinhThucTuyenSinh (
    Ma INT PRIMARY KEY,
    TenHinhThuc VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HinhThucTuyenSinh (Ma, TenHinhThuc) VALUES 
(1, 'Tuyển sinh theo hình thức khác'),
(2, 'Tuyển sinh xét theo kết quả thi THPT'),
(3, 'Tuyển sinh xét theo học bạ'),
(4, 'Tuyển thẳng');
