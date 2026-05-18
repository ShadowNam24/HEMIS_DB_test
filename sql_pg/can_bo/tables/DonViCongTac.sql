-- =============================================
-- Bảng: DonViCongTac (Đơn vị công tác/phòng ban)
-- Mô tả: Lưu trữ thông tin đơn vị công tác của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DonViCongTac (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    MaPhongBan VARCHAR(50) NOT NULL,
    MaChucVu VARCHAR(10) NOT NULL,
    MaHinhThucBoNhiem INT NULL,
    SoQuyetDinh VARCHAR(100) NULL,
    NgayQuyetDinh DATE NULL,
    LaDonViChinh BOOLEAN DEFAULT FALSE,
    LaDonViGiangDay BOOLEAN DEFAULT FALSE,
    HieuLucTuNgay DATE NULL,
    HieuLucDenNgay DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DVCT_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_DVCT_ChucVu FOREIGN KEY (MaChucVu) 
        REFERENCES DM_ChucVu(Ma),
    CONSTRAINT FK_DVCT_HinhThucBoNhiem FOREIGN KEY (MaHinhThucBoNhiem) 
        REFERENCES DM_HinhThucBoNhiem(Ma)
);

-- Indexes
CREATE INDEX IX_DVCT_CanBoID ON DonViCongTac(CanBoID);
CREATE INDEX IX_DVCT_MaPhongBan ON DonViCongTac(MaPhongBan);
CREATE INDEX IX_DVCT_LaDonViChinh ON DonViCongTac(LaDonViChinh);
