-- =============================================
-- Bảng: GiaoVienQPAN (Giảng viên quốc phòng an ninh)
-- Mô tả: Lưu trữ thông tin giảng viên GDQPAN
-- PostgreSQL Version
-- =============================================

CREATE TABLE GiaoVienQPAN (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    NamBatDauBietPhai INT NOT NULL,
    SoNamBietPhai INT NULL,
    MaLoaiGVQuocPhong INT NOT NULL,
    MaDaoTaoGDQPAN INT NULL,
    MaQuanHam VARCHAR(10) NULL,
    SoTruongCongTac VARCHAR(500) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_GVQPAN_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_GVQPAN_LoaiGV FOREIGN KEY (MaLoaiGVQuocPhong) 
        REFERENCES DM_LoaiGiangVienQuocPhong(Ma),
    CONSTRAINT FK_GVQPAN_DaoTao FOREIGN KEY (MaDaoTaoGDQPAN) 
        REFERENCES DM_DaoTaoGDQPAN(Ma),
    CONSTRAINT FK_GVQPAN_QuanHam FOREIGN KEY (MaQuanHam) 
        REFERENCES DM_QuanHam(Ma),
    CONSTRAINT UQ_GVQPAN_CanBoID UNIQUE (CanBoID)
);

-- Indexes
CREATE INDEX IX_GVQPAN_CanBoID ON GiaoVienQPAN(CanBoID);
CREATE INDEX IX_GVQPAN_MaLoaiGV ON GiaoVienQPAN(MaLoaiGVQuocPhong);
