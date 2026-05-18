-- =============================================
-- Bảng: DM_TinhTrangHopDong (Danh mục Tình trạng hợp đồng)
-- Mô tả: Lưu trữ danh mục tình trạng hợp đồng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TinhTrangHopDong (
    Ma INT PRIMARY KEY,
    TenTinhTrang VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TinhTrangHopDong (Ma, TenTinhTrang) VALUES
(1, 'Có hiệu lực'),
(2, 'Hết hiệu lực'),
(3, 'Vô hiệu lực');
