-- =============================================
-- Bảng: ThietBiPhongThiNghiemThucHanh
-- Mô tả: THIẾT BỊ PHÒNG THÍ NGHIỆM/THỰC HÀNH TRÊN 500 TRIỆU ĐỒNG
-- PostgreSQL Version
-- =============================================

CREATE TABLE ThietBiPhongThiNghiemThucHanh (
    ID SERIAL PRIMARY KEY,
    MaThietBi VARCHAR(50) NOT NULL,
    MaCongTrinhCSVC VARCHAR(50) NOT NULL,
    TenThietBi VARCHAR(255) NOT NULL,
    SoLuongThietBiCungLoai INT NULL,
    NamDuaVaoSuDung INT NULL,
    MaTinhTrangSuDung INT NOT NULL,
    NgayChuyenTrangThai VARCHAR(10) NULL,
    NamSanXuat INT NULL,
    MaQuocTich VARCHAR(10) NULL, -- Xuất xứ
    HangSanXuat VARCHAR(255) NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_TBPTNTH_CongTrinhCSVC FOREIGN KEY (MaCongTrinhCSVC)
        REFERENCES CongTrinhCoSoVatChat(MaCongTrinh),
    CONSTRAINT FK_TBPTNTH_TinhTrangSuDung FOREIGN KEY (MaTinhTrangSuDung) 
        REFERENCES DM_TrangThaiSuDungCSVC(Ma),
    CONSTRAINT FK_TBPTNTH_QuocTich FOREIGN KEY (MaQuocTich) 
        REFERENCES DM_QuocTich(Ma),

    CONSTRAINT UQ_TBPTNTH_MaThietBi UNIQUE (MaThietBi)
);

-- Indexes
CREATE INDEX IX_TBPTNTH_MaThietBi ON ThietBiPhongThiNghiemThucHanh(MaThietBi);
CREATE INDEX IX_TBPTNTH_MaCongTrinhCSVC ON ThietBiPhongThiNghiemThucHanh(MaCongTrinhCSVC);
