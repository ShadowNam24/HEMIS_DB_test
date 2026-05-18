-- =============================================
-- Bảng: DM_LoaiPhongHoc
-- Mô tả: Lưu trữ danh mục loại phòng học
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiPhongHoc (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(255) NOT NULL,
    TenTiengAnh VARCHAR(255) NULL,
    GhiChu TEXT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiPhongHoc (Ma, Ten) VALUES 
(1, 'Phòng học máy tính'),
(2, 'Phòng học ngoại ngữ'),
(3, 'Phòng học nhạc họa'),
(4, 'Phòng học đa năng'),
(5, 'Phòng học khác');
