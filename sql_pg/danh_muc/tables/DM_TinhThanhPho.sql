-- =============================================
-- Bảng: DM_TinhThanhPho (Danh mục Tỉnh/Thành phố)
-- Mô tả: Lưu trữ danh mục các tỉnh/thành phố Việt Nam
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TinhThanhPho (
    ID SERIAL PRIMARY KEY,
    TenTinhThanhPho VARCHAR(100) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TinhThanhPho (TenTinhThanhPho) VALUES 
('Thành phố Hà Nội'),
('Tỉnh Cao Bằng'),
('Tỉnh Tuyên Quang'),
('Tỉnh Điện Biên'),
('Tỉnh Lai Châu'),
('Tỉnh Sơn La'),
('Tỉnh Lào Cai'),
('Tỉnh Thái Nguyên'),
('Tỉnh Lạng Sơn'),
('Tỉnh Quảng Ninh'),
('Tỉnh Bắc Ninh'),
('Tỉnh Phú Thọ'),
('Thành phố Hải Phòng'),
('Tỉnh Hưng Yên'),
('Tỉnh Ninh Bình'),
('Tỉnh Thanh Hóa'),
('Tỉnh Nghệ An'),
('Tỉnh Hà Tĩnh'),
('Tỉnh Quảng Trị'),
('Thành phố Huế'),
('Thành phố Đà Nẵng'),
('Tỉnh Quảng Ngãi'),
('Tỉnh Gia Lai'),
('Tỉnh Khánh Hòa'),
('Tỉnh Đắk Lắk'),
('Tỉnh Lâm Đồng'),
('Tỉnh Đồng Nai'),
('Thành phố Hồ Chí Minh'),
('Tỉnh Tây Ninh'),
('Tỉnh Đồng Tháp'),
('Tỉnh Vĩnh Long'),
('Tỉnh An Giang'),
('Thành phố Cần Thơ'),
('Tỉnh Cà Mau');
