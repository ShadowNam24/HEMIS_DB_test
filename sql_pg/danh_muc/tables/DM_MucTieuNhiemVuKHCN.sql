-- =============================================
-- Bảng: DM_MucTieuNhiemVuKHCN (Danh mục Mục tiêu nhiệm vụ khoa học công nghệ)
-- Mô tả: Lưu trữ danh mục mục tiêu nhiệm vụ khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_MucTieuNhiemVuKHCN (
    Ma VARCHAR(50) PRIMARY KEY,
    TenMucTieu VARCHAR(500) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_MucTieuNhiemVuKHCN (Ma, TenMucTieu) VALUES 
('01', 'Thăm dò, nghiên cứu và khai thác trái đất, khí quyển'),
('02', 'Phát triển cơ sở hạ tầng và quy hoạch sử dụng đất'),
('03', 'Phát triển sản xuất và công nghệ nông nghiệp'),
('04', 'Phát triển sản xuất và công nghệ công nghiệp'),
('05', 'Phát triển, phân phối và sử dụng hợp lý năng lượng'),
('06', 'Phát triển y tế và bảo vệ sức khoẻ con người'),
('07', 'Phát triển giáo dục và đào tạo'),
('08', 'Phát triển và bảo vệ môi trường');
