-- =============================================
-- Bảng: DM_DoiTuongChinhSach (Danh mục Đối tượng chính sách)
-- Mô tả: Lưu trữ danh mục đối tượng chính sách
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_DoiTuongChinhSach (
    Ma INT PRIMARY KEY,
    TenDoiTuong VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_DoiTuongChinhSach (Ma, TenDoiTuong) VALUES
(1, 'Anh hùng lực lượng vũ trang'),
(2, 'Anh hùng lao động'),
(3, 'Thương binh'),
(4, 'Con của liệt sỹ'),
(5, 'Con của thương binh'),
(6, 'Con của bệnh binh'),
(7, 'Con của người hưởng chính sách');
