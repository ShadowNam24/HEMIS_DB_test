-- =============================================
-- Bảng: DM_TinhTrangGiaoVienHTQT (Danh mục Tình trạng giáo viên HTQT)
-- Mô tả: Lưu trữ danh mục tình trạng giáo viên hợp tác quốc tế
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_TinhTrangGiaoVienHTQT (
    Ma INT PRIMARY KEY,
    TenTinhTrang VARCHAR(300) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_TinhTrangGiaoVienHTQT (Ma, TenTinhTrang) VALUES 
(1, 'Đang học tập, nghiên cứu'),
(2, 'Gia hạn thời gian học tập, nghiên cứu'),
(3, 'Đã tốt nghiệp, về nước công tác'),
(4, 'Đã tốt nghiệp nhưng ở lại nước ngoài, không về cơ quan công tác'),
(5, 'Đã tốt nghiệp, về nước nhưng chuyển cơ quan công tác'),
(6, 'Hết thời gian học tập, nghiên cứu nhưng không báo cáo, chưa về nước'),
(7, 'Không hoàn thành khóa học, về trường công tác'),
(8, 'Không hoàn thành khóa học nhưng chưa về nước');
