-- =============================================
-- Bảng: ThiDuaKhenThuong (Thi đua, giải thưởng, khen thưởng)
-- Mô tả: Lưu trữ thông tin thi đua khen thưởng cơ sở giáo dục
-- PostgreSQL Version
-- =============================================

CREATE TABLE ThiDuaKhenThuong (
    ID SERIAL PRIMARY KEY,
    MaLoaiDanhHieu INT NOT NULL,
    DanhHieuKhenThuongID INT NOT NULL,
    SoQuyetDinhKhenThuong VARCHAR(100) NOT NULL,
    MaPhuongThucKhenThuong INT NOT NULL,
    NamKhenThuong INT NOT NULL,
    MaCapKhenThuong INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_TDKT_LoaiDanhHieu FOREIGN KEY (MaLoaiDanhHieu) 
        REFERENCES DM_LoaiThiDuaGiaiThuong(Ma),
    CONSTRAINT FK_TDKT_DanhHieuKhenThuong FOREIGN KEY (DanhHieuKhenThuongID) 
        REFERENCES DM_ThiDuaGiaiThuongKhenThuong(ID),
    CONSTRAINT FK_TDKT_PhuongThucKhenThuong FOREIGN KEY (MaPhuongThucKhenThuong) 
        REFERENCES DM_PhuongThucKhenThuong(Ma),
    CONSTRAINT FK_TDKT_CapKhenThuong FOREIGN KEY (MaCapKhenThuong) 
        REFERENCES DM_CapKhenThuong(Ma)
);

-- Indexes
CREATE INDEX IX_TDKT_MaLoaiDanhHieu ON ThiDuaKhenThuong(MaLoaiDanhHieu);
CREATE INDEX IX_TDKT_NamKhenThuong ON ThiDuaKhenThuong(NamKhenThuong);
CREATE INDEX IX_TDKT_MaPhuongThucKhenThuong ON ThiDuaKhenThuong(MaPhuongThucKhenThuong);
