-- =============================================
-- Bảng: DM_LinhVucDaoTao (Danh mục Lĩnh vực đào tạo)
-- Mô tả: Lưu trữ danh mục lĩnh vực đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LinhVucDaoTao (
    Ma INT PRIMARY KEY,
    TenLinhVuc VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LinhVucDaoTao (Ma, TenLinhVuc) VALUES
(14, 'Khoa học giáo dục và đào tạo giáo viên'),
(21, 'Nghệ thuật'),
(22, 'Nhân văn'),
(31, 'Khoa học xã hội và hành vi'),
(32, 'Báo chí và thông tin'),
(34, 'Kinh doanh và quản lý'),
(38, 'Pháp luật'),
(42, 'Khoa học sự sống'),
(44, 'Khoa học tự nhiên'),
(46, 'Toán và thống kê'),
(48, 'Máy tính và công nghệ thông tin'),
(51, 'Công nghệ kỹ thuật'),
(52, 'Kỹ thuật'),
(54, 'Sản xuất và chế biến'),
(58, 'Kiến trúc và xây dựng'),
(62, 'Nông, lâm nghiệp và thủy sản'),
(64, 'Thú y'),
(72, 'Sức khỏe'),
(76, 'Dịch vụ xã hội'),
(81, 'Du lịch, khách sạn, thể thao và dịch vụ cá nhân'),
(84, 'Dịch vụ vận tải'),
(85, 'Môi trường và bảo vệ môi trường'),
(86, 'An ninh, quốc phòng'),
(90, 'Lĩnh vực khác');
