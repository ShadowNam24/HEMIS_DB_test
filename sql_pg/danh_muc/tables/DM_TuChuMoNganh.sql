-- =============================================
-- Bảng: DM_TuChuMoNganh (Danh mục Tự chủ mở ngành)
-- Mô tả: Lưu trữ danh mục tự chủ mở ngành đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TuChuMoNganh (
    Ma VARCHAR(2) PRIMARY KEY,
    Ten VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TuChuMoNganh (Ma, Ten) VALUES
('01', 'Trường tự chủ mở ngành'),
('02', 'Bộ Giáo dục và Đào tạo giao');
