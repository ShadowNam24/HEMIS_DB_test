-- =============================================
-- Bảng: DM_LoaiChuongTrinhLienKetDaoTao (Danh mục Loại chương trình liên kết đào tạo)
-- Mô tả: Lưu trữ danh mục loại chương trình liên kết đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiChuongTrinhLienKetDaoTao (
    Ma INT PRIMARY KEY,
    TenLoai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiChuongTrinhLienKetDaoTao (Ma, TenLoai) VALUES
(1, '100% tại Việt Nam'),
(2, 'Tại Việt Nam và tại nước ngoài'),
(3, 'Khác');
