-- =============================================
-- Bảng: DM_DanhHieuVinhDuGiaiThuong (Danh mục Danh hiệu vinh dự và giải thưởng)
-- Mô tả: Lưu trữ danh mục danh hiệu vinh dự và giải thưởng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_DanhHieuVinhDuGiaiThuong (
    Ma INT PRIMARY KEY,
    TenDanhHieu VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_DanhHieuVinhDuGiaiThuong (Ma, TenDanhHieu) VALUES
(1, 'Nhà giáo Nhân dân'),
(2, 'Nhà giáo ưu tú'),
(3, 'Giải thưởng Nhà nước'),
(4, 'Giải thưởng Hồ Chí Minh'),
(5, 'Giải thưởng Tạ Quang Bửu'),
(6, 'Giải thưởng Kovalevskaia'),
(7, 'Giải thưởng Bảo Sơn'),
(8, 'Giải thưởng khác'),
(9, 'Anh hùng Lao động');
