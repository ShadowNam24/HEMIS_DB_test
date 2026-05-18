-- =============================================
-- Bảng: CoDongGopVon (Cổ đông góp vốn)
-- Mô tả: Lưu trữ danh sách cổ đông góp vốn
-- PostgreSQL Version
-- =============================================

CREATE TABLE CoDongGopVon (
    ID SERIAL PRIMARY KEY,
    TenCaNhanToChuc VARCHAR(200) NOT NULL,
    SoCCCD VARCHAR(20) NULL, 
    DiaChi VARCHAR(500) NULL,
    TyLeGopVon DECIMAL(5,2) NOT NULL,
    NgayGopVon DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

-- Indexes
CREATE INDEX IX_CDGV_TenCaNhanToChuc ON CoDongGopVon(TenCaNhanToChuc);
