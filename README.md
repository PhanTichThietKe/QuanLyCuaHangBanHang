# PHÂN TÍCH VÀ THIẾT KẾ HỆ THỐNG THÔNG TIN QUẢN LÝ CỬA HÀNG BÁN HÀNG

> **Đồ án môn học:** Phân tích và Thiết kế Hệ thống Thông tin  
> **Đơn vị đào tạo:** Trường Đại học Kinh tế Công nghiệp Long An – Khoa Công nghệ  
> **Giảng viên hướng dẫn:** Th.S Ngô Văn Linh  
> **Lớp:** 24TH – Tháng 12/2026  

## 1. Thông tin nhóm thực hiện

| STT | Họ và tên sinh viên | MSSV | Vai trò chính |
| :-: | :--- | :-: | :--- |
| 1 | **Nguyễn Huỳnh Phúc Thịnh** | `2452010010` | Khảo sát, xác định yêu cầu & Phân tích hệ thống (Chương 1, BFD, DFD, Use Case, Activity) |
| 2 | **Võ Phạm Hoàng Duy** | `2452010031` | Phân tích dữ liệu & Thiết kế hệ thống (Sequence, Class, Client–Server, ERD, CSDL 10 bảng SQL, Mockup giao diện, Phân quyền) |

---

## 2. Tóm tắt đề tài & Phạm vi

- **Bối cảnh mô phỏng (giả định xuyên suốt):** *Cửa hàng Bán lẻ Gia dụng & Tiêu dùng Minh Khang* – mô hình bán lẻ trực tiếp 1 điểm bán (~350 mã hàng thuộc 5 danh mục: Đồ dùng nhà bếp, Dụng cụ vệ sinh, Hóa mỹ phẩm, Thực phẩm & Đồ uống, Tiện ích gia đình).
- **2 vai trò sử dụng chính:** **Quản lý cửa hàng** và **Nhân viên bán hàng**.
- **7 nhóm chức năng cốt lõi (`F01`–`F07`):** Đăng nhập & Quản lý tài khoản, Quản lý sản phẩm, Quản lý khách hàng, Bán hàng & Lập hóa đơn, Quản lý nhập hàng, Quản lý tồn kho, Thống kê & Báo cáo cơ bản.
- **Kiến trúc triển khai:** Mô hình **Client – Server 3 tầng** trong mạng LAN nội bộ (`Client POS / Quản lý` ↔ `Application / API Server` ↔ `SQL Server Database`).
- **Cơ sở dữ liệu:** **10 bảng chuẩn 3NF** (`TAIKHOAN`, `NHANVIEN`, `KHACHHANG`, `LOAISANPHAM`, `SANPHAM`, `HOADON`, `CHITIETHOADON`, `NHACUNGCAP`, `PHIEUNHAP`, `CHITIETPHIEUNHAP`) kèm ràng buộc `PK`, `FK`, `UNIQUE`, `CHECK` và 02 Trigger tự động kiểm soát – cập nhật tồn kho.

---

## 3. Cấu trúc thư mục kho lưu trữ

```text
QuanLyCuaHangBanHang/
├── README.md                                          # Tài liệu tổng quan dự án
├── BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy.docx      # Báo cáo Word chính thức (đầy đủ Mục lục, Danh mục Hình/Bảng tự động)
├── BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy.pdf       # Bản xuất PDF (xem trực tiếp trên GitHub)
├── database/
│   └── QuanLyCuaHangBanHang.sql                       # Kịch bản T-SQL tạo 10 bảng chuẩn 3NF, Trigger tồn kho & dữ liệu mẫu
├── diagrams/
│   ├── SoDo_QuanLyCuaHangBanHang.drawio               # Tệp Draw.io nguồn (16 tab chỉnh sửa trực tiếp trên app.diagrams.net)
│   ├── 01_BFD_HeThong.png                             # Sơ đồ phân cấp chức năng (BFD)
│   ├── 02_DFD_MucNguCanh.png                          # Sơ đồ luồng dữ liệu (DFD) mức ngữ cảnh
│   ├── 03_DFD_Muc0.png                                # Sơ đồ luồng dữ liệu (DFD) mức 0
│   ├── 04_DFD_Muc1_BanHang.png                        # DFD mức 1 – Nghiệp vụ bán hàng
│   ├── 05_DFD_Muc1_NhapHang.png                       # DFD mức 1 – Nghiệp vụ nhập hàng
│   ├── 06_UseCase_TongQuat.png                        # Biểu đồ Use Case tổng quát
│   ├── 07_UseCase_ChiTiet_BanHang_KhachHang.png       # Use Case chi tiết – Bán hàng & Khách hàng
│   ├── 08_UseCase_ChiTiet_SanPham_NhapKho_ThongKe.png # Use Case chi tiết – Sản phẩm, Nhập hàng & Thống kê
│   ├── 09_Activity_BanHang.png                        # Biểu đồ hoạt động (Activity) – Bán hàng
│   ├── 10_Activity_NhapHang.png                       # Biểu đồ hoạt động (Activity) – Nhập hàng
│   ├── 11_Sequence_LapHoaDon.png                      # Biểu đồ tuần tự (Sequence) – Lập hóa đơn
│   ├── 12_Sequence_NhapHang.png                       # Biểu đồ tuần tự (Sequence) – Nhập hàng
│   ├── 13_ClassDiagram_HeThong.png                    # Biểu đồ lớp (Class Diagram – 10 lớp miền)
│   ├── 14_KienTruc_ClientServer.png                   # Kiến trúc hệ thống Client – Server 3 tầng
│   ├── 15_ERD_Chen_10ThucThe.png                      # Sơ đồ ERD hoàn chỉnh (ký hiệu Chen)
│   └── 16_DatabaseSchema_10Bang.png                   # Sơ đồ CSDL quan hệ vật lý (10 bảng SQL Server)
└── mockups/
    ├── 01_DangNhap.png                                # Mockup 1: Đăng nhập hệ thống
    ├── 02_TrangChu_Dashboard.png                      # Mockup 2: Trang chủ / Tổng quan
    ├── 03_QuanLySanPham.png                           # Mockup 3: Quản lý sản phẩm & danh mục
    ├── 04_BanHang_LapHoaDon.png                       # Mockup 4: Bán hàng & lập hóa đơn (POS)
    ├── 05_NhapHang_TonKho.png                         # Mockup 5: Quản lý nhập hàng & tồn kho
    ├── 06_QuanLyKhachHang.png                         # Mockup 6: Quản lý khách hàng & lịch sử mua hàng
    └── 07_ThongKe_PhanQuyen.png                       # Mockup 7: Thống kê doanh thu & phân quyền
```

---

## 4. Liên kết xem nhanh tài liệu chính

- **Báo cáo Word (.docx):** [BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy.docx](./BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy.docx)
- **Báo cáo PDF (.pdf):** [BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy.pdf](./BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy.pdf)
- **Kịch bản SQL Server (10 bảng 3NF + Trigger):** [database/QuanLyCuaHangBanHang.sql](./database/QuanLyCuaHangBanHang.sql)
- **Tệp sơ đồ nguồn Draw.io (16 tab):** [diagrams/SoDo_QuanLyCuaHangBanHang.drawio](./diagrams/SoDo_QuanLyCuaHangBanHang.drawio)

---

## 5. Xem trước một số sơ đồ & giao diện tiêu biểu

### Kiến trúc hệ thống Client – Server 3 tầng
![Kiến trúc Client-Server](./diagrams/14_KienTruc_ClientServer.png)

### Sơ đồ Cơ sở dữ liệu quan hệ vật lý (10 bảng – SQL Server)
![Database Schema 10 bảng](./diagrams/16_DatabaseSchema_10Bang.png)

### Giao diện minh họa – Bán hàng & Lập hóa đơn (Quầy POS)
![Mockup POS](./mockups/04_BanHang_LapHoaDon.png)

---

## 6. Hướng dẫn mở tệp sơ đồ và cập nhật Mục lục Word

1. **Mở/chỉnh sửa sơ đồ Draw.io:** Truy cập `https://app.diagrams.net` → chọn *Open Existing Diagram* → chọn tệp `diagrams/SoDo_QuanLyCuaHangBanHang.drawio` (gồm đầy đủ 16 tab sơ đồ).
2. **Cập nhật tự động Mục lục trong Word:** Mở `BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy.docx` bằng Microsoft Word → nhấn `Ctrl + A` → nhấn `F9` → chọn *Update entire table*.
3. **Kiểm chứng CSDL trên SQL Server:** Mở tệp `database/QuanLyCuaHangBanHang.sql` trong SQL Server Management Studio (SSMS) và nhấn `F5` để tạo CSDL, 10 bảng, 02 Trigger tồn kho cùng dữ liệu mẫu.
