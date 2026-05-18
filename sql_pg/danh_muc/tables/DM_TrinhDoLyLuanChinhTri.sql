-- =============================================
-- Bảng: DM_TrinhDoLyLuanChinhTri (Danh mục Trình độ lý luận chính trị)
-- Mô tả: Lưu trữ danh mục trình độ lý luận chính trị
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrinhDoLyLuanChinhTri (
    Ma VARCHAR(10) PRIMARY KEY,
    TenTrinhDo VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrinhDoLyLuanChinhTri (Ma, TenTrinhDo) VALUES
('01', 'Cao cấp'),
('02', 'Cử nhân'),
('03', 'Trung cấp'),
('04', 'Sơ cấp'),
('05', 'Khác');
