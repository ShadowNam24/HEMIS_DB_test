-- =============================================
-- Bảng: DM_TrinhDoTinHoc (Danh mục Trình độ tin học)
-- Mô tả: Lưu trữ danh mục trình độ tin học
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TrinhDoTinHoc (
    Ma VARCHAR(10) PRIMARY KEY,
    TenTrinhDo VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TrinhDoTinHoc (Ma, TenTrinhDo) VALUES
('01', 'Cơ bản (TT03)'),
('02', 'Nâng cao (TT03)'),
('03', 'Khác'),
('04', 'Trung cấp'),
('05', 'Cao đẳng'),
('06', 'Đại học'),
('07', 'Sau đại học'),
('08', 'Chuẩn IC3');
