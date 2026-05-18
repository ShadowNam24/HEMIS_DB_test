-- =============================================
-- Bảng: QuaTrinhCongTac (Quá trình công tác)
-- Mô tả: Lưu trữ lịch sử quá trình công tác của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE QuaTrinhCongTac (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    TuThangNam DATE NOT NULL,
    DenThangNam DATE NOT NULL,
    MaChucVu VARCHAR(10) NOT NULL,
    MaChucDanhGiangVien INT NULL,
    DonViCongTac VARCHAR(500) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_QTCT_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_QTCT_ChucVu FOREIGN KEY (MaChucVu) 
        REFERENCES DM_ChucVu(Ma),
    CONSTRAINT FK_QTCT_ChucDanhGV FOREIGN KEY (MaChucDanhGiangVien) 
        REFERENCES DM_ChucDanhGiangVien(Ma)
);

-- Indexes
CREATE INDEX IX_QTCT_CanBoID ON QuaTrinhCongTac(CanBoID);
CREATE INDEX IX_QTCT_TuThangNam ON QuaTrinhCongTac(TuThangNam);
CREATE INDEX IX_QTCT_MaChucVu ON QuaTrinhCongTac(MaChucVu);
