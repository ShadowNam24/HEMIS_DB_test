-- =============================================
-- Bảng: DM_QuyetDinhTuChu (Danh mục Quyết định tự chủ)
-- Mô tả: Lưu trữ danh mục quyết định tự chủ mở ngành
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_QuyetDinhTuChu (
    Ma VARCHAR(2) PRIMARY KEY,
    Ten VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_QuyetDinhTuChu (Ma, Ten) VALUES
('01', 'Trường quyết định tự chủ'),
('02', 'Cơ quan có thẩm quyền cho phép');
