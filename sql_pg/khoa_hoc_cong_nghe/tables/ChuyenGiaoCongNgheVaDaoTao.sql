-- =============================================
-- Bảng: ChuyenGiaoCongNgheVaDaoTao (Chuyển giao công nghệ và đào tạo)
-- Mô tả: Lưu trữ thông tin chuyển giao công nghệ và đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE ChuyenGiaoCongNgheVaDaoTao (
    ID SERIAL PRIMARY KEY,
    MaSoHopDong VARCHAR(36) NOT NULL UNIQUE,
    MaNhiemVuKHCN VARCHAR(36),
    Ten VARCHAR(255) NOT NULL,
    TenDuAn VARCHAR(255) NOT NULL,
    TomTat TEXT,
    TongChiPhiThucHien NUMERIC,
    TongThoiGianThucHien INT,
    GiaTriHopDong NUMERIC,
    MaHinhThucChuyenGiao VARCHAR(50),
    PhuongThucChuyenGiao VARCHAR(255),
    ChuSoHuu VARCHAR(255),
    DonViChuTri VARCHAR(255),
    DonViPhoiHop VARCHAR(255),
    DonViNhanChuyenGiao VARCHAR(255),
    MaNganhKinhTe VARCHAR(50),
    MaTrangThaiHopDong VARCHAR(50),
    MaLinhVucNghienCuu INT,
    SoNguoiDuocDaoTao INT,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_ChuyenGiao_NhiemVu FOREIGN KEY (MaNhiemVuKHCN) 
        REFERENCES NhiemVuKHCN(MaNhiemVu),
    CONSTRAINT FK_ChuyenGiao_HinhThuc FOREIGN KEY (MaHinhThucChuyenGiao) 
        REFERENCES DM_HinhThucChuyenGiaoCongNghe(Ma),
    CONSTRAINT FK_ChuyenGiao_NganhKinhTe FOREIGN KEY (MaNganhKinhTe) 
        REFERENCES DM_NganhKinhTe(Ma),
    CONSTRAINT FK_ChuyenGiao_TrangThai FOREIGN KEY (MaTrangThaiHopDong) 
        REFERENCES DM_TrangThaiHopDong(Ma),
    CONSTRAINT FK_ChuyenGiao_LinhVuc FOREIGN KEY (MaLinhVucNghienCuu) 
        REFERENCES DM_LinhVucNghienCuu(Ma)
);

CREATE INDEX IX_ChuyenGiao_MaNhiemVu ON ChuyenGiaoCongNgheVaDaoTao(MaNhiemVuKHCN);
CREATE INDEX IX_ChuyenGiao_HinhThuc ON ChuyenGiaoCongNgheVaDaoTao(MaHinhThucChuyenGiao);
CREATE INDEX IX_ChuyenGiao_NganhKinhTe ON ChuyenGiaoCongNgheVaDaoTao(MaNganhKinhTe);
CREATE INDEX IX_ChuyenGiao_TrangThai ON ChuyenGiaoCongNgheVaDaoTao(MaTrangThaiHopDong);
CREATE INDEX IX_ChuyenGiao_LinhVuc ON ChuyenGiaoCongNgheVaDaoTao(MaLinhVucNghienCuu);
