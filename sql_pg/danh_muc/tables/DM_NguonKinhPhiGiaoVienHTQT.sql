-- =============================================
-- Bảng: DM_NguonKinhPhiGiaoVienHTQT (Danh mục Nguồn kinh phí giáo viên HTQT)
-- Mô tả: Lưu trữ danh mục nguồn kinh phí giáo viên hợp tác quốc tế
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_NguonKinhPhiGiaoVienHTQT (
    Ma INT PRIMARY KEY,
    TenNguonKinhPhi VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_NguonKinhPhiGiaoVienHTQT (Ma, TenNguonKinhPhi) VALUES 
(1, 'Ngân sách nhà nước'),
(2, 'Tự túc'),
(3, 'Phía nước ngoài đài thọ');
