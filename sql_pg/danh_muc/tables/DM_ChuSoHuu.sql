-- =============================================
-- Bảng: DM_ChuSoHuu (Danh mục Chủ sở hữu)
-- Mô tả: Lưu trữ danh mục chủ sở hữu tài sản
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_ChuSoHuu (
    Ma VARCHAR(10) PRIMARY KEY,
    Ten VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_ChuSoHuu (Ma, Ten) VALUES
('01', 'Nhà nước'),
('02', 'Cộng đồng nhà trường'),
('03', 'Cá nhân, tổ chức góp vốn');
