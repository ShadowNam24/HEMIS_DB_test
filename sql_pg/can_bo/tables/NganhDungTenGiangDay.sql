-- =============================================
-- Bảng: NganhDungTenGiangDay (Ngành đứng tên giảng dạy)
-- Mô tả: Lưu trữ thông tin ngành đứng tên giảng dạy theo Thông tư 10/2023
-- PostgreSQL Version
-- =============================================

CREATE TABLE NganhDungTenGiangDay (
    ID SERIAL PRIMARY KEY,
    CanBoID INT NOT NULL,
    MaNganhDaoTao VARCHAR(20) NOT NULL,
    TrongSo DECIMAL(5,2) NOT NULL,
    
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_NDTGD_CanBo FOREIGN KEY (CanBoID) 
        REFERENCES CanBo(ID),
    CONSTRAINT FK_NDTGD_Nganh FOREIGN KEY (MaNganhDaoTao) 
        REFERENCES DM_NganhDaoTao(Ma),
    CONSTRAINT CK_NDTGD_TrongSo CHECK (TrongSo > 0 AND TrongSo <= 100)
);

-- Indexes
CREATE INDEX IX_NDTGD_CanBoID ON NganhDungTenGiangDay(CanBoID);
CREATE INDEX IX_NDTGD_MaNganh ON NganhDungTenGiangDay(MaNganhDaoTao);
