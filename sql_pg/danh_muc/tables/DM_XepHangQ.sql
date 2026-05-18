-- =============================================
-- Bảng: DM_XepHangQ (Danh mục Xếp hạng Q)
-- Mô tả: Lưu trữ danh mục xếp hạng Q cho bài báo khoa học
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_XepHangQ (
    Ma VARCHAR(50) PRIMARY KEY,
    TenXepHangQ VARCHAR(50) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_XepHangQ (Ma, TenXepHangQ) VALUES 
('1', 'Q1'),
('2', 'Q2'),
('3', 'Q3'),
('4', 'Q4');
