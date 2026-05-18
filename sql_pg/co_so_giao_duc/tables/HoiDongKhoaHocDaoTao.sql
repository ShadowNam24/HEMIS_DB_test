-- =============================================
-- Bảng: HoiDongKhoaHocDaoTao (Hội đồng khoa học đào tạo)
-- Mô tả: Lưu trữ danh sách thành viên Hội đồng khoa học đào tạo
-- PostgreSQL Version
-- =============================================

CREATE TABLE HoiDongKhoaHocDaoTao (
    ID SERIAL PRIMARY KEY,
    SoCCCD VARCHAR(20) NOT NULL,
    MaChucDanhHoiDong INT NOT NULL,
    SoQuyetDinh VARCHAR(100) NOT NULL,
    NgayRaQuyetDinh DATE NOT NULL,
    MaTrangThaiLamViec INT NOT NULL,
    NgayChuyenTrangThai DATE NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_HDKH_CanBo FOREIGN KEY (SoCCCD) 
        REFERENCES CanBo(SoCCCD),
    CONSTRAINT FK_HDKH_ChucDanhHoiDong FOREIGN KEY (MaChucDanhHoiDong) 
        REFERENCES DM_ChucDanhHoiDong(Ma),
    CONSTRAINT FK_HDKH_TrangThaiLamViec FOREIGN KEY (MaTrangThaiLamViec) 
        REFERENCES DM_TrangThaiLamViec(Ma)
);

-- Indexes
CREATE INDEX IX_HDKH_SoCCCD ON HoiDongKhoaHocDaoTao(SoCCCD);
CREATE INDEX IX_HDKH_MaTrangThaiLamViec ON HoiDongKhoaHocDaoTao(MaTrangThaiLamViec);
