-- =============================================
-- Bảng: DanhGiaXepLoai (Đánh giá xếp loại cán bộ)
-- Mô tả: Lưu trữ thông tin đánh giá xếp loại hàng năm của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DanhGiaXepLoai (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    MaDanhGia VARCHAR(10) NOT NULL,
    NamDanhGia INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DGXL_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_DGXL_DanhGia FOREIGN KEY (MaDanhGia) 
        REFERENCES DM_DanhGiaCongChucVienChuc(Ma),
        
    CONSTRAINT UQ_DGXL_CanBo_Nam UNIQUE (CanBoID, NamDanhGia)
);

-- Indexes
CREATE INDEX IX_DGXL_CanBoID ON DanhGiaXepLoai(CanBoID);
CREATE INDEX IX_DGXL_NamDanhGia ON DanhGiaXepLoai(NamDanhGia);
CREATE INDEX IX_DGXL_MaDanhGia ON DanhGiaXepLoai(MaDanhGia);
