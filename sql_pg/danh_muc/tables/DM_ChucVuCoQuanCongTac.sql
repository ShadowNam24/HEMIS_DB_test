-- =============================================
-- Bảng: DM_ChucVuCoQuanCongTac (Danh mục Chức vụ cơ quan công tác)
-- Mô tả: Lưu trữ danh mục chức vụ cơ quan công tác
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_ChucVuCoQuanCongTac (
    Ma INT PRIMARY KEY,
    TenChucVu VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_ChucVuCoQuanCongTac (Ma, TenChucVu) VALUES
(1, 'Giám đốc'),
(2, 'Hiệu trưởng'),
(3, 'Phó Giám đốc'),
(4, 'Phó Hiệu trưởng'),
(5, 'Viện trưởng'),
(6, 'Phó Viện trưởng'),
(7, 'Trưởng ban, phòng, khoa và tương đương'),
(8, 'Phó Trưởng ban, phòng, khoa và tương đương'),
(9, 'Trưởng bộ môn và tương đương'),
(10, 'Phó Trưởng bộ môn và tương đương'),
(11, 'Giảng viên thỉnh giảng'),
(12, 'Giảng viên cơ hữu'),
(13, 'Cán bộ nhân viên');
