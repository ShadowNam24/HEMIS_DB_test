-- =============================================
-- Bảng: BoiDuongTapHuan (Khóa bồi dưỡng tập huấn)
-- Mô tả: Lưu trữ thông tin các khóa bồi dưỡng tập huấn của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE BoiDuongTapHuan (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    TenKhoaBoiDuong VARCHAR(500) NOT NULL,
    DonViToChuc VARCHAR(500) NULL,
    MaLoaiBoiDuong VARCHAR(10) NOT NULL,
    DiaDiemToChuc VARCHAR(500) NULL,
    ThoiGianBatDau DATE NULL,
    ThoiGianKetThuc DATE NULL,
    MaNguonKinhPhi INT NULL,
    ChungChi VARCHAR(500) NULL,
    NgayCap DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_BDTH_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_BDTH_LoaiBD FOREIGN KEY (MaLoaiBoiDuong) 
        REFERENCES DM_LoaiBoiDuong(Ma),
    CONSTRAINT FK_BDTH_NguonKP FOREIGN KEY (MaNguonKinhPhi) 
        REFERENCES DM_NguonKinhPhi(Ma)
);

-- Indexes
CREATE INDEX IX_BDTH_CanBoID ON BoiDuongTapHuan(CanBoID);
CREATE INDEX IX_BDTH_MaLoaiBD ON BoiDuongTapHuan(MaLoaiBoiDuong);
CREATE INDEX IX_BDTH_ThoiGianBD ON BoiDuongTapHuan(ThoiGianBatDau);
