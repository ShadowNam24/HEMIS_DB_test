-- =============================================
-- Bảng: DM_TrangThaiHoc (Danh mục Trạng thái học)
-- Mô tả: Lưu trữ danh mục trạng thái học
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrangThaiHoc (
    Ma VARCHAR(2) PRIMARY KEY,
    TenTrangThai VARCHAR(100) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrangThaiHoc (Ma, TenTrangThai) VALUES 
('01', 'Đang học'),
('02', 'Thôi học'),
('03', 'Bảo lưu'),
('04', 'Đã tốt nghiệp'),
('05', 'Gia hạn'),
('06', 'Buộc thôi học'),
('07', 'Chuyển đến'),
('08', 'Đã hoàn thành nhưng nợ chứng chỉ'),
('09', 'Đình chỉ'),
('10', 'Đã hoàn thành chương trình');
