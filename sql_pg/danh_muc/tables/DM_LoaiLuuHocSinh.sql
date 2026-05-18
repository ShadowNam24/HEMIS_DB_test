-- =============================================
-- Bảng: DM_LoaiLuuHocSinh (Danh mục Loại lưu học sinh)
-- Mô tả: Lưu trữ danh mục loại lưu học sinh
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiLuuHocSinh (
    Ma INT PRIMARY KEY,
    TenLoai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiLuuHocSinh (Ma, TenLoai) VALUES 
(1, 'Học sinh trung cấp chuyên nghiệp'),
(2, 'Sinh viên đại học'),
(3, 'Bổ túc sinh'),
(4, 'Nghiên cứu sinh'),
(5, 'Thực tập sinh khoa học'),
(6, 'Thạc sỹ');
