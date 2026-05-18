-- =============================================
-- Bảng: BaiBaoKhoaHoc (Bài báo khoa học đã công bố)
-- Mô tả: Lưu trữ thông tin bài báo khoa học đã công bố
-- PostgreSQL Version
-- =============================================

CREATE TABLE BaiBaoKhoaHoc (
    ID SERIAL PRIMARY KEY,
    MaBaiBao VARCHAR(36) NOT NULL UNIQUE,
    MaNhiemVuKHCN VARCHAR(36),
    TenBaiBao VARCHAR(500) NOT NULL,
    TenTapChi VARCHAR(500),
    GhiChuDuongDan VARCHAR(500),
    MaTapChiTrongNuoc VARCHAR(50),
    MaTapChiQuocTe VARCHAR(50),
    MaXepHangQ VARCHAR(50),
    MaPhanLoaiBaiBao VARCHAR(50) NOT NULL,
    TapSo INT,
    Trang INT,
    NamCongBo INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_BaiBao_NhiemVu FOREIGN KEY (MaNhiemVuKHCN) 
        REFERENCES NhiemVuKHCN(MaNhiemVu),
    CONSTRAINT FK_BaiBao_TapChiTN FOREIGN KEY (MaTapChiTrongNuoc) 
        REFERENCES DM_TapChiTrongNuoc(Ma),
    CONSTRAINT FK_BaiBao_TapChiQT FOREIGN KEY (MaTapChiQuocTe) 
        REFERENCES DM_TapChiKhoaHocQuocTe(Ma),
    CONSTRAINT FK_BaiBao_XepHangQ FOREIGN KEY (MaXepHangQ) 
        REFERENCES DM_XepHangQ(Ma),
    CONSTRAINT FK_BaiBao_PhanLoai FOREIGN KEY (MaPhanLoaiBaiBao) 
        REFERENCES DM_PhanLoaiBaiBaoKhoaHoc(Ma)
);

CREATE INDEX IX_BaiBao_MaNhiemVu ON BaiBaoKhoaHoc(MaNhiemVuKHCN);
CREATE INDEX IX_BaiBao_TapChiTN ON BaiBaoKhoaHoc(MaTapChiTrongNuoc);
CREATE INDEX IX_BaiBao_TapChiQT ON BaiBaoKhoaHoc(MaTapChiQuocTe);
CREATE INDEX IX_BaiBao_XepHangQ ON BaiBaoKhoaHoc(MaXepHangQ);
CREATE INDEX IX_BaiBao_PhanLoai ON BaiBaoKhoaHoc(MaPhanLoaiBaiBao);
