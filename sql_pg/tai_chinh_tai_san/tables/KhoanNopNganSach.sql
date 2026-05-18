-- =============================================
-- Bảng: KhoanNopNganSach (Khoản nộp ngân sách)
-- Mô tả: Lưu trữ các khoản nộp ngân sách theo năm tài chính
-- PostgreSQL Version
-- =============================================

CREATE TABLE KhoanNopNganSach (
    ID SERIAL PRIMARY KEY,
    MaKhoanNop VARCHAR(50) NOT NULL,
    TenKhoanNopNganSach VARCHAR(500) NOT NULL,
    SoTien DECIMAL(18,2) NOT NULL,
    NamTaiChinh INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
        
    CONSTRAINT UQ_KhoanNopNganSach_Ma UNIQUE (MaKhoanNop)
);

CREATE INDEX IX_KhoanNopNganSach_MaKhoanNop ON KhoanNopNganSach(MaKhoanNop);
CREATE INDEX IX_KhoanNopNganSach_NamTaiChinh ON KhoanNopNganSach(NamTaiChinh);
