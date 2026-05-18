-- =============================================
-- Bảng: DM_QuanHam (Danh mục Quân hàm)
-- Mô tả: Lưu trữ danh mục quân hàm
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_QuanHam (
    Ma VARCHAR(10) PRIMARY KEY,
    TenQuanHam VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_QuanHam (Ma, TenQuanHam) VALUES
('01', 'Thiếu uý'),
('02', 'Trung uý'),
('03', 'Thượng uý'),
('04', 'Đại uý'),
('05', 'Thiếu tá'),
('06', 'Trung tá'),
('07', 'Thượng tá'),
('08', 'Đại tá');
