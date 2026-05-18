-- =============================================
-- Bảng: HuongDanHocVien (Hướng dẫn sinh viên/học viên/NCS)
-- Mô tả: Lưu trữ thông tin hướng dẫn học viên của cán bộ
-- PostgreSQL Version
-- =============================================

CREATE TABLE HuongDanHocVien (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    CCCDNguoiHoc VARCHAR(20) NOT NULL,
    TrachNhiemHuongDan VARCHAR(500) NOT NULL,
    ThoiGianBatDau DATE NOT NULL,
    ThoiGianKetThuc DATE NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_HDHV_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID)
);

-- Indexes
CREATE INDEX IX_HDHV_CanBoID ON HuongDanHocVien(CanBoID);
CREATE INDEX IX_HDHV_CCCDNguoiHoc ON HuongDanHocVien(CCCDNguoiHoc);
CREATE INDEX IX_HDHV_ThoiGianBD ON HuongDanHocVien(ThoiGianBatDau);
