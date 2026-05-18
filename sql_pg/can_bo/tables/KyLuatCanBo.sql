-- =============================================
-- Bảng: KyLuatCanBo (Kỷ luật cán bộ)
-- Mô tả: Lưu trữ thông tin kỷ luật của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE KyLuatCanBo (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    MaLoaiKyLuat INT NOT NULL,
    LyDo VARCHAR(1000) NULL,
    MaCapQuyetDinh INT NOT NULL,
    NgayQuyetDinh DATE NOT NULL,
    SoQuyetDinh VARCHAR(100) NOT NULL,
    NamBiKyLuat INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_KLCB_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_KLCB_LoaiKL FOREIGN KEY (MaLoaiKyLuat) 
        REFERENCES DM_LoaiKyLuatCanBo(Ma),
    CONSTRAINT FK_KLCB_CapQD FOREIGN KEY (MaCapQuyetDinh) 
        REFERENCES DM_CapKhenThuong(Ma)
);

-- Indexes
CREATE INDEX IX_KLCB_CanBoID ON KyLuatCanBo(CanBoID);
CREATE INDEX IX_KLCB_NamBiKyLuat ON KyLuatCanBo(NamBiKyLuat);
CREATE INDEX IX_KLCB_MaLoaiKL ON KyLuatCanBo(MaLoaiKyLuat);
