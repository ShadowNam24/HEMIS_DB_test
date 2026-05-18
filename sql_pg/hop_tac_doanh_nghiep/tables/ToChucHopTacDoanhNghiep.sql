-- =============================================
-- Bảng: ToChucHopTacDoanhNghiep (Tổ chức hợp tác doanh nghiệp)
-- Mô tả: Lưu trữ thông tin hợp tác với doanh nghiệp
-- PostgreSQL Version
-- =============================================

CREATE TABLE ToChucHopTacDoanhNghiep (
    ID SERIAL PRIMARY KEY,
    MaHopTacDoanhNghiep VARCHAR(50) NOT NULL,
    TenHopTacDoanhNghiep VARCHAR(500) NOT NULL,
    NoiDungHopTac TEXT NULL,
    NgayKyKet DATE NOT NULL,
    KetQuaHopTac TEXT NULL,
    MaLoaiDeAn INT NULL,
    GiaTriGiaoDichKHCN DECIMAL(18,2) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_TCHTDN_LoaiDeAn FOREIGN KEY (MaLoaiDeAn) 
        REFERENCES DM_LoaiToChuc(Ma),
        
    CONSTRAINT UQ_TCHTDN_MaHopTac UNIQUE (MaHopTacDoanhNghiep)
);

-- Indexes
CREATE INDEX IX_TCHTDN_TenHopTac ON ToChucHopTacDoanhNghiep(TenHopTacDoanhNghiep);
CREATE INDEX IX_TCHTDN_NgayKyKet ON ToChucHopTacDoanhNghiep(NgayKyKet);
CREATE INDEX IX_TCHTDN_MaLoaiDeAn ON ToChucHopTacDoanhNghiep(MaLoaiDeAn);
