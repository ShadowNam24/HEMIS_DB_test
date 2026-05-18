-- =============================================
-- Bảng: DM_TrangThaiSuDungCSVC (Danh mục Trạng thái sử dụng CSVC)
-- Mô tả: Lưu trữ danh mục trạng thái sử dụng cơ sở vật chất
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrangThaiSuDungCSVC (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(100) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrangThaiSuDungCSVC (Ma, Ten) VALUES
(1, 'Đang sử dụng'),
(2, 'Ngừng sử dụng');
