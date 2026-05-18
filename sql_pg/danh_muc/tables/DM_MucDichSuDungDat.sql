-- =============================================
-- Bảng: DM_MucDichSuDungDat
-- Mô tả: Lưu trữ danh mục mục đích sử dụng đất
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_MucDichSuDungDat (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(255) NOT NULL,
    TenTiengAnh VARCHAR(255) NULL,
    GhiChu TEXT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_MucDichSuDungDat (Ma, Ten) VALUES 
(1, 'Đất xây dựng công trình sự nghiệp giáo dục'),
(2, 'Đất sử dụng vào mục đích khác');
