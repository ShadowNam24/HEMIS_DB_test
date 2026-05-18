-- =============================================
-- Bảng: QuaTrinhDaoTao (Quá trình đào tạo)
-- Mô tả: Lưu trữ lịch sử quá trình đào tạo của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE QuaTrinhDaoTao (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    MaTrinhDoDaoTao INT NOT NULL,
    MaQuocGiaDaoTao VARCHAR(10) NULL,
    CoSoDaoTao VARCHAR(500) NOT NULL,
    ThoiGianBatDau DATE NOT NULL,
    ThoiGianKetThuc DATE NULL,
    NamTotNghiep INT NULL,
    MaNganhDaoTao VARCHAR(20) NULL,
    MaLoaiHinhDaoTao INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_QTDT_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_QTDT_TrinhDo FOREIGN KEY (MaTrinhDoDaoTao) 
        REFERENCES DM_TrinhDoDaoTao(Ma),
    CONSTRAINT FK_QTDT_QuocGia FOREIGN KEY (MaQuocGiaDaoTao) 
        REFERENCES DM_QuocTich(Ma),
    CONSTRAINT FK_QTDT_Nganh FOREIGN KEY (MaNganhDaoTao) 
        REFERENCES DM_NganhDaoTao(Ma),
    CONSTRAINT FK_QTDT_LoaiHinh FOREIGN KEY (MaLoaiHinhDaoTao) 
        REFERENCES DM_LoaiHinhDaoTao(Ma)
);

-- Indexes
CREATE INDEX IX_QTDT_CanBoID ON QuaTrinhDaoTao(CanBoID);
CREATE INDEX IX_QTDT_MaTrinhDo ON QuaTrinhDaoTao(MaTrinhDoDaoTao);
CREATE INDEX IX_QTDT_NamTotNghiep ON QuaTrinhDaoTao(NamTotNghiep);
