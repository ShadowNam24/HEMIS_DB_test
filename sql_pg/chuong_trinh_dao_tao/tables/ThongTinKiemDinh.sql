-- =============================================
-- Bảng: ThongTinKiemDinh (Thông tin kiểm định chương trình)
-- Mô tả: Lưu trữ thông tin kiểm định của chương trình đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE ThongTinKiemDinh_CTDT (
    ID SERIAL PRIMARY KEY,
    ChuongTrinhDaoTaoID INT NOT NULL,
    MaToChucKiemDinh VARCHAR(50) NOT NULL,
    MaKetQuaKiemDinh VARCHAR(2) NOT NULL,
    SoQuyetDinh VARCHAR(100) NULL,
    NgayCapChungNhanKiemDinh DATE NULL,
    ThoiHanKiemDinh DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_TTKD_CTDT_ChuongTrinhDaoTao FOREIGN KEY (ChuongTrinhDaoTaoID) 
        REFERENCES ChuongTrinhDaoTao(ID),
    CONSTRAINT FK_TTKD_CTDT_ToChucKiemDinh FOREIGN KEY (MaToChucKiemDinh) 
        REFERENCES DM_ToChucKiemDinh(Ma),
    CONSTRAINT FK_TTKD_CTDT_KetQuaKiemDinh FOREIGN KEY (MaKetQuaKiemDinh) 
        REFERENCES DM_KetQuaKiemDinh(Ma)
);

-- Indexes
CREATE INDEX IX_TTKD_CTDT_ChuongTrinhDaoTaoID ON ThongTinKiemDinh_CTDT(ChuongTrinhDaoTaoID);
CREATE INDEX IX_TTKD_CTDT_MaToChucKiemDinh ON ThongTinKiemDinh_CTDT(MaToChucKiemDinh);
CREATE INDEX IX_TTKD_CTDT_MaKetQuaKiemDinh ON ThongTinKiemDinh_CTDT(MaKetQuaKiemDinh);
CREATE INDEX IX_TTKD_CTDT_ThoiHanKiemDinh ON ThongTinKiemDinh_CTDT(ThoiHanKiemDinh);
