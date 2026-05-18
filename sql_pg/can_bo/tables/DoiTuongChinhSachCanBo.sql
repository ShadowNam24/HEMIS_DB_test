-- =============================================
-- Bảng: DoiTuongChinhSachCanBo (Đối tượng chính sách của cán bộ)
-- Mô tả: Lưu trữ thông tin đối tượng chính sách của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DoiTuongChinhSachCanBo (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    MaDoiTuongChinhSach INT NOT NULL,
    TuNgay DATE NOT NULL,
    DenNgay DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DTCSCB_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_DTCSCB_DoiTuong FOREIGN KEY (MaDoiTuongChinhSach) 
        REFERENCES DM_DoiTuongChinhSach(Ma)
);

-- Indexes
CREATE INDEX IX_DTCSCB_CanBoID ON DoiTuongChinhSachCanBo(CanBoID);
CREATE INDEX IX_DTCSCB_MaDoiTuong ON DoiTuongChinhSachCanBo(MaDoiTuongChinhSach);
CREATE INDEX IX_DTCSCB_TuNgay ON DoiTuongChinhSachCanBo(TuNgay);
