-- =============================================
-- Bảng: DM_PhanLoaiCoSo (Danh mục Phân loại cơ sở)
-- Mô tả: Lưu trữ danh mục phân loại cơ sở giáo dục
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_PhanLoaiCoSo (
    Ma VARCHAR(2) PRIMARY KEY,
    TenPhanLoai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_PhanLoaiCoSo (Ma, TenPhanLoai) VALUES
('01', 'Đại học'),
('02', 'Học viện'),
('03', 'Trường Đại học thành viên'),
('04', 'Trường cao đẳng sư phạm'),
('05', 'Trường đại học'),
('06', 'Trường sĩ quan'),
('07', 'Viện nghiên cứu'),
('08', 'Trường dự bị đại học'),
('09', 'Đại học Quốc gia'),
('10', 'Trường đào tạo bồi dưỡng'),
('11', 'Cơ sở đào tạo trực thuộc'),
('12', 'Trường dự bị dân tộc'),
('13', 'Trường Đại học có ngành Giáo dục mầm non'),
('14', 'Trường Cao đẳng có ngành Giáo dục mầm non');
