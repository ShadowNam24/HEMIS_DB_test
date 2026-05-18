-- =============================================
-- Bảng: DM_ViTriViecLam (Danh mục vị trí việc làm)
-- Mô tả: Lưu trữ các vị trí việc làm của người học
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_ViTriViecLam (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_ViTriViecLam (Ma, Ten) VALUES
(1, 'Có việc làm đúng ngành đào tạo'),
(2, 'Có việc làm liên quan đến ngành đào tạo'),
(3, 'Có việc làm không liên quan đến ngành đào tạo'),
(4, 'Tiếp tục học'),
(5, 'Chưa có việc làm');