-- =============================================
-- Bảng: DM_LoaiKyLuatCanBo (Danh mục Loại kỷ luật cán bộ)
-- Mô tả: Lưu trữ danh mục loại kỷ luật cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiKyLuatCanBo (
    Ma INT PRIMARY KEY,
    TenLoaiKyLuat VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiKyLuatCanBo (Ma, TenLoaiKyLuat) VALUES
(1, 'Khiển trách'),
(2, 'Cảnh cáo'),
(3, 'Hạ bậc lương'),
(4, 'Giáng chức'),
(5, 'Cách chức'),
(6, 'Miễn nhiệm'),
(7, 'Bãi nhiệm'),
(8, 'Buộc thôi việc');
