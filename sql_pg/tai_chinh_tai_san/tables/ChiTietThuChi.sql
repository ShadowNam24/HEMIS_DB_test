-- =============================================
-- Bảng: ChiTietThuChi (Chi tiết khoản thu chi)
-- Mô tả: Lưu trữ chi tiết các khoản thu chi theo năm tài chính
-- PostgreSQL Version
-- =============================================

CREATE TABLE ChiTietThuChi (
    ID SERIAL PRIMARY KEY,
    MaLoaiThuChi VARCHAR(50) NOT NULL,
    TenKhoanThuChi VARCHAR(500) NOT NULL,
    NamTaiChinh INT NOT NULL,
    SoTien DECIMAL(18,2) NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_ChiTietThuChi_LoaiThuChi FOREIGN KEY (MaLoaiThuChi) 
        REFERENCES LoaiThuChi(MaLoaiThuChi)
);

CREATE INDEX IX_ChiTietThuChi_MaLoaiThuChi ON ChiTietThuChi(MaLoaiThuChi);
CREATE INDEX IX_ChiTietThuChi_NamTaiChinh ON ChiTietThuChi(NamTaiChinh);
