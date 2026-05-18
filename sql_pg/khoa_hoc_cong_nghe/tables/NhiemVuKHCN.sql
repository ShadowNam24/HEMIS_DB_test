-- =============================================
-- Bảng: NhiemVuKHCN (Nhiệm vụ khoa học công nghệ)
-- Mô tả: Lưu trữ thông tin nhiệm vụ khoa học công nghệ
-- PostgreSQL Version
-- =============================================

CREATE TABLE NhiemVuKHCN (
    ID SERIAL PRIMARY KEY,
    MaNhiemVu VARCHAR(36) NOT NULL UNIQUE,
    TenNhiemVu VARCHAR(255) NOT NULL,
    MaCapQuanLy VARCHAR(50) NOT NULL,
    MaCoQuanChuQuan VARCHAR(50),
    CoQuanChuTri VARCHAR(255),
    NguoiChuTri VARCHAR(255),
    MaPhanLoaiNhiemVu VARCHAR(50) NOT NULL,
    ThuocNhiemVu VARCHAR(255),
    MaLinhVucNghienCuu INT,
    TongKinhPhi NUMERIC,
    MaNguonKinhPhi VARCHAR(50),
    ThoiGianBatDau DATE NOT NULL,
    ThoiGianKetThuc DATE,
    DanhGiaKetQua VARCHAR(500),
    SanPhamChinh VARCHAR(500),
    MaTinhTrangNhiemVu VARCHAR(50),
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_NhiemVu_PhanCap FOREIGN KEY (MaCapQuanLy) 
        REFERENCES DM_PhanCapNhiemVuKHCN(Ma),
    CONSTRAINT FK_NhiemVu_CoQuanChuQuan FOREIGN KEY (MaCoQuanChuQuan) 
        REFERENCES DM_CoQuanChuQuan(Ma),
    CONSTRAINT FK_NhiemVu_PhanLoai FOREIGN KEY (MaPhanLoaiNhiemVu) 
        REFERENCES DM_PhanLoaiNhiemVuKHCN(Ma),
    CONSTRAINT FK_NhiemVu_LinhVuc FOREIGN KEY (MaLinhVucNghienCuu) 
        REFERENCES DM_LinhVucNghienCuu(Ma),
    CONSTRAINT FK_NhiemVu_NguonKinhPhi FOREIGN KEY (MaNguonKinhPhi) 
        REFERENCES DM_NguonKinhPhiKHCN(Ma),
    CONSTRAINT FK_NhiemVu_TinhTrang FOREIGN KEY (MaTinhTrangNhiemVu) 
        REFERENCES DM_TinhTrangNhiemVuKHCN(Ma)
);

CREATE INDEX IX_NhiemVu_MaCapQuanLy ON NhiemVuKHCN(MaCapQuanLy);
CREATE INDEX IX_NhiemVu_MaCoQuanChuQuan ON NhiemVuKHCN(MaCoQuanChuQuan);
CREATE INDEX IX_NhiemVu_MaPhanLoai ON NhiemVuKHCN(MaPhanLoaiNhiemVu);
CREATE INDEX IX_NhiemVu_MaLinhVuc ON NhiemVuKHCN(MaLinhVucNghienCuu);
CREATE INDEX IX_NhiemVu_MaNguonKinhPhi ON NhiemVuKHCN(MaNguonKinhPhi);
CREATE INDEX IX_NhiemVu_MaTinhTrang ON NhiemVuKHCN(MaTinhTrangNhiemVu);
