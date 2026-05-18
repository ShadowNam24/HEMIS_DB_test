-- =============================================
-- Bảng: DM_ToChucKiemDinh (Danh mục Tổ chức kiểm định)
-- Mô tả: Lưu trữ danh mục tổ chức kiểm định
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_ToChucKiemDinh (
    Ma VARCHAR(50) PRIMARY KEY,
    TenToChuc VARCHAR(500) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL
);

INSERT INTO DM_ToChucKiemDinh (Ma, TenToChuc) VALUES
('VNU-CEA', 'Trung tâm Kiểm định chất lượng giáo dục - Đại học Quốc gia Hà Nội'),
('VNU-HCM CEA', 'Trung tâm Kiểm định chất lượng giáo dục - Đại học Quốc gia thành phố Hồ Chí Minh'),
('CEA-UD', 'Trung tâm Kiểm định chất lượng giáo dục - Đại học Đà Nẵng'),
('CEA-AVU&C', 'Trung tâm Kiểm định chất lượng giáo dục trực thuộc Hiệp hội các trường đại học, cao đẳng Việt Nam'),
('VU-CEA', 'Trung tâm Kiểm định chất lượng giáo dục - Trường Đại học Vinh'),
('CEA-SAIGON', 'Trung tâm Kiểm định chất lượng giáo dục Sài Gòn'),
('CEA-THANGLONG', 'Trung tâm Kiểm định chất lượng giáo dục Thăng Long'),
('AUN-QA', 'ASEAN University Network - Quality Assurance (Mạng lưới Đảm bảo chất lượng các trường đại học ASEAN)'),
('CTI', 'Commission des Titres d''Ingénieur (Uỷ ban Văn bằng Kỹ sư Pháp)'),
('ABET', 'Accreditation Board for Engineering and Technology (Hội đồng Kiểm định Kỹ thuật và Công nghệ, Hoa Kỳ)'),
('ACBSP', 'Accreditation Council for Business Schools and Programs (Hội đồng Kiểm định các trường và chương trình đào tạo về kinh doanh, Hoa Kỳ)'),
('FIBAA', 'Foundation for International Business Administration Accreditation (Quỹ Kiểm định các chương trình quản trị kinh doanh quốc tế)'),
('AMBA', 'Association of MBAs (Hiệp hội MBA)'),
('IACBE', 'International Accreditation Council for Business Education (Hội đồng kiểm định quốc tế các trường đại học đào tạo ngành Kinh doanh)'),
('ENAEE', 'European Network for Accreditation of Engineering Education (Mạng lưới kiểm định đào tạo kỹ thuật của châu Âu)'),
('HCERES', 'Hội đồng cấp cao về đánh giá nghiên cứu và giáo dục đại học Pháp'),
('ASIIN', 'Tổ chức kiềm định các chương trình đào tạo khối ngành kỹ thuật, công nghệ thông tin, khoa học tự nhiên và toán học.'),
('AACSB', 'Hiệp hội phát triển giảng dạy kinh doanh bậc đại học (Association to Advance Collegiate Schools of Business)'),
('AAQ', 'Tổ chức Kiểm định và Đảm bảo chất lượng Thụy Sĩ (Swiss Agency for Accreditation and Quality Assurance)'),
('ACQUIN', 'Viện Đảm bảo chất lượng, Kiểm định và Cấp chứng nhận chất lượng (Accreditation, Certification and Quality Assurance Institute)'),
('ZEvA', 'Tổ chức Kiểm định và Đánh giá trung ương (Central Evaluation and Accreditation Agency)'),
('TEQSA', 'Cơ quan Tiêu chuẩn và Chất lượng Giáo dục Đại học Australia (The Tertiary Education Quality and Standards Agency)');
