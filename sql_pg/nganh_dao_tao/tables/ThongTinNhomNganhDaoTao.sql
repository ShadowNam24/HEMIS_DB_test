-- =============================================
-- Bảng: ThongTinNhomNganhDaoTao (Thông tin nhóm ngành đào tạo)
-- Mô tả: Lưu trữ mối quan hệ Lĩnh vực - Nhóm ngành - Ngành đào tạo (Phần IV)
-- PostgreSQL Version
-- =============================================

CREATE TABLE ThongTinNhomNganhDaoTao (
    ID SERIAL PRIMARY KEY,
    
    -- Lĩnh vực, nhóm ngành và ngành đào tạo
    MaLinhVucDaoTao INT NOT NULL,
    MaNhomNganh VARCHAR(10) NOT NULL,
    MaNganhDaoTao VARCHAR(20) NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_TTNhomNganh_LinhVuc FOREIGN KEY (MaLinhVucDaoTao) 
        REFERENCES DM_LinhVucDaoTao(Ma),
    CONSTRAINT FK_TTNhomNganh_NhomNganh FOREIGN KEY (MaNhomNganh) 
        REFERENCES DM_NhomNganh(Ma),
    CONSTRAINT FK_TTNhomNganh_NganhDaoTao FOREIGN KEY (MaNganhDaoTao) 
        REFERENCES DM_NganhDaoTao(Ma),
        
    CONSTRAINT UQ_TTNhomNganh_LinhVucNhomNganh UNIQUE (MaLinhVucDaoTao, MaNhomNganh, MaNganhDaoTao)
);

-- Indexes
CREATE INDEX IX_TTNhomNganh_MaLinhVucDaoTao ON ThongTinNhomNganhDaoTao(MaLinhVucDaoTao);
CREATE INDEX IX_TTNhomNganh_MaNhomNganh ON ThongTinNhomNganhDaoTao(MaNhomNganh);
CREATE INDEX IX_TTNhomNganh_MaNganhDaoTao ON ThongTinNhomNganhDaoTao(MaNganhDaoTao);
