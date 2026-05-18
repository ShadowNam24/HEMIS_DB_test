-- =============================================
-- Bảng: DM_DonViCapBang (Danh mục Đơn vị cấp bằng)
-- Mô tả: Lưu trữ danh mục đơn vị cấp bằng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_DonViCapBang (
    Ma INT PRIMARY KEY,
    TenDonVi VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_DonViCapBang (Ma, TenDonVi) VALUES
(1, 'CS nước ngoài cấp'),
(2, 'CS Việt Nam cấp'),
(3, 'Cấp 2 bằng');
