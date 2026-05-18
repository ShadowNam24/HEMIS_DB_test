-- =============================================
-- Bảng: DM_SinhVienNam (Danh mục Sinh viên năm)
-- Mô tả: Lưu trữ danh mục sinh viên theo năm học
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_SinhVienNam (
    Ma VARCHAR(2) PRIMARY KEY,
    TenNam VARCHAR(50) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_SinhVienNam (Ma, TenNam) VALUES 
('01', 'Sinh viên năm nhất'),
('02', 'Sinh viên năm hai'),
('03', 'Sinh viên năm ba'),
('04', 'Sinh viên năm tư'),
('05', 'Sinh viên năm năm'),
('06', 'Sinh viên năm sáu'),
('07', 'Sinh viên năm bảy'),
('08', 'Sinh viên năm tám'),
('09', 'Sinh viên năm chín'),
('10', 'Sinh viên năm mười'),
('11', 'Sinh viên năm mười một'),
('12', 'Sinh viên năm mười hai');
