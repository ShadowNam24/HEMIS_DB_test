-- =============================================
-- Bảng: DM_ChucDanhNgheNghiep (Danh mục Chức danh nghề nghiệp)
-- Mô tả: Lưu trữ danh mục chức danh nghề nghiệp cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_ChucDanhNgheNghiep (
    Ma INT PRIMARY KEY,
    TenChucDanh VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_ChucDanhNgheNghiep (Ma, TenChucDanh) VALUES
(1, 'Giảng viên cao cấp (Hạng I)'),
(2, 'Giảng viên chính (Hạng II)'),
(3, 'Giảng viên (Hạng III)'),
(4, 'Trợ giảng (Hạng III)'),
(5, 'Khác');
