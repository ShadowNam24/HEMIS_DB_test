-- =============================================
-- Bảng: GiangVienDuocCuDiDaoTao (Giảng viên được cử đi đào tạo)
-- Mô tả: Lưu trữ thông tin giảng viên được cử đi đào tạo ở nước ngoài
-- PostgreSQL Version
-- =============================================

CREATE TABLE GiangVienDuocCuDiDaoTao (
    ID SERIAL PRIMARY KEY,
    SoCCCD VARCHAR(20) NOT NULL,
    ThoiGianBatDau DATE NULL,
    ThoiGianKetThuc DATE NULL,
    MaHinhThucThamGia INT NOT NULL,
    MaQuocGiaDen VARCHAR(10) NULL,
    TenCoSoGiaoDucNuocNgoai VARCHAR(500) NULL,
    MaTinhTrang INT NOT NULL,
    MaNguonKinhPhi INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_GVDaoTao_CanBo FOREIGN KEY (SoCCCD) 
        REFERENCES CanBo(SoCCCD),
    CONSTRAINT FK_GVDaoTao_HinhThuc FOREIGN KEY (MaHinhThucThamGia) 
        REFERENCES DM_HinhThucThamGiaGVDuocCuDiDaoTao(Ma),
    CONSTRAINT FK_GVDaoTao_QuocGia FOREIGN KEY (MaQuocGiaDen) 
        REFERENCES DM_QuocTich(Ma),
    CONSTRAINT FK_GVDaoTao_TinhTrang FOREIGN KEY (MaTinhTrang) 
        REFERENCES DM_TinhTrangGiaoVienHTQT(Ma),
    CONSTRAINT FK_GVDaoTao_NguonKinhPhi FOREIGN KEY (MaNguonKinhPhi) 
        REFERENCES DM_NguonKinhPhiGiaoVienHTQT(Ma)
);

-- Indexes
CREATE INDEX IX_GVDaoTao_SoCCCD ON GiangVienDuocCuDiDaoTao(SoCCCD);
CREATE INDEX IX_GVDaoTao_HinhThuc ON GiangVienDuocCuDiDaoTao(MaHinhThucThamGia);
CREATE INDEX IX_GVDaoTao_QuocGia ON GiangVienDuocCuDiDaoTao(MaQuocGiaDen);
CREATE INDEX IX_GVDaoTao_TinhTrang ON GiangVienDuocCuDiDaoTao(MaTinhTrang);
