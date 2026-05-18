-- =============================================
-- Bảng: HoatDongTaiChinh (Hoạt động tài chính)
-- Mô tả: Lưu trữ thông tin hoạt động tài chính theo năm
-- PostgreSQL Version
-- =============================================

CREATE TABLE HoatDongTaiChinh (
    ID SERIAL PRIMARY KEY,
    MaHoatDongTaiChinh INT NOT NULL,
    NamTaiChinh INT NOT NULL,
    KinhPhi DECIMAL(18,2) NULL,
    NoiDung TEXT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_HoatDongTaiChinh_DM FOREIGN KEY (MaHoatDongTaiChinh) 
        REFERENCES DM_HoatDongTaiChinh(Ma)
);

CREATE INDEX IX_HoatDongTaiChinh_MaHoatDong ON HoatDongTaiChinh(MaHoatDongTaiChinh);
CREATE INDEX IX_HoatDongTaiChinh_NamTaiChinh ON HoatDongTaiChinh(NamTaiChinh);
