-- =============================================
-- Bảng: DM_LoaiTaiSanTriTue (Danh mục Loại tài sản trí tuệ)
-- Mô tả: Lưu trữ danh mục loại tài sản trí tuệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiTaiSanTriTue (
    Ma VARCHAR(50) PRIMARY KEY,
    TenLoaiTaiSanTriTue VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiTaiSanTriTue (Ma, TenLoaiTaiSanTriTue) VALUES 
('01', 'Sáng chế'),
('02', 'Giải pháp hữu ích'),
('03', 'Giống cây trồng'),
('04', 'Giống vật nuôi'),
('05', 'Chỉ dẫn địa lý'),
('06', 'Kiểu dáng công nghiệp'),
('07', 'Nhãn hiệu hàng hóa'),
('08', 'Bản quyền tác giả'),
('09', 'Khác');
