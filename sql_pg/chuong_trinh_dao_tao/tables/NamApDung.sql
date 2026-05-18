-- =============================================
-- Bảng: NamApDung (Năm áp dụng chương trình đào tạo)
-- Mô tả: Lưu trữ thông tin năm áp dụng của chương trình đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE NamApDung (
    ID SERIAL PRIMARY KEY,
    ChuongTrinhDaoTaoID INT NOT NULL,
    MaChuongTrinhNamApDung VARCHAR(50) NOT NULL,
    SoTinChiToiThieuTotNghiep INT NULL,
    TongHocPhiToanKhoa DECIMAL(18,0) NULL,
    NamApDung INT NOT NULL,
    ChiTieuTuyenSinhHangNam INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_NAD_CTDT FOREIGN KEY (ChuongTrinhDaoTaoID) 
        REFERENCES ChuongTrinhDaoTao(ID),
        
    CONSTRAINT UQ_NAD_MaChuongTrinh UNIQUE (MaChuongTrinhNamApDung),
    CONSTRAINT UQ_NAD_CTDTNam UNIQUE (ChuongTrinhDaoTaoID, NamApDung)
);

-- Indexes
CREATE INDEX IX_NAD_ChuongTrinhDaoTaoID ON NamApDung(ChuongTrinhDaoTaoID);
CREATE INDEX IX_NAD_NamApDung ON NamApDung(NamApDung);
CREATE INDEX IX_NAD_MaChuongTrinhNamApDung ON NamApDung(MaChuongTrinhNamApDung);

ALTER TABLE NamApDung 
    ADD CONSTRAINT CK_NAD_SoTinChi CHECK (SoTinChiToiThieuTotNghiep >= 0);
ALTER TABLE NamApDung 
    ADD CONSTRAINT CK_NAD_ChiTieu CHECK (ChiTieuTuyenSinhHangNam >= 0);
