-- =============================================
-- Bảng: DM_NoiDungHoatDongTaiVN (Danh mục Nội dung hoạt động tại Việt Nam)
-- Mô tả: Lưu trữ danh mục nội dung hoạt động tại Việt Nam
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_NoiDungHoatDongTaiVN (
    Ma INT PRIMARY KEY,
    TenNoiDung VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_NoiDungHoatDongTaiVN (Ma, TenNoiDung) VALUES
(1, 'Chuyên gia'),
(2, 'Giảng dạy'),
(3, 'Tình nguyện');
