-- =============================================
-- Bảng: DM_LoaiVanBan (Danh mục Loại văn bản)
-- Mô tả: Lưu trữ danh mục loại văn bản
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiVanBan (
    Ma VARCHAR(2) PRIMARY KEY,
    TenLoaiVanBan VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiVanBan (Ma, TenLoaiVanBan) VALUES
('01', 'Chiến lược phát triển'),
('02', 'Kế hoạch phát triển'),
('03', 'Quy chế tổ chức và hoạt động'),
('04', 'Quy chế tài chính'),
('05', 'Quy chế dân chủ'),
('06', 'Danh mục vị trí việc làm'),
('07', 'Quy định về công tác cán bộ, nhân sự'),
('08', 'Quy định, chính sách về bảo đảm chất lượng'),
('09', 'Khác');
