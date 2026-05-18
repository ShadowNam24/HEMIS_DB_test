-- =============================================
-- Bảng: ChiTietTaiSanDonVi (Chi tiết tài sản đơn vị)
-- Mô tả: Lưu trữ chi tiết từng tài sản trong mỗi loại tài sản
-- PostgreSQL Version
-- =============================================

CREATE TABLE ChiTietTaiSanDonVi (
    ID SERIAL PRIMARY KEY,
    MaLoaiTaiSan VARCHAR(50) NOT NULL,
    MaTaiSan VARCHAR(50) NOT NULL,
    TenTaiSan VARCHAR(500) NOT NULL,
    NguyenGia DECIMAL(18,2) NULL,
    MaTinhTrang VARCHAR(10) NOT NULL,
    MaChuSoHuu VARCHAR(10) NULL,
    MaTrangThaiSuDung INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_ChiTietTaiSanDonVi_LoaiTaiSan FOREIGN KEY (MaLoaiTaiSan) 
        REFERENCES TaiSanDonVi(MaLoaiTaiSan),
    CONSTRAINT FK_ChiTietTaiSanDonVi_TinhTrang FOREIGN KEY (MaTinhTrang) 
        REFERENCES DM_TinhTrangThietBi(Ma),
    CONSTRAINT FK_ChiTietTaiSanDonVi_ChuSoHuu FOREIGN KEY (MaChuSoHuu) 
        REFERENCES DM_ChuSoHuu(Ma),
    CONSTRAINT FK_ChiTietTaiSanDonVi_TrangThaiSuDung FOREIGN KEY (MaTrangThaiSuDung) 
        REFERENCES DM_TrangThaiSuDung(Ma),
        
    CONSTRAINT UQ_ChiTietTaiSanDonVi_Ma UNIQUE (MaLoaiTaiSan, MaTaiSan)
);

CREATE INDEX IX_ChiTietTaiSanDonVi_MaLoaiTaiSan ON ChiTietTaiSanDonVi(MaLoaiTaiSan);
CREATE INDEX IX_ChiTietTaiSanDonVi_MaTaiSan ON ChiTietTaiSanDonVi(MaTaiSan);
CREATE INDEX IX_ChiTietTaiSanDonVi_MaTinhTrang ON ChiTietTaiSanDonVi(MaTinhTrang);
