-- =============================================
-- Bảng: DM_LoaiThiDuaGiaiThuong (Danh mục loại thi đua, giải thưởng, khen thưởng)
-- Mô tả: Lưu trữ các loại thi đua, giải thưởng, khen thưởng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiThiDuaGiaiThuong (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiThiDuaGiaiThuong (Ma, Ten) VALUES
(1, 'Danh hiệu thi đua'),
(2, 'Danh hiệu vinh dự nhà nước và giải thưởng'),
(3, 'Hình thức khen thưởng');
