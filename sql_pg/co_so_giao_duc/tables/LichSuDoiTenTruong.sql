-- =============================================
-- Bảng: LichSuDoiTenTruong (Lịch sử đổi tên trường)
-- Mô tả: Lưu trữ thông tin lịch sử đổi tên trường
-- PostgreSQL Version
-- =============================================

CREATE TABLE LichSuDoiTenTruong (
    ID SERIAL PRIMARY KEY,
    TenTruongCu VARCHAR(500) NULL,
    TenTruongCuTiengAnh VARCHAR(500) NULL,
    SoQuyetDinhDoiTen VARCHAR(100) NOT NULL,
    NgayKyQuyetDinhDoiTen DATE NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

-- Indexes
CREATE INDEX IX_LSDTT_TenTruongCu ON LichSuDoiTenTruong(TenTruongCu);
CREATE INDEX IX_LSDTT_NgayKyQD ON LichSuDoiTenTruong(NgayKyQuyetDinhDoiTen);
