-- =============================================
-- Bảng: DM_TrangThaiSuDung (Danh mục Trạng thái sử dụng)
-- Mô tả: Lưu trữ danh mục trạng thái sử dụng tài sản
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrangThaiSuDung (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(100) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrangThaiSuDung (Ma, Ten) VALUES
(1, 'Đang sử dụng'),
(2, 'Dừng sử dụng'),
(3, 'Thanh lý');
