-- =============================================
-- Bảng: KyLuat (Kỷ luật người học)
-- Mô tả: Lưu trữ thông tin kỷ luật của người học
-- PostgreSQL Version
-- =============================================

CREATE TABLE KyLuat (
    ID SERIAL PRIMARY KEY,
    NguoiHocID INT NOT NULL,
    
    -- Thông tin kỷ luật
    MaLoaiKyLuat INT NOT NULL,
    LyDo VARCHAR(1000) NULL,
    
    -- Quyết định
    MaCapQuyetDinh INT NULL,
    SoQuyetDinh VARCHAR(100) NULL,
    NgayQuyetDinh DATE NULL,
    NamBiKyLuat INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_KyLuat_NguoiHoc FOREIGN KEY (NguoiHocID) 
        REFERENCES NguoiHoc(ID),
    CONSTRAINT FK_KyLuat_LoaiKyLuat FOREIGN KEY (MaLoaiKyLuat) 
        REFERENCES DM_LoaiKyLuat(Ma),
    CONSTRAINT FK_KyLuat_CapQuyetDinh FOREIGN KEY (MaCapQuyetDinh) 
        REFERENCES DM_CapKhenThuong(Ma)
);

-- Indexes
CREATE INDEX IX_KyLuat_NguoiHocID ON KyLuat(NguoiHocID);
CREATE INDEX IX_KyLuat_MaLoaiKyLuat ON KyLuat(MaLoaiKyLuat);
CREATE INDEX IX_KyLuat_NamBiKyLuat ON KyLuat(NamBiKyLuat);
