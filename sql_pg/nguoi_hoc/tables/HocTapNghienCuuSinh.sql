-- =============================================
-- Bảng: HocTapNghienCuuSinh (Thông tin học tập nghiên cứu sinh)
-- Mô tả: Lưu trữ thông tin học tập của nghiên cứu sinh
-- PostgreSQL Version
-- =============================================

CREATE TABLE HocTapNghienCuuSinh (
    ID SERIAL PRIMARY KEY,
    NguoiHocID INT NOT NULL,
    MaHocVienNCS VARCHAR(50) NULL,
    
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
    
    CONSTRAINT FK_HocTapNCS_NguoiHoc FOREIGN KEY (NguoiHocID) 
        REFERENCES NguoiHoc(ID),
    CONSTRAINT FK_HocTapNCS_CTDT FOREIGN KEY (MaCTDT) 
        REFERENCES ChuongTrinhDaoTao(MaChuongTrinhDaoTao),
    CONSTRAINT FK_HocTapNCS_DoiTuongDauVao FOREIGN KEY (MaDoiTuongDauVao) 
        REFERENCES DM_DoiTuongDauVao(Ma),
    CONSTRAINT FK_HocTapNCS_SinhVienNam FOREIGN KEY (MaSinhVienNam) 
        REFERENCES DM_SinhVienNam(Ma),
    CONSTRAINT FK_HocTapNCS_LoaiHinhDaoTao FOREIGN KEY (MaLoaiHinhDaoTao) 
        REFERENCES DM_LoaiHinhDaoTao(Ma),
    CONSTRAINT FK_HocTapNCS_TrangThaiHoc FOREIGN KEY (MaTrangThaiHoc) 
        REFERENCES DM_TrangThaiHoc(Ma),
    CONSTRAINT FK_HocTapNCS_LoaiTotNghiep FOREIGN KEY (MaLoaiTotNghiep) 
        REFERENCES DM_LoaiTotNghiep(Ma),
    CONSTRAINT FK_HocTapNCS_NHDChinh FOREIGN KEY (CCCDNHDChinh) 
        REFERENCES CanBo(SoCCCD),
    CONSTRAINT FK_HocTapNCS_NHDPhu FOREIGN KEY (CCCDNHDPhu) 
        REFERENCES CanBo(SoCCCD),
    
    CONSTRAINT UQ_HocTapNCS_MaHocVienNCS UNIQUE (MaHocVienNCS)
);

CREATE INDEX IX_HocTapNCS_NguoiHocID ON HocTapNghienCuuSinh(NguoiHocID);
CREATE INDEX IX_HocTapNCS_MaTrangThaiHoc ON HocTapNghienCuuSinh(MaTrangThaiHoc);
CREATE INDEX IX_HocTapNCS_MaCTDT ON HocTapNghienCuuSinh(MaCTDT);
CREATE INDEX IX_HocTapNCS_NgayNhapHoc ON HocTapNghienCuuSinh(NgayNhapHoc);
CREATE INDEX IX_HocTapNCS_MaHocVienNCS ON HocTapNghienCuuSinh(MaHocVienNCS);
