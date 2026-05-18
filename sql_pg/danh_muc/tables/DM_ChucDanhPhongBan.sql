-- =============================================
-- Bảng: DM_ChucDanhPhongBan (Danh mục Chức danh phòng ban)
-- Mô tả: Lưu trữ danh mục chức danh phòng ban
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_ChucDanhPhongBan (
    Ma INT PRIMARY KEY,
    TenChucDanh VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_ChucDanhPhongBan (Ma, TenChucDanh) VALUES
(1, 'Chủ tịch'),
(2, 'Phó chủ tịch'),
(3, 'Phó chủ tịch thường trực'),
(4, 'Ủy viên'),
(5, 'Thư ký');
