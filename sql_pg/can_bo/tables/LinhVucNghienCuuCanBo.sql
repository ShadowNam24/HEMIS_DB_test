-- =============================================
-- Bảng: LinhVucNghienCuuCanBo (Lĩnh vực nghiên cứu của cán bộ)
-- Mô tả: Lưu trữ thông tin lĩnh vực nghiên cứu của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE LinhVucNghienCuuCanBo (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    MaLinhVucNghienCuu INT NOT NULL,
    LaLinhVucChuyenSau BOOLEAN DEFAULT FALSE,
    SoNamNghienCuu INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_LVNC_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_LVNC_LinhVuc FOREIGN KEY (MaLinhVucNghienCuu) 
        REFERENCES DM_LinhVucNghienCuu(Ma)
);

-- Indexes
CREATE INDEX IX_LVNC_CanBoID ON LinhVucNghienCuuCanBo(CanBoID);
CREATE INDEX IX_LVNC_MaLinhVuc ON LinhVucNghienCuuCanBo(MaLinhVucNghienCuu);
CREATE INDEX IX_LVNC_LaChuyenSau ON LinhVucNghienCuuCanBo(LaLinhVucChuyenSau);
