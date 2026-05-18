-- =============================================
-- Bảng: GiaiThuongKHCN (Giải thưởng khoa học công nghệ)
-- Mô tả: Lưu trữ thông tin giải thưởng khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE GiaiThuongKHCN (
    ID SERIAL PRIMARY KEY,
    MaGiaiThuong VARCHAR(36) NOT NULL UNIQUE,
    MaLoaiGiaiThuong VARCHAR(50) NOT NULL,
    MaMucGiaiThuong VARCHAR(50),
    CoQuanToChuc VARCHAR(255),
    CoQuanBanHanhQuyetDinh VARCHAR(255),
    TenDeTaiCongTrinh VARCHAR(255),
    TenDonViDuocTraoGiai VARCHAR(255),
    QuyetDinhCapBangKhen VARCHAR(255),
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_GiaiThuong_Loai FOREIGN KEY (MaLoaiGiaiThuong) 
        REFERENCES DM_LoaiGiaiThuongKHCN(Ma),
    CONSTRAINT FK_GiaiThuong_Muc FOREIGN KEY (MaMucGiaiThuong) 
        REFERENCES DM_MucGiaiThuongKHCN(Ma)
);

CREATE INDEX IX_GiaiThuong_Loai ON GiaiThuongKHCN(MaLoaiGiaiThuong);
CREATE INDEX IX_GiaiThuong_Muc ON GiaiThuongKHCN(MaMucGiaiThuong);
