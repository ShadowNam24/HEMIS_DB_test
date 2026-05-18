-- =============================================
-- Bảng: ViPham (Thông tin vi phạm người học)
-- Mô tả: Lưu trữ thông tin vi phạm của người học
-- PostgreSQL Version
-- =============================================

CREATE TABLE ViPham (
    ID SERIAL PRIMARY KEY,
    NguoiHocID INT NOT NULL,
    
    -- Thông tin vi phạm
    ThoiGianViPham DATE NOT NULL,
    NoiDungViPham VARCHAR(1000) NULL,
    HinhThucXuLy VARCHAR(500) NULL,
    MaLoaiViPham VARCHAR(2) NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_ViPham_NguoiHoc FOREIGN KEY (NguoiHocID) 
        REFERENCES NguoiHoc(ID),
    CONSTRAINT FK_ViPham_LoaiViPham FOREIGN KEY (MaLoaiViPham) 
        REFERENCES DM_LoaiViPham(Ma)
);

-- Indexes
CREATE INDEX IX_ViPham_NguoiHocID ON ViPham(NguoiHocID);
CREATE INDEX IX_ViPham_ThoiGianViPham ON ViPham(ThoiGianViPham);
CREATE INDEX IX_ViPham_MaLoaiViPham ON ViPham(MaLoaiViPham);
