-- =============================================
-- Bảng: GiangVienDuocCuDiGiangDayNCKH (Giảng viên được cử đi giảng dạy, NCKH)
-- Mô tả: Lưu trữ thông tin giảng viên được cử đi giảng dạy, nghiên cứu khoa học
-- PostgreSQL Version
-- =============================================

CREATE TABLE GiangVienDuocCuDiGiangDayNCKH (
    ID SERIAL PRIMARY KEY,
    SoCCCD VARCHAR(20) NOT NULL,
    MaHinhThucThamGia INT NULL,
    MaQuocGiaDen VARCHAR(10) NOT NULL,
    TenCoSoGiaoDucNuocNgoai VARCHAR(500) NOT NULL,
    ThoiGianBatDau DATE NULL,
    ThoiGianKetThuc DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_GVGiangDay_CanBo FOREIGN KEY (SoCCCD) 
        REFERENCES CanBo(SoCCCD),
    CONSTRAINT FK_GVGiangDay_HinhThuc FOREIGN KEY (MaHinhThucThamGia) 
        REFERENCES DM_HinhThucThamGiaGVDuocCuDiDaoTao(Ma),
    CONSTRAINT FK_GVGiangDay_QuocGia FOREIGN KEY (MaQuocGiaDen) 
        REFERENCES DM_QuocTich(Ma)
);

-- Indexes
CREATE INDEX IX_GVGiangDay_SoCCCD ON GiangVienDuocCuDiGiangDayNCKH(SoCCCD);
CREATE INDEX IX_GVGiangDay_HinhThuc ON GiangVienDuocCuDiGiangDayNCKH(MaHinhThucThamGia);
CREATE INDEX IX_GVGiangDay_QuocGia ON GiangVienDuocCuDiGiangDayNCKH(MaQuocGiaDen);
