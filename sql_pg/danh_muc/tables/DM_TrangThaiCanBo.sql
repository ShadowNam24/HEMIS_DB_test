-- =============================================
-- Bảng: DM_TrangThaiCanBo (Danh mục Trạng thái cán bộ)
-- Mô tả: Lưu trữ danh mục trạng thái làm việc của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrangThaiCanBo (
    Ma INT PRIMARY KEY,
    TenTrangThai VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrangThaiCanBo (Ma, TenTrangThai) VALUES
(1, 'Đang làm việc'),
(2, 'Đã chuyển đi'),
(3, 'Đã điều động'),
(4, 'Chờ nghỉ hưu'),
(5, 'Đã nghỉ hưu'),
(6, 'Đã biệt phái'),
(7, 'Chuyển đến'),
(8, 'Thôi việc'),
(9, 'Đang đi học'),
(10, 'Khác'),
(11, 'Tạm nghỉ');
