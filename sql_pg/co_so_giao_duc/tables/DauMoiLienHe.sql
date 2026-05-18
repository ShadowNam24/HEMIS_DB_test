-- =============================================
-- Bảng: DauMoiLienHe (Đầu mối liên hệ)
-- Mô tả: Lưu trữ thông tin đầu mối liên hệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DauMoiLienHe (
    ID SERIAL PRIMARY KEY,
    MaLoaiDauMoi INT NULL,
    HoTen VARCHAR(200) NULL,
    ChucVu VARCHAR(200) NULL,
    SoDienThoai VARCHAR(20) NULL,
    Email VARCHAR(100) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DMLH_LoaiDauMoi FOREIGN KEY (MaLoaiDauMoi) 
        REFERENCES DM_MaDauMoiLienHe(Ma)
);

-- Indexes
CREATE INDEX IX_DMLH_HoTen ON DauMoiLienHe(HoTen);
CREATE INDEX IX_DMLH_MaLoaiDauMoi ON DauMoiLienHe(MaLoaiDauMoi);
