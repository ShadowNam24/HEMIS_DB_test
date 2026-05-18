-- =============================================
-- Bảng: DM_CoSoChuQuan (Danh mục Cơ quan chủ quản)
-- Mô tả: Lưu trữ danh mục các cơ quan chủ quản
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_CoSoChuQuan (
    Ma VARCHAR(2) PRIMARY KEY,
    TenCoQuanChuQuan VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_CoSoChuQuan (Ma, TenCoQuanChuQuan) VALUES
('01', 'Ban chấp hành trung ương Đảng cộng sản Việt Nam'),
('02', 'Ban Cơ yếu Chính phủ'),
('03', 'Bộ Công an'),
('04', 'Bộ Công Thương'),
('05', 'Bộ Giáo dục và Đào tạo'),
('06', 'Bộ Giao thông vận tải'),
('07', 'Bộ Kế hoạch và Đầu tư'),
('08', 'Bộ Khoa học và Công nghệ'),
('09', 'Bộ Lao động - Thương binh và Xã hội'),
('10', 'Bộ Ngoại giao'),
('11', 'Bộ Nội vụ'),
('12', 'Bộ Nông nghiệp và Phát triển nông thôn'),
('13', 'Bộ Quốc phòng'),
('14', 'Bộ Tài chính'),
('15', 'Bộ Tài nguyên và Môi trường'),
('16', 'Bộ Thông tin và Truyền thông'),
('17', 'Bộ Tư pháp'),
('18', 'Bộ Văn hóa, Thể thao và Du lịch'),
('19', 'Bộ Xây dựng'),
('20', 'Bộ Y tế'),
('21', 'Chính Phủ'),
('22', 'Học viện Chính trị Quốc gia Hồ Chí Minh'),
('23', 'Ngân hàng Nhà nước Việt Nam'),
('24', 'Nước ngoài'),
('25', 'Tập đoàn Dầu khí Quốc gia Việt Nam'),
('26', 'Tập đoàn Dệt may Việt Nam'),
('27', 'Tòa án nhân dân tối cao'),
('28', 'Tổng Liên đoàn Lao động Việt Nam'),
('29', 'Trung ương Đoàn Thanh niên Cộng sản Hồ Chí Minh'),
('30', 'Trung ương Hội Liên hiệp Phụ nữ Việt Nam'),
('31', 'UBND tỉnh Bà Rịa - Vũng Tàu'),
('32', 'UBND tỉnh Bạc Liêu'),
('33', 'UBND tỉnh Bắc Giang'),
('34', 'UBND tỉnh Bắc Kạn'),
('35', 'UBND tỉnh Bắc Ninh'),
('36', 'UBND tỉnh Bến Tre'),
('37', 'UBND tỉnh Bình Dương'),
('38', 'UBND tỉnh Bình Định'),
('39', 'UBND tỉnh Bình Phước'),
('40', 'UBND tỉnh Bình Thuận'),
('41', 'UBND tỉnh Cà Mau'),
('42', 'UBND tỉnh Cao Bằng'),
('43', 'UBND tỉnh Cần Thơ'),
('44', 'UBND tỉnh Đắk Lắk'),
('45', 'UBND tỉnh Điện Biên'),
('46', 'UBND tỉnh Đồng Nai'),
('47', 'UBND tỉnh Gia Lai'),
('48', 'UBND tỉnh Hà Giang'),
('49', 'UBND tỉnh Hà Tĩnh'),
('50', 'UBND tỉnh Hải Dương');
