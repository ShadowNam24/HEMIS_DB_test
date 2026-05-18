-- =============================================
-- Bảng: HoiDongTruong (Hội đồng trường)
-- Mô tả: Lưu trữ danh sách thành viên Hội đồng trường
-- PostgreSQL Version
-- =============================================

CREATE TABLE HoiDongTruong (
    ID SERIAL PRIMARY KEY,
    SoCCCD VARCHAR(20) NOT NULL,
    MaChucDanhHoiDong INT NOT NULL,
    SoQuyetDinh VARCHAR(100) NOT NULL,
    NgayRaQuyetDinh DATE NOT NULL,
    DonViKyQuyetDinh VARCHAR(200) NOT NULL,
    ThoiHanChucDanh VARCHAR(100) NULL,
    MaTrangThaiLamViec INT NOT NULL,
    NgayChuyenTrangThai DATE NULL,
    FileMinhChung TEXT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_HDT_CanBo FOREIGN KEY (SoCCCD) 
        REFERENCES CanBo(SoCCCD),
    CONSTRAINT FK_HDT_ChucDanhHoiDong FOREIGN KEY (MaChucDanhHoiDong) 
        REFERENCES DM_ChucDanhHoiDong(Ma),
    CONSTRAINT FK_HDT_TrangThaiLamViec FOREIGN KEY (MaTrangThaiLamViec) 
        REFERENCES DM_TrangThaiLamViec(Ma)
);

-- Indexes
CREATE INDEX IX_HDT_SoCCCD ON HoiDongTruong(SoCCCD);
CREATE INDEX IX_HDT_MaTrangThaiLamViec ON HoiDongTruong(MaTrangThaiLamViec);
