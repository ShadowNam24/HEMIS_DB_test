-- =============================================
-- Bảng: HocTapHocVien (Thông tin học tập học viên cao học)
-- Mô tả: Lưu trữ thông tin học tập của học viên
-- PostgreSQL Version
-- =============================================

CREATE TABLE HocTapHocVien (
    ID SERIAL PRIMARY KEY,
    NguoiHocID INT NOT NULL,
    MaHocVien VARCHAR(50) NULL,
    
    -- Thông tin tuyển sinh
    MaDoiTuongDauVao INT NOT NULL,
    MaSinhVienNam VARCHAR(2) NOT NULL,
    
    -- Chương trình đào tạo
    MaCTDT VARCHAR(50) NOT NULL,
    MaLoaiHinhDaoTao INT NOT NULL,
    DaoTaoTuNam INT NOT NULL,
    DaoTaoDenNam INT NOT NULL,
    
    -- Thông tin nhập học
    NgayNhapHoc DATE NOT NULL,
    
    -- Trạng thái học
    MaTrangThaiHoc VARCHAR(2) NOT NULL,
    NgayChuyenTrangThai DATE NULL,
    SoQDThoiHocBaoLuu VARCHAR(100) NULL,
    
    -- Thông tin luận văn/luận án
    TenLuanVan VARCHAR(1000) NULL,
    NgayBaoVeCapTruong DATE NULL,
    NgayBaoVeCapCoSo DATE NULL,
    
    -- Thông tin người hướng dẫn
    QuyChuanNHD VARCHAR(200) NULL,
    CCCDNHDChinh VARCHAR(20) NULL,
    CCCDNHDPhu VARCHAR(20) NULL,
    
    -- Thông tin công nhận
    SoQDCongNhan VARCHAR(100) NULL,
    NgayQDCongNhan DATE NULL,
    MaLoaiTotNghiep VARCHAR(2) NULL,
    
    -- Hội đồng bảo vệ cấp cơ sở
    SoQDHDBVCapCS VARCHAR(100) NULL,
    NgayQDHDBVCapCS DATE NULL,
    
    -- Hội đồng bảo vệ cấp trường
    SoQDHDBVCapTruong VARCHAR(100) NULL,
    NgayQDHDBVCapTruong DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_HocTapHV_NguoiHoc FOREIGN KEY (NguoiHocID) 
        REFERENCES NguoiHoc(ID),
    CONSTRAINT FK_HocTapHV_CTDT FOREIGN KEY (MaCTDT) 
        REFERENCES ChuongTrinhDaoTao(MaChuongTrinhDaoTao),
    CONSTRAINT FK_HocTapHV_DoiTuongDauVao FOREIGN KEY (MaDoiTuongDauVao) 
        REFERENCES DM_DoiTuongDauVao(Ma),
    CONSTRAINT FK_HocTapHV_SinhVienNam FOREIGN KEY (MaSinhVienNam) 
        REFERENCES DM_SinhVienNam(Ma),
    CONSTRAINT FK_HocTapHV_LoaiHinhDaoTao FOREIGN KEY (MaLoaiHinhDaoTao) 
        REFERENCES DM_LoaiHinhDaoTao(Ma),
    CONSTRAINT FK_HocTapHV_TrangThaiHoc FOREIGN KEY (MaTrangThaiHoc) 
        REFERENCES DM_TrangThaiHoc(Ma),
    CONSTRAINT FK_HocTapHV_LoaiTotNghiep FOREIGN KEY (MaLoaiTotNghiep) 
        REFERENCES DM_LoaiTotNghiep(Ma),
    CONSTRAINT FK_HocTapHV_NHDChinh FOREIGN KEY (CCCDNHDChinh) 
        REFERENCES CanBo(SoCCCD),
    CONSTRAINT FK_HocTapHV_NHDPhu FOREIGN KEY (CCCDNHDPhu) 
        REFERENCES CanBo(SoCCCD),
    
    CONSTRAINT UQ_HocTapHV_MaHocVien UNIQUE (MaHocVien)
);

CREATE INDEX IX_HocTapHV_NguoiHocID ON HocTapHocVien(NguoiHocID);
CREATE INDEX IX_HocTapHV_MaTrangThaiHoc ON HocTapHocVien(MaTrangThaiHoc);
CREATE INDEX IX_HocTapHV_MaCTDT ON HocTapHocVien(MaCTDT);
CREATE INDEX IX_HocTapHV_NgayNhapHoc ON HocTapHocVien(NgayNhapHoc);
CREATE INDEX IX_HocTapHV_MaHocVien ON HocTapHocVien(MaHocVien);
