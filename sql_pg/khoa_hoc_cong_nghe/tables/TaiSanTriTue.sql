-- =============================================
-- Bảng: TaiSanTriTue (Tài sản trí tuệ)
-- Mô tả: Lưu trữ thông tin tài sản trí tuệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE TaiSanTriTue (
    ID SERIAL PRIMARY KEY,
    MaGiaiPhapSangChe VARCHAR(36) NOT NULL UNIQUE,
    MaNhiemVuKHCN VARCHAR(36),
    TenTaiSanTriTue VARCHAR(255) NOT NULL,
    ToChucCapBangGiayChungNhan VARCHAR(255),
    MaLoaiTaiSanTriTue VARCHAR(50),
    NamDuocCapBang INT,
    ToChucCapBang VARCHAR(255),
    SoBang VARCHAR(50),
    NgayCap DATE,
    QuyetDinhCapBang VARCHAR(255),
    CongBoBang VARCHAR(255),
    SoDon VARCHAR(50),
    NgayNopDon DATE,
    NamDuocChapNhanDonHopLe INT,
    IPC VARCHAR(50),
    ChuSoHuu VARCHAR(255),
    TacGiaSangChe VARCHAR(255),
    TomTatNoiDung TEXT,
    NguoiChuTri VARCHAR(255),
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_TaiSan_NhiemVu FOREIGN KEY (MaNhiemVuKHCN) 
        REFERENCES NhiemVuKHCN(MaNhiemVu),
    CONSTRAINT FK_TaiSan_Loai FOREIGN KEY (MaLoaiTaiSanTriTue) 
        REFERENCES DM_LoaiTaiSanTriTue(Ma)
);

CREATE INDEX IX_TaiSan_MaNhiemVu ON TaiSanTriTue(MaNhiemVuKHCN);
CREATE INDEX IX_TaiSan_MaLoai ON TaiSanTriTue(MaLoaiTaiSanTriTue);
