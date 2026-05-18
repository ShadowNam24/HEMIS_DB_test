# Vấn đề thiết kế Database - Module Người học

## 1. Lỗi đánh máy trong tài liệu HEMIS - Quốc tịch

**Bảng**: `DM_QuocTich`

**Mã 454**: `Ma-la0uy` - Có số `0` thay vì chữ `-`. Tên đúng phải là `Malawi` (Ma-la-uy).

> **Lưu ý**: Đây là lỗi từ tài liệu chuẩn HEMIS gốc. Giữ nguyên để đảm bảo đồng bộ với hệ thống.

---

## 2. Danh mục chưa được sử dụng

Các bảng danh mục sau chưa được tham chiếu bởi bất kỳ bảng dữ liệu nào trong schema hiện tại:

| Bảng | Mô tả | Link |
|---|---|---|
| `DM_DanhHieuVinhDuGiaiThuong` | Danh mục danh hiệu vinh dự, giải thưởng | [View](sql_pg/danh_muc/tables/DM_DanhHieuVinhDuGiaiThuong.sql) |
| `DM_LoaiHocVien` | Danh mục loại học viên | [View](sql_pg/danh_muc/tables/DM_LoaiHocVien.sql) |
| `DM_PhanLoaiDoiTuong` | Danh mục phân loại đối tượng | [View](sql_pg/danh_muc/tables/DM_PhanLoaiDoiTuong.sql) |
| `DM_TrinhDoCanBo` | Danh mục trình độ cán bộ | [View](sql_pg/danh_muc/tables/DM_TrinhDoCanBo.sql) |
| `DM_ViTriLamViec` | Danh mục vị trí làm việc | [View](sql_pg/danh_muc/tables/DM_ViTriLamViec.sql) |
| `DM_LoaiDeTai` | Danh mục loại đề tài | [View](sql_pg/danh_muc/tables/DM_LoaiDeTai.sql) |
| `DM_MucTieuNhiemVuKHCN` | Danh mục mục tiêu nhiệm vụ KHCN | [View](sql_pg/danh_muc/tables/DM_MucTieuNhiemVuKHCN.sql) |
| `DM_SangCheGiaiPhap` | Danh mục sáng chế giải pháp | [View](sql_pg/danh_muc/tables/DM_SangCheGiaiPhap.sql) |
| `DM_TrangThaiThucHienKHCN` | Danh mục trạng thái thực hiện KHCN | [View](sql_pg/danh_muc/tables/DM_TrangThaiThucHienKHCN.sql) |
| `DM_ChucDanhPhongBan` | Danh mục chức danh phòng ban | [View](sql_pg/danh_muc/tables/DM_ChucDanhPhongBan.sql) |
| `DM_CoQuanBanHanh` | Danh mục cơ quan ban hành | [View](sql_pg/danh_muc/tables/DM_CoQuanBanHanh.sql) |
| `DM_CoSoChuQuan` | Danh mục cơ sở chủ quản | [View](sql_pg/danh_muc/tables/DM_CoSoChuQuan.sql) |
| `DM_HinhThucThanhLap` | Danh mục hình thức thành lập | [View](sql_pg/danh_muc/tables/DM_HinhThucThanhLap.sql) |
| `DM_KhuVuc` | Danh mục khu vực | [View](sql_pg/danh_muc/tables/DM_KhuVuc.sql) |
| `DM_LinhVucNghienCuu_CSGD` | Danh mục lĩnh vực nghiên cứu CSGD | [View](sql_pg/danh_muc/tables/DM_LinhVucNghienCuu_CSGD.sql) |
| `DM_LoaiHinhCoSoDaoTao` | Danh mục loại hình cơ sở đào tạo | [View](sql_pg/danh_muc/tables/DM_LoaiHinhCoSoDaoTao.sql) |
| `DM_LoaiHinhTruong` | Danh mục loại hình trường | [View](sql_pg/danh_muc/tables/DM_LoaiHinhTruong.sql) |
| `DM_PhanLoaiCoSo` | Danh mục phân loại cơ sở | [View](sql_pg/danh_muc/tables/DM_PhanLoaiCoSo.sql) |
| `DM_HinhThucSuDung` | Danh mục hình thức sử dụng | [View](sql_pg/danh_muc/tables/DM_HinhThucSuDung.sql) |
| `DM_CapHoiNghi` | Danh mục cấp hội nghị | [View](sql_pg/danh_muc/tables/DM_CapHoiNghi.sql) |
| `DM_PhanLoaiHoiNghiHoiThao` | Danh mục phân loại hội nghị hội thảo | [View](sql_pg/danh_muc/tables/DM_PhanLoaiHoiNghiHoiThao.sql) |

---