-- =============================================
-- Bảng: VayTinDung (Người học vay tín dụng)
-- Mô tả: Lưu trữ thông tin vay tín dụng của người học
-- PostgreSQL Version
-- =============================================

CREATE TABLE VayTinDung (
    ID SERIAL PRIMARY KEY,
    NguoiHocID INT NOT NULL,
    
    -- Thông tin vay
    SoTienDuocVay DECIMAL(18, 0) NOT NULL,
    TenToChucTinDung VARCHAR(500) NULL,
    NgayVay DATE NOT NULL,
    DiaChi VARCHAR(500) NULL,
    ThoiHanVay INT NOT NULL, -- Số tháng
    MaTinhTrangVay INT NULL, -- FK đến DM_LuaChon (Có/Không - còn vay hay đã trả)
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_VayTinDung_NguoiHoc FOREIGN KEY (NguoiHocID) 
        REFERENCES NguoiHoc(ID),
    CONSTRAINT FK_VayTinDung_TinhTrangVay FOREIGN KEY (MaTinhTrangVay) 
        REFERENCES DM_LuaChon(Ma)
);

-- Indexes
CREATE INDEX IX_VayTinDung_NguoiHocID ON VayTinDung(NguoiHocID);
CREATE INDEX IX_VayTinDung_NgayVay ON VayTinDung(NgayVay);
CREATE INDEX IX_VayTinDung_MaTinhTrangVay ON VayTinDung(MaTinhTrangVay);
