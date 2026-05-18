-- =============================================
-- Bảng: KhoaHoc (Danh sách khóa học)
-- Mô tả: Lưu trữ thông tin khóa học
-- PostgreSQL Version
-- =============================================

CREATE TABLE KhoaHoc (
    ID SERIAL PRIMARY KEY,
    TuNam INT NOT NULL,
    DenNam INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT CK_KhoaHoc_Nam CHECK (DenNam >= TuNam),
    
    CONSTRAINT UQ_KhoaHoc_TuDenNam UNIQUE (TuNam, DenNam)
);

-- Indexes
CREATE INDEX IX_KhoaHoc_TuNam ON KhoaHoc(TuNam);
CREATE INDEX IX_KhoaHoc_DenNam ON KhoaHoc(DenNam);
