-- =============================================
-- Bảng: ThongTinLinhVucDaoTao (Thông tin lĩnh vực đào tạo)
-- Mô tả: Lưu trữ mối quan hệ giữa Khối ngành và Lĩnh vực đào tạo (Phần III)
-- PostgreSQL Version
-- =============================================

CREATE TABLE ThongTinLinhVucDaoTao (
    ID SERIAL PRIMARY KEY,
    
    -- Khối ngành và lĩnh vực
    MaKhoiNganh VARCHAR(10) NOT NULL,
    MaLinhVucDaoTao INT NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_TTLinhVuc_KhoiNganh FOREIGN KEY (MaKhoiNganh) 
        REFERENCES DM_KhoiNganh(Ma),
    CONSTRAINT FK_TTLinhVuc_LinhVuc FOREIGN KEY (MaLinhVucDaoTao) 
        REFERENCES DM_LinhVucDaoTao(Ma),
        
    CONSTRAINT UQ_TTLinhVuc_KhoiNganhLinhVuc UNIQUE (MaKhoiNganh, MaLinhVucDaoTao)
);

-- Indexes
CREATE INDEX IX_TTLinhVuc_MaKhoiNganh ON ThongTinLinhVucDaoTao(MaKhoiNganh);
CREATE INDEX IX_TTLinhVuc_MaLinhVucDaoTao ON ThongTinLinhVucDaoTao(MaLinhVucDaoTao);
