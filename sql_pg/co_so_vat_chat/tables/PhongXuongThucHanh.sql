-- =============================================
-- Bảng: PhongXuongThucHanh
-- Mô tả: PHÒNG/XƯỞNG THỰC HÀNH
-- PostgreSQL Version
-- =============================================

CREATE TABLE PhongXuongThucHanh (
    ID SERIAL PRIMARY KEY,
    MaCongTrinhCSVC VARCHAR(50) NOT NULL,
    MaLinhVucDaoTao INT NOT NULL,
    MucDoDapUngNhuCauNCKH VARCHAR(255) NULL,
    NamDuaVaoSuDung INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_PXTH_CongTrinhCSVC FOREIGN KEY (MaCongTrinhCSVC)
        REFERENCES CongTrinhCoSoVatChat(MaCongTrinh),
    CONSTRAINT FK_PXTH_LinhVucDaoTao FOREIGN KEY (MaLinhVucDaoTao) 
        REFERENCES DM_LinhVucDaoTao(Ma),

    CONSTRAINT UQ_PXTH_MaCongTrinhCSVC UNIQUE (MaCongTrinhCSVC)
);

-- Indexes
CREATE INDEX IX_PXTH_MaCongTrinhCSVC ON PhongXuongThucHanh(MaCongTrinhCSVC);
CREATE INDEX IX_PXTH_MaLinhVucDaoTao ON PhongXuongThucHanh(MaLinhVucDaoTao);
