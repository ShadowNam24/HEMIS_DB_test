-- =============================================
-- Bảng: GiangVienNuocNgoai (Giảng viên nước ngoài)
-- Mô tả: Lưu trữ thông tin giảng viên nước ngoài
-- PostgreSQL Version
-- =============================================

CREATE TABLE GiangVienNuocNgoai (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    CoQuanChuQuanNuocNgoai VARCHAR(500) NULL,
    MaNoiDungHoatDongTaiVN INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_GVNN_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_GVNN_NoiDungHD FOREIGN KEY (MaNoiDungHoatDongTaiVN) 
        REFERENCES DM_NoiDungHoatDongTaiVN(Ma),
        
    CONSTRAINT UQ_GVNN_CanBoID UNIQUE (CanBoID)
);

-- Indexes
CREATE INDEX IX_GVNN_CanBoID ON GiangVienNuocNgoai(CanBoID);
CREATE INDEX IX_GVNN_MaNoiDungHD ON GiangVienNuocNgoai(MaNoiDungHoatDongTaiVN);
