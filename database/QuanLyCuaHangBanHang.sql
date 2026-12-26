/* ============================================================================
   HỆ THỐNG THÔNG TIN QUẢN LÝ CỬA HÀNG BÁN HÀNG
   Đơn vị minh họa (giả định): Cửa hàng Bán lẻ Gia dụng & Tiêu dùng Minh Khang
   Nhóm thực hiện:
     - Nguyễn Huỳnh Phúc Thịnh (MSSV: 2452010010)
     - Võ Phạm Hoàng Duy       (MSSV: 2452010031)
   Môn học: Phân tích và Thiết kế Hệ thống Thông tin
   GVHD   : Th.S Ngô Văn Linh
   Hệ quản trị CSDL: Microsoft SQL Server (T-SQL) - 10 bảng chuẩn 3NF & 08 Trigger
   ============================================================================ */

IF DB_ID(N'QuanLyCuaHangBanHang') IS NULL
BEGIN
    CREATE DATABASE QuanLyCuaHangBanHang;
END
GO

USE QuanLyCuaHangBanHang;
GO

/* Xóa bảng theo thứ tự phụ thuộc nếu chạy lại kịch bản */
IF OBJECT_ID(N'dbo.CHITIETPHIEUNHAP', N'U') IS NOT NULL DROP TABLE dbo.CHITIETPHIEUNHAP;
IF OBJECT_ID(N'dbo.PHIEUNHAP', N'U')        IS NOT NULL DROP TABLE dbo.PHIEUNHAP;
IF OBJECT_ID(N'dbo.CHITIETHOADON', N'U')    IS NOT NULL DROP TABLE dbo.CHITIETHOADON;
IF OBJECT_ID(N'dbo.HOADON', N'U')           IS NOT NULL DROP TABLE dbo.HOADON;
IF OBJECT_ID(N'dbo.SANPHAM', N'U')          IS NOT NULL DROP TABLE dbo.SANPHAM;
IF OBJECT_ID(N'dbo.LOAISANPHAM', N'U')      IS NOT NULL DROP TABLE dbo.LOAISANPHAM;
IF OBJECT_ID(N'dbo.NHACUNGCAP', N'U')       IS NOT NULL DROP TABLE dbo.NHACUNGCAP;
IF OBJECT_ID(N'dbo.KHACHHANG', N'U')        IS NOT NULL DROP TABLE dbo.KHACHHANG;
IF OBJECT_ID(N'dbo.TAIKHOAN', N'U')         IS NOT NULL DROP TABLE dbo.TAIKHOAN;
IF OBJECT_ID(N'dbo.NHANVIEN', N'U')         IS NOT NULL DROP TABLE dbo.NHANVIEN;
GO

/* ----------------------------------------------------------------------------
   1. BẢNG NHANVIEN - Thông tin nhân viên cửa hàng
   ---------------------------------------------------------------------------- */
CREATE TABLE dbo.NHANVIEN (
    MaNV         VARCHAR(15)   NOT NULL,
    HoTen        NVARCHAR(100) NOT NULL,
    GioiTinh     NVARCHAR(10)  NOT NULL,
    NgaySinh     DATE          NOT NULL,
    SoDienThoai  VARCHAR(15)   NOT NULL,
    DiaChi       NVARCHAR(200) NULL,
    ChucVu       NVARCHAR(50)  NOT NULL,
    NgayVaoLam   DATE          NOT NULL CONSTRAINT DF_NV_NgayVaoLam DEFAULT (CAST(GETDATE() AS DATE)),
    TrangThai    NVARCHAR(30)  NOT NULL CONSTRAINT DF_NV_TrangThai  DEFAULT (N'Đang làm việc'),
    CONSTRAINT PK_NHANVIEN           PRIMARY KEY (MaNV),
    CONSTRAINT UQ_NHANVIEN_SDT       UNIQUE (SoDienThoai),
    CONSTRAINT CK_NHANVIEN_GioiTinh  CHECK (GioiTinh IN (N'Nam', N'Nữ', N'Khác')),
    CONSTRAINT CK_NHANVIEN_TrangThai CHECK (TrangThai IN (N'Đang làm việc', N'Tạm nghỉ', N'Đã nghỉ việc'))
);
GO

/* ----------------------------------------------------------------------------
   2. BẢNG TAIKHOAN - Tài khoản đăng nhập & phân quyền (quan hệ 1 - 0..1 với NHANVIEN)
   ---------------------------------------------------------------------------- */
CREATE TABLE dbo.TAIKHOAN (
    MaTK         VARCHAR(15)   NOT NULL,
    TenDangNhap  VARCHAR(50)   NOT NULL,
    MatKhauHash  VARCHAR(255)  NOT NULL,
    VaiTro       NVARCHAR(30)  NOT NULL,
    TrangThai    NVARCHAR(20)  NOT NULL CONSTRAINT DF_TK_TrangThai DEFAULT (N'Hoạt động'),
    NgayTao      DATETIME2     NOT NULL CONSTRAINT DF_TK_NgayTao   DEFAULT (SYSDATETIME()),
    MaNV         VARCHAR(15)   NOT NULL,
    CONSTRAINT PK_TAIKHOAN            PRIMARY KEY (MaTK),
    CONSTRAINT UQ_TAIKHOAN_TenDN      UNIQUE (TenDangNhap),
    CONSTRAINT UQ_TAIKHOAN_MaNV       UNIQUE (MaNV),
    CONSTRAINT FK_TAIKHOAN_NHANVIEN   FOREIGN KEY (MaNV) REFERENCES dbo.NHANVIEN(MaNV),
    CONSTRAINT CK_TAIKHOAN_VaiTro     CHECK (VaiTro IN (N'Quản lý', N'Nhân viên')),
    CONSTRAINT CK_TAIKHOAN_TrangThai  CHECK (TrangThai IN (N'Hoạt động', N'Tạm khóa'))
);
GO

/* ----------------------------------------------------------------------------
   3. BẢNG KHACHHANG - Thông tin khách hàng
   ---------------------------------------------------------------------------- */
CREATE TABLE dbo.KHACHHANG (
    MaKH         VARCHAR(15)   NOT NULL,
    HoTen        NVARCHAR(100) NOT NULL,
    SoDienThoai  VARCHAR(15)   NOT NULL,
    DiaChi       NVARCHAR(200) NULL,
    Email        VARCHAR(100)  NULL,
    NgayTao      DATE          NOT NULL CONSTRAINT DF_KH_NgayTao DEFAULT (CAST(GETDATE() AS DATE)),
    CONSTRAINT PK_KHACHHANG      PRIMARY KEY (MaKH),
    CONSTRAINT UQ_KHACHHANG_SDT  UNIQUE (SoDienThoai)
);
GO

/* ----------------------------------------------------------------------------
   4. BẢNG LOAISANPHAM - Danh mục phân loại sản phẩm
   ---------------------------------------------------------------------------- */
CREATE TABLE dbo.LOAISANPHAM (
    MaLoai   VARCHAR(15)   NOT NULL,
    TenLoai  NVARCHAR(100) NOT NULL,
    MoTa     NVARCHAR(250) NULL,
    CONSTRAINT PK_LOAISANPHAM      PRIMARY KEY (MaLoai),
    CONSTRAINT UQ_LOAISANPHAM_Ten  UNIQUE (TenLoai)
);
GO

/* ----------------------------------------------------------------------------
   5. BẢNG SANPHAM - Thông tin hàng hóa và tồn kho
   ---------------------------------------------------------------------------- */
CREATE TABLE dbo.SANPHAM (
    MaSP           VARCHAR(15)    NOT NULL,
    TenSP          NVARCHAR(150)  NOT NULL,
    DonViTinh      NVARCHAR(30)   NOT NULL,
    GiaNhap        DECIMAL(15, 0) NOT NULL,
    GiaBan         DECIMAL(15, 0) NOT NULL,
    SoLuongTon     INT            NOT NULL CONSTRAINT DF_SP_Ton       DEFAULT (0),
    MucTonToiThieu INT            NOT NULL CONSTRAINT DF_SP_TonMin    DEFAULT (10),
    TrangThai      NVARCHAR(30)   NOT NULL CONSTRAINT DF_SP_TrangThai DEFAULT (N'Đang kinh doanh'),
    MaLoai         VARCHAR(15)    NOT NULL,
    CONSTRAINT PK_SANPHAM              PRIMARY KEY (MaSP),
    CONSTRAINT FK_SANPHAM_LOAISANPHAM  FOREIGN KEY (MaLoai) REFERENCES dbo.LOAISANPHAM(MaLoai),
    CONSTRAINT CK_SANPHAM_Gia          CHECK (GiaNhap > 0 AND GiaBan >= GiaNhap),
    CONSTRAINT CK_SANPHAM_Ton          CHECK (SoLuongTon >= 0 AND MucTonToiThieu >= 0),
    CONSTRAINT CK_SANPHAM_TrangThai    CHECK (TrangThai IN (N'Đang kinh doanh', N'Ngừng kinh doanh'))
);
GO

/* ----------------------------------------------------------------------------
   6. BẢNG HOADON - Hóa đơn bán hàng
   ---------------------------------------------------------------------------- */
CREATE TABLE dbo.HOADON (
    MaHD       VARCHAR(20)    NOT NULL,
    NgayLap    DATETIME2      NOT NULL CONSTRAINT DF_HD_NgayLap   DEFAULT (SYSDATETIME()),
    TongTien   DECIMAL(15, 0) NOT NULL CONSTRAINT DF_HD_TongTien  DEFAULT (0),
    TrangThai  NVARCHAR(30)   NOT NULL CONSTRAINT DF_HD_TrangThai DEFAULT (N'Đã thanh toán'),
    GhiChu     NVARCHAR(250)  NULL,
    MaNV       VARCHAR(15)    NOT NULL,
    MaKH       VARCHAR(15)    NULL,
    CONSTRAINT PK_HOADON            PRIMARY KEY (MaHD),
    CONSTRAINT FK_HOADON_NHANVIEN   FOREIGN KEY (MaNV) REFERENCES dbo.NHANVIEN(MaNV),
    CONSTRAINT FK_HOADON_KHACHHANG  FOREIGN KEY (MaKH) REFERENCES dbo.KHACHHANG(MaKH),
    CONSTRAINT CK_HOADON_TongTien   CHECK (TongTien >= 0),
    CONSTRAINT CK_HOADON_TrangThai  CHECK (TrangThai IN (N'Đã thanh toán', N'Đã hủy'))
);
GO

/* ----------------------------------------------------------------------------
   7. BẢNG CHITIETHOADON - Chi tiết sản phẩm trên từng hóa đơn bán hàng
   ---------------------------------------------------------------------------- */
CREATE TABLE dbo.CHITIETHOADON (
    MaHD       VARCHAR(20)    NOT NULL,
    MaSP       VARCHAR(15)    NOT NULL,
    SoLuong    INT            NOT NULL,
    DonGiaBan  DECIMAL(15, 0) NOT NULL,
    ThanhTien  AS (CAST(SoLuong AS DECIMAL(15, 0)) * DonGiaBan) PERSISTED,
    CONSTRAINT PK_CHITIETHOADON         PRIMARY KEY (MaHD, MaSP),
    CONSTRAINT FK_CTHD_HOADON           FOREIGN KEY (MaHD) REFERENCES dbo.HOADON(MaHD) ON DELETE NO ACTION,
    CONSTRAINT FK_CTHD_SANPHAM          FOREIGN KEY (MaSP) REFERENCES dbo.SANPHAM(MaSP),
    CONSTRAINT CK_CTHD_SoLuong          CHECK (SoLuong > 0),
    CONSTRAINT CK_CTHD_DonGiaBan        CHECK (DonGiaBan > 0)
);
GO

/* ----------------------------------------------------------------------------
   8. BẢNG NHACUNGCAP - Thông tin nhà cung cấp hàng hóa
   ---------------------------------------------------------------------------- */
CREATE TABLE dbo.NHACUNGCAP (
    MaNCC        VARCHAR(15)   NOT NULL,
    TenNCC       NVARCHAR(150) NOT NULL,
    SoDienThoai  VARCHAR(15)   NOT NULL,
    Email        VARCHAR(100)  NULL,
    DiaChi       NVARCHAR(250) NOT NULL,
    TrangThai    NVARCHAR(30)  NOT NULL CONSTRAINT DF_NCC_TrangThai DEFAULT (N'Đang hợp tác'),
    CONSTRAINT PK_NHACUNGCAP           PRIMARY KEY (MaNCC),
    CONSTRAINT UQ_NHACUNGCAP_SDT       UNIQUE (SoDienThoai),
    CONSTRAINT CK_NHACUNGCAP_TrangThai CHECK (TrangThai IN (N'Đang hợp tác', N'Tạm ngưng'))
);
GO

/* ----------------------------------------------------------------------------
   9. BẢNG PHIEUNHAP - Phiếu nhập hàng từ nhà cung cấp
   ---------------------------------------------------------------------------- */
CREATE TABLE dbo.PHIEUNHAP (
    MaPN       VARCHAR(20)    NOT NULL,
    NgayNhap   DATETIME2      NOT NULL CONSTRAINT DF_PN_NgayNhap  DEFAULT (SYSDATETIME()),
    TongTien   DECIMAL(15, 0) NOT NULL CONSTRAINT DF_PN_TongTien  DEFAULT (0),
    TrangThai  NVARCHAR(30)   NOT NULL CONSTRAINT DF_PN_TrangThai DEFAULT (N'Đã xác nhận'),
    GhiChu     NVARCHAR(250)  NULL,
    MaNV       VARCHAR(15)    NOT NULL,
    MaNCC      VARCHAR(15)    NOT NULL,
    CONSTRAINT PK_PHIEUNHAP             PRIMARY KEY (MaPN),
    CONSTRAINT FK_PHIEUNHAP_NHANVIEN    FOREIGN KEY (MaNV)  REFERENCES dbo.NHANVIEN(MaNV),
    CONSTRAINT FK_PHIEUNHAP_NHACUNGCAP  FOREIGN KEY (MaNCC) REFERENCES dbo.NHACUNGCAP(MaNCC),
    CONSTRAINT CK_PHIEUNHAP_TongTien    CHECK (TongTien >= 0),
    CONSTRAINT CK_PHIEUNHAP_TrangThai   CHECK (TrangThai IN (N'Đã xác nhận', N'Đã hủy'))
);
GO

/* ----------------------------------------------------------------------------
   10. BẢNG CHITIETPHIEUNHAP - Chi tiết sản phẩm trên từng phiếu nhập kho
   ---------------------------------------------------------------------------- */
CREATE TABLE dbo.CHITIETPHIEUNHAP (
    MaPN        VARCHAR(20)    NOT NULL,
    MaSP        VARCHAR(15)    NOT NULL,
    SoLuongNhap INT            NOT NULL,
    DonGiaNhap  DECIMAL(15, 0) NOT NULL,
    ThanhTien   AS (CAST(SoLuongNhap AS DECIMAL(15, 0)) * DonGiaNhap) PERSISTED,
    CONSTRAINT PK_CHITIETPHIEUNHAP  PRIMARY KEY (MaPN, MaSP),
    CONSTRAINT FK_CTPN_PHIEUNHAP    FOREIGN KEY (MaPN) REFERENCES dbo.PHIEUNHAP(MaPN) ON DELETE NO ACTION,
    CONSTRAINT FK_CTPN_SANPHAM      FOREIGN KEY (MaSP) REFERENCES dbo.SANPHAM(MaSP),
    CONSTRAINT CK_CTPN_SoLuongNhap  CHECK (SoLuongNhap > 0),
    CONSTRAINT CK_CTPN_DonGiaNhap   CHECK (DonGiaNhap > 0)
);
GO

/* ============================================================================
   TRIGGER ĐẢM BẢO QUY TẮC NGHIỆP VỤ TỒN KHO, TỔNG TIỀN VÀ HỦY CHỨNG TỪ
   ============================================================================ */

/* Trigger 1: Khi lập chi tiết hóa đơn -> Kiểm tra đủ tồn, trừ tồn & tính TongTien */
CREATE TRIGGER dbo.TR_CTHD_Insert_CapNhatTonKho
ON dbo.CHITIETHOADON
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM (SELECT MaSP, SUM(SoLuong) AS TongBan FROM inserted GROUP BY MaSP) agg
        JOIN dbo.SANPHAM sp ON sp.MaSP = agg.MaSP
        WHERE sp.SoLuongTon < agg.TongBan
    )
    BEGIN
        RAISERROR (N'Số lượng tồn kho không đủ để xuất bán sản phẩm!', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END

    UPDATE sp
    SET sp.SoLuongTon = sp.SoLuongTon - agg.TongBan
    FROM dbo.SANPHAM sp
    JOIN (SELECT MaSP, SUM(SoLuong) AS TongBan FROM inserted GROUP BY MaSP) agg
      ON agg.MaSP = sp.MaSP;

    UPDATE hd
    SET hd.TongTien = ISNULL((SELECT SUM(ThanhTien) FROM dbo.CHITIETHOADON WHERE MaHD = hd.MaHD), 0)
    FROM dbo.HOADON hd
    WHERE hd.MaHD IN (SELECT DISTINCT MaHD FROM inserted);
END;
GO

/* Trigger 2: Khi lập chi tiết phiếu nhập -> Cộng tồn kho & tính TongTien phiếu nhập */
CREATE TRIGGER dbo.TR_CTPN_Insert_CapNhatTonKho
ON dbo.CHITIETPHIEUNHAP
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE sp
    SET sp.SoLuongTon = sp.SoLuongTon + agg.TongNhap
    FROM dbo.SANPHAM sp
    JOIN (SELECT MaSP, SUM(SoLuongNhap) AS TongNhap FROM inserted GROUP BY MaSP) agg
      ON agg.MaSP = sp.MaSP;

    UPDATE pn
    SET pn.TongTien = ISNULL((SELECT SUM(ThanhTien) FROM dbo.CHITIETPHIEUNHAP WHERE MaPN = pn.MaPN), 0)
    FROM dbo.PHIEUNHAP pn
    WHERE pn.MaPN IN (SELECT DISTINCT MaPN FROM inserted);
END;
GO

/* Trigger 3: Khi hủy hóa đơn ('Đã thanh toán' -> 'Đã hủy') -> Tự động hoàn lại tồn kho */
CREATE TRIGGER dbo.TR_HOADON_Update_HuyHoanTonKho
ON dbo.HOADON
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT UPDATE(TrangThai) RETURN;

    /* Chặn khôi phục lại hóa đơn đã hủy để tránh sai lệch tồn kho */
    IF EXISTS (
        SELECT 1 FROM deleted d JOIN inserted i ON i.MaHD = d.MaHD
        WHERE d.TrangThai = N'Đã hủy' AND i.TrangThai <> N'Đã hủy'
    )
    BEGIN
        RAISERROR (N'Không được phép mở lại hóa đơn đã hủy!', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END

    UPDATE sp
    SET sp.SoLuongTon = sp.SoLuongTon + agg.TongHoan
    FROM dbo.SANPHAM sp
    JOIN (
        SELECT ct.MaSP, SUM(ct.SoLuong) AS TongHoan
        FROM inserted i
        JOIN deleted d ON d.MaHD = i.MaHD
        JOIN dbo.CHITIETHOADON ct ON ct.MaHD = i.MaHD
        WHERE d.TrangThai = N'Đã thanh toán' AND i.TrangThai = N'Đã hủy'
        GROUP BY ct.MaSP
    ) agg ON agg.MaSP = sp.MaSP;
END;
GO

/* Trigger 4: Khi hủy phiếu nhập ('Đã xác nhận' -> 'Đã hủy') -> Trừ lại tồn kho, chặn tồn âm */
CREATE TRIGGER dbo.TR_PHIEUNHAP_Update_HuyTruTonKho
ON dbo.PHIEUNHAP
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT UPDATE(TrangThai) RETURN;

    IF EXISTS (
        SELECT 1 FROM deleted d JOIN inserted i ON i.MaPN = d.MaPN
        WHERE d.TrangThai = N'Đã hủy' AND i.TrangThai <> N'Đã hủy'
    )
    BEGIN
        RAISERROR (N'Không được phép mở lại phiếu nhập đã hủy!', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END

    /* Kiểm tra không để SoLuongTon bị âm nếu hàng nhập đã được xuất bán một phần */
    IF EXISTS (
        SELECT 1
        FROM (
            SELECT ct.MaSP, SUM(ct.SoLuongNhap) AS TongTru
            FROM inserted i
            JOIN deleted d ON d.MaPN = i.MaPN
            JOIN dbo.CHITIETPHIEUNHAP ct ON ct.MaPN = i.MaPN
            WHERE d.TrangThai = N'Đã xác nhận' AND i.TrangThai = N'Đã hủy'
            GROUP BY ct.MaSP
        ) agg
        JOIN dbo.SANPHAM sp ON sp.MaSP = agg.MaSP
        WHERE sp.SoLuongTon < agg.TongTru
    )
    BEGIN
        RAISERROR (N'Không thể hủy phiếu nhập vì tồn kho hiện tại nhỏ hơn số lượng đã nhập (tránh tồn âm)!', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END

    UPDATE sp
    SET sp.SoLuongTon = sp.SoLuongTon - agg.TongTru
    FROM dbo.SANPHAM sp
    JOIN (
        SELECT ct.MaSP, SUM(ct.SoLuongNhap) AS TongTru
        FROM inserted i
        JOIN deleted d ON d.MaPN = i.MaPN
        JOIN dbo.CHITIETPHIEUNHAP ct ON ct.MaPN = i.MaPN
        WHERE d.TrangThai = N'Đã xác nhận' AND i.TrangThai = N'Đã hủy'
        GROUP BY ct.MaSP
    ) agg ON agg.MaSP = sp.MaSP;
END;
GO

/* Trigger 5: Chặn DELETE vật lý trên HOADON để tránh sai lệch tồn kho & doanh thu */
CREATE TRIGGER dbo.TR_HOADON_PreventDelete
ON dbo.HOADON
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;
    RAISERROR (N'Không được phép xóa vật lý hóa đơn! Hãy chuyển TrangThai sang Đã hủy để hoàn tồn kho.', 16, 1);
    ROLLBACK TRANSACTION;
END;
GO

/* Trigger 6: Chặn DELETE vật lý trên PHIEUNHAP để tránh sai lệch tồn kho */
CREATE TRIGGER dbo.TR_PHIEUNHAP_PreventDelete
ON dbo.PHIEUNHAP
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;
    RAISERROR (N'Không được phép xóa vật lý phiếu nhập! Hãy chuyển TrangThai sang Đã hủy để trừ tồn kho.', 16, 1);
    ROLLBACK TRANSACTION;
END;
GO

/* Trigger 7: Chặn UPDATE/DELETE dòng chi tiết trên hóa đơn đã thanh toán hoặc đã hủy */
CREATE TRIGGER dbo.TR_CTHD_PreventUpdateDelete
ON dbo.CHITIETHOADON
AFTER UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM dbo.HOADON hd
        WHERE hd.MaHD IN (SELECT MaHD FROM deleted UNION SELECT MaHD FROM inserted)
          AND hd.TrangThai IN (N'Đã thanh toán', N'Đã hủy')
    )
    BEGIN
        RAISERROR (N'Không được sửa hoặc xóa chi tiết hóa đơn đã thanh toán/đã hủy nhằm bảo toàn tồn kho!', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

/* Trigger 8: Chặn UPDATE/DELETE dòng chi tiết trên phiếu nhập đã xác nhận hoặc đã hủy */
CREATE TRIGGER dbo.TR_CTPN_PreventUpdateDelete
ON dbo.CHITIETPHIEUNHAP
AFTER UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM dbo.PHIEUNHAP pn
        WHERE pn.MaPN IN (SELECT MaPN FROM deleted UNION SELECT MaPN FROM inserted)
          AND pn.TrangThai IN (N'Đã xác nhận', N'Đã hủy')
    )
    BEGIN
        RAISERROR (N'Không được sửa hoặc xóa chi tiết phiếu nhập đã xác nhận/đã hủy nhằm bảo toàn tồn kho!', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

/* ============================================================================
   DỮ LIỆU MẪU MINH HỌA (TÌNH HUỐNG GIẢ ĐỊNH CỬA HÀNG MINH KHANG)
   ============================================================================ */
INSERT INTO dbo.NHANVIEN (MaNV, HoTen, GioiTinh, NgaySinh, SoDienThoai, DiaChi, ChucVu, NgayVaoLam) VALUES
('NV001', N'Nguyễn Minh Khang', N'Nam', '1992-05-14', '0901234501', N'Tân An, Long An',     N'Quản lý cửa hàng',  '2023-01-10'),
('NV002', N'Trần Thị Thu Hà',   N'Nữ',  '1998-09-20', '0901234502', N'Bến Lức, Long An',    N'Nhân viên bán hàng','2024-03-01'),
('NV003', N'Lê Hoàng Phúc',     N'Nam', '2000-11-08', '0901234503', N'Tân An, Long An',     N'Nhân viên bán hàng','2024-06-15');

INSERT INTO dbo.TAIKHOAN (MaTK, TenDangNhap, MatKhauHash, VaiTro, MaNV) VALUES
('TK001', 'ql.minhkhang', 'sha256$demo_hash_ql001', N'Quản lý',   'NV001'),
('TK002', 'nv.thuha',     'sha256$demo_hash_nv002', N'Nhân viên', 'NV002'),
('TK003', 'nv.hoangphuc', 'sha256$demo_hash_nv003', N'Nhân viên', 'NV003');

INSERT INTO dbo.LOAISANPHAM (MaLoai, TenLoai, MoTa) VALUES
('LSP01', N'Đồ dùng nhà bếp',     N'Nồi, chảo, bình giữ nhiệt, hộp thực phẩm'),
('LSP02', N'Dụng cụ vệ sinh',     N'Chổi lau nhà, nước lau sàn, nước rửa chén'),
('LSP03', N'Hóa mỹ phẩm',         N'Dầu gội, sữa tắm, bột giặt, nước xả vải'),
('LSP04', N'Thực phẩm & Đồ uống', N'Mì gói, dầu ăn, nước mắm, trà đóng chai'),
('LSP05', N'Tiện ích gia đình',   N'Ổ cắm điện, pin, móc áo, hộp đựng đồ');

INSERT INTO dbo.SANPHAM (MaSP, TenSP, DonViTinh, GiaNhap, GiaBan, SoLuongTon, MucTonToiThieu, MaLoai) VALUES
('SP001', N'Chảo chống dính Sunhouse 26cm',      N'Cái',  145000, 195000, 28, 10, 'LSP01'),
('SP002', N'Bình giữ nhiệt Inox 500ml',          N'Cái',   95000, 149000, 35, 10, 'LSP01'),
('SP003', N'Nước rửa chén Sunlight chanh 3.6kg', N'Can',   78000,  99000, 42, 15, 'LSP02'),
('SP004', N'Bộ cây lau nhà xoay 360 độ',         N'Bộ',   180000, 245000,  8, 10, 'LSP02'),
('SP005', N'Nước giặt OMO Matic túi 3.6kg',      N'Túi',  152000, 189000, 30, 12, 'LSP03'),
('SP006', N'Dầu ăn Simply đậu nành 2L',          N'Chai',  92000, 118000, 45, 15, 'LSP04'),
('SP007', N'Ổ cắm điện 6 lỗ có công tắc 3m',     N'Cái',   82000, 115000, 19, 10, 'LSP05');

INSERT INTO dbo.KHACHHANG (MaKH, HoTen, SoDienThoai, DiaChi, Email) VALUES
('KH001', N'Phạm Quốc Bảo',     '0912345601', N'Phường 2, TP. Tân An, Long An', 'quocbao@email.vn'),
('KH002', N'Nguyễn Thị Lan Anh','0912345602', N'Phường 4, TP. Tân An, Long An', 'lananh@email.vn'),
('KH003', N'Võ Văn Tấn',        '0912345603', N'Thủ Thừa, Long An',             NULL);

INSERT INTO dbo.NHACUNGCAP (MaNCC, TenNCC, SoDienThoai, Email, DiaChi) VALUES
('NCC01', N'Công ty TNHH Phân phối Gia dụng Miền Nam', '02838123401', 'kinhdoanh@giadungmn.vn', N'Quận 6, TP.HCM'),
('NCC02', N'Đại lý Tiêu dùng Nhanh Long An',           '02723812302', 'order@tieudungla.vn',    N'TP. Tân An, Long An');

INSERT INTO dbo.PHIEUNHAP (MaPN, NgayNhap, GhiChu, MaNV, MaNCC) VALUES
('PN20261201', '2026-12-20 08:30:00', N'Nhập bổ sung cuối tháng 12', 'NV001', 'NCC01');

INSERT INTO dbo.CHITIETPHIEUNHAP (MaPN, MaSP, SoLuongNhap, DonGiaNhap) VALUES
('PN20261201', 'SP001', 15, 145000),
('PN20261201', 'SP004', 10, 180000);

INSERT INTO dbo.HOADON (MaHD, NgayLap, GhiChu, MaNV, MaKH) VALUES
('HD20261201', '2026-12-23 09:45:00', N'Khách thanh toán tiền mặt', 'NV002', 'KH001');

INSERT INTO dbo.CHITIETHOADON (MaHD, MaSP, SoLuong, DonGiaBan) VALUES
('HD20261201', 'SP001', 1, 195000),
('HD20261201', 'SP003', 2,  99000);
GO
