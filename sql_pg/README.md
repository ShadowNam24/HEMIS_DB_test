# HEMIS Data Warehouse Database - PostgreSQL

Tài liệu chi tiết về cấu trúc kỹ thuật, quy trình quản lý và hướng dẫn cài đặt cho phiên bản PostgreSQL của hệ thống HEMIS Data Warehouse.

![Database Diagram](../assets/Diagram_pg.svg)

## Hướng dẫn cài đặt

### Cách 1: Sử dụng Script tự động (Windows)

Chạy file setup_database.bat ở thư mục gốc và làm theo hướng dẫn để:
* Khởi tạo database mới.
* Reset/Cập nhật database hiện có.

### Cách 2: Chạy thủ công bằng psql

```powershell
# Sử dụng PowerShell
$env:PGPASSWORD='your_password'; $env:PGCLIENTENCODING='UTF8'
psql -h localhost -U postgres -d warehouse -f sql_pg/init_all.sql
```

## CI/CD

Quy trình tự động hóa kiểm thử và triển khai:

| Workflow | Trigger | Mô tả |
| :--- | :--- | :--- |
| [Verify Database](../.github/workflows/verify.yml) | Push/PR to main | Kiểm tra cú pháp SQL trên PostgreSQL container |
| [Deploy Database](../.github/workflows/deploy.yml) | Push tag v* | Tự động triển khai lên server production |

## Modules nghiệp vụ

| # | Module | Tables | Functions | Views | Trạng thái |
|---|--------|--------|-----------|-------|------------|
| 0 | [Danh mục](danh_muc) | 154 | - | - | Hoàn thành |
| 1 | [Người học](nguoi_hoc) | 11 | 33 | 11 | Hoàn thành |
| 2 | [Cán bộ](can_bo) | 22 | 66 | 22 | Hoàn thành |
| 3 | [Hợp tác doanh nghiệp](hop_tac_doanh_nghiep) | 1 | 3 | 1 | Hoàn thành |
| 4 | [Ngành đào tạo](nganh_dao_tao) | 6 | 18 | 6 | Hoàn thành |
| 5 | [Khoa học công nghệ](khoa_hoc_cong_nghe) | 11 | 33 | 11 |  |
| 6 | [Cơ sở giáo dục](co_so_giao_duc) | 13 | 39 | 13 | Hoàn thành |
| 7 | [Chương trình đào tạo](chuong_trinh_dao_tao) | 6 | 18 | 6 | Hoàn thành |
| 8 | [Tài chính tài sản](tai_chinh_tai_san) | 7 | 21 | 7 |  |
| 9 | [Tuyển sinh](tuyen_sinh) | 2 | 6 | 2 | Hoàn thành |
| 10 | [Hợp tác quốc tế](hop_tac_quoc_te) | 10 | 30 | 10 |  |
| 11 | [Văn bằng chứng chỉ](van_bang_chung_chi) | 1 | 3 | 1 | Hoàn thành |
| 12 | [Cơ sở vật chất](co_so_vat_chat) | 9 | 27 | 9 | Hoàn thành |
| | **Tổng** | **253** | **297** | **99** | |

## Hướng dẫn đọc tài liệu

Để hiểu rõ cấu trúc và cách tra cứu thông tin trong các file tài liệu kỹ thuật của từng module, vui lòng tham khảo **[Hướng dẫn đọc tài liệu kỹ thuật](DOCUMENTATION_GUIDE.md)**.

## Quy trình thêm Module Mới

Khi thêm module mới (ví dụ can_bo):

### 1. Tạo cấu trúc thư mục chuẩn

```text
sql_pg/can_bo/
├── docs/                   # Tài liệu kỹ thuật chi tiết
│   ├── TABLES.md           # Định nghĩa các bảng
│   ├── FUNCTIONS_IMPORT.md
│   ├── FUNCTIONS_UPDATE.md
│   ├── FUNCTIONS_DELETE.md
│   └── VIEWS.md
├── tables/                 # SQL tạo tables
│   ├── CanBo.sql
│   └── ...
├── functions/              # SQL tạo functions
│   ├── import/             # FN_Import_*
│   ├── update/             # FN_Update_*
│   └── delete/             # FN_Delete_*
├── views/                  # SQL tạo views
├── init_can_bo.sql         # Script khởi tạo module
└── README.md               # Tài liệu tổng quan module
```

### 2. Cấu trúc Init script

File init_[module].sql cần triệu gọi các script theo thứ tự:
1. Tables: Theo thứ tự dependency (bảng không phụ thuộc trước).
2. Functions: Các hàm Import, Update, Delete.
3. Views: Các view hiển thị dữ liệu.

### 3. Đăng ký Module

Thêm lệnh triệu gọi vào master script sql_pg/init_all.sql:
```sql
\i sql_pg/[module]/init_[module].sql
```

### 4. Cập nhật tài liệu

| Hành động | File | Mô tả |
| :--- | :--- | :--- |
| Tạo mới | sql_pg/can_bo/README.md | Tài liệu tổng quan module |
| Tạo mới | sql_pg/can_bo/docs/TABLES.md | Tài liệu thiết kế bảng chi tiết |
| Tạo mới | sql_pg/can_bo/docs/FUNCTIONS_IMPORT.md | Tài liệu hướng dẫn nạp dữ liệu |
| Tạo mới | sql_pg/can_bo/docs/FUNCTIONS_UPDATE.md | Tài liệu hướng dẫn cập nhật dữ liệu |
| Tạo mới | sql_pg/can_bo/docs/FUNCTIONS_DELETE.md | Tài liệu hướng dẫn xóa dữ liệu |
| Tạo mới | sql_pg/can_bo/docs/VIEWS.md | Tài liệu các Views hiển thị |
| Cập nhật | sql_pg/README.md | Thêm module vào bảng thống kê Modules |
| Cập nhật | sql_pg/danh_muc/ | Bổ sung danh mục mới nếu cần |
| Cập nhật | PROBLEMS.md | Ghi chú các vấn đề phát sinh (nếu có) |

> [!NOTE]
> Luôn thêm Author và Modified vào đầu mỗi file SQL để theo dõi lịch sử thay đổi.

---