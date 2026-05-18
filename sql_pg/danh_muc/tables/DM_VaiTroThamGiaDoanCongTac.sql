-- =============================================
-- Bảng: DM_VaiTroThamGiaDoanCongTac (Danh mục Vai trò tham gia đoàn công tác)
-- Mô tả: Lưu trữ danh mục vai trò tham gia đoàn công tác
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_VaiTroThamGiaDoanCongTac (
    Ma INT PRIMARY KEY,
    TenVaiTro VARCHAR(100) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_VaiTroThamGiaDoanCongTac (Ma, TenVaiTro) VALUES 
(1, 'Trưởng nhóm'),
(2, 'Thành viên'),
(3, 'Chủ nhiệm');