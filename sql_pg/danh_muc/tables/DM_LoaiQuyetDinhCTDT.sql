-- =============================================
-- Bảng: DM_LoaiQuyetDinhCTDT (Danh mục Loại quyết định CTĐT)
-- Mô tả: Lưu trữ danh mục loại quyết định chương trình đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiQuyetDinhCTDT (
    Ma VARCHAR(2) PRIMARY KEY,
    TenQuyetDinh VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiQuyetDinhCTDT (Ma, TenQuyetDinh) VALUES
('01', 'Phê duyệt cấp phép chương trình'),
('02', 'Cho phép đào tạo từ xa'),
('03', 'Cho phép đào tạo liên thông');
