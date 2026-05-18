-- =============================================
-- Bảng: ThuVienTrungTamHocLieu
-- Mô tả: THƯ VIỆN TRUNG TÂM HỌC LIỆU
-- PostgreSQL Version
-- =============================================

CREATE TABLE ThuVienTrungTamHocLieu (
    ID SERIAL PRIMARY KEY,
    MaThuvienVaTrungTamHocLieu VARCHAR(50) NOT NULL,
    TenThuvienVaTrungTamHocLieu VARCHAR(255) NOT NULL,
    NamDuaVaoSuDung INT NULL,
    DiaChi VARCHAR(255) NULL,
    MaTinhTrangSuDung INT NOT NULL,
    NgayChuyenTrangThai VARCHAR(10) NULL,
    DienTich DECIMAL(18, 2) NULL,
    DienTichPhongDoc DECIMAL(18, 2) NULL,
    SoPhongDoc INT NULL,
    SoLuongMayTinh INT NULL,
    SoLuongChoNgoiDocSach INT NULL,
    MaTinhTrangCSVC INT NOT NULL,
    MaHinhThucSoHuu INT NOT NULL,
    SoLuongSach INT NULL,
    SoLuongTapChi INT NULL,
    SoLuongSachDienTu INT NULL,
    SoLuongTapChiDienTu INT NULL,
    SoLuongThuVienLienKetTrongNuoc INT NULL,
    SoLuongThuVienDienTuLienKetNuocNgoai INT NULL,
    SoLuongDauSach INT NULL,
    SoLuongDauTapChi INT NULL,
    SoLuongDauSachDienTu INT NULL,
    SoLuongDauTapChiDienTu INT NULL,
    SoDauSachDienTuCoTruyCapTrucTuyen INT NULL,
    SoDauSachCoBanIn INT NULL,
    SoBanSachInCoTheMuonTrucTiep INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_TVTTHL_TinhTrangCSVC FOREIGN KEY (MaTinhTrangCSVC) 
        REFERENCES DM_TinhTrangCSVC(Ma),
    CONSTRAINT FK_TVTTHL_TinhTrangSuDung FOREIGN KEY (MaTinhTrangSuDung) 
        REFERENCES DM_TrangThaiSuDungCSVC(Ma),
    CONSTRAINT FK_TVTTHL_HinhThucSoHuu FOREIGN KEY (MaHinhThucSoHuu) 
        REFERENCES DM_HinhThucSoHuu(Ma),

    CONSTRAINT UQ_TVTTHL_MaThuVien UNIQUE (MaThuvienVaTrungTamHocLieu)
);

-- Indexes
CREATE INDEX IX_TVTTHL_MaThuVien ON ThuVienTrungTamHocLieu(MaThuvienVaTrungTamHocLieu);
CREATE INDEX IX_TVTTHL_MaTinhTrangCSVC ON ThuVienTrungTamHocLieu(MaTinhTrangCSVC);
