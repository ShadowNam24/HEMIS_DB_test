-- =============================================
-- Bảng: CanBo (Thông tin chung cán bộ)
-- Mô tả: Lưu trữ thông tin cá nhân cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE CanBo (
    ID SERIAL PRIMARY KEY,
    Ho VARCHAR(100) NOT NULL,
    Ten VARCHAR(50) NOT NULL,
    NgaySinh DATE NOT NULL,
    SoCCCD VARCHAR(20) NOT NULL,
    MaCanBo VARCHAR(50) NULL,
    MaGioiTinh VARCHAR(2) NOT NULL,
    Email VARCHAR(100) NULL,
    DienThoai VARCHAR(20) NULL,
    SoSoBaoHiem VARCHAR(50) NULL,
    MaQuocTich VARCHAR(10) NOT NULL,
    MaDanToc INT NOT NULL,
    MaTonGiao VARCHAR(2) NULL,
    MaTinhCuTru INT NULL,
    MaXaPhuongCuTru INT NULL,
    MaChucVu VARCHAR(10) NOT NULL,
    MaChucDanhKhoaHoc INT NULL,
    MaChucDanhNgheNghiep INT NOT NULL,
    MaChucDanhGiangVien INT NULL,
    MaChucDanhNghienCuuKH VARCHAR(10) NULL,
    MaNgach VARCHAR(20) NULL,
    MaTrinhDoDaoTao INT NOT NULL,
    MaChuyenMonDaoTao VARCHAR(20) NULL,
    TenNganhVanBang VARCHAR(500) NOT NULL,
    BacSiChuyenKhoaI BOOLEAN DEFAULT FALSE,
    BacSiChuyenKhoaII BOOLEAN DEFAULT FALSE,
    MaNgoaiNgu VARCHAR(10) NULL,
    MaKhungNangLucNN INT NULL,
    MaTrinhDoLLCT VARCHAR(10) NULL,
    MaTrinhDoQLNN VARCHAR(10) NULL,
    MaTrinhDoTinHoc VARCHAR(10) NULL,
    ChungChiSuPhamGV BOOLEAN DEFAULT FALSE,
    MaTrangThaiCanBo INT NOT NULL,
    NgayChuyenTrangThai DATE NULL,
    SoQDTrangThai VARCHAR(100) NULL,
    NgayQDTrangThai DATE NULL,
    HinhThucChuyenDen VARCHAR(200) NULL,
    NgayKetThucTamNghi DATE NULL,
    NgayTuyenDung DATE NOT NULL,
    CoQuanCongTac VARCHAR(500) NULL,
    NgayVaoDang DATE NULL,
    NgayVaoDangChinhThuc DATE NULL,
    NgayNhapNgu DATE NULL,
    NgayXuatNgu DATE NULL,
    MaHangThuongBinh INT NULL,
    MaHoGiaDinhChinhSach INT NULL,
    LaCongChuc BOOLEAN DEFAULT FALSE,
    LaVienChuc BOOLEAN DEFAULT FALSE,
    CoDayMacLenin BOOLEAN DEFAULT FALSE,
    CoDaySuPham BOOLEAN DEFAULT FALSE,
    SoGiayPhepLaoDong VARCHAR(100) NULL,
    GiayPhepTuNgay DATE NULL,
    GiayPhepDenNgay DATE NULL,
    NganhThamGiaDTTX VARCHAR(200) NULL,
    ThoiGianHoTroDTTX VARCHAR(50) NULL,
    ThoiGianThamGiaDTTXTuan VARCHAR(50) NULL,
    DiaChiHoTroDTTX VARCHAR(500) NULL,
    ThamNienCongTac VARCHAR(50) NULL,
    TenDoanhNghiepThinhGiang VARCHAR(500) NULL,
    KinhNghiemGiangDay VARCHAR(500) NULL,
    DapUngThongTu03 BOOLEAN DEFAULT FALSE,
    CoChoLamViecRieng BOOLEAN DEFAULT FALSE,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_CanBo_GioiTinh FOREIGN KEY (MaGioiTinh) 
        REFERENCES DM_GioiTinh(Ma),
    CONSTRAINT FK_CanBo_QuocTich FOREIGN KEY (MaQuocTich) 
        REFERENCES DM_QuocTich(Ma),
    CONSTRAINT FK_CanBo_DanToc FOREIGN KEY (MaDanToc) 
        REFERENCES DM_DanToc(Ma),
    CONSTRAINT FK_CanBo_TonGiao FOREIGN KEY (MaTonGiao) 
        REFERENCES DM_TonGiao(Ma),
    CONSTRAINT FK_CanBo_TinhCuTru FOREIGN KEY (MaTinhCuTru) 
        REFERENCES DM_TinhThanhPho(ID),
    CONSTRAINT FK_CanBo_XaPhuongCuTru FOREIGN KEY (MaXaPhuongCuTru) 
        REFERENCES DM_XaPhuong(ID),
    CONSTRAINT FK_CanBo_ChucVu FOREIGN KEY (MaChucVu) 
        REFERENCES DM_ChucVu(Ma),
    CONSTRAINT FK_CanBo_ChucDanhKH FOREIGN KEY (MaChucDanhKhoaHoc) 
        REFERENCES DM_ChucDanhKhoaHoc(Ma),
    CONSTRAINT FK_CanBo_ChucDanhNN FOREIGN KEY (MaChucDanhNgheNghiep) 
        REFERENCES DM_ChucDanhNgheNghiep(Ma),
    CONSTRAINT FK_CanBo_ChucDanhGV FOREIGN KEY (MaChucDanhGiangVien) 
        REFERENCES DM_ChucDanhGiangVien(Ma),
    CONSTRAINT FK_CanBo_ChucDanhNCKH FOREIGN KEY (MaChucDanhNghienCuuKH) 
        REFERENCES DM_ChucDanhNghienCuuKhoaHoc(Ma),
    CONSTRAINT FK_CanBo_Ngach FOREIGN KEY (MaNgach) 
        REFERENCES DM_Ngach(Ma),
    CONSTRAINT FK_CanBo_TrinhDoDT FOREIGN KEY (MaTrinhDoDaoTao) 
        REFERENCES DM_TrinhDoDaoTao(Ma),
    CONSTRAINT FK_CanBo_ChuyenMon FOREIGN KEY (MaChuyenMonDaoTao) 
        REFERENCES DM_NganhDaoTao(Ma),
    CONSTRAINT FK_CanBo_NgoaiNgu FOREIGN KEY (MaNgoaiNgu) 
        REFERENCES DM_NgoaiNgu(Ma),
    CONSTRAINT FK_CanBo_KhungNLNN FOREIGN KEY (MaKhungNangLucNN) 
        REFERENCES DM_KhungNangLucNgoaiNgu(Ma),
    CONSTRAINT FK_CanBo_TrinhDoLLCT FOREIGN KEY (MaTrinhDoLLCT) 
        REFERENCES DM_TrinhDoLyLuanChinhTri(Ma),
    CONSTRAINT FK_CanBo_TrinhDoQLNN FOREIGN KEY (MaTrinhDoQLNN) 
        REFERENCES DM_TrinhDoQuanLyNhaNuoc(Ma),
    CONSTRAINT FK_CanBo_TrinhDoTH FOREIGN KEY (MaTrinhDoTinHoc) 
        REFERENCES DM_TrinhDoTinHoc(Ma),
    CONSTRAINT FK_CanBo_TrangThai FOREIGN KEY (MaTrangThaiCanBo) 
        REFERENCES DM_TrangThaiCanBo(Ma),
    CONSTRAINT FK_CanBo_HangTB FOREIGN KEY (MaHangThuongBinh) 
        REFERENCES DM_HangThuongBinh(Ma),
    CONSTRAINT FK_CanBo_HoGDCS FOREIGN KEY (MaHoGiaDinhChinhSach) 
        REFERENCES DM_HoGiaDinhChinhSach(Ma),
    
    CONSTRAINT UQ_CanBo_SoCCCD UNIQUE (SoCCCD),
    CONSTRAINT UQ_CanBo_MaCanBo UNIQUE (MaCanBo),
    CONSTRAINT UQ_CanBo_Email UNIQUE (Email)
);

-- Indexes
CREATE INDEX IX_CanBo_Ho ON CanBo(Ho);
CREATE INDEX IX_CanBo_Ten ON CanBo(Ten);
CREATE INDEX IX_CanBo_NgaySinh ON CanBo(NgaySinh);
CREATE INDEX IX_CanBo_MaGioiTinh ON CanBo(MaGioiTinh);
CREATE INDEX IX_CanBo_MaDanToc ON CanBo(MaDanToc);
CREATE INDEX IX_CanBo_MaChucVu ON CanBo(MaChucVu);
CREATE INDEX IX_CanBo_MaTrangThaiCanBo ON CanBo(MaTrangThaiCanBo);
CREATE INDEX IX_CanBo_NgayTuyenDung ON CanBo(NgayTuyenDung);
