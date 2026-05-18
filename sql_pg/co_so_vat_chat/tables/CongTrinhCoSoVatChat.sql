-- =============================================
-- Bảng: CongTrinhCoSoVatChat
-- Mô tả: CÔNG TRÌNH CƠ SỞ VẬT CHẤT
-- PostgreSQL Version
-- =============================================

CREATE TABLE CongTrinhCoSoVatChat (
    ID SERIAL PRIMARY KEY,
    MaCongTrinh VARCHAR(50) NOT NULL,
    TenCongTrinh VARCHAR(255) NOT NULL,
    MaLoaiCongTrinhCSVC INT NOT NULL,
    MaMucDichSuDungCSVC INT NOT NULL,
    DoiTuongSuDung VARCHAR(255) NULL,
    DienTichSanXayDung DECIMAL(18, 2) NOT NULL,
    NamDuaVaoSuDung INT NULL,
    DiaChi VARCHAR(255) NULL,
    MaTinhTrangSuDung INT NOT NULL,
    NgayChuyenTrangThai VARCHAR(10) NULL,
    VonBanDau DECIMAL(18, 2) NULL,
    VonDauTu DECIMAL(18, 2) NULL,
    MaTinhTrangCSVC INT NOT NULL,
    MaHinhThucSoHuu INT NOT NULL,
    MaLuaChon_CongTrinhTrongNha INT NULL,
    SoPhongOCongVuChoCBGD INT NULL,
    SoChoOChoCBGD INT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_CTCSVC_LoaiCongTrinhCSVC FOREIGN KEY (MaLoaiCongTrinhCSVC) 
        REFERENCES DM_LoaiCongTrinhCSVC(Ma),
    CONSTRAINT FK_CTCSVC_MucDichSuDungCSVC FOREIGN KEY (MaMucDichSuDungCSVC) 
        REFERENCES DM_MucDichSuDungCSVC(Ma),
    CONSTRAINT FK_CTCSVC_TinhTrangSuDung FOREIGN KEY (MaTinhTrangSuDung) 
        REFERENCES DM_TrangThaiSuDungCSVC(Ma),
    CONSTRAINT FK_CTCSVC_TinhTrangCSVC FOREIGN KEY (MaTinhTrangCSVC) 
        REFERENCES DM_TinhTrangCSVC(Ma),
    CONSTRAINT FK_CTCSVC_HinhThucSoHuu FOREIGN KEY (MaHinhThucSoHuu) 
        REFERENCES DM_HinhThucSoHuu(Ma),
    CONSTRAINT FK_CTCSVC_LuaChon_TrongNha FOREIGN KEY (MaLuaChon_CongTrinhTrongNha) 
        REFERENCES DM_LuaChon(Ma),

    CONSTRAINT UQ_CTCSVC_MaCongTrinh UNIQUE (MaCongTrinh)
);

-- Indexes
CREATE INDEX IX_CTCSVC_MaCongTrinh ON CongTrinhCoSoVatChat(MaCongTrinh);
CREATE INDEX IX_CTCSVC_MaLoaiCongTrinhCSVC ON CongTrinhCoSoVatChat(MaLoaiCongTrinhCSVC);
CREATE INDEX IX_CTCSVC_MaTinhTrangCSVC ON CongTrinhCoSoVatChat(MaTinhTrangCSVC);
