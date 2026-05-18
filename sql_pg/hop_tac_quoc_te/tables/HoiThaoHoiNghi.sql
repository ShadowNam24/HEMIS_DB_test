-- =============================================
-- Bảng: HoiThaoHoiNghi (Hội thảo/Hội nghị)
-- Mô tả: Lưu trữ thông tin hội thảo hội nghị quốc tế
-- PostgreSQL Version
-- =============================================

CREATE TABLE HoiThaoHoiNghi (
    ID SERIAL PRIMARY KEY,
    
    MaHoiThaoHoiNghi VARCHAR(50) NOT NULL,
    TenHoiNghiHoiThao VARCHAR(500) NOT NULL,
    CoQuanCapPhep VARCHAR(500) NULL,
    MucTieu TEXT NULL,
    NoiDung TEXT NULL,
    SoLuongDaiBieu INT NULL,
    SoLuongDaiBieuQuocTe INT NULL,
    ThoiGianToChuc DATE NULL,
    DiaDiemToChuc VARCHAR(500) NULL,
    MaNguonKinhPhi INT NULL,
    DonViChuTri VARCHAR(500) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_HoiThaoHoiNghi_NguonKinhPhi FOREIGN KEY (MaNguonKinhPhi) 
        REFERENCES DM_NguonKinhPhiHTQT(Ma),
    
    CONSTRAINT UQ_HoiThaoHoiNghi_Ma UNIQUE (MaHoiThaoHoiNghi)
);

-- Indexes
CREATE INDEX IX_HoiThaoHoiNghi_Ten ON HoiThaoHoiNghi(TenHoiNghiHoiThao);
CREATE INDEX IX_HoiThaoHoiNghi_ThoiGian ON HoiThaoHoiNghi(ThoiGianToChuc);
CREATE INDEX IX_HoiThaoHoiNghi_NguonKinhPhi ON HoiThaoHoiNghi(MaNguonKinhPhi);
