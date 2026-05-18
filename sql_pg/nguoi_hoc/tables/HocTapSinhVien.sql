-- =============================================
-- Bảng: HocTapSinhVien (Thông tin học tập sinh viên)
-- Mô tả: Lưu trữ thông tin học tập của sinh viên
-- PostgreSQL Version
-- =============================================

CREATE TABLE HocTapSinhVien (
    ID SERIAL PRIMARY KEY,
    NguoiHocID INT NOT NULL,
    MaSinhVien VARCHAR(50) NULL,
    
    -- Thông tin tuyển sinh
    MaDoiTuongDauVao INT NOT NULL,
    SoQDTrungTuyen VARCHAR(100) NULL,
    NgayKyQDTrungTuyen DATE NULL,
    MaSinhVienNam VARCHAR(2) NOT NULL,
    KetQuaTuyenSinh VARCHAR(500) NULL,
    
    -- Chương trình đào tạo
    MaCTDT VARCHAR(50) NOT NULL,
    MaLoaiHinhDaoTao INT NOT NULL,
    DaoTaoTuNam INT NOT NULL,
    DaoTaoDenNam INT NOT NULL,
    
    -- Thông tin khoa, lớp
    Khoa VARCHAR(200) NULL,
    LopSinhHoat VARCHAR(100) NULL,
    
    -- Các thông tin khác
    BangTNLienThong INT DEFAULT 2,
    ONoiTru INT DEFAULT 2,        
    NgayNhapHoc DATE NOT NULL,
    
    -- Trạng thái học
    MaTrangThaiHoc VARCHAR(2) NOT NULL,
    NgayChuyenTrangThai DATE NULL,
    SoQDThoiHocBaoLuu VARCHAR(100) NULL,
    
    -- Thông tin tốt nghiệp
    ThoiGianTotNghiep DATE NULL,
    MaLoaiTotNghiep VARCHAR(2) NULL,
    SoQDTotNghiep VARCHAR(100) NULL,
    NgayQDCongNhanTN DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_HocTapSV_NguoiHoc FOREIGN KEY (NguoiHocID) 
        REFERENCES NguoiHoc(ID),
    CONSTRAINT FK_HocTapSV_CTDT FOREIGN KEY (MaCTDT) 
        REFERENCES ChuongTrinhDaoTao(MaChuongTrinhDaoTao),
    CONSTRAINT FK_HocTapSV_DoiTuongDauVao FOREIGN KEY (MaDoiTuongDauVao) 
        REFERENCES DM_DoiTuongDauVao(Ma),
    CONSTRAINT FK_HocTapSV_SinhVienNam FOREIGN KEY (MaSinhVienNam) 
        REFERENCES DM_SinhVienNam(Ma),
    CONSTRAINT FK_HocTapSV_LoaiHinhDaoTao FOREIGN KEY (MaLoaiHinhDaoTao) 
        REFERENCES DM_LoaiHinhDaoTao(Ma),
    CONSTRAINT FK_HocTapSV_TrangThaiHoc FOREIGN KEY (MaTrangThaiHoc) 
        REFERENCES DM_TrangThaiHoc(Ma),
    CONSTRAINT FK_HocTapSV_LoaiTotNghiep FOREIGN KEY (MaLoaiTotNghiep) 
        REFERENCES DM_LoaiTotNghiep(Ma),
    CONSTRAINT FK_HocTapSV_BangTNLienThong FOREIGN KEY (BangTNLienThong) 
         REFERENCES DM_LuaChon(Ma),
    CONSTRAINT FK_HocTapSV_ONoiTru FOREIGN KEY (ONoiTru) 
         REFERENCES DM_LuaChon(Ma),
    
    CONSTRAINT UQ_HocTapSV_MaSinhVien UNIQUE (MaSinhVien)
);

CREATE INDEX IX_HocTapSV_NguoiHocID ON HocTapSinhVien(NguoiHocID);
CREATE INDEX IX_HocTapSV_MaTrangThaiHoc ON HocTapSinhVien(MaTrangThaiHoc);
CREATE INDEX IX_HocTapSV_MaCTDT ON HocTapSinhVien(MaCTDT);
CREATE INDEX IX_HocTapSV_MaLoaiHinhDaoTao ON HocTapSinhVien(MaLoaiHinhDaoTao);
CREATE INDEX IX_HocTapSV_NgayNhapHoc ON HocTapSinhVien(NgayNhapHoc);
CREATE INDEX IX_HocTapSV_DaoTaoTuNam ON HocTapSinhVien(DaoTaoTuNam);
CREATE INDEX IX_HocTapSV_MaSinhVien ON HocTapSinhVien(MaSinhVien);
