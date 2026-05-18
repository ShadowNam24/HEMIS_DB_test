-- =============================================
-- Bảng: DeAnDuAnChuongTrinh (Đề án/Dự án/Chương trình)
-- Mô tả: Lưu trữ thông tin đề án/dự án/chương trình hợp tác quốc tế
-- PostgreSQL Version
-- =============================================

CREATE TABLE DeAnDuAnChuongTrinh (
    ID SERIAL PRIMARY KEY,
    
    MaDeAn VARCHAR(50) NOT NULL,
    TenDeAn VARCHAR(500) NOT NULL,
    NoiDungTomTat TEXT NULL,
    MucTieu TEXT NULL,
    ThoiGianHopTacTu DATE NOT NULL,
    ThoiGianHopTacDen DATE NULL,
    TongKinhPhi DECIMAL(18,2) NULL,
    MaNguonKinhPhi INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DeAn_NguonKinhPhi FOREIGN KEY (MaNguonKinhPhi) 
        REFERENCES DM_NguonKinhPhiDeAn(Ma),
    
    CONSTRAINT UQ_DeAn_Ma UNIQUE (MaDeAn)
);

-- Indexes
CREATE INDEX IX_DeAn_Ten ON DeAnDuAnChuongTrinh(TenDeAn);
CREATE INDEX IX_DeAn_ThoiGian ON DeAnDuAnChuongTrinh(ThoiGianHopTacTu);
CREATE INDEX IX_DeAn_NguonKinhPhi ON DeAnDuAnChuongTrinh(MaNguonKinhPhi);
