-- =============================================
-- Bảng: DM_HinhThucThamGiaGVDuocCuDiDaoTao (Danh mục Hình thức tham gia GV được cử đi đào tạo)
-- Mô tả: Lưu trữ danh mục hình thức tham gia của giáo viên được cử đi đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_HinhThucThamGiaGVDuocCuDiDaoTao (
    Ma INT PRIMARY KEY,
    TenHinhThuc VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_HinhThucThamGiaGVDuocCuDiDaoTao (Ma, TenHinhThuc) VALUES 
(1, 'Đào tạo sau đại học'),
(2, 'Giảng dạy'),
(3, 'Nghiên cứu khoa học và trao đổi học thuật');
