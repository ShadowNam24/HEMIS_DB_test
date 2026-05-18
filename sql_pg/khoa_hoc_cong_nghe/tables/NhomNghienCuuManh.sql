-- =============================================
-- Bảng: NhomNghienCuuManh (Nhóm nghiên cứu mạnh)
-- Mô tả: Lưu trữ thông tin nhóm nghiên cứu mạnh
-- PostgreSQL Version
-- =============================================

CREATE TABLE NhomNghienCuuManh (
    ID SERIAL PRIMARY KEY,
    MaNhomNghienCuuManh VARCHAR(36) NOT NULL UNIQUE,
    TenNhomNghienCuuManh VARCHAR(255) NOT NULL,
    SoQuyetDinhThanhLap VARCHAR(50),
    ToChucBanHanh VARCHAR(255),
    NgayThangNamQuyetDinh DATE,
    CacNhiemVuKHCN VARCHAR(500),
    TomTatKetQua VARCHAR(500),
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);
