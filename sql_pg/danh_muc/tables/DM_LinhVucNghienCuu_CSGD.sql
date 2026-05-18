-- =============================================
-- Bảng: DM_LinhVucNghienCuu_CSGD (Danh mục Lĩnh vực nghiên cứu cho CSGD)
-- Mô tả: Lưu trữ danh mục lĩnh vực nghiên cứu chi tiết cho CSGD
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LinhVucNghienCuu_CSGD (
    Ma INT PRIMARY KEY,
    TenLinhVuc VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LinhVucNghienCuu_CSGD (Ma, TenLinhVuc) VALUES
(1, 'Khoa học giáo dục và đào tạo giáo viên'),
(2, 'Nghệ thuật'),
(3, 'Nhân văn'),
(4, 'Khoa học xã hội và hành vi'),
(5, 'Báo chí và thông tin'),
(6, 'Kinh doanh và quản lý'),
(7, 'Pháp luật'),
(8, 'Khoa học sự sống'),
(9, 'Khoa học tự nhiên'),
(10, 'Toán và thống kê'),
(11, 'Máy tính và công nghệ thông tin'),
(12, 'Công nghệ kỹ thuật'),
(13, 'Kỹ thuật'),
(14, 'Sản xuất và chế biến'),
(15, 'Kiến trúc và xây dựng'),
(16, 'Nông, lâm nghiệp và thủy sản'),
(17, 'Thú y'),
(18, 'Sức khỏe'),
(19, 'Dịch vụ xã hội'),
(20, 'Du lịch, khách sạn, thể thao và dịch vụ cá nhân'),
(21, 'Dịch vụ vận tải'),
(22, 'Môi trường và bảo vệ môi trường'),
(23, 'An ninh, quốc phòng');
