-- =============================================
-- Bảng: CoCauToChuc (Cơ cấu tổ chức)
-- Mô tả: Lưu trữ thông tin cơ cấu tổ chức phòng ban
-- PostgreSQL Version
-- =============================================

CREATE TABLE CoCauToChuc (
    ID SERIAL PRIMARY KEY,
    MaPhongBan VARCHAR(50) NOT NULL,
    TenPhongBan VARCHAR(500) NOT NULL,
    MaLoaiPhongBan VARCHAR(50) NOT NULL,
    MaPhongBanCha VARCHAR(50) NULL,
    SoQuyetDinhThanhLap VARCHAR(100) NULL,
    NgayRaQuyetDinh DATE NULL,
    MaTrangThaiHoatDong INT NULL,
    MaDinhDanhDienTu VARCHAR(100) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_CCTC_LoaiPhongBan FOREIGN KEY (MaLoaiPhongBan) 
        REFERENCES DM_LoaiPhongBan(Ma),
    CONSTRAINT FK_CCTC_TrangThaiHoatDong FOREIGN KEY (MaTrangThaiHoatDong) 
        REFERENCES DM_TrangThaiHoatDong(Ma),
    CONSTRAINT FK_CCTC_PhongBanCha FOREIGN KEY (MaPhongBanCha) 
        REFERENCES CoCauToChuc(MaPhongBan),
        
    CONSTRAINT UQ_CCTC_MaPhongBan UNIQUE (MaPhongBan)
);

-- Indexes
CREATE INDEX IX_CCTC_TenPhongBan ON CoCauToChuc(TenPhongBan);
CREATE INDEX IX_CCTC_MaLoaiPhongBan ON CoCauToChuc(MaLoaiPhongBan);
CREATE INDEX IX_CCTC_MaPhongBanCha ON CoCauToChuc(MaPhongBanCha);
CREATE INDEX IX_CCTC_MaTrangThaiHoatDong ON CoCauToChuc(MaTrangThaiHoatDong);
