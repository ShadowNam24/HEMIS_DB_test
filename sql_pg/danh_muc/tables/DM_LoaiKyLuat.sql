-- =============================================
-- Bảng: DM_LoaiKyLuat (Danh mục loại kỷ luật)
-- Mô tả: Lưu trữ các loại kỷ luật người học
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiKyLuat (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiKyLuat (Ma, Ten) VALUES
(1, 'Khiển trách'),
(2, 'Cảnh cáo'),
(3, 'Đình chỉ học tập'),
(4, 'Buộc thôi học');
