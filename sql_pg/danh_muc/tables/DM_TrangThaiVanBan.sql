-- =============================================
-- Bảng: DM_TrangThaiVanBan (Danh mục Trạng thái văn bản)
-- Mô tả: Lưu trữ danh mục trạng thái văn bản
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrangThaiVanBan (
    Ma INT PRIMARY KEY,
    TenTrangThai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrangThaiVanBan (Ma, TenTrangThai) VALUES
(1, 'Đã ban hành'),
(2, 'Chưa ban hành'),
(3, 'Hết hiệu lực');
