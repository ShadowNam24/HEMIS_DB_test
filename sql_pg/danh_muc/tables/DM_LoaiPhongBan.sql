-- =============================================
-- Bảng: DM_LoaiPhongBan (Danh mục loại phòng ban)
-- Mô tả: Lưu trữ danh mục loại phòng ban
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_LoaiPhongBan (
    Ma VARCHAR(50) PRIMARY KEY,
    TenLoaiPhongBan VARCHAR(200) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_LoaiPhongBan (Ma, TenLoaiPhongBan) VALUES
('Khoa', 'Khoa'),
('HoiCuuChienBinh', 'Hội cựu chiến binh'),
('BoMon', 'Bộ môn'),
('TTGDQPAN', 'Trung tâm giáo dục quốc phòng an ninh'),
('ChiBoDang', 'Chi bộ đảng'),
('VanPhong', 'Văn phòng'),
('Ban', 'Ban, Xưởng, Trạm'),
('DangBoTruong', 'Đảng bộ trường'),
('Phong', 'Phòng'),
('Vien', 'Viện'),
('CTCTHSSV', 'Phòng/Ban CTCT HSSV'),
('TrungTam', 'Trung tâm'),
('TrungTamThucHanh', 'Trung tâm thực hành'),
('DangBoBoPhan', 'Đảng bộ bộ phận'),
('KHCN', 'Phòng/Ban KHCN'),
('DMST', 'Bộ phận phụ trách đổi mới sáng tạo'),
('TTDH', 'Trường thuộc đại học');
