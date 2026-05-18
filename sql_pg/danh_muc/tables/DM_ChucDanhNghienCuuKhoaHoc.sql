-- =============================================
-- Bảng: DM_ChucDanhNghienCuuKhoaHoc (Danh mục Chức danh nghiên cứu khoa học)
-- Mô tả: Lưu trữ danh mục chức danh nghiên cứu khoa học
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_ChucDanhNghienCuuKhoaHoc (
    Ma VARCHAR(10) PRIMARY KEY,
    TenChucDanh VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_ChucDanhNghienCuuKhoaHoc (Ma, TenChucDanh) VALUES
('01', 'Nghiên cứu viên cao cấp'),
('02', 'Nghiên cứu viên chính'),
('03', 'Nghiên cứu viên'),
('04', 'Trợ lý nghiên cứu');
