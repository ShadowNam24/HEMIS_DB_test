-- =============================================
-- Bảng: DM_ThiDuaGiaiThuongKhenThuong (Danh mục thi đua, giải thưởng, khen thưởng)
-- Mô tả: Lưu trữ chi tiết các danh hiệu thi đua, giải thưởng, khen thưởng
-- PostgreSQL Version
-- =============================================

CREATE TABLE DM_ThiDuaGiaiThuongKhenThuong (
    ID SERIAL PRIMARY KEY,
    MaLoai INT NOT NULL,
    Ten VARCHAR(500) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP NULL,
    
    CONSTRAINT FK_ThiDuaGT_LoaiThiDuaGT FOREIGN KEY (MaLoai) 
        REFERENCES DM_LoaiThiDuaGiaiThuong(Ma)
);

INSERT INTO DM_ThiDuaGiaiThuongKhenThuong (MaLoai, Ten) VALUES
(1, 'Chiến sĩ thi đua toàn quốc'),
(1, 'Chiến sĩ thi đua cấp Bộ'),
(1, 'Chiến sĩ thi đua cơ sở'),
(1, 'Lao động tiên tiến'),
(2, 'Giải thưởng Nhà nước'),
(2, 'Giải thưởng Hồ Chí Minh'),
(2, 'Giải thưởng Tạ Quang Bửu'),
(2, 'Giải thưởng Kovalevskaia'),
(2, 'Giải thưởng Bảo Sơn'),
(2, 'Giải thưởng khác'),
(2, 'Anh hùng lao động'),
(2, 'Nhà giáo Nhân dân'),
(2, 'Nhà giáo ưu tú'),
(2, 'Nghệ sĩ ưu tú'),
(2, 'Nghệ sĩ nhân dân'),
(2, 'Nghệ nhân ưu tú'),
(2, 'Nghệ nhân Nhân dân'),
(3, 'Cờ thi đua của Chính phủ'),
(3, 'Cờ thi đua của Bộ GDĐT'),
(3, 'Tập thể Lao động xuất sắc'),
(3, 'Tập thể lao động tiên tiến'),
(3, 'Huân chương Sao Vàng'),
(3, 'Huân chương Hồ Chí Minh'),
(3, 'Huân chương Độc lập hạng 1'),
(3, 'Huân chương Độc lập hạng 2'),
(3, 'Huân chương Độc lập hạng 3'),
(3, 'Huân chương Quân công hạng 1'),
(3, 'Huân chương Quân công hạng 2'),
(3, 'Huân chương Quân công hạng 3'),
(3, 'Huân chương Lao động hạng 1'),
(3, 'Huân chương Lao động hạng 2'),
(3, 'Huân chương Lao động hạng 3'),
(3, 'Huân chương Bảo vệ Tổ quốc hạng 1'),
(3, 'Huân chương Bảo vệ Tổ quốc hạng 2'),
(3, 'Huân chương Bảo vệ Tổ quốc hạng 3'),
(3, 'Huân chương Chiến công hạng 1'),
(3, 'Huân chương Chiến công hạng 2'),
(3, 'Huân chương Chiến công hạng 3'),
(3, 'Huân chương Hữu nghị'),
(3, 'Huân chương Đại đoàn kết dân tộc'),
(3, 'Huân chương Dũng cảm'),
(3, 'Huy chương Quân kỳ quyết thắng'),
(3, 'Huy chương Vì an ninh Tổ quốc'),
(3, 'Huy chương Chiến sĩ vẻ vang'),
(3, 'Huy chương Hữu nghị'),
(3, 'Bằng khen của Thủ tướng Chính phủ'),
(3, 'Bằng khen của Bộ trưởng Bộ GDĐT'),
(3, 'Kỷ niệm chương');

CREATE INDEX IX_ThiDuaGT_MaLoai ON DM_ThiDuaGiaiThuongKhenThuong(MaLoai);
