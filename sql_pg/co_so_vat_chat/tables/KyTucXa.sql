-- =============================================
-- Bảng: KyTucXa
-- Mô tả: KÍ TÚC XÁ
-- PostgreSQL Version
-- =============================================

CREATE TABLE KyTucXa (
    ID SERIAL PRIMARY KEY,
    MaKyTucXa VARCHAR(50) NOT NULL,
    MaHinhThucSoHuu INT NOT NULL,
    NamDuaVaoSuDung INT NULL,
    DiaChi VARCHAR(255) NULL,
    MaTinhTrangSuDung INT NOT NULL, 
    NgayChuyenTrangThai VARCHAR(10) NULL,
    TongSoChoO INT NOT NULL,
    TongDienTich DECIMAL(18, 2) NOT NULL,
    MaTinhTrangCSVC INT NOT NULL,
    SoPhongO INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_KTX_HinhThucSoHuu FOREIGN KEY (MaHinhThucSoHuu) 
        REFERENCES DM_HinhThucSoHuu(Ma),
    CONSTRAINT FK_KTX_TinhTrangSuDung FOREIGN KEY (MaTinhTrangSuDung) 
        REFERENCES DM_TrangThaiSuDungCSVC(Ma),
    CONSTRAINT FK_KTX_TinhTrangCSVC FOREIGN KEY (MaTinhTrangCSVC) 
        REFERENCES DM_TinhTrangCSVC(Ma),

    CONSTRAINT UQ_KTX_MaKyTucXa UNIQUE (MaKyTucXa)
);

-- Indexes
CREATE INDEX IX_KyTucXa_MaKyTucXa ON KyTucXa(MaKyTucXa);
CREATE INDEX IX_KyTucXa_MaTinhTrangCSVC ON KyTucXa(MaTinhTrangCSVC);
