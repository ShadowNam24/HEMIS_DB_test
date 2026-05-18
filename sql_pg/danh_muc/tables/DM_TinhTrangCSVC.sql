-- =============================================
-- Bảng: DM_TinhTrangCSVC (Danh mục tình trạng cơ sở vật chất)
-- Mô tả: Lưu trữ danh mục tình trạng cơ sở vật chất
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TinhTrangCSVC (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(255) NOT NULL,
    TenTiengAnh VARCHAR(255) NULL,
    GhiChu TEXT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TinhTrangCSVC (Ma, Ten) VALUES 
(1, 'Kiên cố'),
(2, 'Bán kiên cố'),
(3, 'Đang sửa chữa, nâng cấp/Tạm');
