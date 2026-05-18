-- =============================================
-- Bảng: ThoaThuanHopTacQuocTe (Thỏa thuận hợp tác quốc tế)
-- Mô tả: Lưu trữ thông tin thỏa thuận hợp tác quốc tế
-- PostgreSQL Version
-- =============================================

CREATE TABLE ThoaThuanHopTacQuocTe (
    ID SERIAL PRIMARY KEY,
    MaThoaThuan VARCHAR(50) NOT NULL,
    TenThoaThuan VARCHAR(500) NOT NULL,
    NoiDungTomTat TEXT NULL,
    TenToChucCaNhanHopTac VARCHAR(500) NULL,
    NgayKyKet DATE NOT NULL,
    SoVanBanKyKet VARCHAR(100) NULL,
    MaQuocGiaHopTac VARCHAR(10) NULL,
    NgayHetHan DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_ThoaThuan_QuocGia FOREIGN KEY (MaQuocGiaHopTac) 
        REFERENCES DM_QuocTich(Ma),
    
    CONSTRAINT UQ_ThoaThuan_Ma UNIQUE (MaThoaThuan)
);

-- Indexes
CREATE INDEX IX_ThoaThuan_Ten ON ThoaThuanHopTacQuocTe(TenThoaThuan);
CREATE INDEX IX_ThoaThuan_NgayKyKet ON ThoaThuanHopTacQuocTe(NgayKyKet);
CREATE INDEX IX_ThoaThuan_QuocGia ON ThoaThuanHopTacQuocTe(MaQuocGiaHopTac);
