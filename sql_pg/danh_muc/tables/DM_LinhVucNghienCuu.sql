-- =============================================
-- Bảng: DM_LinhVucNghienCuu (Danh mục Lĩnh vực nghiên cứu)
-- Mô tả: Lưu trữ danh mục lĩnh vực nghiên cứu
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LinhVucNghienCuu (
    Ma INT PRIMARY KEY,
    TenLinhVuc VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LinhVucNghienCuu (Ma, TenLinhVuc) VALUES
(1, 'KH Tự nhiên'),
(2, 'KH Kỹ thuật CN'),
(3, 'KH Y Dược'),
(4, 'KH Nông nghiệp'),
(5, 'KH Nhân văn'),
(6, 'KH Giáo dục'),
(7, 'KH Xã hội'),
(8, 'Khác');
