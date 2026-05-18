-- =============================================
-- Bảng: DatDai
-- Mô tả: CƠ SỞ VẬT CHẤT VÀ TRANG THIẾT BỊ ĐẤT ĐAI
-- PostgreSQL Version
-- =============================================

CREATE TABLE DatDai (
    ID SERIAL PRIMARY KEY,
    MaGiayChungNhanQuyenSoHuu VARCHAR(50) NOT NULL,
    DienTichDat DECIMAL(18, 2) NOT NULL,
    MaHinhThucSuDung INT NOT NULL,
    TenNguoiSoHuu VARCHAR(255) NULL,
    MinhChungQuyenSoHuu VARCHAR(255) NULL,
    MaMucDichSuDungDat INT NULL,
    NamBatDauSuDung INT NULL,
    ThoiGianSuDung INT NULL,
    DienTichDatDaSuDung DECIMAL(18, 2) NOT NULL,
    MaTinhTrangSuDung INT NOT NULL,
    NgayChuyenTrangThai VARCHAR(10) NULL,
    MaTinhThanhPho INT NOT NULL,
    MaXaPhuong INT NOT NULL,
    DiaChi VARCHAR(255) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DD_HinhThucSuDung FOREIGN KEY (MaHinhThucSuDung) 
        REFERENCES DM_HinhThucSuDung(Ma),
    CONSTRAINT FK_DD_MucDichSuDungDat FOREIGN KEY (MaMucDichSuDungDat) 
        REFERENCES DM_MucDichSuDungDat(Ma),
    CONSTRAINT FK_DD_TinhTrangSuDung FOREIGN KEY (MaTinhTrangSuDung) 
        REFERENCES DM_TrangThaiSuDungCSVC(Ma),
    CONSTRAINT FK_DD_TinhThanhPho FOREIGN KEY (MaTinhThanhPho) 
        REFERENCES DM_TinhThanhPho(ID),
    CONSTRAINT FK_DD_XaPhuong FOREIGN KEY (MaXaPhuong) 
        REFERENCES DM_XaPhuong(ID),

    CONSTRAINT UQ_DD_MaGiayChungNhan UNIQUE (MaGiayChungNhanQuyenSoHuu)
);

-- Indexes
CREATE INDEX IX_DatDai_MaGiayChungNhanQuyenSoHuu ON DatDai(MaGiayChungNhanQuyenSoHuu);
CREATE INDEX IX_DatDai_MaTinhTrangSuDung ON DatDai(MaTinhTrangSuDung);
