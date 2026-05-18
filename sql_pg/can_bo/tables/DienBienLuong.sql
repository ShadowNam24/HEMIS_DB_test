-- =============================================
-- Bảng: DienBienLuong (Diễn biến lương)
-- Mô tả: Lưu trữ lịch sử diễn biến lương của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DienBienLuong (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    MaTrinhDoDaoTao INT NOT NULL,
    NgayThangNam DATE NULL,
    MaBacLuong INT NULL,
    MaHeSoLuong INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DBL_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_DBL_TrinhDo FOREIGN KEY (MaTrinhDoDaoTao) 
        REFERENCES DM_TrinhDoDaoTao(Ma),
    CONSTRAINT FK_DBL_BacLuong FOREIGN KEY (MaBacLuong) 
        REFERENCES DM_BacLuong(Ma),
    CONSTRAINT FK_DBL_HeSoLuong FOREIGN KEY (MaHeSoLuong) 
        REFERENCES DM_HeSoLuong(Ma)
);

-- Indexes
CREATE INDEX IX_DBL_CanBoID ON DienBienLuong(CanBoID);
CREATE INDEX IX_DBL_NgayThangNam ON DienBienLuong(NgayThangNam);
