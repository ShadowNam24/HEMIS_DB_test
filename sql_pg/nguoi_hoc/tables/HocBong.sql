-- =============================================
-- Bảng: HocBong (Thông tin học bổng người học)
-- Mô tả: Lưu trữ thông tin học bổng của người học
-- PostgreSQL Version
-- =============================================

CREATE TABLE HocBong (
    ID SERIAL PRIMARY KEY,
    NguoiHocID INT NOT NULL,
    
    -- Thông tin học bổng
    TenHocBong VARCHAR(500) NULL,
    DonViTaiTro VARCHAR(500) NULL,
    ThoiGianTraoTang DATE NULL,
    MaLoaiHocBong INT NULL,
    GiaTriHocBong DECIMAL(18, 0) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_HocBong_NguoiHoc FOREIGN KEY (NguoiHocID) 
        REFERENCES NguoiHoc(ID),
    CONSTRAINT FK_HocBong_LoaiHocBong FOREIGN KEY (MaLoaiHocBong) 
        REFERENCES DM_LoaiHocBong(Ma)
);

-- Indexes
CREATE INDEX IX_HocBong_NguoiHocID ON HocBong(NguoiHocID);
CREATE INDEX IX_HocBong_ThoiGianTraoTang ON HocBong(ThoiGianTraoTang);
CREATE INDEX IX_HocBong_MaLoaiHocBong ON HocBong(MaLoaiHocBong);
