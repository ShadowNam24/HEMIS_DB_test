-- =============================================
-- Bảng: ThongTinHopTacVoiToChuc (Thông tin hợp tác với tổ chức)
-- Mô tả: Lưu trữ thông tin chi tiết hợp tác với từng tổ chức
-- PostgreSQL Version
-- =============================================

CREATE TABLE ThongTinHopTacVoiToChuc (
    ID SERIAL PRIMARY KEY,
    
    -- FK đến ToChucHopTacQuocTe
    MaHopTac VARCHAR(50) NOT NULL,
    
    ThoiGianHopTacTu DATE NOT NULL,
    ThoiGianHopTacDen DATE NULL,
    TenThoaThuan VARCHAR(500) NULL,
    ThongTinLienHeDoiTac TEXT NULL,
    MucTieu TEXT NULL,
    DonViTrienKhai VARCHAR(500) NULL,
    MaHinhThucHopTac INT NULL,
    SanPhamChinh TEXT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_ThongTinHopTac_ToChuc FOREIGN KEY (MaHopTac) 
        REFERENCES ToChucHopTacQuocTe(MaHopTac),
    CONSTRAINT FK_ThongTinHopTac_HinhThuc FOREIGN KEY (MaHinhThucHopTac) 
        REFERENCES DM_HopTac(Ma)
);

-- Indexes
CREATE INDEX IX_ThongTinHopTac_MaHopTac ON ThongTinHopTacVoiToChuc(MaHopTac);
CREATE INDEX IX_ThongTinHopTac_ThoiGian ON ThongTinHopTacVoiToChuc(ThoiGianHopTacTu);
CREATE INDEX IX_ThongTinHopTac_HinhThuc ON ThongTinHopTacVoiToChuc(MaHinhThucHopTac);
