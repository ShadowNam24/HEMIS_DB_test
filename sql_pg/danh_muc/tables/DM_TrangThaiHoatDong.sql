-- =============================================
-- Bảng: DM_TrangThaiHoatDong (Danh mục Trạng thái hoạt động)
-- Mô tả: Lưu trữ danh mục trạng thái hoạt động của cơ sở
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrangThaiHoatDong (
    Ma INT PRIMARY KEY,
    TenTrangThai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrangThaiHoatDong (Ma, TenTrangThai) VALUES
(1, 'Đang hoạt động'),
(2, 'Dừng hoạt động'),
(3, 'Bị đình chỉ hoạt động'),
(4, 'Bị giải thể'),
(5, 'Bị sáp nhập');
