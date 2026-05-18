-- =============================================
-- Bảng: DM_DanhGiaCongChucVienChuc (Danh mục Đánh giá công chức, viên chức)
-- Mô tả: Lưu trữ danh mục đánh giá xếp loại công chức, viên chức
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_DanhGiaCongChucVienChuc (
    Ma VARCHAR(10) PRIMARY KEY,
    TenDanhGia VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_DanhGiaCongChucVienChuc (Ma, TenDanhGia) VALUES
('XS', 'Hoàn thành xuất sắc nhiệm vụ'),
('TOT', 'Hoàn thành tốt nhiệm vụ'),
('HTNV', 'Hoàn thành nhiệm vụ'),
('KHTNV', 'Không hoàn thành nhiệm vụ');
