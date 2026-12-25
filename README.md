# PHÂN TÍCH VÀ THIẾT KẾ HỆ THỐNG THÔNG TIN QUẢN LÝ CỬA HÀNG BÁN HÀNG

> **Đồ án môn học:** Phân tích và Thiết kế Hệ thống Thông tin  
> **Đơn vị đào tạo:** Trường Đại học Kinh tế Công nghiệp Long An – Khoa Công nghệ  
> **Giảng viên hướng dẫn:** Th.S Ngô Văn Linh  
> **Lớp:** 24TH – Tháng 12/2026  

## 1. Thông tin nhóm thực hiện

| STT | Họ và tên sinh viên | MSSV | Vai trò chính |
| :-: | :--- | :-: | :--- |
| 1 | **Nguyễn Huỳnh Phúc Thịnh** | `2452010010` | Cơ sở lý thuyết (1.1–1.2), Khảo sát & xác định yêu cầu (Chương 2), BFD, DFD cân bằng các mức, Use Case & 13 bảng đặc tả (`UC01`–`UC13`), Activity Diagram |
| 2 | **Võ Phạm Hoàng Duy** | `2452010031` | Cơ sở lý thuyết (1.3), Phân tích dữ liệu, Sequence & Class Diagram, Kiến trúc Client–Server 3 tầng, ERD Chen, CSDL 10 bảng 3NF + 4 Trigger SQL, 7 Mockup giao diện & Phân quyền RBAC |

---

## 2. Tóm tắt đề tài & Nội dung báo cáo (4 Chương – 83 trang A4)

- **Chương 1. Cơ sở lý thuyết:** HTTT, MIS, vòng đời SDLC (chọn Iterative Waterfall), phương pháp khảo sát, so sánh hướng cấu trúc – hướng đối tượng, quy tắc cân bằng BFD/DFD, chuẩn UML 2.5, ERD ký hiệu Chen (thực thể yếu, liên kết N–N, bản số & sự tham gia), chuẩn hóa 1NF–3NF & phi chuẩn hóa có chủ đích, Transaction ACID/Trigger/SQL Server, kiến trúc Client–Server 2 tầng vs 3 tầng (LAN, TCP/IP, HTTPS/TLS, REST/JSON), bảo mật RBAC/Hash/Backup và nguyên tắc UI/UX.
- **Chương 2. Khảo sát và xác định yêu cầu hệ thống:** Tình huống mô phỏng *Cửa hàng Bán lẻ Gia dụng & Tiêu dùng Minh Khang*, hiện trạng, quy trình nghiệp vụ, đề xuất hệ thống Client–Server 3 tầng, 10 nhóm yêu cầu chức năng (`F01`–`F10`), 6 yêu cầu phi chức năng (`NFR01`–`NFR06`) và 10 quy tắc nghiệp vụ (`BR01`–`BR10`).
- **Chương 3. Phân tích hệ thống:** BFD khớp 1–1 DFD mức 0 (đặt tên cụm động từ), DFD cân bằng giữa mức ngữ cảnh – mức 0 – mức 1, 3 sơ đồ Use Case chuẩn UML (nét liền tác nhân) kèm **13 bảng đặc tả (`UC01`–`UC13`)** gồm cả Quản lý tài khoản, Nhà cung cấp, Nhân viên, Loại SP, Hủy hóa đơn và Hủy phiếu nhập, 2 Activity Diagram có vòng lặp & thanh toán trước khi lưu/trừ kho, 2 Sequence Diagram chuẩn phân tầng có `loop`/`alt`/`else`, phân tích dữ liệu và Class Diagram đầy đủ thuộc tính.
- **Chương 4. Thiết kế hệ thống:** Kiến trúc mạng Client–Server 3 tầng, ERD ký hiệu Chen (1 thuộc tính/1 oval + 2 liên kết N–N có thuộc tính), chuyển đổi 10 bảng chuẩn 3NF + giải thích phi chuẩn hóa có chủ đích (`ThanhTien`, `TongTien`, lịch sử giá), Database Schema 10 bảng tách riêng từng cột, đặc tả 10 bảng, **4 Trigger SQL** (lập/hủy hóa đơn & lập/hủy phiếu nhập không để tồn âm), 7 màn hình giao diện minh họa và ma trận phân quyền RBAC 11 nhóm chức năng.

---

## 3. Cấu trúc thư mục kho lưu trữ

```text
QuanLyCuaHangBanHang/
├── README.md                                          # Tài liệu tổng quan dự án
├── BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy_v4.docx      # Báo cáo Word chính thức (4 chương, 83 trang, Mục lục/Hình/Bảng 147/147)
├── BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy_v4.pdf       # Bản xuất PDF (xem trực tiếp trên GitHub)
├── database/
│   └── QuanLyCuaHangBanHang.sql                       # Kịch bản T-SQL: 10 bảng chuẩn 3NF, 04 Trigger (lập & hủy) & dữ liệu mẫu
├── diagrams/
│   ├── SoDo_QuanLyCuaHangBanHang.drawio               # Tệp Draw.io nguồn (16 tab đồng bộ 100% với báo cáo)
│   ├── 01_BFD_HeThong.png                             # Sơ đồ phân cấp chức năng (BFD)
│   ├── 02_DFD_MucNguCanh.png                          # Sơ đồ luồng dữ liệu (DFD) mức ngữ cảnh
│   ├── 03_DFD_Muc0.png                                # Sơ đồ luồng dữ liệu (DFD) mức 0 (cân bằng ngữ cảnh & khớp BFD)
│   ├── 04_DFD_Muc1_BanHang.png                        # DFD mức 1 – Xử lý bán hàng & hóa đơn (4.0)
│   ├── 05_DFD_Muc1_NhapHang.png                       # DFD mức 1 – Xử lý nhập hàng & nhà cung cấp (5.0)
│   ├── 06_UseCase_TongQuat.png                        # Biểu đồ Use Case tổng quát (UC01 – UC13, chuẩn UML 2.5)
│   ├── 07_UseCase_ChiTiet_BanHang_KhachHang.png       # Use Case chi tiết – Bán hàng, Hóa đơn & Khách hàng
│   ├── 08_UseCase_ChiTiet_SanPham_NhapKho_ThongKe.png # Use Case chi tiết – Sản phẩm, Nhập hàng, Tồn kho & Quản trị
│   ├── 09_Activity_BanHang.png                        # Activity Diagram – Bán hàng (vòng lặp SP & thanh toán trước lưu)
│   ├── 10_Activity_NhapHang.png                       # Activity Diagram – Nhập hàng (vòng lặp thêm SP nhập)
│   ├── 11_Sequence_LapHoaDon.png                      # Sequence Diagram – Lập hóa đơn (3 tầng, loop + alt/else)
│   ├── 12_Sequence_NhapHang.png                       # Sequence Diagram – Nhập hàng (3 tầng, loop + alt/else)
│   ├── 13_ClassDiagram_HeThong.png                    # Class Diagram – Đầy đủ thuộc tính & phương thức (10 lớp)
│   ├── 14_KienTruc_ClientServer.png                   # Kiến trúc hệ thống Client – Server 3 tầng
│   ├── 15_ERD_Chen_10ThucThe.png                      # Sơ đồ ERD hoàn chỉnh theo ký hiệu Chen (1 thuộc tính/oval, N–N)
│   └── 16_DatabaseSchema_10Bang.png                   # Sơ đồ CSDL quan hệ vật lý (10 bảng tách riêng từng cột)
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

- **Báo cáo Word (.docx):** [BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy_v4.docx](./BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy_v4.docx)
- **Báo cáo PDF (.pdf):** [BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy_v4.pdf](./BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy_v4.pdf)
- **Kịch bản SQL Server (10 bảng 3NF + 4 Trigger):** [database/QuanLyCuaHangBanHang.sql](./database/QuanLyCuaHangBanHang.sql)
- **Tệp sơ đồ nguồn Draw.io (16 tab):** [diagrams/SoDo_QuanLyCuaHangBanHang.drawio](./diagrams/SoDo_QuanLyCuaHangBanHang.drawio)

---

## 5. Xem trước một số sơ đồ tiêu biểu

### Biểu đồ Use Case tổng quát (UC01 – UC13)
![Use Case tổng quát](./diagrams/06_UseCase_TongQuat.png)

### Sơ đồ ERD theo ký hiệu Chen (1 thuộc tính / 1 oval, liên kết N–N)
![ERD Chen](./diagrams/15_ERD_Chen_10ThucThe.png)

### Sơ đồ Cơ sở dữ liệu quan hệ vật lý (10 bảng – SQL Server)
![Database Schema 10 bảng](./diagrams/16_DatabaseSchema_10Bang.png)
