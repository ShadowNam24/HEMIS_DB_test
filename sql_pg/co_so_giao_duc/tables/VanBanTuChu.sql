-- =============================================
-- Bảng: VanBanTuChu (Văn bản triển khai thực hiện quyền tự chủ)
-- Mô tả: Lưu trữ thông tin văn bản tự chủ
-- PostgreSQL Version
-- =============================================

CREATE TABLE VanBanTuChu (
    ID SERIAL PRIMARY KEY,
    TenVanBan VARCHAR(500) NOT NULL,
    MaLoaiVanBan VARCHAR(2) NOT NULL,
    NoiDungVanBan TEXT NULL,
    QuyetDinhBanHanh VARCHAR(100) NOT NULL,
    CoQuanBanHanhQuyetDinh VARCHAR(500) NULL,
    NgayBanHanhQuyetDinh DATE NULL,
    MaTrangThaiVanBan INT NULL,
    NgayChuyenTrangThai DATE NULL,
    TuNam INT NULL,
    DenNam INT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_VBTC_LoaiVanBan FOREIGN KEY (MaLoaiVanBan) 
        REFERENCES DM_LoaiVanBan(Ma),
    CONSTRAINT FK_VBTC_TrangThaiVanBan FOREIGN KEY (MaTrangThaiVanBan) 
        REFERENCES DM_TrangThaiVanBan(Ma),
        
    CONSTRAINT CK_VBTC_Nam CHECK (DenNam IS NULL OR TuNam IS NULL OR DenNam >= TuNam)
);

-- Indexes
CREATE INDEX IX_VBTC_TenVanBan ON VanBanTuChu(TenVanBan);
CREATE INDEX IX_VBTC_MaLoaiVanBan ON VanBanTuChu(MaLoaiVanBan);
CREATE INDEX IX_VBTC_MaTrangThaiVanBan ON VanBanTuChu(MaTrangThaiVanBan);
CREATE INDEX IX_VBTC_NgayBanHanh ON VanBanTuChu(NgayBanHanhQuyetDinh);
