-- =============================================
-- Bảng: GiaoDucTheChat (Thông tin giáo dục thể chất người học)
-- Mô tả: Lưu trữ thông tin GDTC của người học
-- PostgreSQL Version
-- =============================================

CREATE TABLE GiaoDucTheChat (
    ID SERIAL PRIMARY KEY,
    NguoiHocID INT NOT NULL,
    
    -- Thông tin GDTC
    KetQuaHocTap VARCHAR(500) NULL,
    TieuChuanDanhGiaXepLoai VARCHAR(500) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_GDTC_NguoiHoc FOREIGN KEY (NguoiHocID) 
        REFERENCES NguoiHoc(ID)
);

-- Indexes
CREATE INDEX IX_GDTC_NguoiHocID ON GiaoDucTheChat(NguoiHocID);
