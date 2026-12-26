# PHÂN TÍCH VÀ THIẾT KẾ HỆ THỐNG THÔNG TIN QUẢN LÝ CỬA HÀNG BÁN HÀNG

> **Đồ án môn học:** Phân tích và Thiết kế Hệ thống Thông tin  
> **Đơn vị đào tạo:** Trường Đại học Kinh tế Công nghiệp Long An – Khoa Công nghệ  
> **Giảng viên hướng dẫn:** Th.S Ngô Văn Linh  
> **Lớp:** 24TH – Tháng 12/2026  

## 1. Thông tin nhóm thực hiện

| STT | Họ và tên sinh viên | MSSV | Vai trò chính |
| :-: | :--- | :-: | :--- |
| 1 | **Nguyễn Huỳnh Phúc Thịnh** | `2452010010` | Cơ sở lý thuyết (1.1–1.2), Khảo sát & xác định yêu cầu (Chương 2), BFD, DFD cân bằng các mức, Use Case & 17 bảng đặc tả (`UC01`–`UC17`), Activity Diagram |
| 2 | **Võ Phạm Hoàng Duy** | `2452010031` | Cơ sở lý thuyết (1.3), Phân tích dữ liệu, 04 Sequence & Class Diagram, Kiến trúc Client–Server 3 tầng, ERD Chen, CSDL 10 bảng 3NF + 08 Trigger SQL, 11 Mockup giao diện, Phân quyền RBAC (13 nhóm) & 08 Kịch bản kiểm thử |

---

## 2. Tóm tắt đề tài & Nội dung báo cáo (4 Chương – 83 trang A4)

- **Chương 1. Cơ sở lý thuyết:** HTTT, MIS, vòng đời SDLC (chọn Iterative Waterfall), phương pháp khảo sát, so sánh hướng cấu trúc – hướng đối tượng, quy tắc cân bằng BFD/DFD, chuẩn UML 2.5.1, ERD ký hiệu Chen (thực thể yếu, liên kết N–N, bản số & sự tham gia), chuẩn hóa 1NF–3NF & phi chuẩn hóa có chủ đích, Transaction ACID/Trigger/SQL Server, kiến trúc Client–Server 2 tầng vs 3 tầng (LAN, TCP/IP, HTTPS/TLS 1.3, REST/JSON), bảo mật RBAC/Hash/JWT/Idle timeout/Backup và nguyên tắc UI/UX (Jakob Nielsen).
- **Chương 2. Khảo sát và xác định yêu cầu hệ thống:** Tình huống mô phỏng *Cửa hàng Bán lẻ Gia dụng & Tiêu dùng Minh Khang*, hiện trạng, quy trình nghiệp vụ, đề xuất hệ thống Client–Server 3 tầng, 10 nhóm yêu cầu chức năng (`F01`–`F10`), 6 yêu cầu phi chức năng (`NFR01`–`NFR06`) và 10 quy tắc nghiệp vụ (`BR01`–`BR10`).
- **Chương 3. Phân tích hệ thống:** BFD (21 chức năng mức 2) khớp 1–1 DFD mức 0 (đặt tên cụm động từ), DFD cân bằng giữa mức ngữ cảnh – mức 0 – mức 1, 03 sơ đồ Use Case chuẩn UML 2.5.1 (kế thừa tác nhân) kèm **17 bảng đặc tả (`UC01`–`UC17`)** (bổ sung đầy đủ Quản lý tài khoản, Nhà cung cấp, Nhân viên, Loại SP, Hủy hóa đơn, Hủy phiếu nhập, Tra cứu SP, Sao lưu/Phục hồi, Đổi mật khẩu và Đăng xuất), 02 Activity Diagram, **04 Sequence Diagram** chuẩn 3 tầng có `loop`/`alt`/`else` (Lập hóa đơn, Nhập hàng, Hủy hóa đơn `UC10` và Hủy phiếu nhập `UC13`), phân tích dữ liệu và Class Diagram đầy đủ thuộc tính & phương thức.
- **Chương 4. Thiết kế hệ thống:** Kiến trúc mạng Client–Server 3 tầng, ERD ký hiệu Chen (1 thuộc tính/1 oval + 2 liên kết N–N có thuộc tính), chuyển đổi 10 bảng chuẩn 3NF + giải thích phi chuẩn hóa có chủ đích (`ThanhTien`, `TongTien`, lịch sử giá), Database Schema 10 bảng tách riêng từng cột, đặc tả 10 bảng, **08 Trigger SQL** (04 Trigger lập/hủy hóa đơn & lập/hủy phiếu nhập không để tồn âm + 04 Trigger `PreventDelete` / `PreventUpdateDelete` chặn xóa/sửa chứng từ đã xác nhận), **11 màn hình giao diện minh họa**, ma trận phân quyền RBAC **13 nhóm chức năng** (khớp `UC01`–`UC17`) và **08 kịch bản kiểm thử (`TC01`–`TC08`)**.

---

## 3. Cấu trúc thư mục kho lưu trữ

```text
QuanLyCuaHangBanHang/
├── README.md                                          # Tài liệu tổng quan dự án
├── BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy.docx      # Báo cáo Word chính thức (4 chương, 83 trang, đủ Mục lục/Hình/Bảng & Phụ lục)
├── BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy.pdf       # Bản xuất PDF (83 trang, xem trực tiếp trên GitHub)
├── database/
│   └── QuanLyCuaHangBanHang.sql                       # Kịch bản T-SQL: 10 bảng chuẩn 3NF, 08 Trigger (tồn kho + chặn xóa/sửa) & dữ liệu mẫu
├── diagrams/
│   ├── SoDo_QuanLyCuaHangBanHang.drawio               # Tệp Draw.io nguồn (16 tab sơ đồ gốc)
│   ├── 01_BFD_HeThong.png                             # Hình 1: Sơ đồ phân cấp chức năng (BFD)
│   ├── 02_DFD_MucNguCanh.png                          # Hình 2: Sơ đồ luồng dữ liệu (DFD) mức ngữ cảnh
│   ├── 03_DFD_Muc0.png                                # Hình 3: Sơ đồ luồng dữ liệu (DFD) mức 0 (cân bằng ngữ cảnh & khớp BFD)
│   ├── 04_DFD_Muc1_BanHang.png                        # Hình 4: DFD mức 1 – Xử lý bán hàng & hóa đơn (4.0)
│   ├── 05_DFD_Muc1_NhapHang.png                       # Hình 5: DFD mức 1 – Xử lý nhập hàng & nhà cung cấp (5.0)
│   ├── 06_UseCase_TongQuat.png                        # Hình 6: Biểu đồ Use Case tổng quát (UC01 – UC17, chuẩn UML 2.5.1)
│   ├── 07_UseCase_ChiTiet_BanHang_KhachHang.png       # Hình 7: Use Case chi tiết – Bán hàng, Hóa đơn & Khách hàng
│   ├── 08_UseCase_ChiTiet_SanPham_NhapKho_ThongKe.png # Hình 8: Use Case chi tiết – Sản phẩm, Nhập hàng, Tồn kho & Quản trị
│   ├── 09_Activity_BanHang.png                        # Hình 9: Activity Diagram – Bán hàng (vòng lặp SP & thanh toán trước lưu)
│   ├── 10_Activity_NhapHang.png                       # Hình 10: Activity Diagram – Nhập hàng (vòng lặp thêm SP nhập)
│   ├── 11_Sequence_LapHoaDon.png                      # Hình 11: Sequence Diagram – Lập hóa đơn (3 tầng, loop + alt/else)
│   ├── 12_Sequence_NhapHang.png                       # Hình 12: Sequence Diagram – Nhập hàng (3 tầng, loop + alt/else)
│   ├── 13_Sequence_HuyHoaDon.png                      # Hình 13: Sequence Diagram – Hủy hóa đơn bán hàng (UC10)
│   ├── 14_Sequence_HuyPhieuNhap.png                   # Hình 14: Sequence Diagram – Hủy phiếu nhập hàng (UC13)
│   ├── 15_ClassDiagram_HeThong.png                    # Hình 15: Class Diagram – Đầy đủ thuộc tính & phương thức (10 lớp)
│   ├── 16_KienTruc_ClientServer.png                   # Hình 16: Kiến trúc hệ thống Client – Server 3 tầng
│   ├── 17_ERD_Chen_10ThucThe.png                      # Hình 17: Sơ đồ ERD hoàn chỉnh theo ký hiệu Chen (1 thuộc tính/oval, N–N)
│   └── 18_DatabaseSchema_10Bang.png                   # Hình 18: Sơ đồ CSDL quan hệ vật lý (10 bảng tách riêng từng cột)
└── mockups/
    ├── 01_DangNhap.png                                # Hình 19 – Mockup 1: Đăng nhập hệ thống
    ├── 02_TrangChu_Dashboard.png                      # Hình 20 – Mockup 2: Trang chủ / Tổng quan
    ├── 03_QuanLySanPham.png                           # Hình 21 – Mockup 3: Quản lý sản phẩm & danh mục
    ├── 04_BanHang_LapHoaDon.png                       # Hình 22 – Mockup 4: Bán hàng & lập hóa đơn (POS)
    ├── 05_NhapHang_TonKho.png                         # Hình 23 – Mockup 5: Quản lý nhập hàng & tồn kho
    ├── 06_QuanLyKhachHang.png                         # Hình 24 – Mockup 6: Quản lý khách hàng & lịch sử mua hàng
    ├── 07_ThongKe_PhanQuyen.png                       # Hình 25 – Mockup 7: Thống kê doanh thu & phân quyền
    ├── 08_QuanLyNhanVien.png                          # Hình 26 – Mockup 8: Quản lý hồ sơ nhân viên (UC11)
    ├── 09_QuanLyNhaCungCap.png                        # Hình 27 – Mockup 9: Quản lý nhà cung cấp (UC09)
    ├── 10_HuyHoaDon.png                               # Hình 28 – Mockup 10: Tra cứu và hủy hóa đơn bán hàng (UC10)
    └── 11_HuyPhieuNhap.png                            # Hình 29 – Mockup 11: Tra cứu và hủy phiếu nhập hàng (UC13)
```

---

## 4. Liên kết xem nhanh tài liệu chính

- **Báo cáo Word (.docx):** [BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy.docx](./BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy.docx)
- **Báo cáo PDF (.pdf):** [BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy.pdf](./BaoCao_QuanLyCuaHangBanHang_NhomThinhDuy.pdf)
- **Kịch bản SQL Server (10 bảng 3NF + 08 Trigger):** [database/QuanLyCuaHangBanHang.sql](./database/QuanLyCuaHangBanHang.sql)
- **Tệp sơ đồ nguồn Draw.io (16 tab gốc):** [diagrams/SoDo_QuanLyCuaHangBanHang.drawio](./diagrams/SoDo_QuanLyCuaHangBanHang.drawio)

---

## 5. Xem trước một số sơ đồ tiêu biểu

### Biểu đồ Use Case tổng quát (UC01 – UC17)
![Use Case tổng quát](./diagrams/06_UseCase_TongQuat.png)

### Sơ đồ ERD theo ký hiệu Chen (1 thuộc tính / 1 oval, liên kết N–N)
![ERD Chen](./diagrams/17_ERD_Chen_10ThucThe.png)

### Sơ đồ Cơ sở dữ liệu quan hệ vật lý (10 bảng – SQL Server)
![Database Schema 10 bảng](./diagrams/18_DatabaseSchema_10Bang.png)
