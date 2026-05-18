-- =============================================
-- Bảng: PhongHocGiangDuongHoiTruong
-- Mô tả: PHÒNG HỌC, GIẢNG ĐƯỜNG, HỘI TRƯỜNG
-- PostgreSQL Version
-- =============================================

CREATE TABLE PhongHocGiangDuongHoiTruong (
    ID SERIAL PRIMARY KEY,
    MaPhongHocGiangDuongHoiTruong VARCHAR(50) NOT NULL,
    TenPhongHocGiangDuongHoiTruong VARCHAR(255) NOT NULL,
    DienTich DECIMAL(18, 2) NOT NULL,
    MaHinhThucSoHuu INT NOT NULL,
    NamDuaVaoSuDung INT NULL,
    DiaChi VARCHAR(255) NULL,
    MaTinhTrangSuDung INT NOT NULL, 
    NgayChuyenTrangThai VARCHAR(10) NULL,
    QuyMoChoNgoi INT NOT NULL,
    MaTinhTrangCSVC INT NOT NULL,
    MaPhanLoaiCSVC INT NOT NULL,
    MaLoaiPhongHoc INT NULL, 
    MaLoaiDeAnChuongTrinh INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_PHGDHT_HinhThucSoHuu FOREIGN KEY (MaHinhThucSoHuu) 
        REFERENCES DM_HinhThucSoHuu(Ma),
    CONSTRAINT FK_PHGDHT_TinhTrangSuDung FOREIGN KEY (MaTinhTrangSuDung) 
        REFERENCES DM_TrangThaiSuDungCSVC(Ma),
    CONSTRAINT FK_PHGDHT_TinhTrangCSVC FOREIGN KEY (MaTinhTrangCSVC) 
        REFERENCES DM_TinhTrangCSVC(Ma),
    CONSTRAINT FK_PHGDHT_PhanLoaiCSVC FOREIGN KEY (MaPhanLoaiCSVC) 
        REFERENCES DM_PhanLoaiCSVC(Ma),
    CONSTRAINT FK_PHGDHT_LoaiPhongHoc FOREIGN KEY (MaLoaiPhongHoc) 
        REFERENCES DM_LoaiPhongHoc(Ma),
    CONSTRAINT FK_PHGDHT_LoaiDeAnChuongTrinh FOREIGN KEY (MaLoaiDeAnChuongTrinh) 
        REFERENCES DM_LoaiDeAnChuongTrinh(Ma),

    CONSTRAINT UQ_PHGDHT_MaPhong UNIQUE (MaPhongHocGiangDuongHoiTruong)
);

-- Indexes
CREATE INDEX IX_PHGDHT_MaPhong ON PhongHocGiangDuongHoiTruong(MaPhongHocGiangDuongHoiTruong);
CREATE INDEX IX_PHGDHT_MaTinhTrangCSVC ON PhongHocGiangDuongHoiTruong(MaTinhTrangCSVC);
CREATE INDEX IX_PHGDHT_MaPhanLoaiCSVC ON PhongHocGiangDuongHoiTruong(MaPhanLoaiCSVC);
