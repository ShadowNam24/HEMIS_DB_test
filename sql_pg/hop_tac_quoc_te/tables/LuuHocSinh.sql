-- =============================================
-- Bảng: LuuHocSinh (Lưu học sinh/Sinh viên nước ngoài)
-- Mô tả: Lưu trữ thông tin lưu học sinh/sinh viên nước ngoài
-- PostgreSQL Version
-- =============================================

CREATE TABLE LuuHocSinh (
    ID SERIAL PRIMARY KEY,
    SoCCCD VARCHAR(20) NOT NULL,
    MaNguonKinhPhi INT NOT NULL,
    MaLoaiLuuHocSinh INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_LuuHocSinh_NguoiHoc FOREIGN KEY (SoCCCD) 
        REFERENCES NguoiHoc(SoCCCD),
    CONSTRAINT FK_LuuHocSinh_NguonKinhPhi FOREIGN KEY (MaNguonKinhPhi) 
        REFERENCES DM_NguonKinhPhiLuuHocSinh(Ma),
    CONSTRAINT FK_LuuHocSinh_Loai FOREIGN KEY (MaLoaiLuuHocSinh) 
        REFERENCES DM_LoaiLuuHocSinh(Ma),
    
    CONSTRAINT UQ_LuuHocSinh_CCCD UNIQUE (SoCCCD)
);

-- Indexes
CREATE INDEX IX_LuuHocSinh_NguonKinhPhi ON LuuHocSinh(MaNguonKinhPhi);
CREATE INDEX IX_LuuHocSinh_Loai ON LuuHocSinh(MaLoaiLuuHocSinh);
