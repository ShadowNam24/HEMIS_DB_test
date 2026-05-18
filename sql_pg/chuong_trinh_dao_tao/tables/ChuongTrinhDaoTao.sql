-- =============================================
-- Bảng: ChuongTrinhDaoTao (Chương trình đào tạo)
-- Mô tả: Lưu trữ thông tin chương trình đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE ChuongTrinhDaoTao (
    ID SERIAL PRIMARY KEY,
    MaNganhDaoTao VARCHAR(20) NOT NULL,
    MaChuongTrinhDaoTao VARCHAR(50) NOT NULL,
    TenChuongTrinh VARCHAR(500) NOT NULL,
    TenChuongTrinhTiengAnh VARCHAR(500) NULL,
    NamBatDauTuyenSinh INT NOT NULL,
    TenCoSoDaoTaoNuocNgoai VARCHAR(500) NULL,
    MaLoaiChuongTrinhDaoTao INT NOT NULL,
    MaHinhThucDaoTao VARCHAR(10) NOT NULL,
    MaLoaiChuongTrinhLienKetDaoTao INT NULL,
    DiaDiemDaoTao VARCHAR(500) NULL,
    MaHocCheDaoTao INT NOT NULL,
    MaQuocGiaTruSoChinh VARCHAR(10) NULL,
    NgayBanHanhChuanDauRa DATE NOT NULL,
    MaTrinhDoDaoTao INT NOT NULL,
    ThoiGianDaoTaoChuan INT NOT NULL,
    ChuanDauRa TEXT NULL,
    MaDonViCapBang INT NULL,
    CacLoaiChungChiChapThuan VARCHAR(500) NULL,
    DonViThucHienChuongTrinh VARCHAR(500) NULL,
    MaTrangThaiChuongTrinh INT NULL,
    ChuanDauRaNgoaiNgu TEXT NULL,
    ChuanDauRaTinHoc TEXT NULL,
    HocPhiTaiVietNam DECIMAL(18,0) NULL,
    HocPhiTaiNuocNgoai DECIMAL(18,0) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_CTDT_NganhDaoTao FOREIGN KEY (MaNganhDaoTao) 
        REFERENCES DM_NganhDaoTao(Ma),
    CONSTRAINT FK_CTDT_LoaiCTDT FOREIGN KEY (MaLoaiChuongTrinhDaoTao) 
        REFERENCES DM_LoaiChuongTrinhDaoTao(Ma),
    CONSTRAINT FK_CTDT_HinhThucDaoTao FOREIGN KEY (MaHinhThucDaoTao) 
        REFERENCES DM_HinhThucDaoTao(Ma),
    CONSTRAINT FK_CTDT_LoaiLienKet FOREIGN KEY (MaLoaiChuongTrinhLienKetDaoTao) 
        REFERENCES DM_LoaiChuongTrinhLienKetDaoTao(Ma),
    CONSTRAINT FK_CTDT_HocCheDaoTao FOREIGN KEY (MaHocCheDaoTao) 
        REFERENCES DM_HocCheDaoTao(Ma),
    CONSTRAINT FK_CTDT_QuocGia FOREIGN KEY (MaQuocGiaTruSoChinh) 
        REFERENCES DM_QuocTich(Ma),
    CONSTRAINT FK_CTDT_TrinhDoDaoTao FOREIGN KEY (MaTrinhDoDaoTao) 
        REFERENCES DM_TrinhDoDaoTao(Ma),
    CONSTRAINT FK_CTDT_DonViCapBang FOREIGN KEY (MaDonViCapBang) 
        REFERENCES DM_DonViCapBang(Ma),
    CONSTRAINT FK_CTDT_TrangThai FOREIGN KEY (MaTrangThaiChuongTrinh) 
        REFERENCES DM_TrangThaiChuongTrinhDaoTao(Ma),
        
    CONSTRAINT UQ_CTDT_MaChuongTrinh UNIQUE (MaChuongTrinhDaoTao)
);

-- Indexes
CREATE INDEX IX_CTDT_MaNganhDaoTao ON ChuongTrinhDaoTao(MaNganhDaoTao);
CREATE INDEX IX_CTDT_MaChuongTrinhDaoTao ON ChuongTrinhDaoTao(MaChuongTrinhDaoTao);
CREATE INDEX IX_CTDT_TenChuongTrinh ON ChuongTrinhDaoTao(TenChuongTrinh);
CREATE INDEX IX_CTDT_NamBatDauTuyenSinh ON ChuongTrinhDaoTao(NamBatDauTuyenSinh);
CREATE INDEX IX_CTDT_MaTrinhDoDaoTao ON ChuongTrinhDaoTao(MaTrinhDoDaoTao);
CREATE INDEX IX_CTDT_MaTrangThaiChuongTrinh ON ChuongTrinhDaoTao(MaTrangThaiChuongTrinh);
