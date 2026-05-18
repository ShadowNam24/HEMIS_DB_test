-- =============================================
-- Bảng: DM_PhuongThucKhenThuong (Danh mục phương thức khen thưởng)
-- Mô tả: Lưu trữ các phương thức khen thưởng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_PhuongThucKhenThuong (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_PhuongThucKhenThuong (Ma, Ten) VALUES
(1, 'Khen thưởng trong năm'),
(2, 'Khen thưởng thường xuyên'),
(3, 'Khen thưởng chuyên đề'),
(4, 'Khen thưởng đột xuất, xuất sắc'),
(5, 'Khen thưởng cống hiến');
