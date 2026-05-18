-- =============================================
-- Bảng: DanhSachNganh (Danh sách ngành đào tạo)
-- Mô tả: Lưu trữ thông tin danh sách ngành đào tạo  (Phần I)
-- PostgreSQL Version
-- =============================================

CREATE TABLE DanhSachNganh (
    ID SERIAL PRIMARY KEY,
    
    MaNganhDaoTao VARCHAR(20) NOT NULL,
    SoQDMoNganh VARCHAR(100) NOT NULL,
    NgayQDMoNganh DATE NULL,
    MaNganhMoLanDau VARCHAR(20) NOT NULL,
    TenNganhMoLanDau VARCHAR(500) NOT NULL,
    CoQuanBanHanh VARCHAR(500) NULL,
    NguoiKy VARCHAR(200) NULL,
    
    -- Đổi tên ngành
    SoQDDoiTenNganh VARCHAR(100) NOT NULL,
    NgayQDDoiTenNganh DATE NOT NULL,
    
    -- Hình thức đào tạo
    MaDaoTaoChuyenNgu INT NULL,
    NamBatDauDaoTao INT NOT NULL,
    
    -- Tự chủ
    MaQuyetDinhTuChu VARCHAR(2) NULL,
    MaTuChuMoNganh VARCHAR(2) NULL,
    
    -- Kế hoạch đào tạo
    KeHoachDTThacSiTienSi INT NULL,
    NamTuyenSinhGanNhat INT NOT NULL,
    TongKeHoachDTChuan INT NULL,
    
    -- Ưu tiên Du lịch/CNTT
    MaUuTienDaoTaoNhanLuc INT NULL,
    NamBatDauUuTien INT NULL,
    
    -- Đào tạo từ xa
    SoQDDaoTaoTuXa VARCHAR(100) NULL,
    NgayQDDaoTaoTuXa DATE NULL,
    NamBatDauDaoTaoTuXa INT NULL,
    
    -- Liên kết nước ngoài
    MaLienKetNuocNgoai INT NULL,
    
    -- Trạng thái đào tạo
    MaTrangThaiDaoTao INT DEFAULT 1,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_DSNganh_NganhDaoTao FOREIGN KEY (MaNganhDaoTao) 
        REFERENCES DM_NganhDaoTao(Ma),
    CONSTRAINT FK_DSNganh_DaoTaoChuyenNgu FOREIGN KEY (MaDaoTaoChuyenNgu) 
        REFERENCES DM_LuaChon(Ma),
    CONSTRAINT FK_DSNganh_QuyetDinhTuChu FOREIGN KEY (MaQuyetDinhTuChu) 
        REFERENCES DM_QuyetDinhTuChu(Ma),
    CONSTRAINT FK_DSNganh_TuChuMoNganh FOREIGN KEY (MaTuChuMoNganh) 
        REFERENCES DM_TuChuMoNganh(Ma),
    CONSTRAINT FK_DSNganh_UuTienDaoTao FOREIGN KEY (MaUuTienDaoTaoNhanLuc) 
        REFERENCES DM_LuaChon(Ma),
    CONSTRAINT FK_DSNganh_LienKetNN FOREIGN KEY (MaLienKetNuocNgoai) 
        REFERENCES DM_LuaChon(Ma),
    CONSTRAINT FK_DSNganh_TrangThaiDT FOREIGN KEY (MaTrangThaiDaoTao) 
        REFERENCES DM_TrangThaiDaoTao(Ma),
        
    CONSTRAINT UQ_DSNganh_MaNganh UNIQUE (MaNganhDaoTao)
);

-- Indexes
CREATE INDEX IX_DSNganh_MaNganhDaoTao ON DanhSachNganh(MaNganhDaoTao);
CREATE INDEX IX_DSNganh_NamBatDauDaoTao ON DanhSachNganh(NamBatDauDaoTao);
CREATE INDEX IX_DSNganh_MaTrangThaiDaoTao ON DanhSachNganh(MaTrangThaiDaoTao);
CREATE INDEX IX_DSNganh_NamTuyenSinhGanNhat ON DanhSachNganh(NamTuyenSinhGanNhat);
