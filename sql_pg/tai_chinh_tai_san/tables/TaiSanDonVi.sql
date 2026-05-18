-- =============================================
-- Bảng: TaiSanDonVi (Tài sản đơn vị)
-- Mô tả: Lưu trữ danh sách các loại tài sản của đơn vị
-- PostgreSQL Version
-- =============================================

CREATE TABLE TaiSanDonVi (
    ID SERIAL PRIMARY KEY,
    MaLoaiTaiSan VARCHAR(50) NOT NULL,
    TenLoaiTaiSan VARCHAR(500) NOT NULL,
    MoTa TEXT NULL,
    NamTaiChinh INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
        
    CONSTRAINT UQ_TaiSanDonVi_Ma UNIQUE (MaLoaiTaiSan)
);

CREATE INDEX IX_TaiSanDonVi_MaLoaiTaiSan ON TaiSanDonVi(MaLoaiTaiSan);
CREATE INDEX IX_TaiSanDonVi_NamTaiChinh ON TaiSanDonVi(NamTaiChinh);
