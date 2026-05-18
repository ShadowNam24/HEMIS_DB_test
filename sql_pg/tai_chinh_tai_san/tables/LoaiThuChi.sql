-- =============================================
-- Bảng: LoaiThuChi (Loại thu chi)
-- Mô tả: Lưu trữ danh sách các loại thu chi của đơn vị
-- PostgreSQL Version
-- =============================================

CREATE TABLE LoaiThuChi (
    ID SERIAL PRIMARY KEY,
    MaLoaiThuChi VARCHAR(50) NOT NULL,
    MaPhanLoai INT NOT NULL,
    TenLoaiThuChi VARCHAR(500) NOT NULL,
    MoTa TEXT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_LoaiThuChi_PhanLoai FOREIGN KEY (MaPhanLoai) 
        REFERENCES DM_PhanLoaiThu(Ma),
        
    CONSTRAINT UQ_LoaiThuChi_Ma UNIQUE (MaLoaiThuChi)
);

CREATE INDEX IX_LoaiThuChi_MaLoaiThuChi ON LoaiThuChi(MaLoaiThuChi);
CREATE INDEX IX_LoaiThuChi_MaPhanLoai ON LoaiThuChi(MaPhanLoai);
