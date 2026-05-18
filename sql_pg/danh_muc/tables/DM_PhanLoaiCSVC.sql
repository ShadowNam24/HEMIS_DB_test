-- =============================================
-- Bảng: DM_PhanLoaiCSVC (Danh mục Phân loại cơ sở vật chất)
-- Mô tả: Lưu trữ danh mục phân loại cơ sở vật chất
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_PhanLoaiCSVC (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(255) NOT NULL,
    TenTiengAnh VARCHAR(255) NULL,
    GhiChu TEXT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_PhanLoaiCSVC (Ma, Ten) VALUES 
(1, '1. Phòng học'),
(2, '2. Giảng đường'),
(3, '3. Hội trường có bàn viết'),
(4, '5. Hội trường không bàn viết');
