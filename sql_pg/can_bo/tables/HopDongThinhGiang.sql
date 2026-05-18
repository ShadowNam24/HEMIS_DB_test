-- =============================================
-- Bảng: HopDongThinhGiang (Hợp đồng thỉnh giảng)
-- Mô tả: Lưu trữ thông tin hợp đồng thỉnh giảng của giảng viên thỉnh giảng
-- PostgreSQL Version
-- =============================================

CREATE TABLE HopDongThinhGiang (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    MaHopDongThinhGiang VARCHAR(100) NOT NULL,
    SoSoLaoDong VARCHAR(100) NULL,
    NgayCapSoLaoDong DATE NULL,
    NoiCapSoLaoDong VARCHAR(500) NULL,
    HieuLucTuNgay DATE NOT NULL,
    HieuLucDenNgay DATE NULL,
    MaTinhTrangHopDong INT NOT NULL,
    TyLeThoiGianGiangDay DECIMAL(5,2) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_HDTG_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_HDTG_TinhTrang FOREIGN KEY (MaTinhTrangHopDong) 
        REFERENCES DM_TinhTrangHopDong(Ma)
);

-- Indexes
CREATE INDEX IX_HDTG_CanBoID ON HopDongThinhGiang(CanBoID);
CREATE INDEX IX_HDTG_MaHopDong ON HopDongThinhGiang(MaHopDongThinhGiang);
CREATE INDEX IX_HDTG_MaTinhTrang ON HopDongThinhGiang(MaTinhTrangHopDong);
