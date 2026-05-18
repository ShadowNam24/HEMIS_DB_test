-- =============================================
-- Bảng: TapChiKhoaHoc (Tạp chí khoa học)
-- Mô tả: Lưu trữ thông tin tạp chí khoa học
-- PostgreSQL Version
-- =============================================

CREATE TABLE TapChiKhoaHoc (
    ID SERIAL PRIMARY KEY,
    MaTapChi VARCHAR(36) NOT NULL UNIQUE,
    TenTapChiTiengViet VARCHAR(255) NOT NULL,
    TenTapChiTiengAnh VARCHAR(255),
    MaChuanISSN VARCHAR(50),
    MaLinhVucXuatBan INT,
    MaXepLoaiTapChi VARCHAR(50),
    SoBaiBaoNam INT,
    NamPhatHanh INT,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_TapChi_LinhVuc FOREIGN KEY (MaLinhVucXuatBan) 
        REFERENCES DM_LinhVucNghienCuu(Ma),
    CONSTRAINT FK_TapChi_XepLoai FOREIGN KEY (MaXepLoaiTapChi) 
        REFERENCES DM_TapChiTrongNuoc(Ma)
);

CREATE INDEX IX_TapChi_LinhVuc ON TapChiKhoaHoc(MaLinhVucXuatBan);
CREATE INDEX IX_TapChi_XepLoai ON TapChiKhoaHoc(MaXepLoaiTapChi);
