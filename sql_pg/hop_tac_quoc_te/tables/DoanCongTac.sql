-- =============================================
-- Bảng: DoanCongTac (Đoàn công tác)
-- Mô tả: Lưu trữ thông tin đoàn công tác quốc tế
-- PostgreSQL Version
-- =============================================

CREATE TABLE DoanCongTac (
    ID SERIAL PRIMARY KEY,
    
    MaDoanCongTac VARCHAR(50) NOT NULL,
    MaPhanLoaiDoanVaoRa INT NOT NULL,
    TenDoanCongTac VARCHAR(500) NOT NULL,
    SoQuyetDinh VARCHAR(100) NULL,
    NgayQuyetDinh DATE NULL,
    MaQuocGiaDoanDuocCu VARCHAR(10) NOT NULL,
    ThoiGianBatDau DATE NOT NULL,
    ThoiGianKetThuc DATE NULL,
    MucDichCongTac TEXT NULL,
    KetQuaCongTac TEXT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DoanCT_PhanLoai FOREIGN KEY (MaPhanLoaiDoanVaoRa) 
        REFERENCES DM_PhanLoaiDoanVaoRa(Ma),
    CONSTRAINT FK_DoanCT_QuocGia FOREIGN KEY (MaQuocGiaDoanDuocCu) 
        REFERENCES DM_QuocTich(Ma),
    
    CONSTRAINT UQ_DoanCT_Ma UNIQUE (MaDoanCongTac)
);

-- Indexes
CREATE INDEX IX_DoanCT_Ten ON DoanCongTac(TenDoanCongTac);
CREATE INDEX IX_DoanCT_PhanLoai ON DoanCongTac(MaPhanLoaiDoanVaoRa);
CREATE INDEX IX_DoanCT_QuocGia ON DoanCongTac(MaQuocGiaDoanDuocCu);
CREATE INDEX IX_DoanCT_ThoiGian ON DoanCongTac(ThoiGianBatDau);
