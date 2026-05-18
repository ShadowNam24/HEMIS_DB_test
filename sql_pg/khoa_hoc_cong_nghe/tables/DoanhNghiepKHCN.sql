-- =============================================
-- Bảng: DoanhNghiepKHCN (Doanh nghiệp khoa học công nghệ)
-- Mô tả: Lưu trữ thông tin doanh nghiệp khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DoanhNghiepKHCN (
    ID SERIAL PRIMARY KEY,
    MaDoanhNghiep VARCHAR(36) NOT NULL UNIQUE,
    
    TenDoanhNghiep VARCHAR(255) NOT NULL,
    MaHinhThuc VARCHAR(50),
    DiaDiemThanhLap VARCHAR(255),
    
    QuyMoDauTu NUMERIC,
    KinhPhiGopVonTuTSTT VARCHAR(200),
    TyLeGopVonCuaCSGDDH NUMERIC,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DoanhNghiep_HinhThuc FOREIGN KEY (MaHinhThuc) 
        REFERENCES DM_HinhThucDoanhNghiepKHCN(Ma)
);

CREATE INDEX IX_DoanhNghiep_HinhThuc ON DoanhNghiepKHCN(MaHinhThuc);
