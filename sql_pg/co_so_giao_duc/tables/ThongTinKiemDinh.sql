-- =============================================
-- Bảng: ThongTinKiemDinh (Thông tin kiểm định)
-- Mô tả: Lưu trữ thông tin kiểm định cơ sở giáo dục
-- PostgreSQL Version
-- =============================================

CREATE TABLE ThongTinKiemDinh_CSGD (
    ID SERIAL PRIMARY KEY,
    MaToChucKiemDinh VARCHAR(50) NOT NULL,
    MaKetQuaKiemDinh VARCHAR(2) NOT NULL,
    SoQuyetDinhKiemDinh VARCHAR(100) NULL,
    NgayCapChungNhanKiemDinh DATE NULL,
    ThoiHanKiemDinh DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_TTKD_CSGD_ToChucKiemDinh FOREIGN KEY (MaToChucKiemDinh) 
        REFERENCES DM_ToChucKiemDinh(Ma),
    CONSTRAINT FK_TTKD_CSGD_KetQuaKiemDinh FOREIGN KEY (MaKetQuaKiemDinh) 
        REFERENCES DM_KetQuaKiemDinh(Ma)
);

-- Indexes
CREATE INDEX IX_TTKD_CSGD_MaToChucKiemDinh ON ThongTinKiemDinh_CSGD(MaToChucKiemDinh);
CREATE INDEX IX_TTKD_CSGD_MaKetQuaKiemDinh ON ThongTinKiemDinh_CSGD(MaKetQuaKiemDinh);
CREATE INDEX IX_TTKD_CSGD_NgayCapChungNhan ON ThongTinKiemDinh_CSGD(NgayCapChungNhanKiemDinh);
