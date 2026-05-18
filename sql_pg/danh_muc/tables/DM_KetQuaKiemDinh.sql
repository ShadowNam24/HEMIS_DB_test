-- =============================================
-- Bảng: DM_KetQuaKiemDinh (Danh mục Kết quả kiểm định)
-- Mô tả: Lưu trữ danh mục kết quả kiểm định
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_KetQuaKiemDinh (
    Ma VARCHAR(2) PRIMARY KEY,
    TenKetQua VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_KetQuaKiemDinh (Ma, TenKetQua) VALUES
('01', 'Đạt'),
('02', 'Đạt có điều kiện'),
('03', 'Chưa kiểm định');
