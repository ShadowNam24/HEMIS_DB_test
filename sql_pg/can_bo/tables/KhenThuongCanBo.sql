-- =============================================
-- Bảng: KhenThuongCanBo (Danh hiệu, giải thưởng, khen thưởng cán bộ)
-- Mô tả: Lưu trữ thông tin khen thưởng của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE KhenThuongCanBo (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    MaLoaiThiDuaGiaiThuong INT NOT NULL,
    MaThiDuaGiaiThuong INT NOT NULL,
    SoQDKhenThuong VARCHAR(100) NOT NULL,
    MaPhuongThucKhenThuong INT NOT NULL,
    NamKhenThuong INT NOT NULL,
    MaCapKhenThuong INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_KTCB_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_KTCB_LoaiThiDuaGT FOREIGN KEY (MaLoaiThiDuaGiaiThuong) 
        REFERENCES DM_LoaiThiDuaGiaiThuong(Ma),
    CONSTRAINT FK_KTCB_ThiDuaGT FOREIGN KEY (MaThiDuaGiaiThuong) 
        REFERENCES DM_ThiDuaGiaiThuongKhenThuong(ID),
    CONSTRAINT FK_KTCB_PhuongThuc FOREIGN KEY (MaPhuongThucKhenThuong) 
        REFERENCES DM_PhuongThucKhenThuong(Ma),
    CONSTRAINT FK_KTCB_Cap FOREIGN KEY (MaCapKhenThuong) 
        REFERENCES DM_CapKhenThuong(Ma)
);

-- Indexes
CREATE INDEX IX_KTCB_CanBoID ON KhenThuongCanBo(CanBoID);
CREATE INDEX IX_KTCB_NamKhenThuong ON KhenThuongCanBo(NamKhenThuong);
CREATE INDEX IX_KTCB_MaLoaiThiDuaGT ON KhenThuongCanBo(MaLoaiThiDuaGiaiThuong);
CREATE INDEX IX_KTCB_MaCapKhenThuong ON KhenThuongCanBo(MaCapKhenThuong);
