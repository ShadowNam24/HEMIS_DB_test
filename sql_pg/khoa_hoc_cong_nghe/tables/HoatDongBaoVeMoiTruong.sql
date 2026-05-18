-- =============================================
-- Bảng: HoatDongBaoVeMoiTruong (Hoạt động bảo vệ môi trường)
-- Mô tả: Lưu trữ thông tin hoạt động bảo vệ môi trường
-- PostgreSQL Version
-- =============================================

CREATE TABLE HoatDongBaoVeMoiTruong (
    ID SERIAL PRIMARY KEY,
    MaNhiemVuBVMT VARCHAR(36) NOT NULL UNIQUE,
    TenNhiemVuBVMT VARCHAR(255) NOT NULL,
    MaCapQuanLy VARCHAR(50),
    MaCoQuanChuQuan VARCHAR(50),
    CoQuanChuTri VARCHAR(255),
    MaLoaiNhiemVu VARCHAR(50),
    TongKinhPhi NUMERIC,
    MaNguonKinhPhi VARCHAR(50),
    ThoiGianBatDau DATE,
    ThoiGianKetThuc DATE,
    DanhGiaKetQua VARCHAR(50),
    SanPhamChinh VARCHAR(500),
    DonViLuuTru VARCHAR(255),
    MaTinhTrangNhiemVu VARCHAR(50),
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_BVMT_PhanCap FOREIGN KEY (MaCapQuanLy) 
        REFERENCES DM_PhanCapNhiemVuKHCN(Ma),
    CONSTRAINT FK_BVMT_CoQuanChuQuan FOREIGN KEY (MaCoQuanChuQuan) 
        REFERENCES DM_CoQuanChuQuan(Ma),
    CONSTRAINT FK_BVMT_LoaiNhiemVu FOREIGN KEY (MaLoaiNhiemVu) 
        REFERENCES DM_LoaiNhiemVuBaoVeMoiTruong(Ma),
    CONSTRAINT FK_BVMT_NguonKinhPhi FOREIGN KEY (MaNguonKinhPhi) 
        REFERENCES DM_NguonKinhPhiKHCN(Ma),
    CONSTRAINT FK_BVMT_TinhTrang FOREIGN KEY (MaTinhTrangNhiemVu) 
        REFERENCES DM_TinhTrangNhiemVuKHCN(Ma)
);

CREATE INDEX IX_BVMT_PhanCap ON HoatDongBaoVeMoiTruong(MaCapQuanLy);
CREATE INDEX IX_BVMT_CoQuanChuQuan ON HoatDongBaoVeMoiTruong(MaCoQuanChuQuan);
CREATE INDEX IX_BVMT_LoaiNhiemVu ON HoatDongBaoVeMoiTruong(MaLoaiNhiemVu);
CREATE INDEX IX_BVMT_NguonKinhPhi ON HoatDongBaoVeMoiTruong(MaNguonKinhPhi);
CREATE INDEX IX_BVMT_TinhTrang ON HoatDongBaoVeMoiTruong(MaTinhTrangNhiemVu);
