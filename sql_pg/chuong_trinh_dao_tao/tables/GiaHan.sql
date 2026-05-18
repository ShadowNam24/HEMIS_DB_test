-- =============================================
-- Bảng: GiaHan (Gia hạn chương trình đào tạo)
-- Mô tả: Lưu trữ thông tin gia hạn chương trình đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE GiaHan (
    ID SERIAL PRIMARY KEY,
    ChuongTrinhDaoTaoID INT NOT NULL,
    SoQuyetDinhGiaHan VARCHAR(100) NOT NULL,
    NgayBanHanhVanBanGiaHan DATE NOT NULL,
    GiaHanLanThu INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_GH_CTDT FOREIGN KEY (ChuongTrinhDaoTaoID) 
        REFERENCES ChuongTrinhDaoTao(ID)
);

-- Indexes
CREATE INDEX IX_GH_ChuongTrinhDaoTaoID ON GiaHan(ChuongTrinhDaoTaoID);
CREATE INDEX IX_GH_NgayBanHanhVanBanGiaHan ON GiaHan(NgayBanHanhVanBanGiaHan);
CREATE INDEX IX_GH_GiaHanLanThu ON GiaHan(GiaHanLanThu);

ALTER TABLE GiaHan 
    ADD CONSTRAINT CK_GH_GiaHanLanThu CHECK (GiaHanLanThu >= 1);
