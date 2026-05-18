-- =============================================
-- Bảng: NgonNguGiangDay (Ngôn ngữ giảng dạy)
-- Mô tả: Lưu trữ thông tin ngôn ngữ giảng dạy của chương trình đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE NgonNguGiangDay (
    ID SERIAL PRIMARY KEY,
    ChuongTrinhDaoTaoID INT NOT NULL,
    MaNgonNguGiangDay VARCHAR(10) NOT NULL,
    MaTrinhDoNgonNguDauVao INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_NNGD_CTDT FOREIGN KEY (ChuongTrinhDaoTaoID) 
        REFERENCES ChuongTrinhDaoTao(ID),
    CONSTRAINT FK_NNGD_NgoaiNgu FOREIGN KEY (MaNgonNguGiangDay) 
        REFERENCES DM_NgoaiNgu(Ma),
    CONSTRAINT FK_NNGD_TrinhDoNN FOREIGN KEY (MaTrinhDoNgonNguDauVao) 
        REFERENCES DM_KhungNangLucNgoaiNgu(Ma),
        
    CONSTRAINT UQ_NNGD_CTDTNgonNgu UNIQUE (ChuongTrinhDaoTaoID, MaNgonNguGiangDay)
);

-- Indexes
CREATE INDEX IX_NNGD_ChuongTrinhDaoTaoID ON NgonNguGiangDay(ChuongTrinhDaoTaoID);
CREATE INDEX IX_NNGD_MaNgonNguGiangDay ON NgonNguGiangDay(MaNgonNguGiangDay);
