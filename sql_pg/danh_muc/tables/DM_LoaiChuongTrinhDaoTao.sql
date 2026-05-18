-- =============================================
-- Bảng: DM_LoaiChuongTrinhDaoTao (Danh mục Loại chương trình đào tạo)
-- Mô tả: Lưu trữ danh mục loại chương trình đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiChuongTrinhDaoTao (
    Ma INT PRIMARY KEY,
    TenLoaiHinh VARCHAR(500) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiChuongTrinhDaoTao (Ma, TenLoaiHinh) VALUES
(1, 'Chương trình đào tạo đại học đại trà'),
(2, 'Chương trình chất lượng cao (Thông tư 23)'),
(3, 'Chương trình tiến tiến'),
(4, 'Chương trình kỹ sư chất lượng cao PFIEV'),
(5, 'Chương trình POHE'),
(6, 'Chương trình dự bị đại học'),
(7, 'Chương trình LKĐTNN do cơ sở đào tạo trong nước cấp bằng'),
(9, 'Chương trình LKĐTNN do cơ sở đào tạo nước ngoài cấp bằng'),
(10, 'Chương trình LKĐTNN do cơ sở đào tạo nước ngoài và trong nước cùng cấp bằng'),
(11, 'Chương trình chất lượng cao (do CSĐT tự xác định) cho các trình độ của GDĐH, cao đẳng sư phạm'),
(12, 'Chương trình cao đẳng sư phạm đại trà'),
(13, 'Chương trình đào tạo VLVH'),
(14, 'Chương trình ĐTTX'),
(15, 'Chương trình thạc sĩ định hướng ứng dụng'),
(16, 'Chương trình thạc sĩ định hướng nghiên cứu'),
(17, 'Chương trình tiến sĩ'),
(18, 'Khác');