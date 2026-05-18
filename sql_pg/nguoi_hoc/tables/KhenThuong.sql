-- =============================================
-- Bảng: KhenThuong (Danh hiệu thi đua, giải thưởng, khen thưởng người học)
-- Mô tả: Lưu trữ thông tin khen thưởng của người học
-- PostgreSQL Version
-- =============================================

CREATE TABLE KhenThuong (
    ID SERIAL PRIMARY KEY,
    NguoiHocID INT NOT NULL,
    
    MaLoaiThiDuaGiaiThuong INT NOT NULL,
    MaThiDuaGiaiThuong INT NOT NULL,
    
    -- Chi tiết khen thưởng
    SoQDKhenThuong VARCHAR(100) NULL,
    MaPhuongThucKhenThuong INT NULL,
    NamKhenThuong INT NOT NULL,
    MaCapKhenThuong INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_KhenThuong_NguoiHoc FOREIGN KEY (NguoiHocID) 
        REFERENCES NguoiHoc(ID),
    CONSTRAINT FK_KhenThuong_LoaiThiDuaGT FOREIGN KEY (MaLoaiThiDuaGiaiThuong) 
        REFERENCES DM_LoaiThiDuaGiaiThuong(Ma),
    CONSTRAINT FK_KhenThuong_ThiDuaGT FOREIGN KEY (MaThiDuaGiaiThuong) 
        REFERENCES DM_ThiDuaGiaiThuongKhenThuong(ID),
    CONSTRAINT FK_KhenThuong_PhuongThuc FOREIGN KEY (MaPhuongThucKhenThuong) 
        REFERENCES DM_PhuongThucKhenThuong(Ma),
    CONSTRAINT FK_KhenThuong_Cap FOREIGN KEY (MaCapKhenThuong) 
        REFERENCES DM_CapKhenThuong(Ma)
);

-- Indexes
CREATE INDEX IX_KhenThuong_NguoiHocID ON KhenThuong(NguoiHocID);
CREATE INDEX IX_KhenThuong_NamKhenThuong ON KhenThuong(NamKhenThuong);
CREATE INDEX IX_KhenThuong_MaLoaiThiDuaGT ON KhenThuong(MaLoaiThiDuaGiaiThuong);
CREATE INDEX IX_KhenThuong_MaCapKhenThuong ON KhenThuong(MaCapKhenThuong);
