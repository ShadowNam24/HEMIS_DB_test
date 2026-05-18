-- =============================================
-- Bảng: DM_LoaiHocBong (Danh mục loại học bổng)
-- Mô tả: Lưu trữ các loại học bổng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiHocBong (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(500) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiHocBong (Ma, Ten) VALUES
(1, 'Học bổng khuyến khích học tập theo quy định tại Nghị định 84/2020/NĐ-CP'),
(2, 'Học bổng trong nước, học bổng từ doanh nghiệp'),
(3, 'Học bổng hỗ trợ'),
(4, 'Chế độ, chính sách');
