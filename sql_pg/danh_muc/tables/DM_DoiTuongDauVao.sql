-- =============================================
-- Bảng: DM_DoiTuongDauVao (Danh mục Đối tượng đầu vào)
-- Mô tả: Lưu trữ danh mục đối tượng tuyển sinh
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_DoiTuongDauVao (
    Ma INT PRIMARY KEY,
    TenDoiTuong VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_DoiTuongDauVao (Ma, TenDoiTuong) VALUES 
(1, 'Tốt nghiệp Trung học phổ thông'),
(2, 'Tốt nghiệp Trung cấp'),
(3, 'Tốt nghiệp cao đẳng'),
(4, 'Cử tuyển (là đối tượng theo chế độ cử tuyển vào TC, CĐ, ĐH)'),
(5, 'Dự bị'),
(6, 'Tốt nghiệp đại học - Cử nhân'),
(7, 'Thạc sỹ'),
(8, 'Tiến sỹ'),
(9, 'Tuyển thẳng');
