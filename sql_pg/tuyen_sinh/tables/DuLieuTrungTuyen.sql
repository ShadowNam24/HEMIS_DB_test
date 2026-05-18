-- =============================================
-- Bảng: DuLieuTrungTuyen (Dữ liệu trúng tuyển)
-- Mô tả: Lưu trữ thông tin dữ liệu trúng tuyển
-- PostgreSQL Version
-- =============================================

CREATE TABLE DuLieuTrungTuyen (
    ID SERIAL PRIMARY KEY,
    
    SoCCCD VARCHAR(20) NOT NULL,
    HoVaTen VARCHAR(200) NOT NULL,
    MaTuyenSinh VARCHAR(50) NOT NULL,
    MaChuongTrinhDaoTao VARCHAR(50) NULL,
    KhoaDaoTaoTrungTuyen VARCHAR(50) NULL,
    MaDoiTuongTuyenSinh INT NULL,
    MaHinhThucTuyenSinh INT NULL,
    MaDoiTuongUuTien VARCHAR(2) NULL,
    MaKhuVucTuyenSinh INT NULL,
    TruongTHPT VARCHAR(500) NULL,
    ToHopMonTrungTuyen VARCHAR(200) NULL,
    DiemMon1 DECIMAL(4,2) NULL,
    DiemMon2 DECIMAL(4,2) NULL,
    DiemMon3 DECIMAL(4,2) NULL,
    DiemUuTien DECIMAL(4,2) NULL,
    TongDiemXetTuyen DECIMAL(5,2) NULL,
    SoQuyetDinhTrungTuyen VARCHAR(100) NULL,
    NgayBanHanhQDTrungTuyen DATE NULL,
    MaCTDTTotNghiepDaiHoc VARCHAR(50) NULL,
    MaNganhTotNghiepDaiHoc VARCHAR(20) NULL,
    MaCTDTTotNghiepThacSi VARCHAR(50) NULL,
    MaNganhTotNghiepThacSi VARCHAR(20) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DLTT_DoiTuongTuyenSinh FOREIGN KEY (MaDoiTuongTuyenSinh) 
        REFERENCES DM_DoiTuongDauVao(Ma),
    CONSTRAINT FK_DLTT_HinhThucTuyenSinh FOREIGN KEY (MaHinhThucTuyenSinh) 
        REFERENCES DM_HinhThucTuyenSinh(Ma),
    CONSTRAINT FK_DLTT_DoiTuongUuTien FOREIGN KEY (MaDoiTuongUuTien) 
        REFERENCES DM_DoiTuongUuTien(Ma),
    CONSTRAINT FK_DLTT_KhuVucTuyenSinh FOREIGN KEY (MaKhuVucTuyenSinh) 
        REFERENCES DM_KhuVucTuyenSinh(Ma),
    CONSTRAINT FK_DLTT_ChuongTrinhDaoTao FOREIGN KEY (MaChuongTrinhDaoTao) 
        REFERENCES ChuongTrinhDaoTao(MaChuongTrinhDaoTao),
        
    CONSTRAINT UQ_DLTT_MaTuyenSinh UNIQUE (MaTuyenSinh),
    CONSTRAINT UQ_DLTT_SoCCCD UNIQUE (SoCCCD),
    
    CONSTRAINT CK_DLTT_DiemMon1 CHECK (DiemMon1 IS NULL OR (DiemMon1 >= 0 AND DiemMon1 <= 10)),
    CONSTRAINT CK_DLTT_DiemMon2 CHECK (DiemMon2 IS NULL OR (DiemMon2 >= 0 AND DiemMon2 <= 10)),
    CONSTRAINT CK_DLTT_DiemMon3 CHECK (DiemMon3 IS NULL OR (DiemMon3 >= 0 AND DiemMon3 <= 10)),
    CONSTRAINT CK_DLTT_DiemUuTien CHECK (DiemUuTien IS NULL OR DiemUuTien >= 0),
    CONSTRAINT CK_DLTT_TongDiem CHECK (TongDiemXetTuyen IS NULL OR TongDiemXetTuyen >= 0)
);

-- Indexes
CREATE INDEX IX_DLTT_SoCCCD ON DuLieuTrungTuyen(SoCCCD);
CREATE INDEX IX_DLTT_MaTuyenSinh ON DuLieuTrungTuyen(MaTuyenSinh);
CREATE INDEX IX_DLTT_HoVaTen ON DuLieuTrungTuyen(HoVaTen);
CREATE INDEX IX_DLTT_MaDoiTuongTuyenSinh ON DuLieuTrungTuyen(MaDoiTuongTuyenSinh);
CREATE INDEX IX_DLTT_MaHinhThucTuyenSinh ON DuLieuTrungTuyen(MaHinhThucTuyenSinh);
CREATE INDEX IX_DLTT_MaDoiTuongUuTien ON DuLieuTrungTuyen(MaDoiTuongUuTien);
CREATE INDEX IX_DLTT_MaKhuVucTuyenSinh ON DuLieuTrungTuyen(MaKhuVucTuyenSinh);
CREATE INDEX IX_DLTT_MaChuongTrinhDaoTao ON DuLieuTrungTuyen(MaChuongTrinhDaoTao);
