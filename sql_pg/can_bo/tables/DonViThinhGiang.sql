-- =============================================
-- Bảng: DonViThinhGiang (Đơn vị thỉnh giảng)
-- Mô tả: Lưu trữ thông tin đơn vị thỉnh giảng của giảng viên thỉnh giảng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DonViThinhGiang (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    TenDonViThinhGiang VARCHAR(500) NULL,
    SoHopDongThinhGiang VARCHAR(100) NULL,
    ThoiGianBatDau DATE NOT NULL,
    ThoiGianKetThuc DATE NOT NULL,
    ThamNienGiangDay INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DVTG_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID)
);

-- Indexes
CREATE INDEX IX_DVTG_CanBoID ON DonViThinhGiang(CanBoID);
CREATE INDEX IX_DVTG_ThoiGianBD ON DonViThinhGiang(ThoiGianBatDau);
