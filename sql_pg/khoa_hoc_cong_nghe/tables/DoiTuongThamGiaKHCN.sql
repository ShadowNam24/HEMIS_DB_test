-- =============================================
-- Bảng: DoiTuongThamGiaKHCN (Danh sách đối tượng tham gia KHCN)
-- Mô tả: Lưu trữ danh sách đối tượng tham gia khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE DoiTuongThamGiaKHCN (
    ID SERIAL PRIMARY KEY,
    MaLoaiThamGia VARCHAR(50) NOT NULL,
    MaLoaiThamGiaChiTiet VARCHAR(50) NOT NULL,
    MaDoiTuongThamGia VARCHAR(50) NOT NULL,
    MaVaiTro VARCHAR(50) NOT NULL,
    MaPhanLoai VARCHAR(50) NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DoiTuong_LoaiThamGia FOREIGN KEY (MaLoaiThamGia) 
        REFERENCES DM_LoaiThamGiaKHCN(Ma),
    CONSTRAINT FK_DoiTuong_VaiTro FOREIGN KEY (MaVaiTro) 
        REFERENCES DM_VaiTroThamGia(Ma),
    CONSTRAINT FK_DoiTuong_PhanLoai FOREIGN KEY (MaPhanLoai) 
        REFERENCES DM_PhanLoaiDoiTuongKHCN(Ma)
);

CREATE INDEX IX_DoiTuong_LoaiThamGia ON DoiTuongThamGiaKHCN(MaLoaiThamGia);
CREATE INDEX IX_DoiTuong_VaiTro ON DoiTuongThamGiaKHCN(MaVaiTro);
CREATE INDEX IX_DoiTuong_PhanLoai ON DoiTuongThamGiaKHCN(MaPhanLoai);
CREATE INDEX IX_DoiTuong_MaDoiTuong ON DoiTuongThamGiaKHCN(MaDoiTuongThamGia);
