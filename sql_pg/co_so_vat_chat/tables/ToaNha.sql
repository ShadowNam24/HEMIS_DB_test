-- =============================================
-- Bảng: ToaNha
-- Mô tả: DANH SÁCH TÒA NHÀ
-- PostgreSQL Version
-- =============================================

CREATE TABLE ToaNha (
    ID SERIAL PRIMARY KEY,
    MaToaNha VARCHAR(50) NOT NULL,
    TenToaNha VARCHAR(255) NOT NULL,
    DienTichXayDung DECIMAL(18, 2) NOT NULL,
    TongDienTichSanXayDung DECIMAL(18, 2) NOT NULL,
    SoTang INT NOT NULL,
    NamDuaVaoSuDung INT NOT NULL,
    MaHinhThucSoHuu INT NOT NULL,
    DiaChi VARCHAR(255) NOT NULL,
    MaTinhTrangSuDung INT NOT NULL,
    NgayChuyenTrangThai VARCHAR(10) NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_TN_HinhThucSoHuu FOREIGN KEY (MaHinhThucSoHuu) 
        REFERENCES DM_HinhThucSoHuu(Ma),
    CONSTRAINT FK_TN_TinhTrangSuDung FOREIGN KEY (MaTinhTrangSuDung) 
        REFERENCES DM_TrangThaiSuDungCSVC(Ma),

    CONSTRAINT UQ_TN_MaToaNha UNIQUE (MaToaNha)
);

-- Indexes
CREATE INDEX IX_ToaNha_MaToaNha ON ToaNha(MaToaNha);
CREATE INDEX IX_ToaNha_MaTinhTrangSuDung ON ToaNha(MaTinhTrangSuDung);
