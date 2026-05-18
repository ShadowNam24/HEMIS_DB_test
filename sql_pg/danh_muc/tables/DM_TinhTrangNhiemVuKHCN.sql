-- =============================================
-- Bảng: DM_TinhTrangNhiemVuKHCN (Danh mục Tình trạng nhiệm vụ KHCN)
-- Mô tả: Lưu trữ danh mục tình trạng nhiệm vụ khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TinhTrangNhiemVuKHCN (
    Ma VARCHAR(50) PRIMARY KEY,
    TenTinhTrangNhiemVu VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TinhTrangNhiemVuKHCN (Ma, TenTinhTrangNhiemVu) VALUES 
('01', 'Hoàn thành nhiệm vụ'),
('02', 'Đã nghiệm thu cấp cơ sở và gửi hồ sơ cấp Bộ'),
('03', 'Đang hoàn thiện để nghiệm thu cấp cơ sở'),
('04', 'Đang thực hiện'),
('05', 'Dừng nhiệm vụ'),
('06', 'Không hoàn thành nhiệm vụ');
