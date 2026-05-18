-- =============================================
-- Bảng: DM_PhanLoaiBaiBaoKhoaHoc (Danh mục Phân loại bài báo khoa học)
-- Mô tả: Lưu trữ danh mục phân loại bài báo khoa học
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_PhanLoaiBaiBaoKhoaHoc (
    Ma VARCHAR(50) PRIMARY KEY,
    TenPhanLoaiBaiBao VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_PhanLoaiBaiBaoKhoaHoc (Ma, TenPhanLoaiBaiBao) VALUES 
('1', 'Bài báo đăng trên tạp chí'),
('2', 'Bài báo tại kỷ yếu hội nghị');
