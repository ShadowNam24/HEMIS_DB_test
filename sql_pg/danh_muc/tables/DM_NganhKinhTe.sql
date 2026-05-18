-- =============================================
-- Bảng: DM_NganhKinhTe (Danh mục Ngành kinh tế)
-- Mô tả: Lưu trữ danh mục ngành kinh tế
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_NganhKinhTe (
    Ma VARCHAR(50) PRIMARY KEY,
    TenNganhKinhTe VARCHAR(500) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_NganhKinhTe (Ma, TenNganhKinhTe) VALUES 
('A', 'Nông nghiệp, lâm nghiệp và thuỷ sản'),
('B', 'Khai khoáng'),
('C', 'Công nghiệp chế biến, chế tạo'),
('D', 'Sản xuất và phân phối điện, khí đốt, nước nóng, hơi nước và điều hoà không khí'),
('E', 'Cung cấp nước; hoạt động quản lý và xử lý rác thải, nước thải'),
('F', 'Xây dựng'),
('G', 'Bán buôn và bán lẻ; sửa chữa ô tô, mô tô, xe máy và xe có động cơ khác'),
('H', 'Vận tải kho bãi'),
('I', 'Dịch vụ lưu trú và ăn uống'),
('J', 'Thông tin và truyền thông'),
('K', 'Hoạt động tài chính, ngân hàng và bảo hiểm'),
('L', 'Hoạt động kinh doanh bất động sản'),
('M', 'Hoạt động chuyên môn, khoa học và công nghệ'),
('N', 'Hoạt động hành chính và dịch vụ hỗ trợ'),
('O', 'Hoạt động của đảng cộng sản, tổ chức chính trị - xã hội, quản lý nhà nước, an ninh quốc phòng; bảo đảm xã hội bắt buộc'),
('P', 'Giáo dục và đào tạo'),
('Q', 'Y tế và hoạt động trợ giúp xã hội'),
('R', 'Nghệ thuật, vui chơi và giải trí'),
('S', 'Hoạt động dịch vụ khác'),
('T', 'Hoạt động làm thuê các công việc trong các hộ gia đình, sản xuất sản phẩm vật chất và dịch vụ tự tiêu dùng của hộ gia đình'),
('U', 'Hoạt động của các tổ chức và cơ quan quốc tế');
