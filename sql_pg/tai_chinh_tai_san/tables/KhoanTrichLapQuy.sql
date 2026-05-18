-- =============================================
-- Bảng: KhoanTrichLapQuy (Khoản trích lập quỹ)
-- Mô tả: Lưu trữ các khoản trích lập quỹ theo năm tài chính
-- PostgreSQL Version
-- =============================================

CREATE TABLE KhoanTrichLapQuy (
    ID SERIAL PRIMARY KEY,
    MaKhoanTrichLap VARCHAR(50) NOT NULL,
    TenKhoanTrichLapQuy VARCHAR(500) NOT NULL,
    NamTaiChinh INT NOT NULL,
    SoTien DECIMAL(18,2) NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
        
    CONSTRAINT UQ_KhoanTrichLapQuy_Ma UNIQUE (MaKhoanTrichLap)
);

CREATE INDEX IX_KhoanTrichLapQuy_MaKhoanTrichLap ON KhoanTrichLapQuy(MaKhoanTrichLap);
CREATE INDEX IX_KhoanTrichLapQuy_NamTaiChinh ON KhoanTrichLapQuy(NamTaiChinh);
