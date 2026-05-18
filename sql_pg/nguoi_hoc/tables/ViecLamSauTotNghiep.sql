-- =============================================
-- Bảng: ViecLamSauTotNghiep (Thông tin việc làm sau tốt nghiệp)
-- Mô tả: Lưu trữ thông tin việc làm sau tốt nghiệp của người học
-- PostgreSQL Version
-- =============================================

CREATE TABLE ViecLamSauTotNghiep (
    ID SERIAL PRIMARY KEY,
    NguoiHocID INT NOT NULL,
    
    TenDonViCapBang VARCHAR(500) NULL,
    DonViTuyenDung VARCHAR(500) NULL,
    
    -- Thông tin tuyển dụng
    MaHinhThucTuyenDung INT NULL,
    ThoiGianTuyenDung DATE NOT NULL,
    MaViTriViecLam INT NOT NULL,
    MucLuongKhoiDiem DECIMAL(18, 0) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_ViecLam_NguoiHoc FOREIGN KEY (NguoiHocID) 
        REFERENCES NguoiHoc(ID),
    CONSTRAINT FK_ViecLam_HinhThucTuyenDung FOREIGN KEY (MaHinhThucTuyenDung) 
        REFERENCES DM_HinhThucTuyenDung(Ma),
    CONSTRAINT FK_ViecLam_ViTriViecLam FOREIGN KEY (MaViTriViecLam) 
        REFERENCES DM_ViTriViecLam(Ma)
);

-- Indexes
CREATE INDEX IX_ViecLam_NguoiHocID ON ViecLamSauTotNghiep(NguoiHocID);
CREATE INDEX IX_ViecLam_ThoiGianTuyenDung ON ViecLamSauTotNghiep(ThoiGianTuyenDung);
CREATE INDEX IX_ViecLam_MaViTriViecLam ON ViecLamSauTotNghiep(MaViTriViecLam);
