-- =============================================
-- Bảng: DM_TonGiao (Danh mục Tôn giáo)
-- Mô tả: Lưu trữ danh mục tôn giáo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TonGiao (
    Ma VARCHAR(2) PRIMARY KEY,
    TenTonGiao VARCHAR(100) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TonGiao (Ma, TenTonGiao) VALUES 
('01', 'Phật giáo'),
('02', 'Công giáo'),
('03', 'Phật giáo Hòa Hảo'),
('04', 'Hồi giáo'),
('05', 'Cao Đài'),
('06', 'Minh sư đạo'),
('07', 'Minh Lý đạo'),
('08', 'Tin Lành'),
('09', 'Tịnh độ cư sĩ Phật hồi Việt Nam'),
('10', 'Đạo tứ ấn hiếu nghĩa'),
('11', 'Bửu sơn Kỳ Hương'),
('12', 'Ba Ha''i'),
('13', 'Tôn giáo khác'),
('99', 'Không');
