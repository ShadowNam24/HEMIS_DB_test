-- =============================================
-- Bảng: NganhGiangDay (Ngành giảng dạy của cán bộ)
-- Mô tả: Lưu trữ thông tin ngành giảng dạy của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE NganhGiangDay (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    MaTrinhDoGiangDay INT NOT NULL,
    MaNganhGiangDay VARCHAR(20) NOT NULL,
    LaNganhChinh BOOLEAN DEFAULT FALSE,
    DonViThinhGiang VARCHAR(500) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_NGD_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_NGD_TrinhDo FOREIGN KEY (MaTrinhDoGiangDay) 
        REFERENCES DM_TrinhDoDaoTao(Ma),
    CONSTRAINT FK_NGD_Nganh FOREIGN KEY (MaNganhGiangDay) 
        REFERENCES DM_NganhDaoTao(Ma)
);

-- Indexes
CREATE INDEX IX_NGD_CanBoID ON NganhGiangDay(CanBoID);
CREATE INDEX IX_NGD_MaNganhGD ON NganhGiangDay(MaNganhGiangDay);
CREATE INDEX IX_NGD_LaNganhChinh ON NganhGiangDay(LaNganhChinh);
