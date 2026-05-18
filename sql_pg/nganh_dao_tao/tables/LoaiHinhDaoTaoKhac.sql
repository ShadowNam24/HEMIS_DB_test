-- =============================================
-- Bảng: LoaiHinhDaoTaoKhac (Loại hình đào tạo khác được cho phép mở ngành)
-- Mô tả: Lưu thông tin loại hình đào tạo khác của ngành (Phần V)
-- PostgreSQL Version
-- =============================================

CREATE TABLE LoaiHinhDaoTaoKhac (
    ID SERIAL PRIMARY KEY,
    
    -- Ngành và loại hình đào tạo
    MaNganhDaoTao VARCHAR(20) NOT NULL,
    MaLoaiHinhDaoTao INT NOT NULL,
    SoQDChoPhep VARCHAR(100) NULL,
    NgayQDChoPhep DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_LoaiHinhDTK_NganhDaoTao FOREIGN KEY (MaNganhDaoTao) 
        REFERENCES DM_NganhDaoTao(Ma),
    CONSTRAINT FK_LoaiHinhDTK_LoaiHinh FOREIGN KEY (MaLoaiHinhDaoTao) 
        REFERENCES DM_LoaiHinhDaoTao(Ma),
        
    CONSTRAINT UQ_LoaiHinhDTK_NganhLoaiHinh UNIQUE (MaNganhDaoTao, MaLoaiHinhDaoTao)
);

-- Indexes
CREATE INDEX IX_LoaiHinhDTK_MaNganhDaoTao ON LoaiHinhDaoTaoKhac(MaNganhDaoTao);
CREATE INDEX IX_LoaiHinhDTK_MaLoaiHinhDaoTao ON LoaiHinhDaoTaoKhac(MaLoaiHinhDaoTao);
