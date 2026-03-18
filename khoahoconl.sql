-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1:3306
-- Thời gian đã tạo: Th12 12, 2025 lúc 05:33 PM
-- Phiên bản máy phục vụ: 9.1.0
-- Phiên bản PHP: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `khoahoconl`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `khoahoc`
--

DROP TABLE IF EXISTS `khoahoc`;
CREATE TABLE IF NOT EXISTS `khoahoc` (
  `id_khoahoc` int NOT NULL AUTO_INCREMENT,
  `name_khoahoc` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_khoahoc`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `khoahoc`
--

INSERT INTO `khoahoc` (`id_khoahoc`, `name_khoahoc`) VALUES
(1, 'Khóa học cơ bản'),
(2, 'Khóa học Pro'),
(3, 'Khóa học nâng cao');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lienhe`
--

DROP TABLE IF EXISTS `lienhe`;
CREATE TABLE IF NOT EXISTS `lienhe` (
  `id_lienhe` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_lienhe`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `pay`
--

DROP TABLE IF EXISTS `pay`;
CREATE TABLE IF NOT EXISTS `pay` (
  `id_pay` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `stk_ng_h` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `img_ng_h` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `img_momo` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `sdt_momo` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_pay`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `pay`
--

INSERT INTO `pay` (`id_pay`, `name`, `stk_ng_h`, `img_ng_h`, `img_momo`, `sdt_momo`) VALUES
(1, 'Nguyễn Văn A', '4400495595', 'qr_nh.jpeg', 'momo.png', '0386868601');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_kh`
--

DROP TABLE IF EXISTS `product_kh`;
CREATE TABLE IF NOT EXISTS `product_kh` (
  `id_product` int NOT NULL AUTO_INCREMENT,
  `name_product` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `price_product` float NOT NULL,
  `img` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `level` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `total_lessons` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `time_cource` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `FK_id_khoahoc` int NOT NULL,
  `content` text COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_product`),
  KEY `FK_id_khoahoc` (`FK_id_khoahoc`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `product_kh`
--

INSERT INTO `product_kh` (`id_product`, `name_product`, `price_product`, `img`, `level`, `total_lessons`, `time_cource`, `FK_id_khoahoc`, `content`) VALUES
(1, 'HTML CSS Pro', 1299000, 'kh1.png', 'Trình độ Pro', '12', 'Thời lượng 05 giờ 26 phút', 2, 'Để có cái nhìn tổng quan về ngành IT - Lập trình web các bạn nên xem các videos tại khóa này trước nhé.'),
(2, 'Ngôn ngữ tiền xử lý Sass', 299000, 'kh2.png', 'Trình độ Pro', '11', 'Thời lượng 05 giờ 30 phút', 2, 'Để có cái nhìn tổng quan về ngành IT - Lập trình web các bạn nên xem các videos tại khóa này trước nhé.'),
(4, 'JavaScript Pro', 2399000, 'kh3.png', 'Trình độ Pro', '7', 'Thời lượng 10 giờ 26 phút', 2, 'Để có cái nhìn tổng quan về ngành IT - Lập trình web các bạn nên xem các videos tại khóa này trước nhé.'),
(5, 'NextJS Pro', 690000, 'kh4.png', 'Trình độ Pro', '9', 'Thời lượng 07 giờ 30 phút', 2, 'Để có cái nhìn tổng quan về ngành IT - Lập trình web các bạn nên xem các videos tại khóa này trước nhé.'),
(7, 'Kiến Thức Nhập Môn IT', 599000, 'kh5.png', 'Trình độ Cơ Bản', '7', 'Thời lượng 03 giờ 10 phút', 1, 'Để có cái nhìn tổng quan về ngành IT - Lập trình web các bạn nên xem các videos tại khóa này trước nhé.'),
(8, 'Lập trình C++ cơ bản, nâng cao', 1200000, 'kh6.png', 'Trình độ Cơ Bản', '16', 'Thời lượng 15 giờ 26 phút', 1, 'Khóa học lập trình C++ từ cơ bản tới nâng cao dành cho người mới bắt đầu. Mục tiêu của khóa học này nhằm giúp các bạn nắm được các khái niệm căn cơ của lập trình, giúp các bạn có nền tảng vững chắc để chinh phục con đường trở thành một lập trình viên.'),
(9, 'Responsive Với Grid System', 990000, 'kh7.png', 'Trình độ Cơ Bản', '9', 'Thời lượng 10 giờ 10 phút', 1, 'Trong khóa này chúng ta sẽ học về cách xây dựng giao diện web responsive với Grid System, tương tự Bootstrap 4.'),
(11, 'HTML CSS từ Zero đến Hero', 599000, 'kh8.png', 'Trình độ Cơ Bản', '8', 'Thời lượng 07 giờ 30 phút', 1, 'Trong khóa này chúng ta sẽ cùng nhau xây dựng giao diện 2 trang web là The Band & Shopee.'),
(17, 'Lập trình di động', 1450000, 'lap-trinh-mobile.jpg', 'Trình độ Cơ Bản', '8', 'Thời lượng 10 giờ 37 phút', 1, ' Lập trình di động cơ bản cho học viên');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `register_cource`
--

DROP TABLE IF EXISTS `register_cource`;
CREATE TABLE IF NOT EXISTS `register_cource` (
  `id_register_coure` int NOT NULL AUTO_INCREMENT,
  `name_kh` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `name_khoahoc` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `price` float NOT NULL,
  `date` date NOT NULL,
  `id_user` int NOT NULL,
  `id_product` int NOT NULL,
  `id_khoahocc` int NOT NULL,
  PRIMARY KEY (`id_register_coure`),
  KEY `FK_id_user` (`id_user`),
  KEY `FK_id_product` (`id_product`),
  KEY `FKK_id_khoahoc` (`id_khoahocc`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `register_cource`
--

INSERT INTO `register_cource` (`id_register_coure`, `name_kh`, `email`, `phone`, `name_khoahoc`, `price`, `date`, `id_user`, `id_product`, `id_khoahocc`) VALUES
(40, 'Võ Phúc Tường', 'tuongvo1005@gmail.com', '0382629578', 'HTML CSS Pro', 1299000, '2025-12-12', 7, 1, 2);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user`
--

DROP TABLE IF EXISTS `user`;
CREATE TABLE IF NOT EXISTS `user` (
  `id_user` int NOT NULL AUTO_INCREMENT,
  `user_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `pass` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `gender` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `role` bit(1) NOT NULL DEFAULT b'0',
  PRIMARY KEY (`id_user`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `user`
--

INSERT INTO `user` (`id_user`, `user_name`, `pass`, `name`, `email`, `gender`, `phone`, `role`) VALUES
(1, 'admin', '123', 'Admin', 'admin123@gmail.com', 'Nam', '030396866', b'1'),
(7, 'tuongvo', 'tuongvo123456', 'Võ Phúc Tường', 'tuongvo1005@gmail.com', 'Nam', '0382629578', b'0');

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `product_kh`
--
ALTER TABLE `product_kh`
  ADD CONSTRAINT `FK_id_khoahoc` FOREIGN KEY (`FK_id_khoahoc`) REFERENCES `khoahoc` (`id_khoahoc`);

--
-- Các ràng buộc cho bảng `register_cource`
--
ALTER TABLE `register_cource`
  ADD CONSTRAINT `FK_id_product` FOREIGN KEY (`id_product`) REFERENCES `product_kh` (`id_product`),
  ADD CONSTRAINT `FK_id_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id_user`),
  ADD CONSTRAINT `FKK_id_khoahoc` FOREIGN KEY (`id_khoahocc`) REFERENCES `khoahoc` (`id_khoahoc`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
