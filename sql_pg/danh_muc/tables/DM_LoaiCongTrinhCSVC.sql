-- =============================================
-- Bảng: DM_LoaiCongTrinhCSVC
-- Mô tả: Lưu trữ danh mục loại công trình cơ sở vật chất
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiCongTrinhCSVC (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(255) NOT NULL,
    TenTiengAnh VARCHAR(255) NULL,
    GhiChu TEXT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiCongTrinhCSVC (Ma, Ten) VALUES 
(1, 'Bể bơi'),
(2, 'Khu dịch vụ tổng hợp'),
(3, 'Khu vệ sinh'),
(4, 'Nhà ăn'),
(5, 'Nhà để xe'),
(6, 'Nhà ở công vụ cho cán bộ giảng dạy'),
(7, 'Nhà thi đấu đa năng'),
(8, 'Phòng, ban đoàn thể'),
(9, 'Phòng chức năng khác (hành chính - tổng hợp, tổ chức, cán bộ)'),
(10, 'Phòng học chuyên dùng'),
(11, 'Phòng họp của cán bộ giảng dạy'),
(12, 'Phòng hội đồng nhà trường'),
(13, 'Phòng làm việc của Ban giám hiệu'),
(14, 'Phòng làm việc của các khoa và bộ môn trực thuộc trường'),
(15, 'Phòng làm việc của giáo sư và phó giáo sư'),
(16, 'Phòng thí nghiệm'),
(17, 'Phòng thực hành'),
(18, 'Sân bóng chuyền'),
(19, 'Sân bóng đá'),
(20, 'Sân cầu lông'),
(21, 'Sân hoạt động giáo dục quốc phòng'),
(22, 'Sân Tenis'),
(23, 'Thao trường kỹ thuật'),
(24, 'Trạm y tế'),
(25, 'Phòng học công nghệ'),
(26, 'Nhà tập đa năng');
