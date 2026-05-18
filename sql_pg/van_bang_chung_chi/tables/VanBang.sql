-- =============================================
-- Bảng: VanBang
-- Mô tả: Danh sách văn bằng, chứng chỉ của người học
-- PostgreSQL Version
-- =============================================

CREATE TABLE VanBang (
    ID SERIAL PRIMARY KEY,
    SoCCCD VARCHAR(50) NOT NULL,
    HoVaTen VARCHAR(255) NOT NULL,
    TenVanBang VARCHAR(255) NOT NULL,
    MaChuongTrinhDaoTao VARCHAR(50) NOT NULL,
    TenDonViCapBang VARCHAR(255),
    NgayCap TIMESTAMP,
    NamTotNghiep INT NOT NULL,
    MaLoaiTotNghiep VARCHAR(2) NOT NULL,
    SoQuyetDinhCongNhanTotNghiep VARCHAR(100) NOT NULL,
    NgayQuyetDinhCongNhanTotNghiep TIMESTAMP NOT NULL,
    SoHieuVanBang VARCHAR(100) NOT NULL,
    SoVaoSoGocCapVanBang VARCHAR(100) NOT NULL,
    SoQuyetDinhThanhLapHoiDong VARCHAR(100),
    NgayBaoVe TIMESTAMP,
    LinkFileScan VARCHAR(1000),
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    -- Constraints
    CONSTRAINT FK_VanBang_ChuongTrinhDaoTao FOREIGN KEY (MaChuongTrinhDaoTao) 
        REFERENCES ChuongTrinhDaoTao(MaChuongTrinhDaoTao),
    CONSTRAINT FK_VanBang_LoaiTotNghiep FOREIGN KEY (MaLoaiTotNghiep) 
        REFERENCES DM_LoaiTotNghiep(Ma)
);

-- Indexes
CREATE INDEX IX_VanBang_SoCCCD ON VanBang(SoCCCD);
CREATE INDEX IX_VanBang_MaChuongTrinhDaoTao ON VanBang(MaChuongTrinhDaoTao);
CREATE INDEX IX_VanBang_MaLoaiTotNghiep ON VanBang(MaLoaiTotNghiep);
