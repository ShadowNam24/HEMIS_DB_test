-- =============================================
-- Bảng: DM_TrinhDoCanBo (Danh mục Trình độ cán bộ)
-- Mô tả: Lưu trữ danh mục trình độ đào tạo của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrinhDoCanBo (
    Ma VARCHAR(10) PRIMARY KEY,
    TenTrinhDo VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrinhDoCanBo (Ma, TenTrinhDo) VALUES
('01', 'Cao đẳng'),
('02', 'Đại học'),
('03', 'Thạc sĩ'),
('04', 'Tiến sĩ');
