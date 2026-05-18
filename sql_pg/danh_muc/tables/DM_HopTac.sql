-- =============================================
-- Bảng: DM_HopTac (Danh mục Hợp tác)
-- Mô tả: Lưu trữ danh mục hình thức hợp tác quốc tế
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HopTac (
    Ma INT PRIMARY KEY,
    TenHinhThuc VARCHAR(500) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HopTac (Ma, TenHinhThuc) VALUES 
(1, 'Liên kết đào tạo'),
(2, 'Thành lập văn phòng đại diện của cơ sở giáo dục nghề nghiệp nước ngoài tại Việt Nam'),
(3, 'Hợp tác nghiên cứu khoa học, chuyển giao công nghệ và tổ chức hội nghị, hội thảo khoa học'),
(4, 'Hợp tác nghiên cứu khoa học, chuyển giao công nghệ và tổ chức hội nghị, hội thảo khoa học'),
(5, 'Bồi dưỡng, trao đổi nhà giáo, cán bộ quản lý giáo dục nghề nghiệp và người học'),
(6, 'Bồi dưỡng, trao đổi nhà giáo, cán bộ quản lý giáo dục nghề nghiệp và người học'),
(7, 'Trao đổi thông tin phục vụ hoạt động đào tạo; cung ứng chương trình đào tạo; trao đổi các ấn phẩm, tài liệu và kết quả hoạt động đào tạo'),
(8, 'Tham gia các tổ chức giáo dục, hội nghề nghiệp khu vực và quốc tế'),
(9, 'Mở văn phòng đại diện cơ sở giáo dục nghề nghiệp của Việt Nam ở nước ngoài');
