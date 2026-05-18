-- =============================================
-- Bảng: DM_HinhThucTuyenDung (Danh mục hình thức tuyển dụng)
-- Mô tả: Lưu trữ các hình thức tuyển dụng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HinhThucTuyenDung (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HinhThucTuyenDung (Ma, Ten) VALUES
(1, 'Thi tuyển'),
(2, 'Xét tuyển'),
(3, 'Hợp đồng'),
(4, 'Biệt phái'),
(5, 'Điều động');
