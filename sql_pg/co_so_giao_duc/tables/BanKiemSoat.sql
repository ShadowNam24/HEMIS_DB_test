-- =============================================
-- Bảng: BanKiemSoat (Ban kiểm soát)
-- Mô tả: Lưu trữ danh sách thành viên Ban kiểm soát
-- PostgreSQL Version
-- =============================================

CREATE TABLE BanKiemSoat (
    ID SERIAL PRIMARY KEY,
    SoCCCD VARCHAR(20) NOT NULL,
    MaChucDanhHoiDong INT NOT NULL,
    SoQuyetDinh VARCHAR(100) NOT NULL,
    NgayRaQuyetDinh DATE NOT NULL,
    MaTrangThaiLamViec INT NOT NULL,
    NgayChuyenTrangThai DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_BKS_CanBo FOREIGN KEY (SoCCCD) 
        REFERENCES CanBo(SoCCCD),
    CONSTRAINT FK_BKS_ChucDanhHoiDong FOREIGN KEY (MaChucDanhHoiDong) 
        REFERENCES DM_ChucDanhHoiDong(Ma),
    CONSTRAINT FK_BKS_TrangThaiLamViec FOREIGN KEY (MaTrangThaiLamViec) 
        REFERENCES DM_TrangThaiLamViec(Ma)
);

-- Indexes
CREATE INDEX IX_BKS_SoCCCD ON BanKiemSoat(SoCCCD);
CREATE INDEX IX_BKS_MaTrangThaiLamViec ON BanKiemSoat(MaTrangThaiLamViec);
