-- =============================================
-- Bảng: DM_LoaiViPham (Danh mục loại vi phạm)
-- Mô tả: Lưu trữ các loại vi phạm của người học
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiViPham (
    Ma VARCHAR(2) PRIMARY KEY,
    Ten VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiViPham (Ma, Ten) VALUES
('01', 'Quy chế'),
('02', 'Bị quấy rối'),
('03', 'Bị xâm hại'),
('04', 'Bị bạo lực');
