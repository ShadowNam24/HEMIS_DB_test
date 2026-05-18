-- =============================================
-- Bảng: DM_CoQuanBanHanh (Danh mục Cơ quan ban hành)
-- Mô tả: Lưu trữ danh mục cơ quan ban hành văn bản
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_CoQuanBanHanh (
    Ma INT PRIMARY KEY,
    TenCoQuan VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_CoQuanBanHanh (Ma, TenCoQuan) VALUES
(1, 'Quốc hội'),
(2, 'Chủ tịch nước'),
(3, 'Chính phủ'),
(4, 'Thủ tướng chính phủ'),
(5, 'Văn kiện của Đảng'),
(6, 'Bộ Giáo dục và Đào tạo'),
(7, 'Đơn vị thuộc Bộ GD&ĐT'),
(8, 'Liên bộ, Ngành'),
(9, 'Bộ, Cơ quan ngang bộ'),
(10, 'Trường');
