-- =============================================
-- Bảng: DM_MaDauMoiLienHe (Danh mục Mã đầu mối liên hệ)
-- Mô tả: Lưu trữ danh mục mã đầu mối liên hệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_MaDauMoiLienHe (
    Ma INT PRIMARY KEY,
    TenDauMoi VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_MaDauMoiLienHe (Ma, TenDauMoi) VALUES
(1, 'Hiệu trưởng'),
(2, 'Trưởng phòng đào tạo'),
(3, 'Đề án tuyển sinh'),
(4, 'Tuyển sinh'),
(5, 'Tuyển sinh đại học chính quy'),
(6, 'Tuyển sinh đại học vừa làm vừa học'),
(7, 'Tuyển sinh đại học từ xa'),
(8, 'Cán bộ CNTT'),
(9, 'Tuyển sinh sau ĐH'),
(10, 'Liên kết đào tạo với nước ngoài'),
(11, 'Liên thông'),
(12, 'Ban giám hiệu'),
(13, 'Nghiên cứu khoa học'),
(14, 'Tổ chức cán bộ'),
(15, 'Đảm bảo chất lượng'),
(16, 'Thi đua khen thưởng'),
(17, 'Cơ sở vật chất'),
(18, 'Tài chính tài sản'),
(19, 'Quốc phòng an ninh'),
(20, 'Hợp tác quốc tế'),
(21, 'Hợp tác doanh nghiệp'),
(22, 'Công tác học sinh sinh viên'),
(23, 'Phó Hiệu trưởng phụ trách đào tạo');
