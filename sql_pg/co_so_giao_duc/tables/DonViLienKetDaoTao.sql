-- =============================================
-- Bảng: DonViLienKetDaoTao (Đơn vị liên kết đào tạo giáo dục)
-- Mô tả: Lưu trữ thông tin đơn vị liên kết đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE DonViLienKetDaoTao (
    ID SERIAL PRIMARY KEY,
    MaDonViLienKet VARCHAR(50) NOT NULL,
    TenDonViLienKet VARCHAR(500) NOT NULL,
    DiaChi VARCHAR(500) NULL,
    DienThoai VARCHAR(20) NULL,
    MaLoaiLienKet VARCHAR(2) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DVLKDT_LoaiLienKet FOREIGN KEY (MaLoaiLienKet) 
        REFERENCES DM_LoaiLienKet(Ma),
        
    CONSTRAINT UQ_DVLKDT_MaDonVi UNIQUE (MaDonViLienKet)
);

-- Indexes
CREATE INDEX IX_DVLKDT_TenDonVi ON DonViLienKetDaoTao(TenDonViLienKet);
CREATE INDEX IX_DVLKDT_MaLoaiLienKet ON DonViLienKetDaoTao(MaLoaiLienKet);
