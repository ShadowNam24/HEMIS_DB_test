-- =============================================
-- Bảng: DanhSachHinhThucDaoTao (Danh sách hình thức đào tạo của ngành)
-- Mô tả: Lưu thông tin hình thức đào tạo của ngành (Phần VI)
-- PostgreSQL Version
-- =============================================

CREATE TABLE DanhSachHinhThucDaoTao (
    ID SERIAL PRIMARY KEY,
    
    -- Ngành và hình thức đào tạo
    MaNganhDaoTao VARCHAR(20) NOT NULL,
    MaHinhThucDaoTaoTheoHTTS INT NOT NULL,
    KeHoachDaoTaoChuan DECIMAL(5,2) NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DSHinhThuc_NganhDaoTao FOREIGN KEY (MaNganhDaoTao) 
        REFERENCES DM_NganhDaoTao(Ma),
    CONSTRAINT FK_DSHinhThuc_HinhThucDaoTaoTheoHTTS FOREIGN KEY (MaHinhThucDaoTaoTheoHTTS) 
        REFERENCES DM_HinhThucDaoTaoTheoHTTS(Ma),
        
    CONSTRAINT UQ_DSHinhThuc_NganhHinhThuc UNIQUE (MaNganhDaoTao, MaHinhThucDaoTaoTheoHTTS)
);

-- Indexes
CREATE INDEX IX_DSHinhThuc_MaNganhDaoTao ON DanhSachHinhThucDaoTao(MaNganhDaoTao);
CREATE INDEX IX_DSHinhThuc_MaHinhThucDaoTaoTheoHTTS ON DanhSachHinhThucDaoTao(MaHinhThucDaoTaoTheoHTTS);

ALTER TABLE DanhSachHinhThucDaoTao 
    ADD CONSTRAINT CK_DSHinhThuc_KeHoach CHECK (KeHoachDaoTaoChuan >= 0);
