-- =============================================
-- Bảng: QuyetDinhCapPhep (Quyết định cấp phép chương trình)
-- Mô tả: Lưu trữ thông tin quyết định cấp phép chương trình đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE QuyetDinhCapPhep (
    ID SERIAL PRIMARY KEY,
    ChuongTrinhDaoTaoID INT NOT NULL,
    MaLoaiQuyetDinh VARCHAR(2) NOT NULL,
    SoQuyetDinh VARCHAR(100) NULL,
    NgayBanHanhQuyetDinh DATE NULL,
    MaHinhThucDaoTao VARCHAR(10) NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_QDCP_CTDT FOREIGN KEY (ChuongTrinhDaoTaoID) 
        REFERENCES ChuongTrinhDaoTao(ID),
    CONSTRAINT FK_QDCP_LoaiQuyetDinh FOREIGN KEY (MaLoaiQuyetDinh) 
        REFERENCES DM_LoaiQuyetDinhCTDT(Ma),
    CONSTRAINT FK_QDCP_HinhThucDaoTao FOREIGN KEY (MaHinhThucDaoTao) 
        REFERENCES DM_HinhThucDaoTao(Ma)
);

-- Indexes
CREATE INDEX IX_QDCP_ChuongTrinhDaoTaoID ON QuyetDinhCapPhep(ChuongTrinhDaoTaoID);
CREATE INDEX IX_QDCP_MaLoaiQuyetDinh ON QuyetDinhCapPhep(MaLoaiQuyetDinh);
CREATE INDEX IX_QDCP_NgayBanHanhQuyetDinh ON QuyetDinhCapPhep(NgayBanHanhQuyetDinh);
