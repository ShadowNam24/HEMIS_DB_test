-- =============================================
-- Bảng: DM_HocCheDaoTao (Danh mục Học chế đào tạo)
-- Mô tả: Lưu trữ danh mục học chế đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HocCheDaoTao (
    Ma INT PRIMARY KEY,
    TenHocChe VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HocCheDaoTao (Ma, TenHocChe) VALUES
(1, 'Niên chế'),
(2, 'Tín chỉ'),
(3, 'Kết hợp tín chỉ và kết quả');
