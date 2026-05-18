-- =============================================
-- Bảng: ThongTinKhoiNganh (Thông tin khối ngành)
-- Mô tả: Lưu trữ danh sách các khối ngành đào tạo của trường (Phần II)
-- PostgreSQL Version
-- =============================================

CREATE TABLE ThongTinKhoiNganh (
    ID SERIAL PRIMARY KEY,
    
    -- Khối ngành
    MaKhoiNganh VARCHAR(10) NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_TTKhoiNganh_KhoiNganh FOREIGN KEY (MaKhoiNganh) 
        REFERENCES DM_KhoiNganh(Ma),
        
    CONSTRAINT UQ_TTKhoiNganh_MaKhoiNganh UNIQUE (MaKhoiNganh)
);

-- Indexes
CREATE INDEX IX_TTKhoiNganh_MaKhoiNganh ON ThongTinKhoiNganh(MaKhoiNganh);
