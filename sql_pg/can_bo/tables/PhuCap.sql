-- =============================================
-- Bảng: PhuCap (Phụ cấp cán bộ)
-- Mô tả: Lưu trữ thông tin phụ cấp của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE PhuCap (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    PhuCapThuHutNghe DECIMAL(5,2) NULL,
    PhuCapThamNien DECIMAL(5,2) NULL,
    PhuCapUuDaiNghe DECIMAL(5,2) NULL,
    PhuCapChucVu DECIMAL(5,2) NULL,
    PhuCapDocHai DECIMAL(5,2) NULL,
    PhuCapKhac DECIMAL(5,2) NULL,
    MaBacLuong INT NOT NULL,
    PhanTramVuotKhung DECIMAL(5,2) NULL,
    MaHeSoLuong INT NULL,
    NgayHuongLuong DATE NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_PC_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_PC_BacLuong FOREIGN KEY (MaBacLuong) 
        REFERENCES DM_BacLuong(Ma),
    CONSTRAINT FK_PC_HeSoLuong FOREIGN KEY (MaHeSoLuong) 
        REFERENCES DM_HeSoLuong(Ma),
    CONSTRAINT UQ_PC_CanBoID UNIQUE (CanBoID)
);

-- Indexes
CREATE INDEX IX_PC_CanBoID ON PhuCap(CanBoID);
CREATE INDEX IX_PC_NgayHuongLuong ON PhuCap(NgayHuongLuong);
