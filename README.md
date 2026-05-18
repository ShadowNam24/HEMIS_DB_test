# HEMIS Data Warehouse Database

Hệ thống cơ sở dữ cho HEMIS Data Warehouse trường Đại học Sư phạm Thành phố Hồ Chí Minh.

## Tổng quan

Dự án này quản lý mã nguồn Schema và các đối tượng cơ sở dữ liệu (Tables, Functions, Views) cho hệ thống Data Warehouse. Hiện tại dự án đang tập trung triển khai trên nền tảng PostgreSQL.

## Cấu trúc dự án

```text
HEMIS-DWH-Database/
├── .github/workflows/          # Quy trình tự động hóa (CI/CD)
├── assets/                     # Tài liệu hình ảnh, sơ đồ database
├── sql_pg/                     # Mã nguồn Database phiên bản PostgreSQL
│   ├── danh_muc/               # Module Danh mục dùng chung
│   ├── nguoi_hoc/              # Module Người học
│   ├── can_bo/                 # Module Cán bộ
│   ├── .../                    # Các module nghiệp vụ khác
│   ├── init_all.sql            # Script khởi tạo toàn bộ database
│   ├── DOCUMENTATION_GUIDE.md  # Hướng dẫn đọc tài liệu kỹ thuật
│   └── README.md               # Hướng dẫn kỹ thuật và cài đặt
├── setup_database.bat          # Script hỗ trợ cài đặt nhanh (Windows)
├── PROBLEMS.md                 # Ghi nhận các vấn đề thiết kế
└── README.md                   # Tài liệu tổng quan dự án
```

## Tài liệu chi tiết

Vui lòng truy cập vào các thư mục tương ứng để xem hướng dẫn chi tiết cho từng nền tảng cơ sở dữ liệu:

*   **[Phiên bản PostgreSQL](sql_pg/README.md)**: Chứa toàn bộ Schema, Function nghiệp vụ và hướng dẫn cài đặt cụ thể cho PostgreSQL.
*   **[Báo cáo vấn đề](PROBLEMS.md)**: Tổng hợp các lỗi thiết kế hoặc điểm cần tối ưu hóa trong hệ thống.

---