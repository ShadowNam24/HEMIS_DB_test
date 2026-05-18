-- =============================================
-- Bảng: PhongThiNghiem
-- Mô tả: PHÒNG THÍ NGHIỆM
-- PostgreSQL Version
-- =============================================

CREATE TABLE PhongThiNghiem (
    ID SERIAL PRIMARY KEY,
    MaCongTrinhCSVC VARCHAR(50) NOT NULL,
    MaLoaiPhongThiNghiem INT NOT NULL,
    MaLinhVucDaoTao INT NULL,
    MucDoDapUngNhuCauNCKH VARCHAR(255) NULL,
    NamDuaVaoSuDung INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_PTN_CongTrinhCSVC FOREIGN KEY (MaCongTrinhCSVC)
        REFERENCES CongTrinhCoSoVatChat(MaCongTrinh),
    CONSTRAINT FK_PTN_LoaiPhongThiNghiem FOREIGN KEY (MaLoaiPhongThiNghiem) 
        REFERENCES DM_LoaiPhongThiNghiem(Ma),
    CONSTRAINT FK_PTN_LinhVucDaoTao FOREIGN KEY (MaLinhVucDaoTao) 
        REFERENCES DM_LinhVucDaoTao(Ma),

    CONSTRAINT UQ_PTN_MaCongTrinhCSVC UNIQUE (MaCongTrinhCSVC)
);

-- Indexes
CREATE INDEX IX_PTN_MaCongTrinhCSVC ON PhongThiNghiem(MaCongTrinhCSVC);
CREATE INDEX IX_PTN_MaLoaiPhongThiNghiem ON PhongThiNghiem(MaLoaiPhongThiNghiem);
