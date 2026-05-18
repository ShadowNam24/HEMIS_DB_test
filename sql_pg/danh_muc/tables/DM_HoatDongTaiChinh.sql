-- =============================================
-- Bảng: DM_HoatDongTaiChinh (Danh mục Hoạt động tài chính)
-- Mô tả: Lưu trữ danh mục các hoạt động tài chính
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HoatDongTaiChinh (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HoatDongTaiChinh (Ma, Ten) VALUES
(1, '1. Biên chế và kinh phí thực hiện tiền lương nguồn NSNN'),
(2, '2. Biên chế và kinh phí thực hiện tiền lương nguồn Trường'),
(3, '3. Thanh toán kinh phí khoa học công nghệ nguồn NSNN'),
(4, '4. Thanh toán kinh phí khoa học công nghệ nguồn Trường'),
(5, '5. Miễn giảm học phí');