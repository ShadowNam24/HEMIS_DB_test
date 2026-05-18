-- =============================================
-- Bảng: DM_LoaiPhongThiNghiem
-- Mô tả: Lưu trữ danh mục loại phòng thí nghiệm
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiPhongThiNghiem (
    Ma INT PRIMARY KEY,
    Ten VARCHAR(255) NOT NULL,
    TenTiengAnh VARCHAR(255) NULL,
    GhiChu TEXT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiPhongThiNghiem (Ma, Ten) VALUES 
(1, 'Phòng lab thí nghiệm hóa học, vật lý'),
(2, 'Phòng thí nghiệm y tế'),
(3, 'Phòng thí nghiệm y tế công cộng'),
(4, 'Phòng thí nghiệm nghiên cứu và sản xuất các loại thuốc hoặc các công nghệ đặc biệt'),
(5, 'Phòng thí nghiệm phương tiện truyền thông'),
(6, 'Phòng thí nghiệm nghiên cứu, học tập'),
(7, 'Phòng lab chiếu phim hoặc phòng tối'),
(8, 'Phòng thí nghiệm máy tính'),
(9, 'Phòng thí nghiệm bí mật để sản xuất các loại thuốc hoặc các công nghệ bất hợp pháp'),
(10, 'Phòng lab STEM');
