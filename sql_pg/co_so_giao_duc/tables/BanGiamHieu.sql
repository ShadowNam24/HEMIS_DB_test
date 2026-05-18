-- =============================================
-- Bảng: BanGiamHieu (Ban giám hiệu)
-- Mô tả: Lưu trữ danh sách thành viên Ban giám hiệu
-- PostgreSQL Version
-- =============================================

CREATE TABLE BanGiamHieu (
    ID SERIAL PRIMARY KEY,
    SoCCCD VARCHAR(20) NOT NULL,
    MaChucVu INT NOT NULL,
    SoQuyetDinhThanhLap VARCHAR(100) NOT NULL,
    NgayRaQuyetDinh DATE NOT NULL,
    NoiBanHanhQuyetDinh VARCHAR(200) NULL,
    ThoiHanChucVu VARCHAR(100) NULL,
    MaTrangThaiLamViec INT NOT NULL,
    NgayChuyenTrangThai DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_BGH_CanBo FOREIGN KEY (SoCCCD) 
        REFERENCES CanBo(SoCCCD),
    CONSTRAINT FK_BGH_ChucVu FOREIGN KEY (MaChucVu) 
        REFERENCES DM_ChucVuCoQuanCongTac(Ma),
    CONSTRAINT FK_BGH_TrangThaiLamViec FOREIGN KEY (MaTrangThaiLamViec) 
        REFERENCES DM_TrangThaiLamViec(Ma)
);

-- Indexes
CREATE INDEX IX_BGH_SoCCCD ON BanGiamHieu(SoCCCD);
CREATE INDEX IX_BGH_MaTrangThaiLamViec ON BanGiamHieu(MaTrangThaiLamViec);
