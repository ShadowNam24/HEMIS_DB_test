-- =============================================
-- Bảng: DM_ChuongTrinhDaoTao (Danh mục Chương trình đào tạo)
-- Mô tả: Lưu trữ danh mục chương trình đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_ChuongTrinhDaoTao (
    Ma INT PRIMARY KEY,
    TenChuongTrinh VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_ChuongTrinhDaoTao (Ma, TenChuongTrinh) VALUES 
(1, 'Chương trình đại trà'),
(2, 'Chất lượng cao (theo Thông tư 23/2014/TT-BGDĐT)'),
(3, 'Tiên tiến'),
(4, 'Kỹ sư tài năng (PFIEV)'),
(5, 'POHE'),
(6, 'Cử tuyển'),
(7, 'Dự bị đại học'),
(9, 'Liên thông Trung cấp – Đại học Chính quy'),
(10, 'Liên thông Đại học – Đại học Chính quy'),
(11, 'Học cùng lúc 2 chương trình'),
(12, 'Lưu học sinh diện học bổng, hiệp định'),
(13, 'Lưu học sinh diện tự túc'),
(14, 'Liên kết với nước ngoài do VN cấp bằng'),
(15, 'Liên kết với nước ngoài do nước ngoài cấp bằng'),
(16, 'Liên kết với nước ngoài do 2 bên cùng cấp bằng'),
(17, 'Chất lượng cao (do cơ sở đào tạo tự xác định)'),
(18, 'Tài năng'),
(19, 'Liên thông Cao đẳng – Đại học'),
(20, 'Khác'),
(21, 'Liên thông TC - CĐ Chính quy'),
(22, 'Liên thông Cao đẳng – Cao đẳng Chính quy'),
(23, 'Cao đẳng CQ'),
(24, 'VLVH đại trà'),
(25, 'VLVH Liên thông Trung cấp – Đại học'),
(26, 'VLVH Liên thông Đại học – Đại học'),
(27, 'VLVH Liên thông Cao đẳng – Đại học'),
(28, 'VLVH Liên thông TC – CĐ'),
(29, 'VLVH Liên thông Cao đẳng – Cao đẳng'),
(30, 'VLVH CĐ'),
(31, 'ĐTTX đại trà'),
(32, 'ĐTTX Liên thông Trung cấp – Đại học'),
(33, 'ĐTTX Liên thông Cao đẳng – Đại học'),
(34, 'ĐTTX Liên thông Đại học – Đại học'),
(35, 'ĐTTX Liên thông TC – CĐ'),
(36, 'ĐTTX Liên thông Cao đẳng – Cao đẳng'),
(37, 'Chương trình thạc sĩ theo định hướng ứng dụng'),
(38, 'Chương trình thạc sĩ theo định hướng nghiên cứu'),
(39, 'Chương trình đào tạo tiến sĩ');
