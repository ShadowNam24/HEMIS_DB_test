# HEMIS Data Warehouse - Module Hợp tác quốc tế

Module quản lý thông tin người học trong hệ thống HEMIS Data Warehouse (Phiên bản PostgreSQL).

> [!IMPORTANT]
> **Yêu cầu tiền quyết:** Trước khi cài đặt module này, cần phải khởi tạo các module sau theo thứ tự:
>
> 1. [Danh mục](../danh_muc): Cung cấp hệ thống bảng danh mục dùng chung.
> 2. [Người học](../nguoi_hoc): Cung cấp thông tin người học (dùng tham chiếu cho lưu học sinh).
> 3. [Cán bộ](../can_bo): Cung cấp thông tin cán bộ (dùng tham chiếu cho giảng viên, đoàn công tác, v.v.).

## Thống kê Tài nguyên

| Loại tài nguyên | Số lượng | Tài liệu chi tiết |
|:---|:---:|:---|
| **Bảng dữ liệu (Tables)** | 10 | [TABLES.md](docs/TABLES.md) |
| **Hàm nạp dữ liệu (Import)** | 10 | [FUNCTIONS_IMPORT.md](docs/FUNCTIONS_IMPORT.md) |
| **Hàm cập nhật (Update)** | 10 | [FUNCTIONS_UPDATE.md](docs/FUNCTIONS_UPDATE.md) |
| **Hàm xóa (Delete)** | 10 | [FUNCTIONS_DELETE.md](docs/FUNCTIONS_DELETE.md) |
| **Giao diện dữ liệu (Views)** | 10 | [VIEWS.md](docs/VIEWS.md) |
| **Tổng cộng** | **50** | |

## Hướng dẫn Cài đặt

Để cài đặt module hợp tác quốc tế vào cơ sở dữ liệu PostgreSQL, sử dụng lệnh `psql` từ thư mục gốc của dự án:

```powershell
# Thiết lập biến môi trường và chạy script khởi tạo
$env:PGPASSWORD='your_password'; $env:PGCLIENTENCODING='UTF8'
psql -h localhost -U postgres -d warehouse -f sql_pg/hop_tac_quoc_te/init_hop_tac_quoc_te.sql
```

## Cấu trúc Thư mục

```text
hop_tac_quoc_te/
├── docs/                                  # Tài liệu chi tiết
│   ├── TABLES.md                          # Định nghĩa các bảng
│   ├── FUNCTIONS_IMPORT.md                # Tài liệu các hàm Import
│   ├── FUNCTIONS_UPDATE.md                # Tài liệu các hàm Update
│   ├── FUNCTIONS_DELETE.md                # Tài liệu các hàm Delete
│   └── VIEWS.md                           # Tài liệu các Views
├── tables/                                # Định nghĩa bảng SQL
├── functions/                             # Script tạo các hàm xử lý
│   ├── import/                            # Hàm nạp dữ liệu (10 hàm)
│   ├── update/                            # Hàm cập nhật dữ liệu (10 hàm)
│   └── delete/                            # Hàm xóa dữ liệu (10 hàm)
├── views/                                 # Script tạo các 10 views
|── init_hop_tac_quoc_te.sql               # Script tổng khởi tạo module
├── README.md                              # Tài liệu tổng quan module
```

## Danh sách Bảng và Thực thể Chính

| # | Bảng | Sheet | Mô tả |
| - | ---- | ----- | ----- |
| 1 | [ToChucHopTacQuocTe] | HTQT | Tổ chức hợp tác quốc tế |
| 2 | [ThongTinHopTacVoiToChuc] | TOCHUC | Thông tin hợp tác với tổ chức |
| 3 | [DoanCongTac] | DCT | Đoàn công tác |
| 4 | [ThanhPhanDoanCongTac] | TVDCT | Thành phần tham gia trong đoàn công tác |
| 5 | [LuuHocSinh] | LHS | Lưu học sinh/sinh viên nước ngoài |
| 6 | [GiangVienDuocCuDiDaoTao] | GVDT | Giảng viên được cử đi đào tạo ở nước ngoài |
| 7 | [GiangVienDuocCuDiGiangDayNCKH] | DVGD | Giảng viên được cử đi giảng dạy, nghiên cứu khoa học |
| 8 | [HoiThaoHoiNghi] | HNHT | Hội thảo/Hội nghị |
| 9 | [ThoaThuanHopTacQuocTe] | TTHT | Thỏa thuận hợp tác quốc tế |
| 10 | [DeAnDuAnChuongTrinh] | DACT | Đề án/Dự án/Chương trình |

## Tài liệu kỹ thuật chi tiết

- [Thiết kế cơ sở dữ liệu (Tables)](docs/TABLES.md): Chi tiết cấu trúc, kiểu dữ liệu và ràng buộc của 22 bảng.
- [Hàm Import dữ liệu](docs/FUNCTIONS_IMPORT.md): Hướng dẫn sử dụng các hàm nạp dữ liệu.
- [Hàm Update dữ liệu](docs/FUNCTIONS_UPDATE.md): Hướng dẫn cập nhật thông tin cho từng bản ghi theo ID.
- [Hàm Delete dữ liệu](docs/FUNCTIONS_DELETE.md): Quy trình xóa dữ liệu và Cascade.
- [Hệ thống Views](docs/VIEWS.md): Danh sách các Views phục vụ báo cáo và tích hợp.

---

*Cập nhật lần cuối: 18/01/2026*
