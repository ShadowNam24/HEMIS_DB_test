-- =============================================
-- Bảng: ToChucHopTacQuocTe (Tổ chức hợp tác quốc tế)
-- Mô tả: Lưu trữ thông tin tổ chức hợp tác quốc tế
-- PostgreSQL Version
-- =============================================

CREATE TABLE ToChucHopTacQuocTe (
    ID SERIAL PRIMARY KEY,
    
    MaHopTac VARCHAR(50) NOT NULL,
    TenToChuc VARCHAR(500) NOT NULL,
    MaQuocGia VARCHAR(10) NOT NULL,
    NoiDung TEXT NULL,
    ThoiGianKyKet DATE NOT NULL,
    KetQuaHopTac TEXT NULL,
    LoaiToChuc VARCHAR(200) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_ToChucHTQT_QuocGia FOREIGN KEY (MaQuocGia) 
        REFERENCES DM_QuocTich(Ma),
    
    CONSTRAINT UQ_ToChucHTQT_MaHopTac UNIQUE (MaHopTac)
);

-- Indexes
CREATE INDEX IX_ToChucHTQT_TenToChuc ON ToChucHopTacQuocTe(TenToChuc);
CREATE INDEX IX_ToChucHTQT_MaQuocGia ON ToChucHopTacQuocTe(MaQuocGia);
CREATE INDEX IX_ToChucHTQT_ThoiGianKyKet ON ToChucHopTacQuocTe(ThoiGianKyKet);
