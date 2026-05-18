-- =============================================
-- Bảng: DM_LoaiGiangVienQuocPhong (Danh mục Loại giảng viên quốc phòng)
-- Mô tả: Lưu trữ danh mục loại giảng viên quốc phòng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiGiangVienQuocPhong (
    Ma INT PRIMARY KEY,
    TenLoai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiGiangVienQuocPhong (Ma, TenLoai) VALUES
(1, 'Biệt phái'),
(2, 'Dân sự');
