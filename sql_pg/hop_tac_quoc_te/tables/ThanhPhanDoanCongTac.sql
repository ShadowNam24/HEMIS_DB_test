-- =============================================
-- Bảng: ThanhPhanDoanCongTac (Thành phần tham gia đoàn công tác)
-- Mô tả: Lưu trữ thông tin thành phần tham gia đoàn công tác
-- PostgreSQL Version
-- =============================================

CREATE TABLE ThanhPhanDoanCongTac (
    ID SERIAL PRIMARY KEY,
    MaDoanCongTac VARCHAR(50) NOT NULL,
    SoCCCD VARCHAR(20) NOT NULL,
    MaVaiTroThamGia INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_ThanhPhanDCT_Doan FOREIGN KEY (MaDoanCongTac) 
        REFERENCES DoanCongTac(MaDoanCongTac),
    CONSTRAINT FK_ThanhPhanDCT_CanBo FOREIGN KEY (SoCCCD) 
        REFERENCES CanBo(SoCCCD),
    CONSTRAINT FK_ThanhPhanDCT_VaiTro FOREIGN KEY (MaVaiTroThamGia) 
        REFERENCES DM_VaiTroThamGiaDoanCongTac(Ma),
    
    CONSTRAINT UQ_ThanhPhanDCT UNIQUE (MaDoanCongTac, SoCCCD)
);

-- Indexes
CREATE INDEX IX_ThanhPhanDCT_Doan ON ThanhPhanDoanCongTac(MaDoanCongTac);
CREATE INDEX IX_ThanhPhanDCT_CanBo ON ThanhPhanDoanCongTac(SoCCCD);
CREATE INDEX IX_ThanhPhanDCT_VaiTro ON ThanhPhanDoanCongTac(MaVaiTroThamGia);
