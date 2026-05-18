-- =============================================
-- Bảng: DM_DaoTaoGDQPAN (Danh mục Đào tạo Giáo dục Quốc phòng An ninh)
-- Mô tả: Lưu trữ danh mục đào tạo GDQPAN
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_DaoTaoGDQPAN (
    Ma INT PRIMARY KEY,
    TenDaoTao VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_DaoTaoGDQPAN (Ma, TenDaoTao) VALUES
(1, 'Cử nhân'),
(2, 'Văn bằng 2');
