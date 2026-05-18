-- =============================================
-- Bảng: DM_LoaiDeTai (Danh mục Loại đề tài nghiên cứu khoa học)
-- Mô tả: Lưu trữ danh mục loại đề tài nghiên cứu khoa học
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiDeTai (
    Ma VARCHAR(50) PRIMARY KEY,
    TenLoaiDeTai VARCHAR(500) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiDeTai (Ma, TenLoaiDeTai) VALUES 
('1', 'Đề tài nghiên cứu khoa học cấp Quốc gia'),
('2', 'Đề tài nghiên cứu khoa học theo Nghị định thư'),
('3', 'Đề tài nghiên cứu khoa học cấp Bộ'),
('4', 'Đề tài nghiên cứu khoa học cấp Tỉnh'),
('5', 'Đề tài nghiên cứu khoa học cấp cơ sở (Trường/Viện)');
