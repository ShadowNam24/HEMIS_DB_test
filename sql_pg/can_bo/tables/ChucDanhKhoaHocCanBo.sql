-- =============================================
-- Bảng: ChucDanhKhoaHocCanBo (Chức danh khoa học của cán bộ)
-- Mô tả: Lưu trữ lịch sử chức danh khoa học của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE ChucDanhKhoaHocCanBo (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    MaChucDanhKhoaHoc INT NOT NULL,
    MaThamQuyenQuyetDinh INT NOT NULL,
    SoQuyetDinh VARCHAR(100) NOT NULL,
    NgayQuyetDinh DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_CDKHCB_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_CDKHCB_ChucDanh FOREIGN KEY (MaChucDanhKhoaHoc) 
        REFERENCES DM_ChucDanhKhoaHoc(Ma),
    CONSTRAINT FK_CDKHCB_ThamQuyen FOREIGN KEY (MaThamQuyenQuyetDinh) 
        REFERENCES DM_LoaiQuyetDinh(Ma)
);

-- Indexes
CREATE INDEX IX_CDKHCB_CanBoID ON ChucDanhKhoaHocCanBo(CanBoID);
CREATE INDEX IX_CDKHCB_MaChucDanh ON ChucDanhKhoaHocCanBo(MaChucDanhKhoaHoc);
CREATE INDEX IX_CDKHCB_NgayQD ON ChucDanhKhoaHocCanBo(NgayQuyetDinh);
