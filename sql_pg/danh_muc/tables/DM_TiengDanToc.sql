-- =============================================
-- Bảng: DM_TiengDanToc (Danh mục Tiếng dân tộc)
-- Mô tả: Lưu trữ danh mục tiếng dân tộc Việt Nam
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TiengDanToc (
    Ma INT PRIMARY KEY,
    TenTieng VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TiengDanToc (Ma, TenTieng) VALUES
(1, 'Việt (Kinh)'),
(2, 'Ê-đê'),
(3, 'Chăm'),
(4, 'Ra-giai'),
(5, 'Chu-ru'),
(6, 'Gia-rai'),
(7, 'Mường'),
(8, 'Thổ'),
(9, 'Chứt'),
(10, 'Khơ me'),
(11, 'Ba-na'),
(12, 'Xơ-đăng'),
(13, 'Hrê'),
(14, 'Cơ-ho'),
(15, 'Mnông'),
(16, 'Xtiêng'),
(17, 'Khơ-mú'),
(18, 'Kháng'),
(19, 'Rơ-măm'),
(20, 'Brâu'),
(21, 'Bru-Vân Kiều'),
(22, 'Cơtu'),
(23, 'Giẻ-Triêng'),
(24, 'Tàôi'),
(25, 'Mạ'),
(26, 'Co'),
(27, 'Chơ-ro'),
(28, 'Xinh-mum'),
(29, 'Mảng'),
(30, 'Ơ-đu'),
(31, 'Hmông'),
(32, 'Dao'),
(33, 'Pà Thẻn'),
(34, 'Tày'),
(35, 'Thái'),
(36, 'Nùng'),
(37, 'Sán Chay'),
(38, 'La Chí'),
(39, 'La Ha'),
(40, 'Cơ Lao'),
(41, 'Pu Péo'),
(42, 'Hoa'),
(43, 'Sán Dìu'),
(44, 'Ngái'),
(45, 'Hà Nhì'),
(46, 'Phù Lá'),
(47, 'La Hủ'),
(48, 'Cống'),
(49, 'Si La'),
(50, 'Lô Lô');
