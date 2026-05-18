-- =============================================
-- Bảng: DM_LuaChon (Danh mục lựa chọn Có/Không)
-- Mô tả: Lưu trữ các giá trị lựa chọn Có/Không
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LuaChon (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(50) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LuaChon (Ma, Ten) VALUES
(1, 'Có'),
(2, 'Không');
