-- =============================================
-- Bảng: DM_VaiTroThamGia (Danh mục Vai trò tham gia)
-- Mô tả: Lưu trữ danh mục vai trò tham gia khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_VaiTroThamGia (
    Ma VARCHAR(50) PRIMARY KEY,
    TenVaiTro VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_VaiTroThamGia (Ma, TenVaiTro) VALUES 
('1', 'Trưởng nhóm'),
('2', 'Thành viên'),
('3', 'Chủ nhiệm'),
('4', 'Thư ký'),
('5', 'Đồng tác giả'),
('6', 'Tác giả chính');