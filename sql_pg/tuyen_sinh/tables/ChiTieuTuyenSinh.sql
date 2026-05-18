-- =============================================
-- Bảng: ChiTieuTuyenSinh (Chỉ tiêu tuyển sinh theo ngành)
-- Mô tả: Lưu trữ thông tin chỉ tiêu tuyển sinh theo ngành đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE ChiTieuTuyenSinh (
    ID SERIAL PRIMARY KEY,
    
    MaLoaiHinhDaoTao INT NOT NULL,
    MaNganhDaoTao VARCHAR(20) NOT NULL,
    Nam INT NOT NULL,
    ChiTieu INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_CTTS_LoaiHinhDaoTao FOREIGN KEY (MaLoaiHinhDaoTao) 
        REFERENCES DM_LoaiHinhDaoTao(Ma),
    CONSTRAINT FK_CTTS_NganhDaoTao FOREIGN KEY (MaNganhDaoTao) 
        REFERENCES DM_NganhDaoTao(Ma),
    
    CONSTRAINT CK_CTTS_ChiTieu CHECK (ChiTieu >= 0),
    CONSTRAINT CK_CTTS_Nam CHECK (Nam >= 1900 AND Nam <= 2100)
);

-- Indexes
CREATE INDEX IX_CTTS_MaLoaiHinhDaoTao ON ChiTieuTuyenSinh(MaLoaiHinhDaoTao);
CREATE INDEX IX_CTTS_MaNganhDaoTao ON ChiTieuTuyenSinh(MaNganhDaoTao);
CREATE INDEX IX_CTTS_Nam ON ChiTieuTuyenSinh(Nam);
