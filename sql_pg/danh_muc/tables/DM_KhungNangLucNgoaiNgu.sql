-- =============================================
-- Bảng: DM_KhungNangLucNgoaiNgu (Danh mục Khung năng lực ngoại ngữ)
-- Mô tả: Lưu trữ danh mục khung năng lực ngoại ngữ 6 bậc
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_KhungNangLucNgoaiNgu (
    Ma INT PRIMARY KEY,
    TenBac VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_KhungNangLucNgoaiNgu (Ma, TenBac) VALUES
(1, 'Bậc 1'),
(2, 'Bậc 2'),
(3, 'Bậc 3'),
(4, 'Bậc 4'),
(5, 'Bậc 5'),
(6, 'Bậc 6');
