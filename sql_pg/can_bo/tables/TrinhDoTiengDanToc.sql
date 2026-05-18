-- =============================================
-- Bảng: TrinhDoTiengDanToc (Trình độ tiếng dân tộc)
-- Mô tả: Lưu trữ thông tin trình độ tiếng dân tộc của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE TrinhDoTiengDanToc (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    MaTiengDanToc INT NOT NULL,
    MaKhungTrinhDo INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_TDTDT_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_TDTDT_TiengDT FOREIGN KEY (MaTiengDanToc) 
        REFERENCES DM_TiengDanToc(Ma),
    CONSTRAINT FK_TDTDT_KhungTD FOREIGN KEY (MaKhungTrinhDo) 
        REFERENCES DM_KhungNangLucNgoaiNgu(Ma)
);

-- Indexes
CREATE INDEX IX_TDTDT_CanBoID ON TrinhDoTiengDanToc(CanBoID);
CREATE INDEX IX_TDTDT_MaTiengDT ON TrinhDoTiengDanToc(MaTiengDanToc);
