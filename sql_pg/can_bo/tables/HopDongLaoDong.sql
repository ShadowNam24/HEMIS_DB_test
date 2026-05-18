-- =============================================
-- Bảng: HopDongLaoDong (Hợp đồng lao động)
-- Mô tả: Lưu trữ thông tin hợp đồng lao động của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE HopDongLaoDong (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    SoHopDong VARCHAR(100) NOT NULL,
    MaLoaiHopDong VARCHAR(10) NOT NULL,
    SoQuyetDinh VARCHAR(100) NOT NULL,
    NgayQuyetDinh DATE NOT NULL,
    HieuLucTuNgay DATE NOT NULL,
    HieuLucDenNgay DATE NULL,
    MaTinhTrangHopDong INT NOT NULL,
    LamViecToanThoiGian BOOLEAN DEFAULT TRUE,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_HDLD_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_HDLD_LoaiHD FOREIGN KEY (MaLoaiHopDong) 
        REFERENCES DM_LoaiHopDong(Ma),
    CONSTRAINT FK_HDLD_TinhTrang FOREIGN KEY (MaTinhTrangHopDong) 
        REFERENCES DM_TinhTrangHopDong(Ma)
);

-- Indexes
CREATE INDEX IX_HDLD_CanBoID ON HopDongLaoDong(CanBoID);
CREATE INDEX IX_HDLD_SoHopDong ON HopDongLaoDong(SoHopDong);
CREATE INDEX IX_HDLD_MaTinhTrang ON HopDongLaoDong(MaTinhTrangHopDong);
CREATE INDEX IX_HDLD_HieuLucTuNgay ON HopDongLaoDong(HieuLucTuNgay);
