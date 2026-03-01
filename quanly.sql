-- phpMyAdmin SQL Dump
-- Database: `qlthietbi_congtrinh`
-- Hệ thống quản lý thiết bị công trình

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

-- --------------------------------------------------------
-- Tạo database
-- --------------------------------------------------------
CREATE DATABASE IF NOT EXISTS `qlthietbi_congtrinh` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `qlthietbi_congtrinh`;

-- --------------------------------------------------------
-- Bảng vai trò người dùng
-- --------------------------------------------------------
CREATE TABLE `vaitro` (
  `MaVaiTro` int(11) NOT NULL AUTO_INCREMENT,
  `TenVaiTro` varchar(100) NOT NULL,
  `MoTa` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`MaVaiTro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `vaitro` (`MaVaiTro`, `TenVaiTro`, `MoTa`) VALUES
(1, 'Admin', 'Quản trị viên hệ thống'),
(2, 'Quản lý', 'Quản lý thiết bị và công trình'),
(3, 'Nhân viên', 'Nhân viên kỹ thuật');

-- --------------------------------------------------------
-- Bảng người dùng
-- --------------------------------------------------------
CREATE TABLE `nguoidung` (
  `MaNguoiDung` int(11) NOT NULL AUTO_INCREMENT,
  `TenDangNhap` varchar(50) NOT NULL UNIQUE,
  `MatKhau` varchar(255) NOT NULL,
  `HoTen` varchar(200) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `SoDienThoai` varchar(15) DEFAULT NULL,
  `DiaChi` varchar(500) DEFAULT NULL,
  `MaVaiTro` int(11) NOT NULL,
  `NgayTao` datetime DEFAULT CURRENT_TIMESTAMP,
  `NgayCapNhat` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `TrangThai` tinyint(1) DEFAULT 1 COMMENT '1: Hoạt động, 0: Khóa',
  PRIMARY KEY (`MaNguoiDung`),
  KEY `MaVaiTro` (`MaVaiTro`),
  CONSTRAINT `fk_nguoidung_vaitro` FOREIGN KEY (`MaVaiTro`) REFERENCES `vaitro` (`MaVaiTro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `nguoidung` (`TenDangNhap`, `MatKhau`, `HoTen`, `Email`, `SoDienThoai`, `MaVaiTro`, `TrangThai`) VALUES
('admin', MD5('admin123'), 'Quản trị viên', 'admin@qlthietbi.com', '0123456789', 1, 1),
('quanly1', MD5('123456'), 'Nguyễn Văn Quản', 'quanly@qlthietbi.com', '0987654321', 2, 1),
('nhanvien1', MD5('123456'), 'Trần Thị Nhân', 'nhanvien@qlthietbi.com', '0912345678', 3, 1);

-- --------------------------------------------------------
-- Bảng loại thiết bị
-- --------------------------------------------------------
CREATE TABLE `loaithietbi` (
  `MaLoaiTB` int(11) NOT NULL AUTO_INCREMENT,
  `TenLoaiTB` varchar(200) NOT NULL,
  `MoTa` text DEFAULT NULL,
  `TrangThai` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`MaLoaiTB`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `loaithietbi` (`TenLoaiTB`, `MoTa`) VALUES
('Máy móc xây dựng', 'Các loại máy móc phục vụ thi công xây dựng'),
('Dụng cụ cầm tay', 'Các loại dụng cụ, công cụ cầm tay'),
('Thiết bị đo lường', 'Các thiết bị đo đạc, kiểm tra'),
('Xe vận chuyển', 'Các loại xe phục vụ vận chuyển vật liệu'),
('Thiết bị an toàn', 'Thiết bị bảo hộ lao động và an toàn');

-- --------------------------------------------------------
-- Bảng nhà cung cấp
-- --------------------------------------------------------
CREATE TABLE `nhacungcap` (
  `MaNCC` int(11) NOT NULL AUTO_INCREMENT,
  `TenNCC` varchar(200) NOT NULL,
  `DiaChi` varchar(500) DEFAULT NULL,
  `SoDienThoai` varchar(15) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `NguoiLienHe` varchar(200) DEFAULT NULL,
  `GhiChu` text DEFAULT NULL,
  `TrangThai` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`MaNCC`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `nhacungcap` (`TenNCC`, `DiaChi`, `SoDienThoai`, `Email`, `NguoiLienHe`) VALUES
('Công ty TNHH Máy Xây Dựng Việt', 'Quận 1, TP.HCM', '0281234567', 'mayxd@example.com', 'Nguyễn Văn A'),
('Công ty CP Thiết Bị Công Nghiệp', 'Hà Nội', '0242345678', 'tbcn@example.com', 'Trần Văn B'),
('Nhà phân phối Bosch Việt Nam', 'Đà Nẵng', '0236345678', 'bosch@example.com', 'Lê Thị C');

-- --------------------------------------------------------
-- Bảng trạng thái thiết bị
-- --------------------------------------------------------
CREATE TABLE `trangthai_thietbi` (
  `MaTrangThai` int(11) NOT NULL AUTO_INCREMENT,
  `TenTrangThai` varchar(100) NOT NULL,
  `MauSac` varchar(20) DEFAULT '#666666',
  `MoTa` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`MaTrangThai`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `trangthai_thietbi` (`TenTrangThai`, `MauSac`, `MoTa`) VALUES
('Sẵn sàng', '#28a745', 'Thiết bị đang sẵn sàng sử dụng'),
('Đang sử dụng', '#007bff', 'Thiết bị đang được cấp phát'),
('Bảo trì', '#ffc107', 'Thiết bị đang bảo trì định kỳ'),
('Hỏng hóc', '#dc3545', 'Thiết bị bị hỏng, cần sửa chữa'),
('Thanh lý', '#6c757d', 'Thiết bị đã thanh lý');

-- --------------------------------------------------------
-- Bảng thiết bị
-- --------------------------------------------------------
CREATE TABLE `thietbi` (
  `MaThietBi` int(11) NOT NULL AUTO_INCREMENT,
  `MaLoaiTB` int(11) NOT NULL,
  `TenThietBi` varchar(200) NOT NULL,
  `MaThietBi_Code` varchar(50) UNIQUE NOT NULL COMMENT 'Mã thiết bị duy nhất',
  `Model` varchar(100) DEFAULT NULL,
  `HangSanXuat` varchar(100) DEFAULT NULL,
  `NamSanXuat` int(4) DEFAULT NULL,
  `MaNCC` int(11) DEFAULT NULL,
  `NgayMua` date DEFAULT NULL,
  `GiaTriMua` decimal(15,0) DEFAULT 0,
  `MaTrangThai` int(11) DEFAULT 1,
  `MoTa` text DEFAULT NULL,
  `HinhAnh` varchar(255) DEFAULT NULL,
  `ThoiGianBaoHanh` int(11) DEFAULT 0 COMMENT 'Số tháng',
  `NgayTao` datetime DEFAULT CURRENT_TIMESTAMP,
  `NgayCapNhat` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`MaThietBi`),
  KEY `MaLoaiTB` (`MaLoaiTB`),
  KEY `MaNCC` (`MaNCC`),
  KEY `MaTrangThai` (`MaTrangThai`),
  CONSTRAINT `fk_thietbi_loai` FOREIGN KEY (`MaLoaiTB`) REFERENCES `loaithietbi` (`MaLoaiTB`),
  CONSTRAINT `fk_thietbi_ncc` FOREIGN KEY (`MaNCC`) REFERENCES `nhacungcap` (`MaNCC`),
  CONSTRAINT `fk_thietbi_trangthai` FOREIGN KEY (`MaTrangThai`) REFERENCES `trangthai_thietbi` (`MaTrangThai`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `thietbi` (`MaLoaiTB`, `TenThietBi`, `MaThietBi_Code`, `Model`, `HangSanXuat`, `NamSanXuat`, `MaNCC`, `NgayMua`, `GiaTriMua`, `MaTrangThai`, `MoTa`) VALUES
(1, 'Máy trộn bê tông', 'MTB-001', 'CM-500', 'Tота', 2023, 1, '2023-01-15', 50000000, 1, 'Máy trộn bê tông công suất 500L'),
(1, 'Máy đầm cóc', 'MDC-001', 'PC-70', 'Mikasa', 2022, 1, '2022-06-20', 8000000, 2, 'Máy đầm cóc động cơ xăng'),
(2, 'Máy khoan búa', 'MKB-001', 'GBH 2-26 DRE', 'Bosch', 2023, 3, '2023-03-10', 3500000, 1, 'Máy khoan búa điện 800W'),
(3, 'Máy thủy bình', 'MTB-002', 'AL-32', 'Sokkia', 2021, 2, '2021-11-05', 12000000, 1, 'Máy thủy bình tự động độ phóng đại 32X'),
(4, 'Xe ben 5 tấn', 'XB-001', 'QD5T', 'Hyundai', 2020, 1, '2020-05-12', 450000000, 2, 'Xe ben tải trọng 5 tấn');

-- --------------------------------------------------------
-- Bảng công trình
-- --------------------------------------------------------
CREATE TABLE `congtrinh` (
  `MaCongTrinh` int(11) NOT NULL AUTO_INCREMENT,
  `TenCongTrinh` varchar(200) NOT NULL,
  `MaCongTrinh_Code` varchar(50) UNIQUE NOT NULL,
  `DiaDiem` varchar(500) DEFAULT NULL,
  `ChuDauTu` varchar(200) DEFAULT NULL,
  `NguoiQuanLy` int(11) DEFAULT NULL COMMENT 'Mã người dùng quản lý',
  `NgayKhoiCong` date DEFAULT NULL,
  `NgayHoanThanh` date DEFAULT NULL,
  `NgayKetThuc` date DEFAULT NULL,
  `TrangThai` tinyint(1) DEFAULT 1 COMMENT '0: Đã kết thúc, 1: Đang thi công, 2: Tạm dừng',
  `GiaTriHopDong` decimal(15,0) DEFAULT 0,
  `MoTa` text DEFAULT NULL,
  `NgayTao` datetime DEFAULT CURRENT_TIMESTAMP,
  `NgayCapNhat` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`MaCongTrinh`),
  KEY `NguoiQuanLy` (`NguoiQuanLy`),
  CONSTRAINT `fk_congtrinh_nguoiquanly` FOREIGN KEY (`NguoiQuanLy`) REFERENCES `nguoidung` (`MaNguoiDung`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `congtrinh` (`TenCongTrinh`, `MaCongTrinh_Code`, `DiaDiem`, `ChuDauTu`, `NguoiQuanLy`, `NgayKhoiCong`, `NgayHoanThanh`, `TrangThai`, `GiaTriHopDong`, `MoTa`) VALUES
('Xây dựng nhà máy thép Hòa Phát 2', 'CT-2023-001', 'Quảng Ngãi', 'Tập đoàn Hòa Phát', 2, '2023-01-10', '2024-12-31', 1, 5000000000, 'Dự án xây dựng nhà máy sản xuất thép quy mô lớn'),
('Cầu Mỹ Thuận 2', 'CT-2023-002', 'Vĩnh Long - Tiền Giang', 'Bộ GTVT', 2, '2023-05-20', '2025-05-20', 1, 3500000000, 'Xây dựng cầu vượt sông Tiền'),
('Khu đô thị Green City', 'CT-2022-015', 'Bình Dương', 'Công ty TNHH Đầu tư Xanh', 2, '2022-08-01', '2023-12-31', 0, 2000000000, 'Khu đô thị hiện đại 50ha');

-- --------------------------------------------------------
-- Bảng cấp phát thiết bị
-- --------------------------------------------------------
CREATE TABLE `capphattb` (
  `MaCapPhat` int(11) NOT NULL AUTO_INCREMENT,
  `MaThietBi` int(11) NOT NULL,
  `MaCongTrinh` int(11) NOT NULL,
  `NgayCapPhat` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `NgayDuKienTra` date DEFAULT NULL,
  `NgayTraThucTe` datetime DEFAULT NULL,
  `NguoiCapPhat` int(11) DEFAULT NULL COMMENT 'Mã người dùng cấp phát',
  `NguoiNhan` varchar(200) DEFAULT NULL,
  `TinhTrangCapPhat` varchar(100) DEFAULT 'Tốt',
  `TinhTrangTra` varchar(100) DEFAULT NULL,
  `GhiChu` text DEFAULT NULL,
  `TrangThai` tinyint(1) DEFAULT 1 COMMENT '0: Đã trả, 1: Đang sử dụng',
  PRIMARY KEY (`MaCapPhat`),
  KEY `MaThietBi` (`MaThietBi`),
  KEY `MaCongTrinh` (`MaCongTrinh`),
  KEY `NguoiCapPhat` (`NguoiCapPhat`),
  CONSTRAINT `fk_capphat_thietbi` FOREIGN KEY (`MaThietBi`) REFERENCES `thietbi` (`MaThietBi`),
  CONSTRAINT `fk_capphat_congtrinh` FOREIGN KEY (`MaCongTrinh`) REFERENCES `congtrinh` (`MaCongTrinh`),
  CONSTRAINT `fk_capphat_nguoicapphat` FOREIGN KEY (`NguoiCapPhat`) REFERENCES `nguoidung` (`MaNguoiDung`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `capphattb` (`MaThietBi`, `MaCongTrinh`, `NgayCapPhat`, `NgayDuKienTra`, `NguoiCapPhat`, `NguoiNhan`, `TinhTrangCapPhat`, `TrangThai`) VALUES
(2, 1, '2023-06-15 08:30:00', '2023-12-31', 2, 'Nguyễn Văn D', 'Tốt', 1),
(5, 2, '2023-07-01 09:00:00', '2024-06-30', 2, 'Trần Văn E', 'Tốt', 1);

-- --------------------------------------------------------
-- Bảng bảo trì thiết bị
-- --------------------------------------------------------
CREATE TABLE `baotri` (
  `MaBaoTri` int(11) NOT NULL AUTO_INCREMENT,
  `MaThietBi` int(11) NOT NULL,
  `LoaiBaoTri` varchar(100) NOT NULL COMMENT 'Định kỳ/Đột xuất',
  `NgayBaoTri` datetime NOT NULL,
  `NgayHoanThanh` datetime DEFAULT NULL,
  `NguoiThucHien` int(11) DEFAULT NULL,
  `NoiDung` text DEFAULT NULL,
  `ChiPhi` decimal(15,0) DEFAULT 0,
  `TrangThai` tinyint(1) DEFAULT 1 COMMENT '0: Hoàn thành, 1: Đang thực hiện, 2: Hủy',
  `GhiChu` text DEFAULT NULL,
  `NgayTao` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`MaBaoTri`),
  KEY `MaThietBi` (`MaThietBi`),
  KEY `NguoiThucHien` (`NguoiThucHien`),
  CONSTRAINT `fk_baotri_thietbi` FOREIGN KEY (`MaThietBi`) REFERENCES `thietbi` (`MaThietBi`),
  CONSTRAINT `fk_baotri_nguoithuchien` FOREIGN KEY (`NguoiThucHien`) REFERENCES `nguoidung` (`MaNguoiDung`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `baotri` (`MaThietBi`, `LoaiBaoTri`, `NgayBaoTri`, `NgayHoanThanh`, `NguoiThucHien`, `NoiDung`, `ChiPhi`, `TrangThai`) VALUES
(1, 'Định kỳ', '2023-06-01 08:00:00', '2023-06-01 16:00:00', 3, 'Bảo dưỡng định kỳ: thay dầu, kiểm tra hệ thống điện', 500000, 0),
(3, 'Đột xuất', '2023-08-15 10:00:00', NULL, 3, 'Sửa chữa động cơ bị hỏng', 2000000, 1);

-- --------------------------------------------------------
-- Bảng lịch sử thiết bị
-- --------------------------------------------------------
CREATE TABLE `lichsu_thietbi` (
  `MaLichSu` int(11) NOT NULL AUTO_INCREMENT,
  `MaThietBi` int(11) NOT NULL,
  `NgayGhiNhan` datetime DEFAULT CURRENT_TIMESTAMP,
  `HanhDong` varchar(200) NOT NULL COMMENT 'Thêm mới, Cấp phát, Thu hồi, Bảo trì, Sửa chữa...',
  `NoiDung` text DEFAULT NULL,
  `NguoiThucHien` int(11) DEFAULT NULL,
  PRIMARY KEY (`MaLichSu`),
  KEY `MaThietBi` (`MaThietBi`),
  KEY `NguoiThucHien` (`NguoiThucHien`),
  CONSTRAINT `fk_lichsu_thietbi` FOREIGN KEY (`MaThietBi`) REFERENCES `thietbi` (`MaThietBi`),
  CONSTRAINT `fk_lichsu_nguoithuchien` FOREIGN KEY (`NguoiThucHien`) REFERENCES `nguoidung` (`MaNguoiDung`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Bảng thông báo
-- --------------------------------------------------------
CREATE TABLE `thongbao` (
  `MaThongBao` int(11) NOT NULL AUTO_INCREMENT,
  `TieuDe` varchar(200) NOT NULL,
  `NoiDung` text NOT NULL,
  `LoaiThongBao` varchar(50) DEFAULT 'Chung' COMMENT 'Chung, Bảo trì, Cấp phát...',
  `MucDo` tinyint(1) DEFAULT 1 COMMENT '1: Thấp, 2: Trung bình, 3: Cao',
  `NgayTao` datetime DEFAULT CURRENT_TIMESTAMP,
  `TrangThai` tinyint(1) DEFAULT 1 COMMENT '0: Đã xem, 1: Chưa xem',
  PRIMARY KEY (`MaThongBao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `thongbao` (`TieuDe`, `NoiDung`, `LoaiThongBao`, `MucDo`) VALUES
('Bảo trì định kỳ máy trộn bê tông', 'Máy trộn bê tông MTB-001 sắp đến hạn bảo trì định kỳ vào ngày 01/12/2023', 'Bảo trì', 2),
('Thiết bị mới được nhập kho', 'Đã nhập kho 5 máy khoan Bosch mới ngày 15/11/2023', 'Chung', 1);

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;