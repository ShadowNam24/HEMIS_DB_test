-- =============================================
-- Bảng: SachDaXuatBan (Sách đã xuất bản)
-- Mô tả: Lưu trữ thông tin sách đã xuất bản
-- PostgreSQL Version
-- =============================================

CREATE TABLE SachDaXuatBan (
    ID SERIAL PRIMARY KEY,
    MaSach VARCHAR(36) NOT NULL UNIQUE,
    MaNhiemVuKHCN VARCHAR(36),
    TenSach VARCHAR(255) NOT NULL,
    MaLoaiSach VARCHAR(50) NOT NULL,
    MaChuanISBN VARCHAR(50),
    SoTrang INT,
    NhaXuatBan VARCHAR(255),
    NamXuatBan INT,
    NamViet INT,
    MaDangTaiLieu VARCHAR(50),
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_Sach_NhiemVu FOREIGN KEY (MaNhiemVuKHCN) 
        REFERENCES NhiemVuKHCN(MaNhiemVu),
    CONSTRAINT FK_Sach_LoaiSach FOREIGN KEY (MaLoaiSach) 
        REFERENCES DM_LoaiSachTapChi(Ma),
    CONSTRAINT FK_Sach_DangTaiLieu FOREIGN KEY (MaDangTaiLieu) 
        REFERENCES DM_TaiLieu(Ma)
);

CREATE INDEX IX_Sach_MaNhiemVu ON SachDaXuatBan(MaNhiemVuKHCN);
CREATE INDEX IX_Sach_LoaiSach ON SachDaXuatBan(MaLoaiSach);
CREATE INDEX IX_Sach_DangTaiLieu ON SachDaXuatBan(MaDangTaiLieu);
