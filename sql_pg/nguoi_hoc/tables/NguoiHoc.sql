-- =============================================
-- Bảng: NguoiHoc (Thông tin chung người học)
-- Mô tả: Lưu trữ thông tin cá nhân người học
-- PostgreSQL Version
-- =============================================

CREATE TABLE NguoiHoc (
    ID SERIAL PRIMARY KEY,
    
    HoVaTen VARCHAR(200) NOT NULL,
    NgaySinh DATE NOT NULL,
    MaGioiTinh VARCHAR(2) NOT NULL,
    Email VARCHAR(100) NULL,
    DienThoai VARCHAR(20) NULL,
    SoCCCD VARCHAR(20) NOT NULL,
    SoSoBaoHiem VARCHAR(50) NULL,
    
    -- Quốc tịch, dân tộc, tôn giáo
    MaQuocTich VARCHAR(10) NOT NULL,
    MaDanToc INT NOT NULL,
    MaTonGiao VARCHAR(2) NULL,
    MaLoaiKhuyetTat VARCHAR(2) NULL,
    
    MaTinhThuongTru INT NULL,
    MaXaPhuongThuongTru INT NULL,
    
    -- Thông tin khác
    NoiSinh VARCHAR(500) NULL,
    QueQuan VARCHAR(500) NULL,
    NgayVaoDoan DATE NULL,
    NgayVaoDang DATE NULL,
    NgayVaoDangChinhThuc DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_NguoiHoc_GioiTinh FOREIGN KEY (MaGioiTinh) 
        REFERENCES DM_GioiTinh(Ma),
    CONSTRAINT FK_NguoiHoc_QuocTich FOREIGN KEY (MaQuocTich) 
        REFERENCES DM_QuocTich(Ma),
    CONSTRAINT FK_NguoiHoc_DanToc FOREIGN KEY (MaDanToc) 
        REFERENCES DM_DanToc(Ma),
    CONSTRAINT FK_NguoiHoc_TonGiao FOREIGN KEY (MaTonGiao) 
        REFERENCES DM_TonGiao(Ma),
    CONSTRAINT FK_NguoiHoc_LoaiKhuyetTat FOREIGN KEY (MaLoaiKhuyetTat) 
        REFERENCES DM_LoaiKhuyetTat(Ma),
    CONSTRAINT FK_NguoiHoc_TinhThuongTru FOREIGN KEY (MaTinhThuongTru) 
        REFERENCES DM_TinhThanhPho(ID),
    CONSTRAINT FK_NguoiHoc_XaPhuongThuongTru FOREIGN KEY (MaXaPhuongThuongTru) 
        REFERENCES DM_XaPhuong(ID),

        
    CONSTRAINT UQ_NguoiHoc_SoCCCD UNIQUE (SoCCCD),
    CONSTRAINT UQ_NguoiHoc_Email UNIQUE (Email)
);

CREATE INDEX IX_NguoiHoc_HoVaTen ON NguoiHoc(HoVaTen);
CREATE INDEX IX_NguoiHoc_NgaySinh ON NguoiHoc(NgaySinh);
CREATE INDEX IX_NguoiHoc_MaGioiTinh ON NguoiHoc(MaGioiTinh);
CREATE INDEX IX_NguoiHoc_MaDanToc ON NguoiHoc(MaDanToc);
CREATE INDEX IX_NguoiHoc_MaTinhThuongTru ON NguoiHoc(MaTinhThuongTru);
