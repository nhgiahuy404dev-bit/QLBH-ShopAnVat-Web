-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost
-- Thời gian đã tạo: Th10 17, 2025 lúc 02:23 AM
-- Phiên bản máy phục vụ: 5.7.25
-- Phiên bản PHP: 7.1.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `cuahangdoanvat`
--

DELIMITER $$
--
-- Thủ tục
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `GenerateDanhGia` ()  BEGIN
    DECLARE i INT DEFAULT 1; -- Lặp qua các sản phẩm
    DECLARE j INT; -- Lặp qua số lượng đánh giá mỗi sản phẩm
    DECLARE user_id INT; -- MaNguoiDung ngẫu nhiên
    DECLARE rating INT; -- DiemDanhGia
    DECLARE comment TEXT; -- BinhLuan
    DECLARE review_date DATETIME; -- NgayDanhGia
    DECLARE max_reviews INT DEFAULT 40; -- Số đánh giá mỗi sản phẩm
    DECLARE product_count INT DEFAULT 39; -- Tổng số sản phẩm (MaSanPham từ 1 đến 39)
    DECLARE user_pool INT DEFAULT 633; -- Số người dùng khả dụng (634 - 2 + 1)

    -- Xóa dữ liệu cũ trong bảng danh_gia để tránh xung đột
    TRUNCATE TABLE danh_gia;

    -- Thiết lập lại AUTO_INCREMENT
    ALTER TABLE danh_gia AUTO_INCREMENT = 1;

    -- Lặp qua từng sản phẩm
    WHILE i <= product_count DO
        SET j = 1;
        -- Tạo danh sách người dùng đã sử dụng cho sản phẩm này
        CREATE TEMPORARY TABLE IF NOT EXISTS used_users (MaNguoiDung INT);
        TRUNCATE TABLE used_users;

        -- Tạo 40 đánh giá cho sản phẩm i
        WHILE j <= max_reviews DO
            -- Chọn MaNguoiDung ngẫu nhiên, đảm bảo không trùng
            SET user_id = FLOOR(2 + RAND() * (user_pool - 1)); -- Từ 2 đến 634
            WHILE user_id IN (SELECT MaNguoiDung FROM used_users) DO
                SET user_id = FLOOR(2 + RAND() * (user_pool - 1));
            END WHILE;

            -- Thêm user_id vào danh sách đã sử dụng
            INSERT INTO used_users (MaNguoiDung) VALUES (user_id);

            -- Tạo DiemDanhGia ngẫu nhiên theo phân bố
            SET rating = CASE
                WHEN RAND() < 0.1 THEN 1 -- 10% điểm 1
                WHEN RAND() < 0.2 THEN 2 -- 10% điểm 2
                WHEN RAND() < 0.4 THEN 3 -- 20% điểm 3
                WHEN RAND() < 0.7 THEN 4 -- 30% điểm 4
                ELSE 5 -- 30% điểm 5
            END;

            -- Tạo BinhLuan dựa trên MaSanPham và DiemDanhGia
            SET comment = CASE
                WHEN i IN (1, 2, 3, 4, 5, 31, 32, 33, 34) THEN -- Snack Mặn
                    CASE rating
                        WHEN 1 THEN 'Snack này hơi nhạt, không hợp khẩu vị mình.'
                        WHEN 2 THEN 'Vị tạm ổn nhưng hơi khô, cần cải thiện.'
                        WHEN 3 THEN 'Snack giòn, vị cũng được, nhưng không đặc biệt.'
                        WHEN 4 THEN 'Ngon, vị đậm đà, ăn là ghiền!'
                        WHEN 5 THEN 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!'
                    END
                WHEN i IN (6, 7, 8, 9) THEN -- Snack Ngọt
                    CASE rating
                        WHEN 1 THEN 'Quá ngọt, ăn nhanh ngán.'
                        WHEN 2 THEN 'Vị ngọt gắt, không tự nhiên lắm.'
                        WHEN 3 THEN 'Ngọt vừa phải, nhưng hơi béo quá.'
                        WHEN 4 THEN 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.'
                        WHEN 5 THEN 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!'
                    END
                WHEN i IN (10, 11, 12, 13, 14, 36) THEN -- Kẹo và Socola
                    CASE rating
                        WHEN 1 THEN 'Kẹo hơi cứng, vị không rõ.'
                        WHEN 2 THEN 'Vị kẹo bình thường, không ấn tượng.'
                        WHEN 3 THEN 'Kẹo ngon, nhưng bao bì cần đẹp hơn.'
                        WHEN 4 THEN 'Kẹo mềm, vị đậm, rất thích!'
                        WHEN 5 THEN 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!'
                    END
                WHEN i IN (15, 16, 17, 18, 19, 35) THEN -- Bánh Quy và Bánh Ngọt
                    CASE rating
                        WHEN 1 THEN 'Bánh hơi khô, không thơm lắm.'
                        WHEN 2 THEN 'Bánh tạm ổn, nhưng vị hơi nhạt.'
                        WHEN 3 THEN 'Bánh giòn, ăn được, nhưng chưa nổi bật.'
                        WHEN 4 THEN 'Bánh ngon, thơm béo, rất hợp khẩu vị.'
                        WHEN 5 THEN 'Bánh tuyệt vời, giòn tan, vị béo ngậy!'
                    END
                WHEN i IN (20, 21, 22, 23, 37) THEN -- Bánh Tráng
                    CASE rating
                        WHEN 1 THEN 'Bánh tráng hơi dai, vị không đậm.'
                        WHEN 2 THEN 'Bánh tráng bình thường, cần thêm gia vị.'
                        WHEN 3 THEN 'Bánh tráng giòn, vị ổn, ăn vui miệng.'
                        WHEN 4 THEN 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!'
                        WHEN 5 THEN 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!'
                    END
                WHEN i IN (24, 25, 26, 27, 38) THEN -- Trái Cây Sấy Khô
                    CASE rating
                        WHEN 1 THEN 'Trái cây sấy hơi cứng, không ngọt tự nhiên.'
                        WHEN 2 THEN 'Vị bình thường, cần cải thiện độ dẻo.'
                        WHEN 3 THEN 'Trái cây sấy ngon, nhưng hơi ngọt quá.'
                        WHEN 4 THEN 'Ngon, ngọt thanh, dẻo mềm, rất thích!'
                        WHEN 5 THEN 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!'
                    END
                WHEN i IN (28, 29, 30, 39) THEN -- Các Loại Hạt
                    CASE rating
                        WHEN 1 THEN 'Hạt hơi cũ, không giòn.'
                        WHEN 2 THEN 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.'
                        WHEN 3 THEN 'Hạt giòn, vị ổn, ăn được.'
                        WHEN 4 THEN 'Hạt ngon, béo bùi, rất chất lượng!'
                        WHEN 5 THEN 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!'
                    END
            END;

            -- Tạo NgayDanhGia ngẫu nhiên từ 1/4/2025 đến 20/5/2025
            SET review_date = FROM_UNIXTIME(UNIX_TIMESTAMP('2025-04-01 00:00:00') + 
                FLOOR(RAND() * (UNIX_TIMESTAMP('2025-05-20 23:59:59') - UNIX_TIMESTAMP('2025-04-01 00:00:00'))));

            -- Chèn đánh giá vào bảng danh_gia
            INSERT INTO danh_gia (MaSanPham, MaNguoiDung, DiemDanhGia, BinhLuan, NgayDanhGia)
            VALUES (i, user_id, rating, comment, review_date);

            SET j = j + 1;
        END WHILE;

        -- Xóa bảng tạm sau khi xử lý xong sản phẩm
        DROP TEMPORARY TABLE used_users;

        SET i = i + 1;
    END WHILE;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `GenerateNguoiDung` ()  BEGIN
    DECLARE i INT DEFAULT 4;
    DECLARE sdt VARCHAR(11);
    DECLARE diachi VARCHAR(20);

    WHILE i <= 616 DO
        SET sdt = CONCAT('0901234', LPAD(i, 3, '0'));

        CASE
            WHEN MOD(i, 3) = 0 THEN SET diachi = 'HCM';
            WHEN MOD(i, 3) = 1 THEN SET diachi = 'Ha Noi';
            ELSE SET diachi = 'Da Nang';
        END CASE;

        INSERT INTO nguoidung (MaNguoiDung, TenDangNhap, MatKhau, HoTen, DiaChi, SoDienThoai, VaiTro, NgayTao)
        VALUES (
            i,
            CONCAT('khach', i),
            CONCAT('$2y$10$fakehash', i),
            CONCAT('Khach Hang ', i),
            diachi,
            sdt,
            'KhachHang',
            '2025-03-01 08:00:00'
        );
        SET i = i + 1;
    END WHILE;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `GenerateNguoiDungNew` ()  BEGIN
    DECLARE i INT DEFAULT 4;
    DECLARE sdt VARCHAR(11);
    DECLARE diachi VARCHAR(20);

    WHILE i <= 616 DO
        SET sdt = CONCAT('0901234', LPAD(i, 3, '0'));

        CASE
            WHEN MOD(i, 3) = 0 THEN SET diachi = 'HCM';
            WHEN MOD(i, 3) = 1 THEN SET diachi = 'Ha Noi';
            ELSE SET diachi = 'Da Nang';
        END CASE;

        INSERT INTO nguoidung (MaNguoiDung, TenDangNhap, MatKhau, HoTen, DiaChi, SoDienThoai, VaiTro, NgayTao)
        VALUES (
            i,
            CONCAT('khach', i),
            CONCAT('$2y$10$fakehash', i),
            CONCAT('Khach Hang ', i),
            diachi,
            sdt,
            'KhachHang',
            '2025-03-01 08:00:00'
        );
        SET i = i + 1;
    END WHILE;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `danh_gia`
--

CREATE TABLE `danh_gia` (
  `MaDanhGia` int(11) NOT NULL,
  `MaSanPham` int(11) NOT NULL,
  `MaNguoiDung` int(11) NOT NULL,
  `MaHoaDon` int(11) DEFAULT NULL,
  `DiemDanhGia` int(1) NOT NULL,
  `BinhLuan` text,
  `NgayDanhGia` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `danh_gia`
--

INSERT INTO `danh_gia` (`MaDanhGia`, `MaSanPham`, `MaNguoiDung`, `MaHoaDon`, `DiemDanhGia`, `BinhLuan`, `NgayDanhGia`) VALUES
(1, 1, 489, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-24 20:28:07'),
(2, 1, 217, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-28 20:18:15'),
(3, 1, 87, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-05-02 13:11:34'),
(4, 1, 85, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-19 21:46:31'),
(5, 1, 144, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-07 02:37:15'),
(6, 1, 419, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-16 13:11:45'),
(7, 1, 199, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-12 11:18:43'),
(8, 1, 397, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-12 14:42:56'),
(9, 1, 32, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-01 20:37:10'),
(10, 1, 364, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-23 03:29:08'),
(11, 1, 206, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-02 07:58:13'),
(12, 1, 510, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-10 14:49:51'),
(13, 1, 601, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-15 10:48:32'),
(14, 1, 512, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-03 00:09:42'),
(15, 1, 484, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-20 02:11:50'),
(16, 1, 605, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-28 20:36:27'),
(17, 1, 532, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-03 04:28:46'),
(18, 1, 44, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-15 07:41:01'),
(19, 1, 425, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-15 14:04:44'),
(20, 1, 62, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-05 21:58:15'),
(21, 1, 483, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-10 19:34:10'),
(22, 1, 363, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-06 04:05:36'),
(23, 1, 408, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-19 02:56:10'),
(24, 1, 89, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-25 00:32:43'),
(25, 1, 382, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-28 13:44:16'),
(26, 1, 378, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-02 06:11:48'),
(27, 1, 277, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-06 18:12:23'),
(28, 1, 80, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-10 18:27:00'),
(29, 1, 611, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-16 06:21:00'),
(30, 1, 476, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-05-17 20:58:04'),
(31, 1, 36, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-05 09:03:10'),
(32, 1, 183, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-29 05:24:34'),
(33, 1, 486, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-17 11:39:53'),
(34, 1, 82, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-25 04:12:15'),
(35, 1, 627, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-11 07:19:32'),
(36, 1, 348, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-06 13:03:41'),
(37, 1, 11, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-16 22:49:45'),
(38, 1, 270, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-01 19:27:06'),
(39, 1, 205, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-18 22:16:14'),
(40, 1, 401, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-10 23:55:43'),
(41, 2, 421, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-13 11:15:56'),
(42, 2, 403, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-12 20:17:01'),
(43, 2, 506, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-03 23:54:17'),
(44, 2, 149, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-03 13:41:13'),
(45, 2, 514, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-05 22:03:02'),
(46, 2, 158, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-01 18:15:04'),
(47, 2, 595, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-07 10:26:51'),
(48, 2, 21, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-04 20:08:06'),
(49, 2, 599, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-01 18:09:47'),
(50, 2, 122, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-05 08:53:18'),
(51, 2, 53, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-13 09:02:17'),
(52, 2, 152, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-04 11:40:55'),
(53, 2, 216, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-10 05:34:50'),
(54, 2, 505, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-28 20:53:03'),
(55, 2, 455, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-05 14:34:06'),
(56, 2, 174, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-23 21:55:44'),
(57, 2, 310, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-05-13 12:06:38'),
(58, 2, 41, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-09 07:59:52'),
(59, 2, 252, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-27 10:56:30'),
(60, 2, 343, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-08 11:44:35'),
(61, 2, 351, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-17 20:03:09'),
(62, 2, 385, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-09 14:50:41'),
(63, 2, 522, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-01 03:47:12'),
(64, 2, 545, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-19 08:52:16'),
(65, 2, 168, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-09 16:30:39'),
(66, 2, 338, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-06 13:32:27'),
(67, 2, 151, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-15 20:31:50'),
(68, 2, 126, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-13 06:38:55'),
(69, 2, 410, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-07 05:58:30'),
(70, 2, 133, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-05 23:51:21'),
(71, 2, 295, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-17 10:47:07'),
(72, 2, 450, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-28 05:45:17'),
(73, 2, 511, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-23 02:26:33'),
(74, 2, 320, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-01 02:38:03'),
(75, 2, 195, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-05 08:07:38'),
(76, 2, 176, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-04 01:53:13'),
(77, 2, 476, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-05 03:39:06'),
(78, 2, 5, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-16 08:44:42'),
(79, 2, 262, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-06 11:29:14'),
(80, 2, 24, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-08 20:25:40'),
(81, 3, 230, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-03 22:22:57'),
(82, 3, 588, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-17 21:04:20'),
(83, 3, 457, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-26 05:32:02'),
(84, 3, 2, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-12 09:13:22'),
(85, 3, 199, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-02 15:16:39'),
(86, 3, 516, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-22 04:34:30'),
(87, 3, 463, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-23 07:04:27'),
(88, 3, 456, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-15 18:50:52'),
(89, 3, 50, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-12 18:59:48'),
(90, 3, 538, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-27 10:03:48'),
(91, 3, 124, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-05 21:18:03'),
(92, 3, 323, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-05 20:59:43'),
(93, 3, 465, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-13 16:20:11'),
(94, 3, 316, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-29 10:07:06'),
(95, 3, 247, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-22 11:28:21'),
(96, 3, 39, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-05-14 05:15:28'),
(97, 3, 189, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-12 11:11:42'),
(98, 3, 542, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-05 20:42:43'),
(99, 3, 531, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-05-19 03:52:19'),
(100, 3, 337, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-29 03:20:44'),
(101, 3, 582, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-05 19:11:45'),
(102, 3, 167, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-17 07:20:49'),
(103, 3, 357, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-02 08:47:01'),
(104, 3, 609, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-02 09:16:47'),
(105, 3, 507, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-29 05:37:03'),
(106, 3, 175, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-12 09:05:15'),
(107, 3, 109, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-19 12:18:05'),
(108, 3, 299, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-07 14:05:51'),
(109, 3, 517, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-19 19:40:25'),
(110, 3, 555, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-15 08:04:31'),
(111, 3, 210, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-10 17:41:49'),
(112, 3, 222, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-23 03:22:01'),
(113, 3, 600, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-04 18:57:46'),
(114, 3, 76, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-12 21:41:35'),
(115, 3, 416, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-29 21:39:32'),
(116, 3, 496, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-19 11:51:33'),
(117, 3, 330, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-06 13:51:24'),
(118, 3, 318, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-13 12:56:30'),
(119, 3, 470, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-11 02:17:50'),
(120, 3, 87, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-22 15:20:22'),
(121, 4, 579, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-16 04:42:39'),
(122, 4, 536, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-13 09:35:26'),
(123, 4, 80, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-23 04:03:42'),
(124, 4, 110, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-20 16:21:04'),
(125, 4, 397, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-08 08:52:10'),
(126, 4, 45, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-14 01:43:36'),
(127, 4, 376, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-04 18:19:17'),
(128, 4, 6, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-03 00:26:32'),
(129, 4, 107, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-28 11:45:28'),
(130, 4, 367, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-16 01:29:36'),
(131, 4, 157, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-15 18:51:53'),
(132, 4, 321, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-02 21:50:51'),
(133, 4, 494, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-04 22:11:45'),
(134, 4, 533, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-15 08:39:22'),
(135, 4, 390, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-09 17:02:21'),
(136, 4, 173, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-18 21:27:05'),
(137, 4, 435, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-24 19:00:39'),
(138, 4, 306, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-07 21:30:35'),
(139, 4, 510, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-11 11:22:02'),
(140, 4, 14, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-14 20:14:05'),
(141, 4, 10, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-20 10:32:39'),
(142, 4, 334, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-21 08:47:18'),
(143, 4, 35, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-03 02:26:09'),
(144, 4, 59, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-02 21:32:00'),
(145, 4, 540, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-26 00:08:33'),
(146, 4, 590, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-24 15:26:08'),
(147, 4, 153, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-27 20:54:05'),
(148, 4, 105, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-29 19:27:48'),
(149, 4, 497, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-20 00:24:31'),
(150, 4, 575, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-28 13:07:54'),
(151, 4, 150, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-29 05:01:53'),
(152, 4, 106, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-24 12:36:11'),
(153, 4, 525, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-05 03:23:30'),
(154, 4, 561, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-08 10:06:47'),
(155, 4, 283, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-09 18:06:40'),
(156, 4, 547, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-27 17:17:09'),
(157, 4, 343, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-02 16:32:40'),
(158, 4, 61, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-01 23:47:10'),
(159, 4, 593, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-12 08:42:34'),
(160, 4, 42, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-07 03:44:35'),
(161, 5, 374, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-12 02:25:06'),
(162, 5, 495, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-02 08:46:15'),
(163, 5, 127, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-03 18:47:54'),
(164, 5, 43, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-28 06:17:33'),
(165, 5, 74, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-07 22:42:32'),
(166, 5, 407, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-13 20:39:43'),
(167, 5, 90, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-26 12:33:50'),
(168, 5, 36, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-27 14:29:20'),
(169, 5, 172, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-21 12:39:19'),
(170, 5, 215, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-23 06:13:47'),
(171, 5, 2, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-15 22:32:07'),
(172, 5, 403, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-06 12:58:19'),
(173, 5, 219, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-12 17:39:48'),
(174, 5, 628, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-28 23:00:30'),
(175, 5, 597, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-18 04:34:18'),
(176, 5, 391, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-21 08:31:48'),
(177, 5, 559, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-14 16:15:25'),
(178, 5, 555, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-28 20:20:19'),
(179, 5, 181, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-04 01:46:53'),
(180, 5, 304, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-13 01:18:27'),
(181, 5, 97, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-05-06 18:38:33'),
(182, 5, 302, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-18 19:01:32'),
(183, 5, 519, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-05-04 06:33:08'),
(184, 5, 163, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-03 13:22:11'),
(185, 5, 212, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-30 03:52:08'),
(186, 5, 466, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-14 17:11:18'),
(187, 5, 292, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-30 02:38:25'),
(188, 5, 573, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-24 17:24:20'),
(189, 5, 566, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-28 08:07:47'),
(190, 5, 379, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-04 08:33:17'),
(191, 5, 267, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-01 03:08:40'),
(192, 5, 73, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-15 15:36:53'),
(193, 5, 130, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-10 11:10:39'),
(194, 5, 196, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-09 18:29:10'),
(195, 5, 349, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-16 23:16:04'),
(196, 5, 258, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-11 10:29:14'),
(197, 5, 429, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-20 13:11:43'),
(198, 5, 565, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-12 20:36:53'),
(199, 5, 186, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-02 08:24:12'),
(200, 5, 470, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-13 23:14:22'),
(201, 6, 452, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-13 17:50:19'),
(202, 6, 285, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-05-09 09:36:51'),
(203, 6, 457, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-04-10 21:57:27'),
(204, 6, 167, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-26 23:03:09'),
(205, 6, 359, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-18 13:08:37'),
(206, 6, 322, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-03 05:41:27'),
(207, 6, 358, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-18 23:25:48'),
(208, 6, 439, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-13 21:45:28'),
(209, 6, 260, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-10 00:29:21'),
(210, 6, 349, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-03 18:00:50'),
(211, 6, 103, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-16 03:57:33'),
(212, 6, 148, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-06 02:00:55'),
(213, 6, 577, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-04-08 15:33:33'),
(214, 6, 329, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-05 15:43:19'),
(215, 6, 113, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-17 21:05:52'),
(216, 6, 474, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-13 07:38:53'),
(217, 6, 17, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-29 10:10:46'),
(218, 6, 511, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-03 04:33:55'),
(219, 6, 42, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-08 00:03:31'),
(220, 6, 184, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-01 22:33:30'),
(221, 6, 405, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-30 01:49:19'),
(222, 6, 508, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-26 10:00:53'),
(223, 6, 18, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-04-02 18:33:19'),
(224, 6, 130, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-04-24 03:50:51'),
(225, 6, 487, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-18 03:00:08'),
(226, 6, 416, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-02 14:06:29'),
(227, 6, 542, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-04-19 02:09:29'),
(228, 6, 235, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-10 08:49:02'),
(229, 6, 269, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-22 01:38:59'),
(230, 6, 368, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-11 03:08:32'),
(231, 6, 61, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-26 04:07:40'),
(232, 6, 298, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-05 02:17:10'),
(233, 6, 384, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-08 18:54:56'),
(234, 6, 301, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-05-10 14:55:17'),
(235, 6, 417, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-10 09:24:07'),
(236, 6, 238, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-25 18:11:36'),
(237, 6, 23, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-05-20 15:20:24'),
(238, 6, 512, 112, 1, 'Quá ngọt, ăn nhanh ngán.', '2025-05-14 03:33:58'),
(239, 6, 93, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-16 10:49:09'),
(240, 6, 119, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-06 06:19:43'),
(241, 7, 577, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-12 18:43:23'),
(242, 7, 389, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-20 11:44:52'),
(243, 7, 507, 112, 1, 'Quá ngọt, ăn nhanh ngán.', '2025-05-08 14:40:00'),
(244, 7, 425, 112, 1, 'Quá ngọt, ăn nhanh ngán.', '2025-04-23 16:09:47'),
(245, 7, 627, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-24 21:19:29'),
(246, 7, 103, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-22 03:31:20'),
(247, 7, 354, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-11 06:17:40'),
(248, 7, 415, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-05-15 08:36:32'),
(249, 7, 345, 112, 1, 'Quá ngọt, ăn nhanh ngán.', '2025-05-04 02:04:33'),
(250, 7, 85, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-16 11:31:40'),
(251, 7, 628, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-11 15:37:01'),
(252, 7, 330, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-09 03:53:59'),
(253, 7, 418, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-05-12 20:01:23'),
(254, 7, 21, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-05-09 00:08:14'),
(255, 7, 242, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-04-22 04:05:31'),
(256, 7, 327, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-12 20:37:57'),
(257, 7, 465, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-09 09:34:38'),
(258, 7, 208, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-05 17:04:08'),
(259, 7, 40, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-04-05 10:43:09'),
(260, 7, 113, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-14 21:22:31'),
(261, 7, 461, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-09 11:02:31'),
(262, 7, 430, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-19 20:30:55'),
(263, 7, 146, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-06 01:20:01'),
(264, 7, 486, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-06 05:55:11'),
(265, 7, 50, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-05-06 01:17:33'),
(266, 7, 132, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-19 11:56:09'),
(267, 7, 477, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-06 05:20:57'),
(268, 7, 306, 112, 1, 'Quá ngọt, ăn nhanh ngán.', '2025-04-02 11:32:50'),
(269, 7, 547, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-04 11:43:53'),
(270, 7, 101, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-04-11 06:30:57'),
(271, 7, 546, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-02 04:13:13'),
(272, 7, 249, 112, 1, 'Quá ngọt, ăn nhanh ngán.', '2025-04-14 22:41:43'),
(273, 7, 78, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-20 17:33:27'),
(274, 7, 454, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-16 06:57:45'),
(275, 7, 288, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-05 13:50:46'),
(276, 7, 235, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-10 21:38:45'),
(277, 7, 617, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-05-09 23:08:27'),
(278, 7, 196, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-05-11 11:18:38'),
(279, 7, 361, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-30 18:11:07'),
(280, 7, 190, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-02 05:17:07'),
(281, 8, 495, 112, 1, 'Quá ngọt, ăn nhanh ngán.', '2025-05-11 12:42:00'),
(282, 8, 609, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-07 17:53:39'),
(283, 8, 207, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-05-18 22:16:51'),
(284, 8, 268, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-12 11:49:28'),
(285, 8, 293, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-13 20:20:41'),
(286, 8, 63, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-05-04 10:29:38'),
(287, 8, 16, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-02 12:25:38'),
(288, 8, 88, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-14 12:41:14'),
(289, 8, 125, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-04-20 21:06:17'),
(290, 8, 149, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-05-14 15:18:40'),
(291, 8, 565, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-08 14:38:36'),
(292, 8, 194, 112, 1, 'Quá ngọt, ăn nhanh ngán.', '2025-04-22 11:40:22'),
(293, 8, 597, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-02 14:01:03'),
(294, 8, 568, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-16 07:42:58'),
(295, 8, 213, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-09 06:16:48'),
(296, 8, 234, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-10 05:54:49'),
(297, 8, 400, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-07 13:48:40'),
(298, 8, 216, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-17 19:03:48'),
(299, 8, 82, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-04 04:43:43'),
(300, 8, 114, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-28 13:54:15'),
(301, 8, 322, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-17 02:07:30'),
(302, 8, 538, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-23 15:11:39'),
(303, 8, 124, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-02 01:57:02'),
(304, 8, 431, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-13 08:16:31'),
(305, 8, 137, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-22 01:01:08'),
(306, 8, 65, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-08 13:30:39'),
(307, 8, 324, 112, 1, 'Quá ngọt, ăn nhanh ngán.', '2025-05-19 05:38:10'),
(308, 8, 334, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-13 21:22:29'),
(309, 8, 10, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-08 01:18:24'),
(310, 8, 531, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-23 21:28:06'),
(311, 8, 284, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-06 04:51:54'),
(312, 8, 596, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-27 08:38:19'),
(313, 8, 136, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-15 05:42:31'),
(314, 8, 211, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-05-05 02:42:43'),
(315, 8, 228, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-04-19 17:05:53'),
(316, 8, 214, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-06 01:54:03'),
(317, 8, 389, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-05-10 11:41:37'),
(318, 8, 170, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-09 18:08:24'),
(319, 8, 423, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-02 00:43:03'),
(320, 8, 517, 112, 1, 'Quá ngọt, ăn nhanh ngán.', '2025-05-03 00:44:52'),
(321, 9, 96, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-04-11 01:49:23'),
(322, 9, 329, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-05-12 09:48:45'),
(323, 9, 551, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-06 06:48:04'),
(324, 9, 34, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-02 14:58:36'),
(325, 9, 271, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-04 04:38:54'),
(326, 9, 16, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-14 06:51:18'),
(327, 9, 418, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-13 11:25:48'),
(328, 9, 401, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-02 08:21:05'),
(329, 9, 389, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-22 18:44:58'),
(330, 9, 600, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-14 04:41:27'),
(331, 9, 173, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-04 20:33:42'),
(332, 9, 256, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-03 07:51:47'),
(333, 9, 499, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-17 01:49:47'),
(334, 9, 75, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-07 20:51:33'),
(335, 9, 545, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-04-29 00:44:11'),
(336, 9, 429, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-13 14:48:18'),
(337, 9, 320, 112, 5, 'Tuyệt vời, ngọt thanh, mềm mịn, ăn hoài không chán!', '2025-04-08 03:58:11'),
(338, 9, 513, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-05 00:43:52'),
(339, 9, 149, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-04 18:56:20'),
(340, 9, 302, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-09 16:30:31'),
(341, 9, 98, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-14 20:09:17'),
(342, 9, 196, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-03 13:10:41'),
(343, 9, 67, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-03 08:38:18'),
(344, 9, 523, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-14 10:15:29'),
(345, 9, 227, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-02 23:53:29'),
(346, 9, 326, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-22 10:19:20'),
(347, 9, 200, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-21 17:42:41'),
(348, 9, 497, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-05 10:37:48'),
(349, 9, 239, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-13 01:58:07'),
(350, 9, 301, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-20 01:49:13'),
(351, 9, 428, 112, 2, 'Vị ngọt gắt, không tự nhiên lắm.', '2025-04-14 11:44:06'),
(352, 9, 14, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-02 01:22:11'),
(353, 9, 9, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-05 01:01:49'),
(354, 9, 331, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-04-26 02:46:06'),
(355, 9, 455, 112, 1, 'Quá ngọt, ăn nhanh ngán.', '2025-04-13 09:31:53'),
(356, 9, 633, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-08 21:36:29'),
(357, 9, 135, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-05-19 02:17:19'),
(358, 9, 238, 112, 4, 'Ngọt dịu, thơm ngon, rất hợp khi uống trà.', '2025-04-04 21:55:00'),
(359, 9, 351, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-05 02:21:43'),
(360, 9, 275, 112, 3, 'Ngọt vừa phải, nhưng hơi béo quá.', '2025-05-15 06:35:50'),
(361, 10, 601, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-04-29 17:55:46'),
(362, 10, 395, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-14 00:31:51'),
(363, 10, 28, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-09 01:48:35'),
(364, 10, 496, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-06 17:12:17'),
(365, 10, 170, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-11 18:04:41'),
(366, 10, 381, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-27 22:23:48'),
(367, 10, 491, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-24 10:32:26'),
(368, 10, 74, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-29 01:29:16'),
(369, 10, 482, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-16 17:32:00'),
(370, 10, 51, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-08 07:25:02'),
(371, 10, 425, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-01 03:48:43'),
(372, 10, 536, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-05 23:20:20'),
(373, 10, 5, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-20 10:15:39'),
(374, 10, 452, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-04 17:50:41'),
(375, 10, 157, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-09 22:32:02'),
(376, 10, 535, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-08 09:56:36'),
(377, 10, 329, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-23 16:06:48'),
(378, 10, 463, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-07 08:27:26'),
(379, 10, 275, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-05 20:04:14'),
(380, 10, 105, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-30 22:20:43'),
(381, 10, 330, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-06 19:42:52'),
(382, 10, 220, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-04 03:38:34'),
(383, 10, 133, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-08 10:22:49'),
(384, 10, 71, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-13 14:02:38'),
(385, 10, 623, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-18 00:47:23'),
(386, 10, 106, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-26 08:37:19'),
(387, 10, 561, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-13 21:58:36'),
(388, 10, 214, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-01 20:27:32'),
(389, 10, 79, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-06 19:43:27'),
(390, 10, 539, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-09 22:27:43'),
(391, 10, 305, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-05-14 18:35:35'),
(392, 10, 121, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-07 03:38:21'),
(393, 10, 363, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-09 05:51:32'),
(394, 10, 614, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-16 05:44:43'),
(395, 10, 16, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-25 19:07:04'),
(396, 10, 194, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-04-14 15:15:05'),
(397, 10, 160, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-09 07:22:18'),
(398, 10, 181, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-07 23:46:48'),
(399, 10, 215, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-08 23:58:03'),
(400, 10, 449, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-06 19:36:45'),
(401, 11, 28, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-18 09:48:19'),
(402, 11, 114, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-17 20:37:31'),
(403, 11, 56, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-19 22:21:13'),
(404, 11, 78, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-29 06:05:57'),
(405, 11, 519, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-30 18:59:59'),
(406, 11, 542, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-11 16:40:32'),
(407, 11, 488, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-02 05:23:14'),
(408, 11, 456, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-25 00:39:49'),
(409, 11, 43, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-07 22:06:01'),
(410, 11, 274, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-05 20:41:33'),
(411, 11, 426, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-04-16 21:45:46'),
(412, 11, 248, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-09 03:58:07'),
(413, 11, 275, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-19 00:46:24'),
(414, 11, 363, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-24 15:54:59'),
(415, 11, 563, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-04-22 18:26:03'),
(416, 11, 76, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-21 14:56:13'),
(417, 11, 576, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-28 03:03:54'),
(418, 11, 63, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-20 20:31:51'),
(419, 11, 543, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-07 16:07:58'),
(420, 11, 108, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-05 00:36:43'),
(421, 11, 598, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-11 08:14:50'),
(422, 11, 38, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-12 09:44:31'),
(423, 11, 407, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-19 06:30:49'),
(424, 11, 610, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-09 16:41:04'),
(425, 11, 464, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-12 23:59:58'),
(426, 11, 47, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-10 15:17:14'),
(427, 11, 547, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-13 10:50:44'),
(428, 11, 615, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-20 04:45:10'),
(429, 11, 276, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-05-11 06:31:06'),
(430, 11, 609, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-09 08:38:40'),
(431, 11, 402, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-15 15:17:23'),
(432, 11, 84, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-09 04:01:10'),
(433, 11, 430, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-04-21 17:49:32'),
(434, 11, 510, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-14 23:02:37'),
(435, 11, 131, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-01 18:11:46'),
(436, 11, 578, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-03 21:13:37'),
(437, 11, 83, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-03 04:20:45'),
(438, 11, 538, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-11 00:27:57'),
(439, 11, 579, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-30 23:50:11'),
(440, 11, 441, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-10 19:00:05'),
(441, 12, 610, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-04 08:13:32'),
(442, 12, 62, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-01 10:28:02'),
(443, 12, 497, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-04-07 16:42:48'),
(444, 12, 240, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-05 01:11:18'),
(445, 12, 437, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-17 15:56:46'),
(446, 12, 573, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-03 16:46:24'),
(447, 12, 133, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-12 09:51:17'),
(448, 12, 287, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-25 20:17:44'),
(449, 12, 558, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-09 14:34:57'),
(450, 12, 499, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-12 11:40:38'),
(451, 12, 376, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-29 18:49:57'),
(452, 12, 64, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-17 11:07:04'),
(453, 12, 305, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-03 13:44:02'),
(454, 12, 596, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-22 19:49:25'),
(455, 12, 621, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-14 00:43:55'),
(456, 12, 183, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-19 05:46:53'),
(457, 12, 463, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-08 12:54:07'),
(458, 12, 265, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-14 01:07:36'),
(459, 12, 582, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-04-16 01:25:14'),
(460, 12, 299, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-11 20:25:00'),
(461, 12, 251, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-11 11:47:24'),
(462, 12, 184, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-18 08:02:37'),
(463, 12, 633, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-11 20:23:39'),
(464, 12, 93, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-26 07:43:08'),
(465, 12, 57, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-12 14:37:24'),
(466, 12, 231, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-07 07:20:04'),
(467, 12, 169, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-16 12:43:34'),
(468, 12, 489, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-09 07:29:43'),
(469, 12, 543, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-29 08:14:54'),
(470, 12, 616, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-10 09:49:18'),
(471, 12, 607, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-19 12:31:01'),
(472, 12, 464, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-09 11:09:17'),
(473, 12, 254, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-16 07:20:42'),
(474, 12, 275, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-26 21:06:14'),
(475, 12, 525, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-05 09:54:33'),
(476, 12, 433, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-16 11:00:34'),
(477, 12, 232, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-04-19 14:04:17'),
(478, 12, 368, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-30 15:49:38'),
(479, 12, 124, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-04 23:28:31'),
(480, 12, 289, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-07 05:42:00'),
(481, 13, 449, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-20 07:07:02'),
(482, 13, 198, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-05 15:11:54'),
(483, 13, 185, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-27 04:33:28'),
(484, 13, 372, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-08 20:21:27'),
(485, 13, 406, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-14 06:33:19'),
(486, 13, 398, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-06 14:41:16'),
(487, 13, 128, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-15 14:24:42'),
(488, 13, 204, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-19 18:10:32'),
(489, 13, 173, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-22 21:33:31'),
(490, 13, 27, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-23 09:41:42'),
(491, 13, 395, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-12 18:13:12'),
(492, 13, 114, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-29 10:44:02'),
(493, 13, 523, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-16 11:52:56'),
(494, 13, 264, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-24 21:23:04'),
(495, 13, 55, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-17 14:05:34'),
(496, 13, 298, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-30 03:14:19'),
(497, 13, 329, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-15 12:29:18'),
(498, 13, 159, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-18 04:16:15'),
(499, 13, 200, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-11 03:48:40'),
(500, 13, 609, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-19 03:33:49'),
(501, 13, 304, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-13 01:43:06'),
(502, 13, 2, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-13 16:45:32'),
(503, 13, 519, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-18 22:50:19'),
(504, 13, 146, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-20 04:48:12'),
(505, 13, 500, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-18 23:38:09'),
(506, 13, 442, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-13 21:20:46'),
(507, 13, 614, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-16 11:08:09'),
(508, 13, 463, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-19 04:32:00'),
(509, 13, 514, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-02 20:56:44'),
(510, 13, 46, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-13 09:12:55'),
(511, 13, 494, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-12 07:08:32'),
(512, 13, 516, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-15 15:42:50'),
(513, 13, 241, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-05-17 21:22:56'),
(514, 13, 409, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-17 14:53:55'),
(515, 13, 208, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-03 18:20:10'),
(516, 13, 445, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-17 20:36:44'),
(517, 13, 368, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-07 13:21:24'),
(518, 13, 599, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-01 11:09:07'),
(519, 13, 225, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-13 04:02:21'),
(520, 13, 110, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-03 22:37:33'),
(521, 14, 575, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-04 17:33:36'),
(522, 14, 105, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-06 12:23:15'),
(523, 14, 289, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-10 12:55:54'),
(524, 14, 524, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-10 08:22:02'),
(525, 14, 553, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-04-20 16:26:10'),
(526, 14, 609, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-03 10:39:45'),
(527, 14, 109, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-27 12:03:29'),
(528, 14, 214, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-04-23 17:25:42'),
(529, 14, 630, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-22 16:06:54'),
(530, 14, 11, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-09 00:23:16'),
(531, 14, 365, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-08 14:31:59'),
(532, 14, 281, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-21 06:25:42'),
(533, 14, 627, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-07 22:36:26'),
(534, 14, 618, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-20 13:09:41'),
(535, 14, 62, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-24 13:06:49'),
(536, 14, 152, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-30 06:04:23'),
(537, 14, 235, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-04-19 03:27:23'),
(538, 14, 337, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-16 06:35:18'),
(539, 14, 338, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-11 00:21:24'),
(540, 14, 394, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-12 07:58:24'),
(541, 14, 419, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-13 16:15:26'),
(542, 14, 525, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-08 09:05:10'),
(543, 14, 451, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-03 20:02:14'),
(544, 14, 284, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-05-20 23:56:18'),
(545, 14, 503, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-11 08:15:45'),
(546, 14, 608, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-17 15:45:49'),
(547, 14, 571, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-14 06:31:53'),
(548, 14, 181, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-13 07:20:48'),
(549, 14, 56, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-15 17:22:05'),
(550, 14, 566, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-02 17:24:14'),
(551, 14, 222, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-12 16:25:41'),
(552, 14, 455, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-24 12:12:24'),
(553, 14, 317, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-05-17 06:44:44'),
(554, 14, 238, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-04-18 18:05:05'),
(555, 14, 310, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-27 03:52:35'),
(556, 14, 132, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-07 21:06:53'),
(557, 14, 292, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-09 07:05:17'),
(558, 14, 175, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-13 05:49:55'),
(559, 14, 596, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-30 00:52:25'),
(560, 14, 541, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-08 19:20:11'),
(561, 15, 369, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-11 09:45:53'),
(562, 15, 75, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-14 08:29:03'),
(563, 15, 246, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-18 13:39:10'),
(564, 15, 137, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-04-22 20:49:07'),
(565, 15, 89, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-14 02:18:43'),
(566, 15, 160, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-01 21:55:28'),
(567, 15, 566, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-17 03:10:26'),
(568, 15, 381, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-04 02:21:47'),
(569, 15, 534, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-09 15:52:22'),
(570, 15, 165, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-30 05:45:09'),
(571, 15, 391, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-09 01:04:22'),
(572, 15, 376, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-06 23:41:10'),
(573, 15, 590, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-09 11:35:52'),
(574, 15, 50, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-05 22:45:48'),
(575, 15, 40, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-05-13 04:28:16'),
(576, 15, 130, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-15 16:18:04'),
(577, 15, 564, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-11 22:27:11'),
(578, 15, 339, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-04-23 16:49:00'),
(579, 15, 152, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-01 18:55:50'),
(580, 15, 498, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-27 09:34:13'),
(581, 15, 345, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-11 21:20:04'),
(582, 15, 605, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-02 07:37:37'),
(583, 15, 506, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-04 09:32:45'),
(584, 15, 545, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-05-15 13:21:47'),
(585, 15, 111, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-22 09:19:16'),
(586, 15, 528, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-05-19 20:29:47'),
(587, 15, 442, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-05-06 12:44:08'),
(588, 15, 85, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-13 23:25:32'),
(589, 15, 196, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-30 23:06:08'),
(590, 15, 562, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-07 18:58:29'),
(591, 15, 115, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-14 23:14:25');
INSERT INTO `danh_gia` (`MaDanhGia`, `MaSanPham`, `MaNguoiDung`, `MaHoaDon`, `DiemDanhGia`, `BinhLuan`, `NgayDanhGia`) VALUES
(592, 15, 9, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-03 11:40:59'),
(593, 15, 42, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-12 13:21:59'),
(594, 15, 458, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-15 15:01:22'),
(595, 15, 349, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-14 02:22:09'),
(596, 15, 262, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-14 11:23:48'),
(597, 15, 535, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-15 09:35:48'),
(598, 15, 21, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-13 04:20:56'),
(599, 15, 241, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-05 11:36:22'),
(600, 15, 23, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-02 17:04:14'),
(601, 16, 290, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-05 15:03:00'),
(602, 16, 203, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-04 02:03:14'),
(603, 16, 482, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-23 19:44:59'),
(604, 16, 481, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-26 07:21:17'),
(605, 16, 438, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-07 23:11:53'),
(606, 16, 88, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-02 09:30:12'),
(607, 16, 358, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-05-01 04:58:52'),
(608, 16, 450, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-30 12:51:24'),
(609, 16, 527, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-14 14:36:15'),
(610, 16, 157, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-11 17:47:26'),
(611, 16, 223, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-09 13:50:29'),
(612, 16, 299, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-05-08 02:39:49'),
(613, 16, 177, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-04 23:00:41'),
(614, 16, 341, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-19 17:41:45'),
(615, 16, 247, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-11 05:26:07'),
(616, 16, 269, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-05 22:32:25'),
(617, 16, 407, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-19 18:32:20'),
(618, 16, 494, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-05-16 22:59:35'),
(619, 16, 298, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-15 17:29:08'),
(620, 16, 165, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-05-08 10:14:46'),
(621, 16, 61, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-06 10:17:54'),
(622, 16, 267, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-19 21:26:43'),
(623, 16, 258, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-11 18:38:09'),
(624, 16, 225, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-12 16:31:25'),
(625, 16, 322, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-25 09:25:00'),
(626, 16, 333, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-24 02:44:04'),
(627, 16, 384, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-20 02:08:52'),
(628, 16, 155, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-11 10:09:43'),
(629, 16, 279, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-05-15 19:21:48'),
(630, 16, 465, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-16 10:42:25'),
(631, 16, 492, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-08 00:24:35'),
(632, 16, 521, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-14 07:49:41'),
(633, 16, 383, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-02 10:50:51'),
(634, 16, 309, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-30 14:00:13'),
(635, 16, 18, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-09 08:43:20'),
(636, 16, 536, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-15 23:55:13'),
(637, 16, 135, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-17 10:15:30'),
(638, 16, 102, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-15 17:39:52'),
(639, 16, 179, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-14 18:33:01'),
(640, 16, 436, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-12 05:36:44'),
(641, 17, 45, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-09 00:23:21'),
(642, 17, 213, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-06 02:48:00'),
(643, 17, 592, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-01 10:47:17'),
(644, 17, 623, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-06 05:25:12'),
(645, 17, 20, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-16 07:20:53'),
(646, 17, 182, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-30 16:58:42'),
(647, 17, 613, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-04-19 02:49:16'),
(648, 17, 415, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-05 14:29:40'),
(649, 17, 572, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-05-17 04:25:35'),
(650, 17, 206, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-01 05:31:34'),
(651, 17, 265, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-04 21:32:21'),
(652, 17, 63, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-05-01 06:48:58'),
(653, 17, 286, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-22 03:35:59'),
(654, 17, 260, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-11 20:28:57'),
(655, 17, 384, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-02 11:07:58'),
(656, 17, 588, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-08 09:37:15'),
(657, 17, 446, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-09 20:00:12'),
(658, 17, 420, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-27 02:13:26'),
(659, 17, 532, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-11 03:58:57'),
(660, 17, 610, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-26 04:55:37'),
(661, 17, 55, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-06 23:28:53'),
(662, 17, 542, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-07 15:55:00'),
(663, 17, 391, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-20 17:20:35'),
(664, 17, 190, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-02 17:45:18'),
(665, 17, 144, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-04 14:12:14'),
(666, 17, 597, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-04 09:31:39'),
(667, 17, 450, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-05-17 07:00:04'),
(668, 17, 485, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-05-18 09:14:36'),
(669, 17, 376, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-16 11:39:34'),
(670, 17, 556, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-14 03:09:33'),
(671, 17, 119, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-08 23:00:41'),
(672, 17, 205, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-18 11:02:38'),
(673, 17, 149, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-11 07:28:10'),
(674, 17, 538, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-30 12:23:45'),
(675, 17, 465, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-03 14:58:30'),
(676, 17, 248, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-05 03:27:17'),
(677, 17, 430, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-03 23:37:06'),
(678, 17, 187, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-05 13:48:48'),
(679, 17, 245, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-01 03:43:58'),
(680, 17, 429, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-25 03:37:44'),
(681, 18, 69, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-04-06 09:42:14'),
(682, 18, 180, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-05-01 06:20:32'),
(683, 18, 478, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-01 19:47:53'),
(684, 18, 431, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-23 07:12:24'),
(685, 18, 476, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-17 06:57:44'),
(686, 18, 199, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-13 08:41:22'),
(687, 18, 146, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-13 05:33:53'),
(688, 18, 590, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-13 15:20:46'),
(689, 18, 147, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-21 19:41:15'),
(690, 18, 198, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-09 14:08:14'),
(691, 18, 317, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-26 13:59:21'),
(692, 18, 625, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-15 11:33:55'),
(693, 18, 257, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-08 14:39:53'),
(694, 18, 132, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-23 08:06:09'),
(695, 18, 294, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-07 02:07:08'),
(696, 18, 375, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-09 21:46:55'),
(697, 18, 201, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-04-14 18:24:01'),
(698, 18, 155, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-05-15 16:46:08'),
(699, 18, 435, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-28 20:04:47'),
(700, 18, 282, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-21 12:10:08'),
(701, 18, 136, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-03 17:40:49'),
(702, 18, 568, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-04 18:14:17'),
(703, 18, 110, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-16 12:21:58'),
(704, 18, 218, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-29 22:35:10'),
(705, 18, 288, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-30 14:32:37'),
(706, 18, 416, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-12 06:24:11'),
(707, 18, 401, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-25 06:47:36'),
(708, 18, 490, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-30 16:44:53'),
(709, 18, 589, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-04 12:53:06'),
(710, 18, 584, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-12 00:01:08'),
(711, 18, 53, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-22 20:03:10'),
(712, 18, 414, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-05 05:47:33'),
(713, 18, 468, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-02 13:55:07'),
(714, 18, 102, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-02 13:37:58'),
(715, 18, 50, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-18 10:28:03'),
(716, 18, 98, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-21 19:09:01'),
(717, 18, 473, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-22 08:45:59'),
(718, 18, 388, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-14 15:45:09'),
(719, 18, 158, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-20 14:42:28'),
(720, 18, 632, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-04-04 20:08:53'),
(721, 19, 217, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-02 04:01:50'),
(722, 19, 70, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-10 04:00:04'),
(723, 19, 504, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-09 01:31:30'),
(724, 19, 401, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-19 18:58:06'),
(725, 19, 573, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-13 22:38:57'),
(726, 19, 574, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-17 05:51:08'),
(727, 19, 330, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-12 13:41:04'),
(728, 19, 67, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-05-10 19:31:50'),
(729, 19, 582, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-12 15:19:11'),
(730, 19, 296, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-12 13:56:16'),
(731, 19, 161, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-06 03:11:48'),
(732, 19, 172, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-04 23:30:40'),
(733, 19, 405, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-16 18:13:21'),
(734, 19, 393, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-08 07:40:11'),
(735, 19, 532, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-22 13:00:55'),
(736, 19, 87, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-02 14:11:50'),
(737, 19, 367, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-29 22:44:57'),
(738, 19, 98, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-05-05 02:10:08'),
(739, 19, 207, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-01 13:07:44'),
(740, 19, 501, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-20 16:26:27'),
(741, 19, 92, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-29 13:09:43'),
(742, 19, 413, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-06 11:13:21'),
(743, 19, 596, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-28 02:18:39'),
(744, 19, 349, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-18 10:16:48'),
(745, 19, 9, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-28 13:52:43'),
(746, 19, 406, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-19 19:27:09'),
(747, 19, 521, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-15 00:19:16'),
(748, 19, 437, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-19 19:17:16'),
(749, 19, 490, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-05 18:04:44'),
(750, 19, 43, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-04-01 04:27:55'),
(751, 19, 570, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-10 15:34:00'),
(752, 19, 237, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-07 12:13:47'),
(753, 19, 151, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-18 00:46:36'),
(754, 19, 50, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-14 08:50:00'),
(755, 19, 179, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-25 04:10:08'),
(756, 19, 557, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-29 18:32:25'),
(757, 19, 402, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-09 04:59:07'),
(758, 19, 107, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-19 22:10:01'),
(759, 19, 187, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-13 08:35:56'),
(760, 19, 176, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-02 15:39:19'),
(761, 20, 483, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-24 02:00:06'),
(762, 20, 335, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-15 16:32:13'),
(763, 20, 430, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-15 09:43:07'),
(764, 20, 241, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-04-01 10:25:22'),
(765, 20, 606, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-10 21:22:24'),
(766, 20, 40, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-04 01:35:21'),
(767, 20, 524, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-16 00:29:48'),
(768, 20, 473, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-17 02:12:28'),
(769, 20, 532, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-20 17:37:12'),
(770, 20, 152, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-04-17 16:27:29'),
(771, 20, 405, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-05-02 12:06:34'),
(772, 20, 19, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-05 12:34:04'),
(773, 20, 600, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-07 12:26:00'),
(774, 20, 16, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-16 21:33:43'),
(775, 20, 73, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-24 13:22:42'),
(776, 20, 631, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-19 04:59:45'),
(777, 20, 119, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-05-02 08:12:23'),
(778, 20, 151, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-18 14:11:33'),
(779, 20, 6, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-18 03:33:10'),
(780, 20, 352, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-06 21:33:22'),
(781, 20, 237, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-17 20:44:17'),
(782, 20, 290, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-09 11:11:44'),
(783, 20, 252, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-05-14 08:06:46'),
(784, 20, 508, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-20 19:23:14'),
(785, 20, 10, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-04-18 06:32:11'),
(786, 20, 315, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-30 04:21:08'),
(787, 20, 530, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-01 11:54:00'),
(788, 20, 210, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-07 11:52:35'),
(789, 20, 186, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-04-24 14:22:51'),
(790, 20, 97, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-21 19:10:47'),
(791, 20, 240, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-21 20:33:15'),
(792, 20, 560, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-20 00:35:28'),
(793, 20, 472, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-28 06:29:09'),
(794, 20, 442, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-10 23:23:57'),
(795, 20, 350, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-13 12:38:27'),
(796, 20, 516, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-05-09 16:29:31'),
(797, 20, 275, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-07 02:00:33'),
(798, 20, 195, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-18 14:40:25'),
(799, 20, 260, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-10 17:08:24'),
(800, 20, 469, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-27 11:53:49'),
(801, 21, 77, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-05-05 01:41:09'),
(802, 21, 244, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-19 23:59:44'),
(803, 21, 363, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-16 17:16:39'),
(804, 21, 183, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-08 16:20:57'),
(805, 21, 97, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-29 05:52:18'),
(806, 21, 507, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-05-06 17:50:03'),
(807, 21, 125, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-14 05:57:29'),
(808, 21, 9, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-10 12:21:18'),
(809, 21, 593, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-26 00:12:29'),
(810, 21, 306, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-05-09 01:30:59'),
(811, 21, 326, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-11 10:37:22'),
(812, 21, 52, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-07 03:07:28'),
(813, 21, 13, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-05 04:41:29'),
(814, 21, 350, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-24 12:21:44'),
(815, 21, 452, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-25 17:39:05'),
(816, 21, 606, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-25 03:19:33'),
(817, 21, 367, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-14 16:34:14'),
(818, 21, 118, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-06 18:19:50'),
(819, 21, 578, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-07 01:09:15'),
(820, 21, 338, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-09 00:57:29'),
(821, 21, 370, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-13 07:02:54'),
(822, 21, 31, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-17 12:51:32'),
(823, 21, 61, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-24 14:11:19'),
(824, 21, 39, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-30 21:02:17'),
(825, 21, 143, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-19 22:15:59'),
(826, 21, 440, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-05 09:47:40'),
(827, 21, 200, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-13 14:36:19'),
(828, 21, 324, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-01 10:22:59'),
(829, 21, 4, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-04 20:30:18'),
(830, 21, 516, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-16 21:47:13'),
(831, 21, 564, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-28 09:32:44'),
(832, 21, 467, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-05-20 08:17:18'),
(833, 21, 517, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-22 05:44:06'),
(834, 21, 413, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-02 17:38:58'),
(835, 21, 144, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-10 17:07:48'),
(836, 21, 371, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-09 09:02:19'),
(837, 21, 120, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-27 17:08:49'),
(838, 21, 496, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-01 14:16:58'),
(839, 21, 318, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-04 18:33:25'),
(840, 21, 559, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-11 22:59:11'),
(841, 22, 230, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-08 08:57:14'),
(842, 22, 362, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-02 10:56:32'),
(843, 22, 472, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-12 05:08:35'),
(844, 22, 310, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-14 07:34:03'),
(845, 22, 314, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-04 20:37:49'),
(846, 22, 142, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-14 14:43:15'),
(847, 22, 206, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-04-02 23:27:37'),
(848, 22, 122, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-18 18:45:58'),
(849, 22, 8, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-03 14:26:42'),
(850, 22, 590, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-09 13:35:08'),
(851, 22, 349, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-19 17:47:52'),
(852, 22, 552, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-17 07:46:28'),
(853, 22, 567, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-30 03:27:33'),
(854, 22, 575, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-19 14:38:32'),
(855, 22, 32, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-18 02:26:21'),
(856, 22, 428, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-13 14:43:42'),
(857, 22, 319, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-10 10:59:04'),
(858, 22, 63, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-04 03:55:34'),
(859, 22, 16, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-28 20:19:28'),
(860, 22, 400, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-06 08:56:44'),
(861, 22, 94, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-21 21:21:20'),
(862, 22, 386, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-11 18:39:35'),
(863, 22, 463, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-05-11 23:18:59'),
(864, 22, 60, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-05-07 17:32:02'),
(865, 22, 423, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-06 13:43:28'),
(866, 22, 524, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-13 11:34:03'),
(867, 22, 22, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-29 19:55:22'),
(868, 22, 615, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-25 20:08:50'),
(869, 22, 85, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-12 04:25:33'),
(870, 22, 107, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-19 08:26:50'),
(871, 22, 433, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-06 04:52:51'),
(872, 22, 232, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-26 10:58:13'),
(873, 22, 6, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-15 19:41:02'),
(874, 22, 128, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-08 15:23:26'),
(875, 22, 218, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-18 16:41:52'),
(876, 22, 369, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-04-24 10:22:01'),
(877, 22, 138, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-10 03:10:30'),
(878, 22, 533, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-22 15:44:10'),
(879, 22, 541, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-20 13:24:21'),
(880, 22, 165, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-02 18:30:43'),
(881, 23, 194, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-05-17 18:40:18'),
(882, 23, 136, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-12 08:35:48'),
(883, 23, 299, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-24 03:33:06'),
(884, 23, 103, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-07 17:53:25'),
(885, 23, 51, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-02 15:51:19'),
(886, 23, 312, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-02 02:09:53'),
(887, 23, 497, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-30 20:59:44'),
(888, 23, 479, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-12 06:24:49'),
(889, 23, 65, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-05-11 20:13:51'),
(890, 23, 11, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-23 21:04:45'),
(891, 23, 61, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-04-11 19:01:01'),
(892, 23, 494, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-13 16:36:51'),
(893, 23, 158, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-28 12:12:25'),
(894, 23, 516, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-16 05:16:17'),
(895, 23, 218, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-07 06:52:41'),
(896, 23, 485, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-20 14:37:06'),
(897, 23, 130, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-04-30 16:47:57'),
(898, 23, 537, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-14 04:46:30'),
(899, 23, 283, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-21 03:20:01'),
(900, 23, 590, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-30 11:49:34'),
(901, 23, 329, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-16 10:34:09'),
(902, 23, 379, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-30 09:59:15'),
(903, 23, 372, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-09 01:59:59'),
(904, 23, 555, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-05-12 09:02:56'),
(905, 23, 549, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-06 22:22:29'),
(906, 23, 376, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-13 11:02:04'),
(907, 23, 338, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-28 17:35:00'),
(908, 23, 319, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-28 22:19:09'),
(909, 23, 206, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-08 04:53:16'),
(910, 23, 165, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-14 14:30:05'),
(911, 23, 46, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-16 18:28:06'),
(912, 23, 90, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-02 14:24:15'),
(913, 23, 195, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-12 21:54:17'),
(914, 23, 112, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-28 19:12:00'),
(915, 23, 530, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-05-08 15:54:11'),
(916, 23, 374, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-01 10:49:33'),
(917, 23, 37, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-06 11:02:56'),
(918, 23, 170, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-04-12 10:45:39'),
(919, 23, 82, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-17 02:50:43'),
(920, 23, 21, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-13 12:42:05'),
(921, 24, 414, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-11 03:09:09'),
(922, 24, 187, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-04-22 07:00:47'),
(923, 24, 599, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-12 14:21:27'),
(924, 24, 40, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-01 08:51:18'),
(925, 24, 197, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-11 21:24:29'),
(926, 24, 208, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-25 23:28:12'),
(927, 24, 213, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-20 15:38:56'),
(928, 24, 579, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-11 21:44:39'),
(929, 24, 319, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-05-10 14:13:54'),
(930, 24, 494, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-20 05:30:28'),
(931, 24, 103, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-18 03:13:24'),
(932, 24, 492, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-25 17:38:04'),
(933, 24, 205, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-21 12:04:17'),
(934, 24, 533, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-01 07:09:26'),
(935, 24, 449, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-02 11:24:05'),
(936, 24, 329, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-24 10:18:36'),
(937, 24, 348, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-05 15:33:47'),
(938, 24, 261, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-07 02:46:56'),
(939, 24, 317, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-10 13:56:25'),
(940, 24, 309, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-05-12 23:19:00'),
(941, 24, 12, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-05 03:25:22'),
(942, 24, 507, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-30 06:28:48'),
(943, 24, 159, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-15 00:03:55'),
(944, 24, 97, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-12 17:33:41'),
(945, 24, 525, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-29 20:11:05'),
(946, 24, 170, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-28 15:05:57'),
(947, 24, 38, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-30 02:56:52'),
(948, 24, 150, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-22 21:10:13'),
(949, 24, 78, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-04 07:00:26'),
(950, 24, 185, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-19 20:46:29'),
(951, 24, 239, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-02 09:47:29'),
(952, 24, 588, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-14 16:21:53'),
(953, 24, 406, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-03 03:25:37'),
(954, 24, 568, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-10 17:23:06'),
(955, 24, 440, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-04-17 21:18:53'),
(956, 24, 278, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-15 05:33:44'),
(957, 24, 296, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-18 15:03:13'),
(958, 24, 304, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-18 13:45:48'),
(959, 24, 617, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-04-08 01:41:12'),
(960, 24, 425, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-11 01:23:17'),
(961, 25, 4, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-26 15:09:41'),
(962, 25, 220, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-09 19:56:53'),
(963, 25, 561, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-08 02:41:25'),
(964, 25, 411, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-12 04:41:55'),
(965, 25, 454, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-10 23:46:37'),
(966, 25, 99, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-03 16:30:51'),
(967, 25, 207, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-06 15:58:51'),
(968, 25, 323, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-04 23:14:31'),
(969, 25, 276, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-10 16:38:40'),
(970, 25, 490, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-19 07:34:36'),
(971, 25, 374, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-04-23 17:56:14'),
(972, 25, 91, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-08 04:56:01'),
(973, 25, 101, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-20 20:32:03'),
(974, 25, 555, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-07 01:45:52'),
(975, 25, 409, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-04-18 13:12:06'),
(976, 25, 371, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-08 05:56:50'),
(977, 25, 354, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-18 14:01:45'),
(978, 25, 328, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-15 10:24:36'),
(979, 25, 79, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-08 03:31:00'),
(980, 25, 25, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-26 02:49:53'),
(981, 25, 124, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-13 10:11:10'),
(982, 25, 234, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-04-18 18:33:56'),
(983, 25, 319, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-16 20:52:23'),
(984, 25, 435, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-09 20:28:14'),
(985, 25, 290, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-02 18:19:11'),
(986, 25, 51, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-10 15:20:17'),
(987, 25, 304, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-06 01:58:47'),
(988, 25, 434, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-07 08:03:35'),
(989, 25, 149, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-23 18:20:11'),
(990, 25, 363, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-18 07:54:16'),
(991, 25, 21, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-30 03:58:42'),
(992, 25, 461, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-19 00:55:51'),
(993, 25, 441, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-13 10:15:17'),
(994, 25, 176, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-10 07:47:58'),
(995, 25, 297, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-03 20:04:30'),
(996, 25, 388, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-03 07:29:41'),
(997, 25, 455, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-28 20:21:12'),
(998, 25, 457, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-22 13:17:32'),
(999, 25, 430, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-25 06:00:59'),
(1000, 25, 581, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-06 17:12:08'),
(1001, 26, 214, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-03 09:08:55'),
(1002, 26, 557, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-04 15:16:31'),
(1003, 26, 304, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-22 04:46:14'),
(1004, 26, 337, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-27 12:24:25'),
(1005, 26, 115, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-17 11:31:52'),
(1006, 26, 289, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-26 05:26:23'),
(1007, 26, 192, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-18 19:51:04'),
(1008, 26, 367, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-06 08:14:20'),
(1009, 26, 344, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-13 14:53:00'),
(1010, 26, 75, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-05-09 18:54:19'),
(1011, 26, 509, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-08 16:07:50'),
(1012, 26, 400, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-13 18:32:49'),
(1013, 26, 339, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-27 05:04:11'),
(1014, 26, 548, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-29 12:31:07'),
(1015, 26, 227, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-04-15 01:27:24'),
(1016, 26, 125, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-04 08:27:25'),
(1017, 26, 32, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-04-04 11:42:47'),
(1018, 26, 140, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-04 13:04:16'),
(1019, 26, 485, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-01 18:10:51'),
(1020, 26, 591, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-17 00:40:36'),
(1021, 26, 298, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-18 12:36:52'),
(1022, 26, 403, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-06 10:08:36'),
(1023, 26, 486, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-13 08:18:47'),
(1024, 26, 541, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-11 18:45:14'),
(1025, 26, 531, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-18 23:16:13'),
(1026, 26, 131, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-11 06:43:03'),
(1027, 26, 482, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-07 11:09:33'),
(1028, 26, 376, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-06 06:25:34'),
(1029, 26, 175, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-27 12:11:49'),
(1030, 26, 443, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-23 04:15:13'),
(1031, 26, 114, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-19 20:17:06'),
(1032, 26, 116, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-19 01:53:44'),
(1033, 26, 222, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-22 01:30:22'),
(1034, 26, 268, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-25 09:17:12'),
(1035, 26, 389, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-07 03:33:11'),
(1036, 26, 33, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-09 01:02:10'),
(1037, 26, 92, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-11 03:01:33'),
(1038, 26, 572, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-07 16:14:34'),
(1039, 26, 293, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-19 17:25:56'),
(1040, 26, 242, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-14 19:08:30'),
(1041, 27, 121, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-08 22:05:34'),
(1042, 27, 459, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-08 06:06:18'),
(1043, 27, 45, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-17 04:41:08'),
(1044, 27, 283, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-06 04:04:01'),
(1045, 27, 392, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-11 18:23:04'),
(1046, 27, 627, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-19 13:21:53'),
(1047, 27, 437, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-08 13:58:17'),
(1048, 27, 551, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-05-14 11:17:59'),
(1049, 27, 39, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-20 10:25:55'),
(1050, 27, 156, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-04-27 23:27:48'),
(1051, 27, 339, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-05-04 11:24:58'),
(1052, 27, 117, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-11 23:01:53'),
(1053, 27, 240, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-17 04:35:45'),
(1054, 27, 76, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-01 05:46:05'),
(1055, 27, 537, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-19 02:51:52'),
(1056, 27, 274, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-26 11:49:11'),
(1057, 27, 225, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-17 06:14:29'),
(1058, 27, 155, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-11 12:13:36'),
(1059, 27, 578, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-11 06:10:48'),
(1060, 27, 288, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-09 22:36:47'),
(1061, 27, 465, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-20 14:02:54'),
(1062, 27, 413, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-04-23 11:35:03'),
(1063, 27, 6, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-28 19:31:30'),
(1064, 27, 236, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-15 22:06:40'),
(1065, 27, 422, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-27 19:14:26'),
(1066, 27, 115, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-23 07:26:13'),
(1067, 27, 81, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-28 11:13:09'),
(1068, 27, 311, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-11 12:54:44'),
(1069, 27, 127, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-04 18:53:15'),
(1070, 27, 153, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-08 04:18:33'),
(1071, 27, 208, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-26 20:10:42'),
(1072, 27, 326, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-04-27 19:46:34'),
(1073, 27, 404, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-30 14:14:15'),
(1074, 27, 424, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-16 19:04:32'),
(1075, 27, 426, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-17 13:27:52'),
(1076, 27, 356, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-06 05:24:23'),
(1077, 27, 344, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-17 15:20:30'),
(1078, 27, 60, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-14 07:59:39'),
(1079, 27, 111, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-04 21:32:53'),
(1080, 27, 293, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-05-19 18:48:10'),
(1081, 28, 420, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-28 16:44:49'),
(1082, 28, 375, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-08 02:57:20'),
(1083, 28, 450, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-12 20:13:27'),
(1084, 28, 576, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-11 20:49:02'),
(1085, 28, 604, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-12 23:37:10'),
(1086, 28, 396, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-05-11 20:23:01'),
(1087, 28, 455, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-25 12:04:19'),
(1088, 28, 516, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-29 00:28:11'),
(1089, 28, 551, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-05-20 14:47:48'),
(1090, 28, 461, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-04-29 05:24:22'),
(1091, 28, 318, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-02 15:23:24'),
(1092, 28, 270, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-28 05:54:54'),
(1093, 28, 632, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-10 15:40:27'),
(1094, 28, 47, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-26 22:36:30'),
(1095, 28, 253, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-04-21 23:35:46'),
(1096, 28, 425, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-23 01:13:22'),
(1097, 28, 592, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-08 03:17:31'),
(1098, 28, 487, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-18 08:36:54'),
(1099, 28, 365, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-07 23:45:00'),
(1100, 28, 144, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-16 14:23:25'),
(1101, 28, 17, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-11 06:34:10'),
(1102, 28, 236, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-04-03 17:22:24'),
(1103, 28, 35, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-25 13:22:48'),
(1104, 28, 611, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-28 23:48:46'),
(1105, 28, 80, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-22 13:14:57'),
(1106, 28, 566, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-04-21 13:54:14'),
(1107, 28, 317, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-14 16:03:03'),
(1108, 28, 373, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-11 16:52:50'),
(1109, 28, 427, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-20 07:56:00'),
(1110, 28, 239, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-20 00:51:30'),
(1111, 28, 159, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-20 02:51:55'),
(1112, 28, 168, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-05-08 09:01:40'),
(1113, 28, 372, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-15 04:54:09'),
(1114, 28, 204, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-20 10:49:59'),
(1115, 28, 295, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-05-03 09:08:03'),
(1116, 28, 184, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-08 06:14:01'),
(1117, 28, 280, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-03 19:31:24'),
(1118, 28, 190, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-05-14 22:18:44'),
(1119, 28, 158, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-27 19:35:47'),
(1120, 28, 579, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-04-23 22:44:25'),
(1121, 29, 57, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-02 12:31:16'),
(1122, 29, 619, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-05-12 12:37:11'),
(1123, 29, 16, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-04-21 02:30:57'),
(1124, 29, 535, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-27 21:26:26'),
(1125, 29, 411, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-05-20 18:05:27'),
(1126, 29, 290, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-05-08 04:38:15'),
(1127, 29, 212, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-04-28 05:21:30'),
(1128, 29, 137, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-04-25 18:07:20'),
(1129, 29, 53, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-01 11:14:15'),
(1130, 29, 3, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-28 15:07:58'),
(1131, 29, 162, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-03 02:07:11'),
(1132, 29, 630, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-04-10 20:47:14'),
(1133, 29, 228, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-19 12:47:05'),
(1134, 29, 484, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-09 06:22:12'),
(1135, 29, 335, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-05-02 13:51:30'),
(1136, 29, 483, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-10 15:08:51'),
(1137, 29, 603, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-04-03 14:40:29'),
(1138, 29, 96, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-12 15:58:24'),
(1139, 29, 599, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-15 06:16:08'),
(1140, 29, 225, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-10 01:35:16'),
(1141, 29, 583, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-18 12:50:33'),
(1142, 29, 480, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-05-19 15:09:57'),
(1143, 29, 129, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-05-14 02:26:47'),
(1144, 29, 20, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-14 18:31:58'),
(1145, 29, 94, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-04-06 11:42:53'),
(1146, 29, 188, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-07 02:02:22'),
(1147, 29, 32, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-12 11:39:08'),
(1148, 29, 586, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-04 15:22:21'),
(1149, 29, 342, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-04-30 20:24:47'),
(1150, 29, 431, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-29 16:20:32'),
(1151, 29, 351, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-29 22:37:10'),
(1152, 29, 476, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-05-12 00:20:07'),
(1153, 29, 39, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-17 08:40:11'),
(1154, 29, 383, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-18 18:19:08'),
(1155, 29, 430, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-16 04:50:32'),
(1156, 29, 262, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-06 08:33:45'),
(1157, 29, 267, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-08 05:36:35'),
(1158, 29, 69, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-05-02 04:23:24'),
(1159, 29, 356, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-04-10 19:28:42'),
(1160, 29, 618, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-21 01:38:41'),
(1161, 30, 597, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-04-03 07:42:43'),
(1162, 30, 534, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-05-13 16:10:19');
INSERT INTO `danh_gia` (`MaDanhGia`, `MaSanPham`, `MaNguoiDung`, `MaHoaDon`, `DiemDanhGia`, `BinhLuan`, `NgayDanhGia`) VALUES
(1163, 30, 25, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-04-13 00:53:44'),
(1164, 30, 84, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-06 02:03:30'),
(1165, 30, 32, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-20 02:35:21'),
(1166, 30, 295, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-06 17:47:40'),
(1167, 30, 396, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-05-08 14:26:34'),
(1168, 30, 449, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-07 13:43:59'),
(1169, 30, 414, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-21 03:55:02'),
(1170, 30, 506, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-28 08:36:12'),
(1171, 30, 56, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-05 02:16:04'),
(1172, 30, 218, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-12 06:42:50'),
(1173, 30, 427, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-04-01 09:01:23'),
(1174, 30, 302, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-13 23:00:38'),
(1175, 30, 283, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-13 10:30:44'),
(1176, 30, 336, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-05-16 12:09:59'),
(1177, 30, 161, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-05-20 15:46:20'),
(1178, 30, 495, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-20 23:10:05'),
(1179, 30, 85, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-01 01:40:00'),
(1180, 30, 537, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-17 00:16:32'),
(1181, 30, 284, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-05-06 20:48:29'),
(1182, 30, 320, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-19 16:29:58'),
(1183, 30, 82, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-05-14 17:26:35'),
(1184, 30, 471, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-12 20:19:37'),
(1185, 30, 573, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-19 13:16:13'),
(1186, 30, 12, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-07 18:25:12'),
(1187, 30, 397, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-28 13:22:04'),
(1188, 30, 211, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-03 02:10:46'),
(1189, 30, 119, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-02 15:15:00'),
(1190, 30, 279, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-03 17:37:20'),
(1191, 30, 33, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-14 14:28:42'),
(1192, 30, 70, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-26 19:54:10'),
(1193, 30, 478, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-05-14 10:11:41'),
(1194, 30, 498, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-20 14:10:39'),
(1195, 30, 560, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-05-13 20:14:26'),
(1196, 30, 404, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-05-16 03:09:36'),
(1197, 30, 47, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-04-10 20:28:09'),
(1198, 30, 570, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-05-16 01:08:27'),
(1199, 30, 520, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-10 01:03:39'),
(1200, 30, 107, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-19 06:54:17'),
(1201, 31, 443, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-01 13:45:48'),
(1202, 31, 544, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-01 14:52:03'),
(1203, 31, 224, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-20 20:35:14'),
(1204, 31, 585, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-17 02:16:16'),
(1205, 31, 158, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-02 00:01:13'),
(1206, 31, 131, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-08 12:20:11'),
(1207, 31, 529, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-12 02:07:39'),
(1208, 31, 476, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-05 18:36:12'),
(1209, 31, 570, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-14 10:43:49'),
(1210, 31, 484, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-25 03:07:26'),
(1211, 31, 611, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-15 05:20:12'),
(1212, 31, 229, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-15 06:53:49'),
(1213, 31, 268, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-16 00:51:23'),
(1214, 31, 629, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-07 23:34:00'),
(1215, 31, 222, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-27 11:06:55'),
(1216, 31, 49, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-16 08:50:06'),
(1217, 31, 574, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-08 11:21:45'),
(1218, 31, 216, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-07 00:02:56'),
(1219, 31, 423, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-01 20:46:17'),
(1220, 31, 572, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-17 20:01:58'),
(1221, 31, 365, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-30 23:01:18'),
(1222, 31, 508, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-18 07:59:07'),
(1223, 31, 419, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-04 04:29:15'),
(1224, 31, 398, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-20 07:31:15'),
(1225, 31, 495, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-12 19:46:51'),
(1226, 31, 263, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-08 00:16:24'),
(1227, 31, 288, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-25 10:55:22'),
(1228, 31, 14, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-28 01:02:47'),
(1229, 31, 285, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-29 01:05:30'),
(1230, 31, 30, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-19 20:47:41'),
(1231, 31, 153, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-05-01 00:43:41'),
(1232, 31, 515, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-02 20:38:43'),
(1233, 31, 39, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-13 21:56:30'),
(1234, 31, 507, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-03 14:10:05'),
(1235, 31, 100, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-20 10:24:31'),
(1236, 31, 246, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-18 23:55:10'),
(1237, 31, 195, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-20 15:35:21'),
(1238, 31, 520, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-05-02 20:48:18'),
(1239, 31, 83, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-03 12:10:14'),
(1240, 31, 461, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-08 04:21:32'),
(1241, 32, 291, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-17 22:59:46'),
(1242, 32, 106, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-28 20:44:22'),
(1243, 32, 478, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-12 06:16:55'),
(1244, 32, 529, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-19 04:39:55'),
(1245, 32, 438, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-01 03:14:12'),
(1246, 32, 548, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-19 01:25:15'),
(1247, 32, 346, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-06 09:29:18'),
(1248, 32, 450, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-12 02:13:11'),
(1249, 32, 205, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-20 19:37:53'),
(1250, 32, 515, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-12 17:19:32'),
(1251, 32, 109, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-27 19:46:11'),
(1252, 32, 153, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-07 11:54:52'),
(1253, 32, 359, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-15 01:48:35'),
(1254, 32, 602, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-01 21:33:21'),
(1255, 32, 86, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-09 19:15:09'),
(1256, 32, 339, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-26 16:19:44'),
(1257, 32, 156, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-27 11:20:02'),
(1258, 32, 459, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-05-20 01:11:51'),
(1259, 32, 516, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-28 10:30:12'),
(1260, 32, 121, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-09 09:27:28'),
(1261, 32, 512, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-02 19:59:56'),
(1262, 32, 593, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-17 07:32:39'),
(1263, 32, 309, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-14 02:39:26'),
(1264, 32, 552, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-18 20:41:22'),
(1265, 32, 476, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-07 09:36:47'),
(1266, 32, 113, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-17 13:32:52'),
(1267, 32, 344, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-28 07:29:11'),
(1268, 32, 411, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-10 12:49:59'),
(1269, 32, 480, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-27 23:03:28'),
(1270, 32, 203, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-23 02:45:32'),
(1271, 32, 501, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-08 05:17:55'),
(1272, 32, 334, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-02 07:54:49'),
(1273, 32, 15, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-07 05:02:05'),
(1274, 32, 237, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-02 00:05:38'),
(1275, 32, 335, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-24 21:39:52'),
(1276, 32, 326, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-14 23:46:33'),
(1277, 32, 625, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-26 08:00:47'),
(1278, 32, 162, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-04 00:31:49'),
(1279, 32, 211, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-10 21:53:27'),
(1280, 32, 265, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-14 01:37:09'),
(1281, 33, 478, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-13 06:05:18'),
(1282, 33, 295, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-16 18:10:17'),
(1283, 33, 522, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-12 23:13:33'),
(1284, 33, 328, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-20 22:50:54'),
(1285, 33, 133, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-30 17:23:04'),
(1286, 33, 533, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-07 23:37:21'),
(1287, 33, 44, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-04 06:00:06'),
(1288, 33, 198, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-14 11:04:05'),
(1289, 33, 442, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-16 09:45:03'),
(1290, 33, 459, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-18 23:12:10'),
(1291, 33, 446, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-24 18:51:59'),
(1292, 33, 94, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-24 07:50:24'),
(1293, 33, 70, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-20 12:23:37'),
(1294, 33, 52, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-23 02:59:58'),
(1295, 33, 331, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-02 20:44:10'),
(1296, 33, 175, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-30 02:36:01'),
(1297, 33, 335, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-13 19:37:28'),
(1298, 33, 616, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-28 17:09:01'),
(1299, 33, 310, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-09 23:58:27'),
(1300, 33, 22, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-30 02:16:58'),
(1301, 33, 559, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-14 22:42:47'),
(1302, 33, 205, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-24 11:30:46'),
(1303, 33, 191, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-27 20:47:17'),
(1304, 33, 271, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-03 00:09:15'),
(1305, 33, 132, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-18 08:36:48'),
(1306, 33, 346, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-05 01:46:35'),
(1307, 33, 342, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-09 01:37:14'),
(1308, 33, 475, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-13 18:49:17'),
(1309, 33, 90, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-30 00:07:06'),
(1310, 33, 417, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-01 13:26:28'),
(1311, 33, 326, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-20 00:11:21'),
(1312, 33, 354, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-02 00:33:59'),
(1313, 33, 566, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-10 02:09:31'),
(1314, 33, 539, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-20 07:30:45'),
(1315, 33, 238, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-29 03:16:11'),
(1316, 33, 344, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-24 21:56:46'),
(1317, 33, 210, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-06 15:52:26'),
(1318, 33, 227, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-15 19:14:31'),
(1319, 33, 618, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-29 10:20:21'),
(1320, 33, 480, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-08 01:12:28'),
(1321, 34, 290, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-27 01:46:15'),
(1322, 34, 270, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-15 15:36:00'),
(1323, 34, 461, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-04 16:42:14'),
(1324, 34, 522, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-22 01:02:02'),
(1325, 34, 22, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-30 16:55:05'),
(1326, 34, 549, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-05 17:17:04'),
(1327, 34, 18, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-13 22:13:24'),
(1328, 34, 514, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-11 06:25:01'),
(1329, 34, 602, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-11 20:10:22'),
(1330, 34, 559, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-24 17:29:54'),
(1331, 34, 584, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-12 00:00:40'),
(1332, 34, 404, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-18 11:41:19'),
(1333, 34, 433, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-21 06:23:28'),
(1334, 34, 384, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-04 19:58:46'),
(1335, 34, 112, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-17 20:14:01'),
(1336, 34, 512, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-23 07:51:29'),
(1337, 34, 383, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-12 05:49:42'),
(1338, 34, 458, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-04 14:17:58'),
(1339, 34, 8, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-11 16:02:35'),
(1340, 34, 343, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-04 00:51:10'),
(1341, 34, 232, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-05 08:01:56'),
(1342, 34, 41, 112, 1, 'Snack này hơi nhạt, không hợp khẩu vị mình.', '2025-04-04 18:14:21'),
(1343, 34, 139, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-05-20 10:14:32'),
(1344, 34, 222, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-22 07:02:54'),
(1345, 34, 15, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-16 19:47:08'),
(1346, 34, 217, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-05-08 20:19:21'),
(1347, 34, 370, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-20 16:22:09'),
(1348, 34, 479, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-13 01:58:46'),
(1349, 34, 244, 112, 5, 'Snack siêu ngon, giòn rụm, đúng chuẩn vị yêu thích!', '2025-04-28 05:07:42'),
(1350, 34, 262, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-07 23:10:19'),
(1351, 34, 507, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-12 05:00:28'),
(1352, 34, 440, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-01 03:58:02'),
(1353, 34, 368, 112, 4, 'Ngon, vị đậm đà, ăn là ghiền!', '2025-04-14 23:35:44'),
(1354, 34, 122, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-06 05:18:37'),
(1355, 34, 311, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-19 06:19:03'),
(1356, 34, 159, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-02 08:55:48'),
(1357, 34, 55, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-05-10 01:49:19'),
(1358, 34, 146, 112, 3, 'Snack giòn, vị cũng được, nhưng không đặc biệt.', '2025-04-04 14:01:24'),
(1359, 34, 465, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-04-01 13:07:13'),
(1360, 34, 525, 112, 2, 'Vị tạm ổn nhưng hơi khô, cần cải thiện.', '2025-05-18 04:27:18'),
(1361, 35, 355, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-11 09:26:41'),
(1362, 35, 394, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-20 19:41:59'),
(1363, 35, 607, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-13 10:43:07'),
(1364, 35, 541, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-04 16:53:50'),
(1365, 35, 145, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-04 23:41:02'),
(1366, 35, 373, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-01 04:44:19'),
(1367, 35, 282, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-17 14:09:11'),
(1368, 35, 258, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-07 17:37:25'),
(1369, 35, 185, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-12 20:06:32'),
(1370, 35, 629, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-15 21:00:02'),
(1371, 35, 268, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-25 21:44:39'),
(1372, 35, 218, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-07 18:07:48'),
(1373, 35, 276, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-19 17:23:47'),
(1374, 35, 518, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-05-04 05:28:09'),
(1375, 35, 119, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-09 15:30:32'),
(1376, 35, 329, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-18 15:05:19'),
(1377, 35, 577, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-02 11:18:51'),
(1378, 35, 297, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-17 08:07:59'),
(1379, 35, 463, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-08 14:36:36'),
(1380, 35, 196, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-26 07:50:45'),
(1381, 35, 558, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-27 10:11:54'),
(1382, 35, 101, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-23 08:34:38'),
(1383, 35, 149, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-27 23:37:41'),
(1384, 35, 220, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-14 13:15:19'),
(1385, 35, 573, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-03 10:21:16'),
(1386, 35, 102, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-14 04:16:00'),
(1387, 35, 410, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-07 09:37:09'),
(1388, 35, 314, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-05-19 12:18:14'),
(1389, 35, 367, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-15 00:32:08'),
(1390, 35, 578, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-05-02 05:58:59'),
(1391, 35, 504, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-17 08:53:41'),
(1392, 35, 163, 112, 4, 'Bánh ngon, thơm béo, rất hợp khẩu vị.', '2025-04-12 10:04:27'),
(1393, 35, 244, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-04-18 21:43:01'),
(1394, 35, 480, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-08 20:38:48'),
(1395, 35, 509, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-14 01:08:15'),
(1396, 35, 135, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-05-15 21:03:26'),
(1397, 35, 534, 112, 2, 'Bánh tạm ổn, nhưng vị hơi nhạt.', '2025-05-09 16:57:04'),
(1398, 35, 427, 112, 1, 'Bánh hơi khô, không thơm lắm.', '2025-04-10 11:42:50'),
(1399, 35, 522, 112, 5, 'Bánh tuyệt vời, giòn tan, vị béo ngậy!', '2025-04-12 22:11:35'),
(1400, 35, 321, 112, 3, 'Bánh giòn, ăn được, nhưng chưa nổi bật.', '2025-04-29 12:01:16'),
(1401, 36, 96, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-05-08 06:59:12'),
(1402, 36, 388, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-15 09:26:16'),
(1403, 36, 171, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-05 09:25:39'),
(1404, 36, 469, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-15 05:07:00'),
(1405, 36, 390, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-04 22:45:49'),
(1406, 36, 60, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-01 05:31:04'),
(1407, 36, 572, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-24 18:38:56'),
(1408, 36, 633, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-02 13:09:47'),
(1409, 36, 491, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-05-14 02:10:21'),
(1410, 36, 417, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-24 18:12:01'),
(1411, 36, 233, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-08 12:23:27'),
(1412, 36, 585, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-10 15:12:41'),
(1413, 36, 501, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-20 04:29:22'),
(1414, 36, 385, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-06 05:09:45'),
(1415, 36, 231, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-15 01:28:14'),
(1416, 36, 391, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-05-02 01:52:42'),
(1417, 36, 36, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-10 08:05:20'),
(1418, 36, 281, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-07 05:41:50'),
(1419, 36, 265, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-05 10:37:56'),
(1420, 36, 328, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-29 04:29:58'),
(1421, 36, 479, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-04-09 06:40:43'),
(1422, 36, 361, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-05 02:46:31'),
(1423, 36, 216, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-29 13:40:32'),
(1424, 36, 402, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-04 19:24:03'),
(1425, 36, 297, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-18 20:07:58'),
(1426, 36, 239, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-13 02:40:30'),
(1427, 36, 378, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-08 16:23:19'),
(1428, 36, 630, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-15 21:50:12'),
(1429, 36, 333, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-27 22:55:57'),
(1430, 36, 319, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-05-15 19:50:09'),
(1431, 36, 197, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-25 01:42:02'),
(1432, 36, 174, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-08 19:45:26'),
(1433, 36, 320, 112, 1, 'Kẹo hơi cứng, vị không rõ.', '2025-05-08 17:49:36'),
(1434, 36, 389, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-04-21 21:22:22'),
(1435, 36, 379, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-11 12:28:23'),
(1436, 36, 352, 112, 2, 'Vị kẹo bình thường, không ấn tượng.', '2025-05-10 06:58:49'),
(1437, 36, 509, 112, 5, 'Kẹo siêu ngon, tan trong miệng, tuyệt hảo!', '2025-04-22 01:40:33'),
(1438, 36, 486, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-17 03:47:43'),
(1439, 36, 556, 112, 4, 'Kẹo mềm, vị đậm, rất thích!', '2025-04-30 16:13:36'),
(1440, 36, 302, 112, 3, 'Kẹo ngon, nhưng bao bì cần đẹp hơn.', '2025-04-20 12:47:13'),
(1441, 37, 575, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-24 07:55:48'),
(1442, 37, 628, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-03 07:03:36'),
(1443, 37, 327, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-07 06:17:42'),
(1444, 37, 393, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-10 09:51:32'),
(1445, 37, 110, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-20 04:42:42'),
(1446, 37, 285, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-04-05 16:48:25'),
(1447, 37, 133, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-26 07:23:10'),
(1448, 37, 44, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-29 14:53:00'),
(1449, 37, 586, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-16 19:15:38'),
(1450, 37, 306, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-05 01:04:50'),
(1451, 37, 255, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-27 12:17:24'),
(1452, 37, 297, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-05-10 20:32:39'),
(1453, 37, 595, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-05-06 13:48:11'),
(1454, 37, 536, 112, 1, 'Bánh tráng hơi dai, vị không đậm.', '2025-05-18 01:36:08'),
(1455, 37, 266, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-05-04 11:26:38'),
(1456, 37, 39, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-05 06:09:00'),
(1457, 37, 412, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-03 16:51:44'),
(1458, 37, 163, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-12 22:56:59'),
(1459, 37, 439, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-05 03:28:54'),
(1460, 37, 54, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-10 04:04:18'),
(1461, 37, 489, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-19 00:05:46'),
(1462, 37, 113, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-09 14:02:16'),
(1463, 37, 126, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-06 00:30:43'),
(1464, 37, 244, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-21 20:09:51'),
(1465, 37, 217, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-16 23:34:42'),
(1466, 37, 540, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-03 02:20:18'),
(1467, 37, 114, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-10 04:54:38'),
(1468, 37, 605, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-20 19:24:46'),
(1469, 37, 551, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-25 01:07:04'),
(1470, 37, 524, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-14 03:18:19'),
(1471, 37, 123, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-13 02:25:38'),
(1472, 37, 478, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-22 01:53:27'),
(1473, 37, 589, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-27 04:55:25'),
(1474, 37, 136, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-04-18 16:07:46'),
(1475, 37, 532, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-04-22 07:45:25'),
(1476, 37, 399, 112, 5, 'Bánh tráng siêu ngon, ăn là ghiền, đúng đỉnh!', '2025-04-26 14:13:42'),
(1477, 37, 561, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-02 23:30:44'),
(1478, 37, 224, 112, 2, 'Bánh tráng bình thường, cần thêm gia vị.', '2025-05-16 05:43:17'),
(1479, 37, 14, 112, 3, 'Bánh tráng giòn, vị ổn, ăn vui miệng.', '2025-04-04 19:14:40'),
(1480, 37, 630, 112, 4, 'Bánh tráng ngon, giòn rụm, vị cay nhẹ tuyệt!', '2025-05-18 15:47:27'),
(1481, 38, 556, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-22 04:50:05'),
(1482, 38, 76, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-24 06:28:17'),
(1483, 38, 393, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-21 18:59:13'),
(1484, 38, 567, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-06 05:06:38'),
(1485, 38, 493, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-05 16:58:04'),
(1486, 38, 32, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-11 12:47:04'),
(1487, 38, 6, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-12 22:35:00'),
(1488, 38, 444, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-14 12:09:06'),
(1489, 38, 579, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-18 08:05:26'),
(1490, 38, 383, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-13 14:53:15'),
(1491, 38, 21, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-06 18:42:21'),
(1492, 38, 196, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-01 15:50:01'),
(1493, 38, 603, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-11 23:34:17'),
(1494, 38, 224, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-03 15:05:18'),
(1495, 38, 150, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-09 16:05:42'),
(1496, 38, 47, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-07 11:43:06'),
(1497, 38, 17, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-10 23:25:40'),
(1498, 38, 428, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-19 04:42:57'),
(1499, 38, 584, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-26 15:30:52'),
(1500, 38, 355, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-17 18:12:16'),
(1501, 38, 632, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-28 17:48:46'),
(1502, 38, 361, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-06 03:12:20'),
(1503, 38, 5, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-02 09:04:20'),
(1504, 38, 426, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-04-26 14:08:10'),
(1505, 38, 540, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-09 09:33:21'),
(1506, 38, 402, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-25 13:57:37'),
(1507, 38, 625, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-18 05:47:23'),
(1508, 38, 588, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-08 11:39:12'),
(1509, 38, 401, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-02 14:05:38'),
(1510, 38, 339, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-04-13 20:19:52'),
(1511, 38, 627, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-04-25 12:51:26'),
(1512, 38, 114, 112, 5, 'Trái cây sấy tuyệt hảo, ngọt tự nhiên, bổ dưỡng!', '2025-05-11 01:14:36'),
(1513, 38, 267, 112, 4, 'Ngon, ngọt thanh, dẻo mềm, rất thích!', '2025-05-03 07:29:12'),
(1514, 38, 161, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-04-12 20:19:53'),
(1515, 38, 51, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-10 12:48:38'),
(1516, 38, 289, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-01 11:20:34'),
(1517, 38, 44, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-04-28 08:45:38'),
(1518, 38, 93, 112, 1, 'Trái cây sấy hơi cứng, không ngọt tự nhiên.', '2025-05-19 01:48:50'),
(1519, 38, 363, 112, 2, 'Vị bình thường, cần cải thiện độ dẻo.', '2025-05-11 05:41:12'),
(1520, 38, 376, 112, 3, 'Trái cây sấy ngon, nhưng hơi ngọt quá.', '2025-05-13 06:42:16'),
(1521, 39, 506, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-05 11:31:19'),
(1522, 39, 150, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-16 21:00:26'),
(1523, 39, 338, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-09 18:27:56'),
(1524, 39, 265, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-20 10:59:02'),
(1525, 39, 477, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-05 20:14:10'),
(1526, 39, 468, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-10 04:26:08'),
(1527, 39, 383, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-01 17:11:09'),
(1528, 39, 223, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-02 07:48:38'),
(1529, 39, 427, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-11 02:54:38'),
(1530, 39, 245, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-30 04:46:57'),
(1531, 39, 325, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-01 10:01:16'),
(1532, 39, 4, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-21 11:17:33'),
(1533, 39, 162, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-22 22:21:37'),
(1534, 39, 48, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-02 19:56:04'),
(1535, 39, 20, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-05 07:02:28'),
(1536, 39, 207, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-11 05:09:07'),
(1537, 39, 98, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-16 02:20:42'),
(1538, 39, 70, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-24 15:34:22'),
(1539, 39, 606, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-20 13:02:09'),
(1540, 39, 13, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-11 23:27:51'),
(1541, 39, 489, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-05-18 09:55:17'),
(1542, 39, 114, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-05-04 21:52:00'),
(1543, 39, 169, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-03 16:06:01'),
(1544, 39, 381, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-04 02:09:43'),
(1545, 39, 420, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-09 07:23:34'),
(1546, 39, 498, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-21 04:24:13'),
(1547, 39, 455, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-28 21:00:05'),
(1548, 39, 324, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-05-02 10:59:24'),
(1549, 39, 181, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-04-12 02:46:54'),
(1550, 39, 206, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-05-13 21:12:12'),
(1551, 39, 112, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-11 12:21:59'),
(1552, 39, 591, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-19 18:32:15'),
(1553, 39, 490, 112, 5, 'Hạt siêu ngon, giòn tan, béo thơm, đỉnh cao!', '2025-04-24 13:17:54'),
(1554, 39, 521, 112, 2, 'Hạt bình thường, vị nhạt, cần rang kỹ hơn.', '2025-04-03 20:30:43'),
(1555, 39, 123, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-01 07:50:03'),
(1556, 39, 547, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-05-11 11:38:26'),
(1557, 39, 271, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-10 08:21:28'),
(1558, 39, 83, 112, 1, 'Hạt hơi cũ, không giòn.', '2025-04-01 21:07:42'),
(1559, 39, 537, 112, 3, 'Hạt giòn, vị ổn, ăn được.', '2025-04-12 12:35:30'),
(1560, 39, 232, 112, 4, 'Hạt ngon, béo bùi, rất chất lượng!', '2025-04-02 18:28:39'),
(1561, 4, 3, 55, 3, 'ngon', '2025-05-23 14:44:29'),
(1562, 2, 3, 92, 5, 'ngon', '2025-05-23 22:01:27');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `giohang`
--

CREATE TABLE `giohang` (
  `MaGioHang` int(11) NOT NULL,
  `MaNguoiDung` int(11) DEFAULT NULL,
  `MaSanPham` int(11) DEFAULT NULL,
  `SoLuong` int(11) NOT NULL,
  `NgayThem` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `giohang`
--

INSERT INTO `giohang` (`MaGioHang`, `MaNguoiDung`, `MaSanPham`, `SoLuong`, `NgayThem`) VALUES
(2, 10, 6, 1, '2025-05-22 12:21:16');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hangsanxuat`
--

CREATE TABLE `hangsanxuat` (
  `MaHang` int(11) NOT NULL,
  `TenHang` varchar(100) NOT NULL,
  `SoDienThoai` varchar(15) DEFAULT '03456784918'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `hangsanxuat`
--

INSERT INTO `hangsanxuat` (`MaHang`, `TenHang`, `SoDienThoai`) VALUES
(1, 'Orion', '(028)35123123'),
(2, 'Kinh Đô', '(028)38270838'),
(3, 'Bibica', '+84396802832'),
(4, 'Hải Châu', '(024)38621520'),
(5, 'Vinamilk', '(028)54155555'),
(6, 'Tân Tân', '0906789012'),
(7, 'Rico', '+1440-543-9209'),
(8, 'Ossi', '0314744916');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hoadon`
--

CREATE TABLE `hoadon` (
  `MaHoaDon` int(11) NOT NULL,
  `MaNguoiDung` int(11) DEFAULT NULL,
  `TongTien` decimal(10,2) NOT NULL,
  `TrangThai` enum('ChoXacNhan','DaXacNhan','DangGiao','DaGiao','Huy') DEFAULT 'ChoXacNhan',
  `NgayDat` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `hoadon`
--

INSERT INTO `hoadon` (`MaHoaDon`, `MaNguoiDung`, `TongTien`, `TrangThai`, `NgayDat`) VALUES
(1, NULL, '103000.00', 'DangGiao', '2025-05-11 07:21:38'),
(2, NULL, '54000.00', 'DaGiao', '2025-05-11 07:24:30'),
(3, NULL, '32000.00', 'DangGiao', '2025-05-11 07:24:37'),
(4, NULL, '48000.00', 'DaGiao', '2025-05-11 07:37:06'),
(5, NULL, '76000.00', 'DaGiao', '2025-05-11 10:19:55'),
(6, NULL, '68000.00', 'DangGiao', '2025-05-11 17:27:11'),
(7, NULL, '143000.00', 'DaGiao', '2025-05-12 06:39:03'),
(8, NULL, '51000.00', 'DangGiao', '2025-05-12 06:39:18'),
(9, NULL, '64000.00', 'DaGiao', '2025-05-12 06:57:42'),
(10, NULL, '304000.00', 'DaGiao', '2025-05-12 10:29:15'),
(11, NULL, '49000.00', 'DaGiao', '2025-05-12 10:31:29'),
(12, NULL, '51000.00', 'DaGiao', '2025-05-12 10:41:10'),
(13, NULL, '118000.00', 'Huy', '2025-05-12 10:49:43'),
(14, NULL, '601000.00', 'Huy', '2025-05-12 10:50:21'),
(15, NULL, '125000.00', 'DaXacNhan', '2025-04-27 19:10:20'),
(16, NULL, '87000.00', 'DangGiao', '2025-04-29 00:25:35'),
(17, NULL, '154000.00', 'DaGiao', '2025-04-29 21:40:50'),
(18, NULL, '98000.00', 'DaGiao', '2025-05-01 02:15:10'),
(19, NULL, '132000.00', 'Huy', '2025-05-01 18:30:25'),
(20, NULL, '67000.00', 'DaGiao', '2025-05-02 23:45:40'),
(21, NULL, '210000.00', 'DaXacNhan', '2025-05-13 19:20:15'),
(27, NULL, '64000.00', 'Huy', '2025-05-12 23:44:23'),
(28, NULL, '86000.00', 'DaXacNhan', '2025-05-13 01:16:08'),
(29, NULL, '66000.00', 'Huy', '2025-05-13 06:11:18'),
(30, NULL, '16000.00', 'DaXacNhan', '2025-05-13 06:12:23'),
(31, NULL, '32000.00', 'DangGiao', '2025-05-13 06:38:43'),
(32, NULL, '31000.00', 'DaXacNhan', '2025-05-13 06:39:07'),
(33, NULL, '19000.00', 'Huy', '2025-05-15 03:19:31'),
(34, NULL, '66000.00', 'Huy', '2025-05-15 03:20:01'),
(35, NULL, '141000.00', 'ChoXacNhan', '2025-05-15 03:55:14'),
(36, NULL, '60000.00', 'ChoXacNhan', '2025-05-15 03:55:27'),
(37, NULL, '226000.00', 'DaGiao', '2025-05-15 03:56:38'),
(38, NULL, '24000.00', 'DangGiao', '2025-05-15 03:56:51'),
(39, 2, '50000.00', 'DangGiao', '2025-05-15 05:10:09'),
(41, NULL, '66000.00', 'Huy', '2025-05-16 00:20:18'),
(42, NULL, '49000.00', 'Huy', '2025-05-16 00:20:58'),
(43, NULL, '154000.00', 'Huy', '2025-05-16 00:26:01'),
(44, NULL, '88000.00', 'Huy', '2025-05-16 00:28:46'),
(45, NULL, '48000.00', 'Huy', '2025-05-16 00:39:35'),
(46, NULL, '264000.00', 'Huy', '2025-05-16 08:08:30'),
(47, NULL, '44000.00', 'Huy', '2025-05-16 08:09:02'),
(48, 3, '30000.00', 'Huy', '2025-05-16 09:14:09'),
(49, 3, '30000.00', 'Huy', '2025-05-16 09:15:18'),
(50, 3, '45000.00', 'Huy', '2025-05-16 09:15:37'),
(51, 3, '30000.00', 'Huy', '2025-05-16 09:21:55'),
(52, 3, '47000.00', 'Huy', '2025-05-16 09:27:23'),
(53, 3, '44000.00', 'Huy', '2025-05-16 09:29:04'),
(54, 3, '105000.00', 'DangGiao', '2025-05-16 09:37:27'),
(55, 3, '135000.00', 'DaGiao', '2025-05-16 09:47:18'),
(56, 3, '44000.00', 'Huy', '2025-05-16 09:51:23'),
(57, 3, '88000.00', 'Huy', '2025-05-16 09:52:47'),
(58, 3, '176000.00', 'Huy', '2025-05-16 10:10:47'),
(59, 3, '176000.00', 'Huy', '2025-05-16 10:21:54'),
(60, 3, '176000.00', 'Huy', '2025-05-16 10:30:15'),
(61, 3, '176000.00', 'Huy', '2025-05-16 11:02:11'),
(62, 3, '176000.00', 'Huy', '2025-05-16 11:10:47'),
(63, 3, '220000.00', 'Huy', '2025-05-16 11:25:13'),
(64, 3, '220000.00', 'Huy', '2025-05-16 11:31:16'),
(65, 3, '30000.00', 'Huy', '2025-05-16 11:52:06'),
(66, 3, '30000.00', 'Huy', '2025-05-16 11:52:27'),
(67, 2, '44000.00', 'Huy', '2025-05-16 12:16:33'),
(68, 2, '94000.00', 'DaXacNhan', '2025-05-16 12:18:11'),
(69, 2, '225000.00', 'Huy', '2025-05-17 13:25:06'),
(70, 2, '92000.00', 'ChoXacNhan', '2025-05-18 12:16:34'),
(71, 2, '30000.00', 'Huy', '2025-05-19 00:39:46'),
(72, 2, '46000.00', 'Huy', '2025-05-19 00:39:58'),
(73, NULL, '54000.00', 'Huy', '2025-05-19 00:40:20'),
(74, 3, '239000.00', 'Huy', '2025-05-19 00:40:42'),
(75, 3, '81000.00', 'Huy', '2025-05-19 08:19:42'),
(76, 3, '278000.00', 'ChoXacNhan', '2025-05-19 08:33:17'),
(77, 3, '19000.00', 'ChoXacNhan', '2025-05-19 12:21:36'),
(78, 3, '33000.00', 'ChoXacNhan', '2025-05-20 15:29:21'),
(79, 2, '51000.00', 'ChoXacNhan', '2025-04-01 01:00:00'),
(80, 3, '48000.00', 'DaXacNhan', '2025-04-01 03:15:00'),
(81, 4, '53000.00', 'DangGiao', '2025-04-01 07:30:00'),
(82, 2, '50000.00', 'DaGiao', '2025-04-01 11:45:00'),
(83, 3, '30000.00', 'Huy', '2025-04-02 02:00:00'),
(84, 4, '52000.00', 'ChoXacNhan', '2025-04-02 06:15:00'),
(85, 2, '66000.00', 'DaXacNhan', '2025-04-02 10:30:00'),
(86, 3, '57000.00', 'DangGiao', '2025-04-03 03:00:00'),
(87, 4, '49000.00', 'DaGiao', '2025-04-03 08:15:00'),
(88, 2, '15000.00', 'Huy', '2025-04-03 12:30:00'),
(89, 3, '56000.00', 'ChoXacNhan', '2025-04-04 01:30:00'),
(90, 4, '65000.00', 'DaXacNhan', '2025-04-04 04:45:00'),
(91, 2, '55000.00', 'DangGiao', '2025-04-04 09:00:00'),
(92, 3, '32000.00', 'DaGiao', '2025-04-04 13:15:00'),
(93, 4, '47000.00', 'Huy', '2025-04-05 02:30:00'),
(94, 2, '19000.00', 'ChoXacNhan', '2025-04-05 06:45:00'),
(95, 3, '34000.00', 'DaXacNhan', '2025-04-05 11:00:00'),
(96, 3, '87000.00', 'Huy', '2025-05-20 17:45:00'),
(97, 3, '288000.00', 'ChoXacNhan', '2025-05-21 06:02:37'),
(98, 3, '30000.00', 'ChoXacNhan', '2025-05-21 06:04:27'),
(99, 3, '172000.00', 'ChoXacNhan', '2025-05-21 06:18:00'),
(100, 3, '33000.00', 'ChoXacNhan', '2025-05-21 06:33:32'),
(101, 3, '72000.00', 'ChoXacNhan', '2025-05-21 06:54:22'),
(102, 3, '18000.00', 'ChoXacNhan', '2025-05-21 06:54:42'),
(103, 3, '70000.00', 'Huy', '2025-05-21 06:59:32'),
(104, 2, '68000.00', 'ChoXacNhan', '2025-05-21 08:28:13'),
(105, 635, '79000.00', 'ChoXacNhan', '2025-05-22 00:42:09'),
(106, 2, '331000.00', 'ChoXacNhan', '2025-05-22 01:55:57'),
(107, 2, '70000.00', 'Huy', '2025-05-22 02:01:44'),
(108, 2, '152000.00', 'ChoXacNhan', '2025-05-22 02:06:14'),
(109, 2, '99000.00', 'Huy', '2025-05-22 03:31:35'),
(110, 2, '99000.00', 'ChoXacNhan', '2025-05-22 03:35:05'),
(111, 10, '18000.00', 'ChoXacNhan', '2025-05-22 11:49:55'),
(112, NULL, '0.00', 'DaGiao', '2024-12-31 17:00:00'),
(113, 3, '31000.00', 'DaGiao', '2025-05-23 14:04:23'),
(114, 3, '53000.00', 'ChoXacNhan', '2025-05-23 16:17:50'),
(115, 3, '114000.00', 'ChoXacNhan', '2025-05-24 02:53:56'),
(116, 3, '1036000.00', 'Huy', '2025-05-24 03:13:33'),
(117, 3, '99000.00', 'ChoXacNhan', '2025-05-24 03:14:16');

--
-- Bẫy `hoadon`
--
DELIMITER $$
CREATE TRIGGER `after_hoa_don_insert` AFTER INSERT ON `hoadon` FOR EACH ROW BEGIN
    IF NEW.TrangThai != 'Huy' THEN
        INSERT INTO thongke_hoadon (MaHoaDon, TongTien, NgayThongKe, TrangThai)
        VALUES (NEW.MaHoaDon, NEW.TongTien, NEW.NgayDat, NEW.TrangThai);
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `after_hoa_don_update` AFTER UPDATE ON `hoadon` FOR EACH ROW BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Lỗi trong trigger after_hoa_don_update';
    END;

    -- Khi hủy đơn hàng (từ bất kỳ trạng thái nào sang Huy)
    IF NEW.TrangThai = 'Huy' AND OLD.TrangThai != 'Huy' THEN
        -- Hoàn lại số lượng tồn kho nếu trạng thái cũ là hợp lệ
        IF OLD.TrangThai IN ('ChoXacNhan', 'DaXacNhan', 'DangGiao', 'DaGiao') THEN
            UPDATE sanpham sp
            JOIN (
                SELECT MaSanPham, SUM(SoLuong) AS TongSoLuong
                FROM hoadon_chitiet
                WHERE MaHoaDon = NEW.MaHoaDon
                GROUP BY MaSanPham
            ) hdc ON sp.MaSanPham = hdc.MaSanPham
            SET sp.SoLuongTon = sp.SoLuongTon + hdc.TongSoLuong;
        END IF;

        -- Giảm LuotMua nếu trạng thái cũ là hợp lệ
        IF OLD.TrangThai IN ('ChoXacNhan', 'DaXacNhan', 'DangGiao', 'DaGiao') THEN
            UPDATE thongke_sanpham tsp
            JOIN (
                SELECT MaSanPham, SUM(SoLuong) AS TongSoLuong
                FROM hoadon_chitiet
                WHERE MaHoaDon = NEW.MaHoaDon
                GROUP BY MaSanPham
            ) hdc ON tsp.MaSanPham = hdc.MaSanPham
            SET tsp.LuotMua = GREATEST(tsp.LuotMua - hdc.TongSoLuong, 0),
                tsp.NgayCapNhat = CURRENT_TIMESTAMP;
        END IF;

        -- Xóa thongke_hoadon
        DELETE FROM thongke_hoadon 
        WHERE MaHoaDon = NEW.MaHoaDon;
    END IF;

    -- Khi chuyển từ trạng thái không hợp lệ sang DaXacNhan/DangGiao/DaGiao
    IF NEW.TrangThai IN ('DaXacNhan', 'DangGiao', 'DaGiao') AND OLD.TrangThai NOT IN ('ChoXacNhan', 'DaXacNhan', 'DangGiao', 'DaGiao') THEN
        -- Giảm số lượng tồn kho nếu chưa giảm
        UPDATE sanpham sp
        JOIN (
            SELECT MaSanPham, SUM(SoLuong) AS TongSoLuong
            FROM hoadon_chitiet
            WHERE MaHoaDon = NEW.MaHoaDon
            GROUP BY MaSanPham
        ) hdc ON sp.MaSanPham = hdc.MaSanPham
        SET sp.SoLuongTon = sp.SoLuongTon - hdc.TongSoLuong
        WHERE sp.SoLuongTon >= hdc.TongSoLuong;

        -- Tăng LuotMua nếu chưa tăng
        UPDATE thongke_sanpham tsp
        JOIN (
            SELECT MaSanPham, SUM(SoLuong) AS TongSoLuong
            FROM hoadon_chitiet
            WHERE MaHoaDon = NEW.MaHoaDon
            GROUP BY MaSanPham
        ) hdc ON tsp.MaSanPham = hdc.MaSanPham
        SET tsp.LuotMua = tsp.LuotMua + hdc.TongSoLuong,
            tsp.NgayCapNhat = CURRENT_TIMESTAMP;

        -- Cập nhật thongke_hoadon
        INSERT INTO thongke_hoadon (MaHoaDon, TongTien, NgayThongKe, TrangThai)
        VALUES (NEW.MaHoaDon, NEW.TongTien, NEW.NgayDat, NEW.TrangThai)
        ON DUPLICATE KEY UPDATE TongTien = NEW.TongTien, TrangThai = NEW.TrangThai, NgayThongKe = NEW.NgayDat;
    END IF;

    -- Cập nhật trạng thái thongke_hoadon nếu thay đổi trạng thái mà không phải hủy
    IF NEW.TrangThai != OLD.TrangThai AND OLD.TrangThai != 'Huy' THEN
        UPDATE thongke_hoadon
        SET TrangThai = NEW.TrangThai
        WHERE MaHoaDon = NEW.MaHoaDon;
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hoadon_chitiet`
--

CREATE TABLE `hoadon_chitiet` (
  `MaChiTiet` int(11) NOT NULL,
  `MaHoaDon` int(11) DEFAULT NULL,
  `MaSanPham` int(11) DEFAULT NULL,
  `SoLuong` int(11) NOT NULL,
  `DonGia` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `hoadon_chitiet`
--

INSERT INTO `hoadon_chitiet` (`MaChiTiet`, `MaHoaDon`, `MaSanPham`, `SoLuong`, `DonGia`) VALUES
(1, 1, 2, 1, '16000.00'),
(2, 1, 3, 2, '17000.00'),
(3, 1, 4, 1, '15000.00'),
(4, 1, 5, 2, '19000.00'),
(5, 2, 1, 3, '18000.00'),
(6, 3, 2, 2, '16000.00'),
(7, 4, 2, 1, '16000.00'),
(8, 4, 3, 1, '17000.00'),
(9, 4, 4, 1, '15000.00'),
(10, 5, 3, 1, '17000.00'),
(11, 5, 4, 1, '15000.00'),
(12, 5, 5, 1, '19000.00'),
(13, 5, 31, 1, '15000.00'),
(15, 6, 3, 2, '17000.00'),
(16, 6, 4, 1, '15000.00'),
(17, 6, 5, 1, '19000.00'),
(18, 7, 2, 2, '16000.00'),
(19, 7, 3, 3, '17000.00'),
(20, 7, 4, 4, '15000.00'),
(21, 8, 3, 3, '17000.00'),
(22, 9, 2, 4, '16000.00'),
(23, 10, 1, 1, '18000.00'),
(24, 10, 3, 3, '17000.00'),
(25, 10, 4, 12, '15000.00'),
(26, 10, 5, 1, '19000.00'),
(27, 10, 10, 3, '12000.00'),
(28, 11, 1, 1, '18000.00'),
(29, 11, 5, 1, '19000.00'),
(30, 11, 10, 1, '12000.00'),
(31, 12, 1, 1, '18000.00'),
(32, 12, 2, 1, '16000.00'),
(33, 12, 3, 1, '17000.00'),
(34, 13, 1, 2, '18000.00'),
(35, 13, 2, 3, '16000.00'),
(36, 13, 4, 1, '15000.00'),
(37, 13, 5, 1, '19000.00'),
(38, 14, 1, 5, '18000.00'),
(39, 14, 6, 20, '22000.00'),
(40, 14, 8, 1, '18000.00'),
(41, 14, 9, 1, '19000.00'),
(42, 14, 10, 2, '12000.00'),
(43, 14, 33, 1, '10000.00'),
(44, 15, 1, 2, '18000.00'),
(45, 15, 3, 1, '17000.00'),
(46, 15, 5, 3, '19000.00'),
(47, 16, 2, 2, '16000.00'),
(48, 16, 4, 1, '15000.00'),
(49, 16, 10, 3, '12000.00'),
(50, 17, 6, 2, '22000.00'),
(51, 17, 8, 1, '18000.00'),
(52, 17, 12, 4, '27000.00'),
(53, 18, 3, 1, '17000.00'),
(54, 18, 5, 1, '19000.00'),
(55, 18, 15, 2, '21000.00'),
(56, 19, 1, 3, '18000.00'),
(57, 19, 2, 2, '16000.00'),
(58, 19, 4, 1, '15000.00'),
(59, 19, 10, 2, '12000.00'),
(60, 20, 3, 1, '17000.00'),
(61, 20, 5, 2, '19000.00'),
(62, 20, 14, 1, '13000.00'),
(63, 21, 6, 3, '22000.00'),
(64, 21, 8, 2, '18000.00'),
(65, 21, 12, 3, '27000.00'),
(85, 27, 2, 4, '16000.00'),
(86, 28, 1, 3, '18000.00'),
(87, 28, 2, 2, '16000.00'),
(88, 29, 3, 3, '17000.00'),
(89, 29, 4, 1, '15000.00'),
(90, 30, 2, 1, '16000.00'),
(91, 31, 3, 1, '17000.00'),
(92, 31, 4, 1, '15000.00'),
(93, 32, 2, 1, '16000.00'),
(94, 32, 4, 1, '15000.00'),
(95, 33, 9, 1, '19000.00'),
(96, 34, 3, 3, '17000.00'),
(97, 34, 4, 1, '15000.00'),
(98, 35, 3, 1, '17000.00'),
(99, 35, 4, 7, '15000.00'),
(100, 35, 5, 1, '19000.00'),
(101, 36, 4, 4, '15000.00'),
(102, 37, 5, 5, '19000.00'),
(103, 37, 9, 5, '19000.00'),
(104, 37, 10, 3, '12000.00'),
(105, 38, 10, 2, '12000.00'),
(106, 39, 30, 1, '20000.00'),
(107, 39, 31, 1, '15000.00'),
(108, 39, 32, 1, '15000.00'),
(110, 41, 3, 3, '17000.00'),
(111, 41, 4, 1, '15000.00'),
(112, 42, 4, 1, '15000.00'),
(113, 42, 6, 1, '22000.00'),
(114, 42, 10, 1, '12000.00'),
(115, 43, 3, 4, '17000.00'),
(116, 43, 4, 3, '15000.00'),
(117, 43, 5, 1, '19000.00'),
(118, 43, 6, 1, '22000.00'),
(119, 44, 6, 4, '22000.00'),
(120, 45, 10, 4, '12000.00'),
(121, 46, 1, 13, '18000.00'),
(122, 46, 4, 2, '15000.00'),
(123, 47, 6, 2, '22000.00'),
(124, 48, 4, 2, '15000.00'),
(125, 49, 4, 2, '15000.00'),
(126, 50, 4, 3, '15000.00'),
(127, 51, 4, 2, '15000.00'),
(128, 52, 3, 1, '17000.00'),
(129, 52, 4, 2, '15000.00'),
(130, 53, 6, 2, '22000.00'),
(131, 54, 4, 7, '15000.00'),
(132, 55, 4, 9, '15000.00'),
(133, 56, 6, 2, '22000.00'),
(134, 57, 6, 4, '22000.00'),
(135, 58, 6, 8, '22000.00'),
(136, 59, 6, 8, '22000.00'),
(137, 60, 6, 8, '22000.00'),
(138, 61, 6, 8, '22000.00'),
(139, 62, 6, 8, '22000.00'),
(140, 63, 6, 10, '22000.00'),
(141, 64, 6, 10, '22000.00'),
(142, 65, 4, 2, '15000.00'),
(143, 66, 4, 2, '15000.00'),
(144, 67, 6, 2, '22000.00'),
(145, 68, 4, 2, '15000.00'),
(146, 68, 6, 2, '22000.00'),
(147, 68, 11, 2, '10000.00'),
(148, 69, 26, 5, '45000.00'),
(149, 70, 3, 1, '17000.00'),
(150, 70, 4, 5, '15000.00'),
(151, 71, 4, 1, '15000.00'),
(152, 71, 36, 1, '15000.00'),
(153, 72, 4, 1, '15000.00'),
(154, 72, 9, 1, '19000.00'),
(155, 72, 10, 1, '12000.00'),
(156, 73, 4, 1, '15000.00'),
(157, 73, 5, 1, '19000.00'),
(158, 73, 7, 1, '20000.00'),
(159, 74, 5, 1, '19000.00'),
(160, 74, 6, 10, '22000.00'),
(161, 75, 3, 1, '17000.00'),
(162, 75, 4, 3, '15000.00'),
(163, 75, 5, 1, '19000.00'),
(164, 76, 4, 4, '15000.00'),
(165, 76, 6, 6, '22000.00'),
(166, 76, 8, 2, '18000.00'),
(167, 76, 11, 5, '10000.00'),
(168, 77, 9, 1, '19000.00'),
(169, 78, 1, 1, '18000.00'),
(170, 78, 4, 1, '15000.00'),
(171, 79, 1, 2, '18000.00'),
(172, 79, 4, 1, '15000.00'),
(173, 80, 2, 3, '16000.00'),
(174, 81, 3, 2, '17000.00'),
(175, 81, 5, 1, '19000.00'),
(176, 82, 1, 1, '18000.00'),
(177, 82, 2, 2, '16000.00'),
(178, 83, 4, 2, '15000.00'),
(179, 84, 2, 1, '16000.00'),
(180, 84, 3, 1, '17000.00'),
(181, 84, 5, 1, '19000.00'),
(182, 85, 1, 2, '18000.00'),
(183, 85, 4, 2, '15000.00'),
(184, 86, 5, 3, '19000.00'),
(185, 87, 2, 2, '16000.00'),
(186, 87, 3, 1, '17000.00'),
(187, 88, 4, 1, '15000.00'),
(188, 89, 1, 1, '18000.00'),
(189, 89, 5, 2, '19000.00'),
(190, 90, 2, 1, '16000.00'),
(191, 90, 3, 2, '17000.00'),
(192, 90, 4, 1, '15000.00'),
(193, 91, 1, 2, '18000.00'),
(194, 91, 5, 1, '19000.00'),
(195, 92, 2, 2, '16000.00'),
(196, 93, 3, 1, '17000.00'),
(197, 93, 4, 2, '15000.00'),
(198, 94, 5, 1, '19000.00'),
(199, 95, 1, 1, '18000.00'),
(200, 95, 2, 1, '16000.00'),
(201, 96, 2, 1, '16000.00'),
(202, 96, 3, 1, '17000.00'),
(203, 96, 4, 1, '15000.00'),
(204, 96, 5, 1, '19000.00'),
(205, 96, 7, 1, '20000.00'),
(206, 97, 1, 1, '18000.00'),
(207, 97, 2, 7, '16000.00'),
(208, 97, 4, 3, '15000.00'),
(209, 97, 5, 3, '19000.00'),
(210, 97, 7, 1, '20000.00'),
(211, 97, 8, 2, '18000.00'),
(212, 98, 4, 2, '15000.00'),
(213, 99, 3, 7, '17000.00'),
(214, 99, 4, 1, '15000.00'),
(215, 99, 5, 2, '19000.00'),
(216, 100, 2, 1, '16000.00'),
(217, 100, 3, 1, '17000.00'),
(218, 101, 3, 1, '17000.00'),
(219, 101, 4, 1, '15000.00'),
(220, 101, 6, 1, '22000.00'),
(221, 101, 8, 1, '18000.00'),
(222, 102, 1, 1, '18000.00'),
(223, 103, 1, 1, '18000.00'),
(224, 103, 3, 1, '17000.00'),
(225, 103, 4, 1, '15000.00'),
(226, 103, 7, 1, '20000.00'),
(227, 104, 3, 4, '17000.00'),
(228, 105, 1, 1, '18000.00'),
(229, 105, 3, 1, '17000.00'),
(230, 105, 4, 1, '15000.00'),
(231, 105, 10, 1, '12000.00'),
(232, 105, 37, 1, '17000.00'),
(233, 106, 2, 2, '16000.00'),
(234, 106, 3, 2, '17000.00'),
(235, 106, 4, 4, '15000.00'),
(236, 106, 5, 2, '19000.00'),
(237, 106, 6, 1, '22000.00'),
(238, 106, 7, 1, '20000.00'),
(239, 106, 8, 1, '18000.00'),
(240, 106, 11, 1, '10000.00'),
(241, 106, 12, 1, '27000.00'),
(242, 106, 38, 2, '35000.00'),
(243, 107, 2, 1, '16000.00'),
(244, 107, 4, 1, '15000.00'),
(245, 107, 5, 1, '19000.00'),
(246, 107, 7, 1, '20000.00'),
(247, 108, 8, 5, '18000.00'),
(248, 108, 9, 2, '19000.00'),
(249, 108, 10, 2, '12000.00'),
(250, 109, 2, 3, '16000.00'),
(251, 109, 3, 1, '17000.00'),
(252, 109, 4, 1, '15000.00'),
(253, 109, 5, 1, '19000.00'),
(254, 110, 2, 3, '16000.00'),
(255, 110, 3, 1, '17000.00'),
(256, 110, 4, 1, '15000.00'),
(257, 110, 5, 1, '19000.00'),
(258, 111, 1, 1, '18000.00'),
(259, 113, 2, 1, '16000.00'),
(260, 113, 4, 1, '15000.00'),
(261, 114, 1, 2, '18000.00'),
(262, 114, 3, 1, '17000.00'),
(263, 115, 7, 1, '20000.00'),
(264, 115, 8, 1, '18000.00'),
(265, 115, 9, 4, '19000.00'),
(266, 116, 2, 1, '16000.00'),
(267, 116, 4, 44, '15000.00'),
(268, 116, 8, 20, '18000.00'),
(269, 117, 2, 1, '16000.00'),
(270, 117, 3, 3, '17000.00'),
(271, 117, 4, 1, '15000.00'),
(272, 117, 37, 1, '17000.00');

--
-- Bẫy `hoadon_chitiet`
--
DELIMITER $$
CREATE TRIGGER `after_hoa_don_chitiet_insert` AFTER INSERT ON `hoadon_chitiet` FOR EACH ROW BEGIN
    DECLARE v_trang_thai ENUM('ChoXacNhan', 'DaXacNhan', 'DangGiao', 'DaGiao', 'Huy');

    SELECT TrangThai INTO v_trang_thai
    FROM hoadon
    WHERE MaHoaDon = NEW.MaHoaDon;

    IF NEW.MaSanPham IS NOT NULL AND v_trang_thai IN ('ChoXacNhan', 'DaXacNhan', 'DangGiao', 'DaGiao') THEN
        -- Giảm số lượng tồn kho
        UPDATE sanpham
        SET SoLuongTon = SoLuongTon - NEW.SoLuong
        WHERE MaSanPham = NEW.MaSanPham
        AND SoLuongTon >= NEW.SoLuong;

        -- Cập nhật LuotMua
        IF EXISTS (SELECT 1 FROM thongke_sanpham WHERE MaSanPham = NEW.MaSanPham) THEN
            UPDATE thongke_sanpham 
            SET LuotMua = LuotMua + NEW.SoLuong,
                NgayCapNhat = CURRENT_TIMESTAMP
            WHERE MaSanPham = NEW.MaSanPham;
        ELSE
            INSERT INTO thongke_sanpham (MaSanPham, LuotMua, NgayCapNhat)
            VALUES (NEW.MaSanPham, NEW.SoLuong, CURRENT_TIMESTAMP);
        END IF;
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `loaisanpham`
--

CREATE TABLE `loaisanpham` (
  `MaLoai` int(11) NOT NULL,
  `TenLoai` varchar(100) NOT NULL,
  `HinhAnh` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `loaisanpham`
--

INSERT INTO `loaisanpham` (`MaLoai`, `TenLoai`, `HinhAnh`) VALUES
(1, 'Snack Mặn', 'snackman.jpg'),
(2, 'Snack Ngọt', 'snackngot.jpg'),
(3, 'Kẹo và Socola', 'keo_socola.jpg'),
(4, 'Bánh Quy và Bánh Ngọt', 'banhquy.jpg'),
(5, 'Bánh Tráng', 'banhtrang.jpg'),
(6, 'Trái Cây Sấy Khô', 'traicaysay.jpg'),
(7, 'Các Loại Hạt', 'cacloaihat.jpg');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nguoidung`
--

CREATE TABLE `nguoidung` (
  `MaNguoiDung` int(11) NOT NULL,
  `TenDangNhap` varchar(50) NOT NULL,
  `MatKhau` varchar(255) NOT NULL,
  `HoTen` varchar(100) NOT NULL,
  `DiaChi` varchar(255) DEFAULT NULL,
  `SoDienThoai` varchar(15) DEFAULT NULL,
  `VaiTro` enum('QuanLy','KhachHang') DEFAULT 'KhachHang',
  `NgayTao` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `nguoidung`
--

INSERT INTO `nguoidung` (`MaNguoiDung`, `TenDangNhap`, `MatKhau`, `HoTen`, `DiaChi`, `SoDienThoai`, `VaiTro`, `NgayTao`) VALUES
(2, 'khach2', '$2y$10$XL2olN3Hq5RHiTg2hquRkOrOnIHN2DOTDAh2fB.gOmPv31/rj6yx.', 'Võ Dư Bảo Huỳnh', 'Long Xuyên', '0375396878', 'KhachHang', '2025-05-15 05:09:44'),
(3, 'khach1', '$2y$10$ZHZ4B6AA17J/FxIOUjY.wuqWlmiXXoI9YdRcxuEOlOsBR3lGfyaxi', 'Võ Dư Bảo Huỳnh', 'Kiên Giang', '0375396878', 'KhachHang', '2025-05-16 09:12:16'),
(4, 'khach4', '$2y$10$fakehash4', 'Khach Hang 4', 'Ha Noi', '0901234004', 'KhachHang', '2025-03-01 01:00:00'),
(5, 'khach5', '$2y$10$fakehash5', 'Khach Hang 5', 'Da Nang', '0901234005', 'KhachHang', '2025-03-01 01:00:00'),
(6, 'khach6', '$2y$10$fakehash6', 'Khach Hang 6', 'HCM', '0901234006', 'KhachHang', '2025-03-01 01:00:00'),
(7, 'khach7', '$2y$10$fakehash7', 'Khach Hang 7', 'Ha Noi', '0901234007', 'KhachHang', '2025-03-01 01:00:00'),
(8, 'khach8', '$2y$10$fakehash8', 'Khach Hang 8', 'Da Nang', '0901234008', 'KhachHang', '2025-03-01 01:00:00'),
(9, 'khach9', '$2y$10$fakehash9', 'Khach Hang 9', 'HCM', '0901234009', 'KhachHang', '2025-03-01 01:00:00'),
(10, 'khach10', '$2y$10$fakehash10', 'Khach Hang 10', 'Ha Noi', '0901234010', 'KhachHang', '2025-03-01 01:00:00'),
(11, 'khach11', '$2y$10$fakehash11', 'Khach Hang 11', 'Da Nang', '0901234011', 'KhachHang', '2025-03-01 01:00:00'),
(12, 'khach12', '$2y$10$fakehash12', 'Khach Hang 12', 'HCM', '0901234012', 'KhachHang', '2025-03-01 01:00:00'),
(13, 'khach13', '$2y$10$fakehash13', 'Khach Hang 13', 'Ha Noi', '0901234013', 'KhachHang', '2025-03-01 01:00:00'),
(14, 'khach14', '$2y$10$fakehash14', 'Khach Hang 14', 'Da Nang', '0901234014', 'KhachHang', '2025-03-01 01:00:00'),
(15, 'khach15', '$2y$10$fakehash15', 'Khach Hang 15', 'HCM', '0901234015', 'KhachHang', '2025-03-01 01:00:00'),
(16, 'khach16', '$2y$10$fakehash16', 'Khach Hang 16', 'Ha Noi', '0901234016', 'KhachHang', '2025-03-01 01:00:00'),
(17, 'khach17', '$2y$10$fakehash17', 'Khach Hang 17', 'Da Nang', '0901234017', 'KhachHang', '2025-03-01 01:00:00'),
(18, 'khach18', '$2y$10$fakehash18', 'Khach Hang 18', 'HCM', '0901234018', 'KhachHang', '2025-03-01 01:00:00'),
(19, 'khach19', '$2y$10$fakehash19', 'Khach Hang 19', 'Ha Noi', '0901234019', 'KhachHang', '2025-03-01 01:00:00'),
(20, 'khach20', '$2y$10$fakehash20', 'Khach Hang 20', 'Da Nang', '0901234020', 'KhachHang', '2025-03-01 01:00:00'),
(21, 'khach21', '$2y$10$fakehash21', 'Khach Hang 21', 'HCM', '0901234021', 'KhachHang', '2025-03-01 01:00:00'),
(22, 'khach22', '$2y$10$fakehash22', 'Khach Hang 22', 'Ha Noi', '0901234022', 'KhachHang', '2025-03-01 01:00:00'),
(23, 'khach23', '$2y$10$fakehash23', 'Khach Hang 23', 'Da Nang', '0901234023', 'KhachHang', '2025-03-01 01:00:00'),
(24, 'khach24', '$2y$10$fakehash24', 'Khach Hang 24', 'HCM', '0901234024', 'KhachHang', '2025-03-01 01:00:00'),
(25, 'khach25', '$2y$10$fakehash25', 'Khach Hang 25', 'Ha Noi', '0901234025', 'KhachHang', '2025-03-01 01:00:00'),
(26, 'khach26', '$2y$10$fakehash26', 'Khach Hang 26', 'Da Nang', '0901234026', 'KhachHang', '2025-03-01 01:00:00'),
(27, 'khach27', '$2y$10$fakehash27', 'Khach Hang 27', 'HCM', '0901234027', 'KhachHang', '2025-03-01 01:00:00'),
(28, 'khach28', '$2y$10$fakehash28', 'Khach Hang 28', 'Ha Noi', '0901234028', 'KhachHang', '2025-03-01 01:00:00'),
(29, 'khach29', '$2y$10$fakehash29', 'Khach Hang 29', 'Da Nang', '0901234029', 'KhachHang', '2025-03-01 01:00:00'),
(30, 'khach30', '$2y$10$fakehash30', 'Khach Hang 30', 'HCM', '0901234030', 'KhachHang', '2025-03-01 01:00:00'),
(31, 'khach31', '$2y$10$fakehash31', 'Khach Hang 31', 'Ha Noi', '0901234031', 'KhachHang', '2025-03-01 01:00:00'),
(32, 'khach32', '$2y$10$fakehash32', 'Khach Hang 32', 'Da Nang', '0901234032', 'KhachHang', '2025-03-01 01:00:00'),
(33, 'khach33', '$2y$10$fakehash33', 'Khach Hang 33', 'HCM', '0901234033', 'KhachHang', '2025-03-01 01:00:00'),
(34, 'khach34', '$2y$10$fakehash34', 'Khach Hang 34', 'Ha Noi', '0901234034', 'KhachHang', '2025-03-01 01:00:00'),
(35, 'khach35', '$2y$10$fakehash35', 'Khach Hang 35', 'Da Nang', '0901234035', 'KhachHang', '2025-03-01 01:00:00'),
(36, 'khach36', '$2y$10$fakehash36', 'Khach Hang 36', 'HCM', '0901234036', 'KhachHang', '2025-03-01 01:00:00'),
(37, 'khach37', '$2y$10$fakehash37', 'Khach Hang 37', 'Ha Noi', '0901234037', 'KhachHang', '2025-03-01 01:00:00'),
(38, 'khach38', '$2y$10$fakehash38', 'Khach Hang 38', 'Da Nang', '0901234038', 'KhachHang', '2025-03-01 01:00:00'),
(39, 'khach39', '$2y$10$fakehash39', 'Khach Hang 39', 'HCM', '0901234039', 'KhachHang', '2025-03-01 01:00:00'),
(40, 'khach40', '$2y$10$fakehash40', 'Khach Hang 40', 'Ha Noi', '0901234040', 'KhachHang', '2025-03-01 01:00:00'),
(41, 'khach41', '$2y$10$fakehash41', 'Khach Hang 41', 'Da Nang', '0901234041', 'KhachHang', '2025-03-01 01:00:00'),
(42, 'khach42', '$2y$10$fakehash42', 'Khach Hang 42', 'HCM', '0901234042', 'KhachHang', '2025-03-01 01:00:00'),
(43, 'khach43', '$2y$10$fakehash43', 'Khach Hang 43', 'Ha Noi', '0901234043', 'KhachHang', '2025-03-01 01:00:00'),
(44, 'khach44', '$2y$10$fakehash44', 'Khach Hang 44', 'Da Nang', '0901234044', 'KhachHang', '2025-03-01 01:00:00'),
(45, 'khach45', '$2y$10$fakehash45', 'Khach Hang 45', 'HCM', '0901234045', 'KhachHang', '2025-03-01 01:00:00'),
(46, 'khach46', '$2y$10$fakehash46', 'Khach Hang 46', 'Ha Noi', '0901234046', 'KhachHang', '2025-03-01 01:00:00'),
(47, 'khach47', '$2y$10$fakehash47', 'Khach Hang 47', 'Da Nang', '0901234047', 'KhachHang', '2025-03-01 01:00:00'),
(48, 'khach48', '$2y$10$fakehash48', 'Khach Hang 48', 'HCM', '0901234048', 'KhachHang', '2025-03-01 01:00:00'),
(49, 'khach49', '$2y$10$fakehash49', 'Khach Hang 49', 'Ha Noi', '0901234049', 'KhachHang', '2025-03-01 01:00:00'),
(50, 'khach50', '$2y$10$fakehash50', 'Khach Hang 50', 'Da Nang', '0901234050', 'KhachHang', '2025-03-01 01:00:00'),
(51, 'khach51', '$2y$10$fakehash51', 'Khach Hang 51', 'HCM', '0901234051', 'KhachHang', '2025-03-01 01:00:00'),
(52, 'khach52', '$2y$10$fakehash52', 'Khach Hang 52', 'Ha Noi', '0901234052', 'KhachHang', '2025-03-01 01:00:00'),
(53, 'khach53', '$2y$10$fakehash53', 'Khach Hang 53', 'Da Nang', '0901234053', 'KhachHang', '2025-03-01 01:00:00'),
(54, 'khach54', '$2y$10$fakehash54', 'Khach Hang 54', 'HCM', '0901234054', 'KhachHang', '2025-03-01 01:00:00'),
(55, 'khach55', '$2y$10$fakehash55', 'Khach Hang 55', 'Ha Noi', '0901234055', 'KhachHang', '2025-03-01 01:00:00'),
(56, 'khach56', '$2y$10$fakehash56', 'Khach Hang 56', 'Da Nang', '0901234056', 'KhachHang', '2025-03-01 01:00:00'),
(57, 'khach57', '$2y$10$fakehash57', 'Khach Hang 57', 'HCM', '0901234057', 'KhachHang', '2025-03-01 01:00:00'),
(58, 'khach58', '$2y$10$fakehash58', 'Khach Hang 58', 'Ha Noi', '0901234058', 'KhachHang', '2025-03-01 01:00:00'),
(59, 'khach59', '$2y$10$fakehash59', 'Khach Hang 59', 'Da Nang', '0901234059', 'KhachHang', '2025-03-01 01:00:00'),
(60, 'khach60', '$2y$10$fakehash60', 'Khach Hang 60', 'HCM', '0901234060', 'KhachHang', '2025-03-01 01:00:00'),
(61, 'khach61', '$2y$10$fakehash61', 'Khach Hang 61', 'Ha Noi', '0901234061', 'KhachHang', '2025-03-01 01:00:00'),
(62, 'khach62', '$2y$10$fakehash62', 'Khach Hang 62', 'Da Nang', '0901234062', 'KhachHang', '2025-03-01 01:00:00'),
(63, 'khach63', '$2y$10$fakehash63', 'Khach Hang 63', 'HCM', '0901234063', 'KhachHang', '2025-03-01 01:00:00'),
(64, 'khach64', '$2y$10$fakehash64', 'Khach Hang 64', 'Ha Noi', '0901234064', 'KhachHang', '2025-03-01 01:00:00'),
(65, 'khach65', '$2y$10$fakehash65', 'Khach Hang 65', 'Da Nang', '0901234065', 'KhachHang', '2025-03-01 01:00:00'),
(66, 'khach66', '$2y$10$fakehash66', 'Khach Hang 66', 'HCM', '0901234066', 'KhachHang', '2025-03-01 01:00:00'),
(67, 'khach67', '$2y$10$fakehash67', 'Khach Hang 67', 'Ha Noi', '0901234067', 'KhachHang', '2025-03-01 01:00:00'),
(68, 'khach68', '$2y$10$fakehash68', 'Khach Hang 68', 'Da Nang', '0901234068', 'KhachHang', '2025-03-01 01:00:00'),
(69, 'khach69', '$2y$10$fakehash69', 'Khach Hang 69', 'HCM', '0901234069', 'KhachHang', '2025-03-01 01:00:00'),
(70, 'khach70', '$2y$10$fakehash70', 'Khach Hang 70', 'Ha Noi', '0901234070', 'KhachHang', '2025-03-01 01:00:00'),
(71, 'khach71', '$2y$10$fakehash71', 'Khach Hang 71', 'Da Nang', '0901234071', 'KhachHang', '2025-03-01 01:00:00'),
(72, 'khach72', '$2y$10$fakehash72', 'Khach Hang 72', 'HCM', '0901234072', 'KhachHang', '2025-03-01 01:00:00'),
(73, 'khach73', '$2y$10$fakehash73', 'Khach Hang 73', 'Ha Noi', '0901234073', 'KhachHang', '2025-03-01 01:00:00'),
(74, 'khach74', '$2y$10$fakehash74', 'Khach Hang 74', 'Da Nang', '0901234074', 'KhachHang', '2025-03-01 01:00:00'),
(75, 'khach75', '$2y$10$fakehash75', 'Khach Hang 75', 'HCM', '0901234075', 'KhachHang', '2025-03-01 01:00:00'),
(76, 'khach76', '$2y$10$fakehash76', 'Khach Hang 76', 'Ha Noi', '0901234076', 'KhachHang', '2025-03-01 01:00:00'),
(77, 'khach77', '$2y$10$fakehash77', 'Khach Hang 77', 'Da Nang', '0901234077', 'KhachHang', '2025-03-01 01:00:00'),
(78, 'khach78', '$2y$10$fakehash78', 'Khach Hang 78', 'HCM', '0901234078', 'KhachHang', '2025-03-01 01:00:00'),
(79, 'khach79', '$2y$10$fakehash79', 'Khach Hang 79', 'Ha Noi', '0901234079', 'KhachHang', '2025-03-01 01:00:00'),
(80, 'khach80', '$2y$10$fakehash80', 'Khach Hang 80', 'Da Nang', '0901234080', 'KhachHang', '2025-03-01 01:00:00'),
(81, 'khach81', '$2y$10$fakehash81', 'Khach Hang 81', 'HCM', '0901234081', 'KhachHang', '2025-03-01 01:00:00'),
(82, 'khach82', '$2y$10$fakehash82', 'Khach Hang 82', 'Ha Noi', '0901234082', 'KhachHang', '2025-03-01 01:00:00'),
(83, 'khach83', '$2y$10$fakehash83', 'Khach Hang 83', 'Da Nang', '0901234083', 'KhachHang', '2025-03-01 01:00:00'),
(84, 'khach84', '$2y$10$fakehash84', 'Khach Hang 84', 'HCM', '0901234084', 'KhachHang', '2025-03-01 01:00:00'),
(85, 'khach85', '$2y$10$fakehash85', 'Khach Hang 85', 'Ha Noi', '0901234085', 'KhachHang', '2025-03-01 01:00:00'),
(86, 'khach86', '$2y$10$fakehash86', 'Khach Hang 86', 'Da Nang', '0901234086', 'KhachHang', '2025-03-01 01:00:00'),
(87, 'khach87', '$2y$10$fakehash87', 'Khach Hang 87', 'HCM', '0901234087', 'KhachHang', '2025-03-01 01:00:00'),
(88, 'khach88', '$2y$10$fakehash88', 'Khach Hang 88', 'Ha Noi', '0901234088', 'KhachHang', '2025-03-01 01:00:00'),
(89, 'khach89', '$2y$10$fakehash89', 'Khach Hang 89', 'Da Nang', '0901234089', 'KhachHang', '2025-03-01 01:00:00'),
(90, 'khach90', '$2y$10$fakehash90', 'Khach Hang 90', 'HCM', '0901234090', 'KhachHang', '2025-03-01 01:00:00'),
(91, 'khach91', '$2y$10$fakehash91', 'Khach Hang 91', 'Ha Noi', '0901234091', 'KhachHang', '2025-03-01 01:00:00'),
(92, 'khach92', '$2y$10$fakehash92', 'Khach Hang 92', 'Da Nang', '0901234092', 'KhachHang', '2025-03-01 01:00:00'),
(93, 'khach93', '$2y$10$fakehash93', 'Khach Hang 93', 'HCM', '0901234093', 'KhachHang', '2025-03-01 01:00:00'),
(94, 'khach94', '$2y$10$fakehash94', 'Khach Hang 94', 'Ha Noi', '0901234094', 'KhachHang', '2025-03-01 01:00:00'),
(95, 'khach95', '$2y$10$fakehash95', 'Khach Hang 95', 'Da Nang', '0901234095', 'KhachHang', '2025-03-01 01:00:00'),
(96, 'khach96', '$2y$10$fakehash96', 'Khach Hang 96', 'HCM', '0901234096', 'KhachHang', '2025-03-01 01:00:00'),
(97, 'khach97', '$2y$10$fakehash97', 'Khach Hang 97', 'Ha Noi', '0901234097', 'KhachHang', '2025-03-01 01:00:00'),
(98, 'khach98', '$2y$10$fakehash98', 'Khach Hang 98', 'Da Nang', '0901234098', 'KhachHang', '2025-03-01 01:00:00'),
(99, 'khach99', '$2y$10$fakehash99', 'Khach Hang 99', 'HCM', '0901234099', 'KhachHang', '2025-03-01 01:00:00'),
(100, 'khach100', '$2y$10$fakehash100', 'Khach Hang 100', 'Ha Noi', '0901234100', 'KhachHang', '2025-03-01 01:00:00'),
(101, 'khach101', '$2y$10$fakehash101', 'Khach Hang 101', 'Da Nang', '0901234101', 'KhachHang', '2025-03-01 01:00:00'),
(102, 'khach102', '$2y$10$fakehash102', 'Khach Hang 102', 'HCM', '0901234102', 'KhachHang', '2025-03-01 01:00:00'),
(103, 'khach103', '$2y$10$fakehash103', 'Khach Hang 103', 'Ha Noi', '0901234103', 'KhachHang', '2025-03-01 01:00:00'),
(104, 'khach104', '$2y$10$fakehash104', 'Khach Hang 104', 'Da Nang', '0901234104', 'KhachHang', '2025-03-01 01:00:00'),
(105, 'khach105', '$2y$10$fakehash105', 'Khach Hang 105', 'HCM', '0901234105', 'KhachHang', '2025-03-01 01:00:00'),
(106, 'khach106', '$2y$10$fakehash106', 'Khach Hang 106', 'Ha Noi', '0901234106', 'KhachHang', '2025-03-01 01:00:00'),
(107, 'khach107', '$2y$10$fakehash107', 'Khach Hang 107', 'Da Nang', '0901234107', 'KhachHang', '2025-03-01 01:00:00'),
(108, 'khach108', '$2y$10$fakehash108', 'Khach Hang 108', 'HCM', '0901234108', 'KhachHang', '2025-03-01 01:00:00'),
(109, 'khach109', '$2y$10$fakehash109', 'Khach Hang 109', 'Ha Noi', '0901234109', 'KhachHang', '2025-03-01 01:00:00'),
(110, 'khach110', '$2y$10$fakehash110', 'Khach Hang 110', 'Da Nang', '0901234110', 'KhachHang', '2025-03-01 01:00:00'),
(111, 'khach111', '$2y$10$fakehash111', 'Khach Hang 111', 'HCM', '0901234111', 'KhachHang', '2025-03-01 01:00:00'),
(112, 'khach112', '$2y$10$fakehash112', 'Khach Hang 112', 'Ha Noi', '0901234112', 'KhachHang', '2025-03-01 01:00:00'),
(113, 'khach113', '$2y$10$fakehash113', 'Khach Hang 113', 'Da Nang', '0901234113', 'KhachHang', '2025-03-01 01:00:00'),
(114, 'khach114', '$2y$10$fakehash114', 'Khach Hang 114', 'HCM', '0901234114', 'KhachHang', '2025-03-01 01:00:00'),
(115, 'khach115', '$2y$10$fakehash115', 'Khach Hang 115', 'Ha Noi', '0901234115', 'KhachHang', '2025-03-01 01:00:00'),
(116, 'khach116', '$2y$10$fakehash116', 'Khach Hang 116', 'Da Nang', '0901234116', 'KhachHang', '2025-03-01 01:00:00'),
(117, 'khach117', '$2y$10$fakehash117', 'Khach Hang 117', 'HCM', '0901234117', 'KhachHang', '2025-03-01 01:00:00'),
(118, 'khach118', '$2y$10$fakehash118', 'Khach Hang 118', 'Ha Noi', '0901234118', 'KhachHang', '2025-03-01 01:00:00'),
(119, 'khach119', '$2y$10$fakehash119', 'Khach Hang 119', 'Da Nang', '0901234119', 'KhachHang', '2025-03-01 01:00:00'),
(120, 'khach120', '$2y$10$fakehash120', 'Khach Hang 120', 'HCM', '0901234120', 'KhachHang', '2025-03-01 01:00:00'),
(121, 'khach121', '$2y$10$fakehash121', 'Khach Hang 121', 'Ha Noi', '0901234121', 'KhachHang', '2025-03-01 01:00:00'),
(122, 'khach122', '$2y$10$fakehash122', 'Khach Hang 122', 'Da Nang', '0901234122', 'KhachHang', '2025-03-01 01:00:00'),
(123, 'khach123', '$2y$10$fakehash123', 'Khach Hang 123', 'HCM', '0901234123', 'KhachHang', '2025-03-01 01:00:00'),
(124, 'khach124', '$2y$10$fakehash124', 'Khach Hang 124', 'Ha Noi', '0901234124', 'KhachHang', '2025-03-01 01:00:00'),
(125, 'khach125', '$2y$10$fakehash125', 'Khach Hang 125', 'Da Nang', '0901234125', 'KhachHang', '2025-03-01 01:00:00'),
(126, 'khach126', '$2y$10$fakehash126', 'Khach Hang 126', 'HCM', '0901234126', 'KhachHang', '2025-03-01 01:00:00'),
(127, 'khach127', '$2y$10$fakehash127', 'Khach Hang 127', 'Ha Noi', '0901234127', 'KhachHang', '2025-03-01 01:00:00'),
(128, 'khach128', '$2y$10$fakehash128', 'Khach Hang 128', 'Da Nang', '0901234128', 'KhachHang', '2025-03-01 01:00:00'),
(129, 'khach129', '$2y$10$fakehash129', 'Khach Hang 129', 'HCM', '0901234129', 'KhachHang', '2025-03-01 01:00:00'),
(130, 'khach130', '$2y$10$fakehash130', 'Khach Hang 130', 'Ha Noi', '0901234130', 'KhachHang', '2025-03-01 01:00:00'),
(131, 'khach131', '$2y$10$fakehash131', 'Khach Hang 131', 'Da Nang', '0901234131', 'KhachHang', '2025-03-01 01:00:00'),
(132, 'khach132', '$2y$10$fakehash132', 'Khach Hang 132', 'HCM', '0901234132', 'KhachHang', '2025-03-01 01:00:00'),
(133, 'khach133', '$2y$10$fakehash133', 'Khach Hang 133', 'Ha Noi', '0901234133', 'KhachHang', '2025-03-01 01:00:00'),
(134, 'khach134', '$2y$10$fakehash134', 'Khach Hang 134', 'Da Nang', '0901234134', 'KhachHang', '2025-03-01 01:00:00'),
(135, 'khach135', '$2y$10$fakehash135', 'Khach Hang 135', 'HCM', '0901234135', 'KhachHang', '2025-03-01 01:00:00'),
(136, 'khach136', '$2y$10$fakehash136', 'Khach Hang 136', 'Ha Noi', '0901234136', 'KhachHang', '2025-03-01 01:00:00'),
(137, 'khach137', '$2y$10$fakehash137', 'Khach Hang 137', 'Da Nang', '0901234137', 'KhachHang', '2025-03-01 01:00:00'),
(138, 'khach138', '$2y$10$fakehash138', 'Khach Hang 138', 'HCM', '0901234138', 'KhachHang', '2025-03-01 01:00:00'),
(139, 'khach139', '$2y$10$fakehash139', 'Khach Hang 139', 'Ha Noi', '0901234139', 'KhachHang', '2025-03-01 01:00:00'),
(140, 'khach140', '$2y$10$fakehash140', 'Khach Hang 140', 'Da Nang', '0901234140', 'KhachHang', '2025-03-01 01:00:00'),
(141, 'khach141', '$2y$10$fakehash141', 'Khach Hang 141', 'HCM', '0901234141', 'KhachHang', '2025-03-01 01:00:00'),
(142, 'khach142', '$2y$10$fakehash142', 'Khach Hang 142', 'Ha Noi', '0901234142', 'KhachHang', '2025-03-01 01:00:00'),
(143, 'khach143', '$2y$10$fakehash143', 'Khach Hang 143', 'Da Nang', '0901234143', 'KhachHang', '2025-03-01 01:00:00'),
(144, 'khach144', '$2y$10$fakehash144', 'Khach Hang 144', 'HCM', '0901234144', 'KhachHang', '2025-03-01 01:00:00'),
(145, 'khach145', '$2y$10$fakehash145', 'Khach Hang 145', 'Ha Noi', '0901234145', 'KhachHang', '2025-03-01 01:00:00'),
(146, 'khach146', '$2y$10$fakehash146', 'Khach Hang 146', 'Da Nang', '0901234146', 'KhachHang', '2025-03-01 01:00:00'),
(147, 'khach147', '$2y$10$fakehash147', 'Khach Hang 147', 'HCM', '0901234147', 'KhachHang', '2025-03-01 01:00:00'),
(148, 'khach148', '$2y$10$fakehash148', 'Khach Hang 148', 'Ha Noi', '0901234148', 'KhachHang', '2025-03-01 01:00:00'),
(149, 'khach149', '$2y$10$fakehash149', 'Khach Hang 149', 'Da Nang', '0901234149', 'KhachHang', '2025-03-01 01:00:00'),
(150, 'khach150', '$2y$10$fakehash150', 'Khach Hang 150', 'HCM', '0901234150', 'KhachHang', '2025-03-01 01:00:00'),
(151, 'khach151', '$2y$10$fakehash151', 'Khach Hang 151', 'Ha Noi', '0901234151', 'KhachHang', '2025-03-01 01:00:00'),
(152, 'khach152', '$2y$10$fakehash152', 'Khach Hang 152', 'Da Nang', '0901234152', 'KhachHang', '2025-03-01 01:00:00'),
(153, 'khach153', '$2y$10$fakehash153', 'Khach Hang 153', 'HCM', '0901234153', 'KhachHang', '2025-03-01 01:00:00'),
(154, 'khach154', '$2y$10$fakehash154', 'Khach Hang 154', 'Ha Noi', '0901234154', 'KhachHang', '2025-03-01 01:00:00'),
(155, 'khach155', '$2y$10$fakehash155', 'Khach Hang 155', 'Da Nang', '0901234155', 'KhachHang', '2025-03-01 01:00:00'),
(156, 'khach156', '$2y$10$fakehash156', 'Khach Hang 156', 'HCM', '0901234156', 'KhachHang', '2025-03-01 01:00:00'),
(157, 'khach157', '$2y$10$fakehash157', 'Khach Hang 157', 'Ha Noi', '0901234157', 'KhachHang', '2025-03-01 01:00:00'),
(158, 'khach158', '$2y$10$fakehash158', 'Khach Hang 158', 'Da Nang', '0901234158', 'KhachHang', '2025-03-01 01:00:00'),
(159, 'khach159', '$2y$10$fakehash159', 'Khach Hang 159', 'HCM', '0901234159', 'KhachHang', '2025-03-01 01:00:00'),
(160, 'khach160', '$2y$10$fakehash160', 'Khach Hang 160', 'Ha Noi', '0901234160', 'KhachHang', '2025-03-01 01:00:00'),
(161, 'khach161', '$2y$10$fakehash161', 'Khach Hang 161', 'Da Nang', '0901234161', 'KhachHang', '2025-03-01 01:00:00'),
(162, 'khach162', '$2y$10$fakehash162', 'Khach Hang 162', 'HCM', '0901234162', 'KhachHang', '2025-03-01 01:00:00'),
(163, 'khach163', '$2y$10$fakehash163', 'Khach Hang 163', 'Ha Noi', '0901234163', 'KhachHang', '2025-03-01 01:00:00'),
(164, 'khach164', '$2y$10$fakehash164', 'Khach Hang 164', 'Da Nang', '0901234164', 'KhachHang', '2025-03-01 01:00:00'),
(165, 'khach165', '$2y$10$fakehash165', 'Khach Hang 165', 'HCM', '0901234165', 'KhachHang', '2025-03-01 01:00:00'),
(166, 'khach166', '$2y$10$fakehash166', 'Khach Hang 166', 'Ha Noi', '0901234166', 'KhachHang', '2025-03-01 01:00:00'),
(167, 'khach167', '$2y$10$fakehash167', 'Khach Hang 167', 'Da Nang', '0901234167', 'KhachHang', '2025-03-01 01:00:00'),
(168, 'khach168', '$2y$10$fakehash168', 'Khach Hang 168', 'HCM', '0901234168', 'KhachHang', '2025-03-01 01:00:00'),
(169, 'khach169', '$2y$10$fakehash169', 'Khach Hang 169', 'Ha Noi', '0901234169', 'KhachHang', '2025-03-01 01:00:00'),
(170, 'khach170', '$2y$10$fakehash170', 'Khach Hang 170', 'Da Nang', '0901234170', 'KhachHang', '2025-03-01 01:00:00'),
(171, 'khach171', '$2y$10$fakehash171', 'Khach Hang 171', 'HCM', '0901234171', 'KhachHang', '2025-03-01 01:00:00'),
(172, 'khach172', '$2y$10$fakehash172', 'Khach Hang 172', 'Ha Noi', '0901234172', 'KhachHang', '2025-03-01 01:00:00'),
(173, 'khach173', '$2y$10$fakehash173', 'Khach Hang 173', 'Da Nang', '0901234173', 'KhachHang', '2025-03-01 01:00:00'),
(174, 'khach174', '$2y$10$fakehash174', 'Khach Hang 174', 'HCM', '0901234174', 'KhachHang', '2025-03-01 01:00:00'),
(175, 'khach175', '$2y$10$fakehash175', 'Khach Hang 175', 'Ha Noi', '0901234175', 'KhachHang', '2025-03-01 01:00:00'),
(176, 'khach176', '$2y$10$fakehash176', 'Khach Hang 176', 'Da Nang', '0901234176', 'KhachHang', '2025-03-01 01:00:00'),
(177, 'khach177', '$2y$10$fakehash177', 'Khach Hang 177', 'HCM', '0901234177', 'KhachHang', '2025-03-01 01:00:00'),
(178, 'khach178', '$2y$10$fakehash178', 'Khach Hang 178', 'Ha Noi', '0901234178', 'KhachHang', '2025-03-01 01:00:00'),
(179, 'khach179', '$2y$10$fakehash179', 'Khach Hang 179', 'Da Nang', '0901234179', 'KhachHang', '2025-03-01 01:00:00'),
(180, 'khach180', '$2y$10$fakehash180', 'Khach Hang 180', 'HCM', '0901234180', 'KhachHang', '2025-03-01 01:00:00'),
(181, 'khach181', '$2y$10$fakehash181', 'Khach Hang 181', 'Ha Noi', '0901234181', 'KhachHang', '2025-03-01 01:00:00'),
(182, 'khach182', '$2y$10$fakehash182', 'Khach Hang 182', 'Da Nang', '0901234182', 'KhachHang', '2025-03-01 01:00:00'),
(183, 'khach183', '$2y$10$fakehash183', 'Khach Hang 183', 'HCM', '0901234183', 'KhachHang', '2025-03-01 01:00:00'),
(184, 'khach184', '$2y$10$fakehash184', 'Khach Hang 184', 'Ha Noi', '0901234184', 'KhachHang', '2025-03-01 01:00:00'),
(185, 'khach185', '$2y$10$fakehash185', 'Khach Hang 185', 'Da Nang', '0901234185', 'KhachHang', '2025-03-01 01:00:00'),
(186, 'khach186', '$2y$10$fakehash186', 'Khach Hang 186', 'HCM', '0901234186', 'KhachHang', '2025-03-01 01:00:00'),
(187, 'khach187', '$2y$10$fakehash187', 'Khach Hang 187', 'Ha Noi', '0901234187', 'KhachHang', '2025-03-01 01:00:00'),
(188, 'khach188', '$2y$10$fakehash188', 'Khach Hang 188', 'Da Nang', '0901234188', 'KhachHang', '2025-03-01 01:00:00'),
(189, 'khach189', '$2y$10$fakehash189', 'Khach Hang 189', 'HCM', '0901234189', 'KhachHang', '2025-03-01 01:00:00'),
(190, 'khach190', '$2y$10$fakehash190', 'Khach Hang 190', 'Ha Noi', '0901234190', 'KhachHang', '2025-03-01 01:00:00'),
(191, 'khach191', '$2y$10$fakehash191', 'Khach Hang 191', 'Da Nang', '0901234191', 'KhachHang', '2025-03-01 01:00:00'),
(192, 'khach192', '$2y$10$fakehash192', 'Khach Hang 192', 'HCM', '0901234192', 'KhachHang', '2025-03-01 01:00:00'),
(193, 'khach193', '$2y$10$fakehash193', 'Khach Hang 193', 'Ha Noi', '0901234193', 'KhachHang', '2025-03-01 01:00:00'),
(194, 'khach194', '$2y$10$fakehash194', 'Khach Hang 194', 'Da Nang', '0901234194', 'KhachHang', '2025-03-01 01:00:00'),
(195, 'khach195', '$2y$10$fakehash195', 'Khach Hang 195', 'HCM', '0901234195', 'KhachHang', '2025-03-01 01:00:00'),
(196, 'khach196', '$2y$10$fakehash196', 'Khach Hang 196', 'Ha Noi', '0901234196', 'KhachHang', '2025-03-01 01:00:00'),
(197, 'khach197', '$2y$10$fakehash197', 'Khach Hang 197', 'Da Nang', '0901234197', 'KhachHang', '2025-03-01 01:00:00'),
(198, 'khach198', '$2y$10$fakehash198', 'Khach Hang 198', 'HCM', '0901234198', 'KhachHang', '2025-03-01 01:00:00'),
(199, 'khach199', '$2y$10$fakehash199', 'Khach Hang 199', 'Ha Noi', '0901234199', 'KhachHang', '2025-03-01 01:00:00'),
(200, 'khach200', '$2y$10$fakehash200', 'Khach Hang 200', 'Da Nang', '0901234200', 'KhachHang', '2025-03-01 01:00:00'),
(201, 'khach201', '$2y$10$fakehash201', 'Khach Hang 201', 'HCM', '0901234201', 'KhachHang', '2025-03-01 01:00:00'),
(202, 'khach202', '$2y$10$fakehash202', 'Khach Hang 202', 'Ha Noi', '0901234202', 'KhachHang', '2025-03-01 01:00:00'),
(203, 'khach203', '$2y$10$fakehash203', 'Khach Hang 203', 'Da Nang', '0901234203', 'KhachHang', '2025-03-01 01:00:00'),
(204, 'khach204', '$2y$10$fakehash204', 'Khach Hang 204', 'HCM', '0901234204', 'KhachHang', '2025-03-01 01:00:00'),
(205, 'khach205', '$2y$10$fakehash205', 'Khach Hang 205', 'Ha Noi', '0901234205', 'KhachHang', '2025-03-01 01:00:00'),
(206, 'khach206', '$2y$10$fakehash206', 'Khach Hang 206', 'Da Nang', '0901234206', 'KhachHang', '2025-03-01 01:00:00'),
(207, 'khach207', '$2y$10$fakehash207', 'Khach Hang 207', 'HCM', '0901234207', 'KhachHang', '2025-03-01 01:00:00'),
(208, 'khach208', '$2y$10$fakehash208', 'Khach Hang 208', 'Ha Noi', '0901234208', 'KhachHang', '2025-03-01 01:00:00'),
(209, 'khach209', '$2y$10$fakehash209', 'Khach Hang 209', 'Da Nang', '0901234209', 'KhachHang', '2025-03-01 01:00:00'),
(210, 'khach210', '$2y$10$fakehash210', 'Khach Hang 210', 'HCM', '0901234210', 'KhachHang', '2025-03-01 01:00:00'),
(211, 'khach211', '$2y$10$fakehash211', 'Khach Hang 211', 'Ha Noi', '0901234211', 'KhachHang', '2025-03-01 01:00:00'),
(212, 'khach212', '$2y$10$fakehash212', 'Khach Hang 212', 'Da Nang', '0901234212', 'KhachHang', '2025-03-01 01:00:00'),
(213, 'khach213', '$2y$10$fakehash213', 'Khach Hang 213', 'HCM', '0901234213', 'KhachHang', '2025-03-01 01:00:00'),
(214, 'khach214', '$2y$10$fakehash214', 'Khach Hang 214', 'Ha Noi', '0901234214', 'KhachHang', '2025-03-01 01:00:00'),
(215, 'khach215', '$2y$10$fakehash215', 'Khach Hang 215', 'Da Nang', '0901234215', 'KhachHang', '2025-03-01 01:00:00'),
(216, 'khach216', '$2y$10$fakehash216', 'Khach Hang 216', 'HCM', '0901234216', 'KhachHang', '2025-03-01 01:00:00'),
(217, 'khach217', '$2y$10$fakehash217', 'Khach Hang 217', 'Ha Noi', '0901234217', 'KhachHang', '2025-03-01 01:00:00'),
(218, 'khach218', '$2y$10$fakehash218', 'Khach Hang 218', 'Da Nang', '0901234218', 'KhachHang', '2025-03-01 01:00:00'),
(219, 'khach219', '$2y$10$fakehash219', 'Khach Hang 219', 'HCM', '0901234219', 'KhachHang', '2025-03-01 01:00:00'),
(220, 'khach220', '$2y$10$fakehash220', 'Khach Hang 220', 'Ha Noi', '0901234220', 'KhachHang', '2025-03-01 01:00:00'),
(221, 'khach221', '$2y$10$fakehash221', 'Khach Hang 221', 'Da Nang', '0901234221', 'KhachHang', '2025-03-01 01:00:00'),
(222, 'khach222', '$2y$10$fakehash222', 'Khach Hang 222', 'HCM', '0901234222', 'KhachHang', '2025-03-01 01:00:00'),
(223, 'khach223', '$2y$10$fakehash223', 'Khach Hang 223', 'Ha Noi', '0901234223', 'KhachHang', '2025-03-01 01:00:00'),
(224, 'khach224', '$2y$10$fakehash224', 'Khach Hang 224', 'Da Nang', '0901234224', 'KhachHang', '2025-03-01 01:00:00'),
(225, 'khach225', '$2y$10$fakehash225', 'Khach Hang 225', 'HCM', '0901234225', 'KhachHang', '2025-03-01 01:00:00'),
(226, 'khach226', '$2y$10$fakehash226', 'Khach Hang 226', 'Ha Noi', '0901234226', 'KhachHang', '2025-03-01 01:00:00'),
(227, 'khach227', '$2y$10$fakehash227', 'Khach Hang 227', 'Da Nang', '0901234227', 'KhachHang', '2025-03-01 01:00:00'),
(228, 'khach228', '$2y$10$fakehash228', 'Khach Hang 228', 'HCM', '0901234228', 'KhachHang', '2025-03-01 01:00:00'),
(229, 'khach229', '$2y$10$fakehash229', 'Khach Hang 229', 'Ha Noi', '0901234229', 'KhachHang', '2025-03-01 01:00:00'),
(230, 'khach230', '$2y$10$fakehash230', 'Khach Hang 230', 'Da Nang', '0901234230', 'KhachHang', '2025-03-01 01:00:00'),
(231, 'khach231', '$2y$10$fakehash231', 'Khach Hang 231', 'HCM', '0901234231', 'KhachHang', '2025-03-01 01:00:00'),
(232, 'khach232', '$2y$10$fakehash232', 'Khach Hang 232', 'Ha Noi', '0901234232', 'KhachHang', '2025-03-01 01:00:00'),
(233, 'khach233', '$2y$10$fakehash233', 'Khach Hang 233', 'Da Nang', '0901234233', 'KhachHang', '2025-03-01 01:00:00'),
(234, 'khach234', '$2y$10$fakehash234', 'Khach Hang 234', 'HCM', '0901234234', 'KhachHang', '2025-03-01 01:00:00'),
(235, 'khach235', '$2y$10$fakehash235', 'Khach Hang 235', 'Ha Noi', '0901234235', 'KhachHang', '2025-03-01 01:00:00'),
(236, 'khach236', '$2y$10$fakehash236', 'Khach Hang 236', 'Da Nang', '0901234236', 'KhachHang', '2025-03-01 01:00:00'),
(237, 'khach237', '$2y$10$fakehash237', 'Khach Hang 237', 'HCM', '0901234237', 'KhachHang', '2025-03-01 01:00:00'),
(238, 'khach238', '$2y$10$fakehash238', 'Khach Hang 238', 'Ha Noi', '0901234238', 'KhachHang', '2025-03-01 01:00:00'),
(239, 'khach239', '$2y$10$fakehash239', 'Khach Hang 239', 'Da Nang', '0901234239', 'KhachHang', '2025-03-01 01:00:00'),
(240, 'khach240', '$2y$10$fakehash240', 'Khach Hang 240', 'HCM', '0901234240', 'KhachHang', '2025-03-01 01:00:00'),
(241, 'khach241', '$2y$10$fakehash241', 'Khach Hang 241', 'Ha Noi', '0901234241', 'KhachHang', '2025-03-01 01:00:00'),
(242, 'khach242', '$2y$10$fakehash242', 'Khach Hang 242', 'Da Nang', '0901234242', 'KhachHang', '2025-03-01 01:00:00'),
(243, 'khach243', '$2y$10$fakehash243', 'Khach Hang 243', 'HCM', '0901234243', 'KhachHang', '2025-03-01 01:00:00'),
(244, 'khach244', '$2y$10$fakehash244', 'Khach Hang 244', 'Ha Noi', '0901234244', 'KhachHang', '2025-03-01 01:00:00'),
(245, 'khach245', '$2y$10$fakehash245', 'Khach Hang 245', 'Da Nang', '0901234245', 'KhachHang', '2025-03-01 01:00:00'),
(246, 'khach246', '$2y$10$fakehash246', 'Khach Hang 246', 'HCM', '0901234246', 'KhachHang', '2025-03-01 01:00:00'),
(247, 'khach247', '$2y$10$fakehash247', 'Khach Hang 247', 'Ha Noi', '0901234247', 'KhachHang', '2025-03-01 01:00:00'),
(248, 'khach248', '$2y$10$fakehash248', 'Khach Hang 248', 'Da Nang', '0901234248', 'KhachHang', '2025-03-01 01:00:00'),
(249, 'khach249', '$2y$10$fakehash249', 'Khach Hang 249', 'HCM', '0901234249', 'KhachHang', '2025-03-01 01:00:00'),
(250, 'khach250', '$2y$10$fakehash250', 'Khach Hang 250', 'Ha Noi', '0901234250', 'KhachHang', '2025-03-01 01:00:00'),
(251, 'khach251', '$2y$10$fakehash251', 'Khach Hang 251', 'Da Nang', '0901234251', 'KhachHang', '2025-03-01 01:00:00'),
(252, 'khach252', '$2y$10$fakehash252', 'Khach Hang 252', 'HCM', '0901234252', 'KhachHang', '2025-03-01 01:00:00'),
(253, 'khach253', '$2y$10$fakehash253', 'Khach Hang 253', 'Ha Noi', '0901234253', 'KhachHang', '2025-03-01 01:00:00'),
(254, 'khach254', '$2y$10$fakehash254', 'Khach Hang 254', 'Da Nang', '0901234254', 'KhachHang', '2025-03-01 01:00:00'),
(255, 'khach255', '$2y$10$fakehash255', 'Khach Hang 255', 'HCM', '0901234255', 'KhachHang', '2025-03-01 01:00:00'),
(256, 'khach256', '$2y$10$fakehash256', 'Khach Hang 256', 'Ha Noi', '0901234256', 'KhachHang', '2025-03-01 01:00:00'),
(257, 'khach257', '$2y$10$fakehash257', 'Khach Hang 257', 'Da Nang', '0901234257', 'KhachHang', '2025-03-01 01:00:00'),
(258, 'khach258', '$2y$10$fakehash258', 'Khach Hang 258', 'HCM', '0901234258', 'KhachHang', '2025-03-01 01:00:00'),
(259, 'khach259', '$2y$10$fakehash259', 'Khach Hang 259', 'Ha Noi', '0901234259', 'KhachHang', '2025-03-01 01:00:00'),
(260, 'khach260', '$2y$10$fakehash260', 'Khach Hang 260', 'Da Nang', '0901234260', 'KhachHang', '2025-03-01 01:00:00'),
(261, 'khach261', '$2y$10$fakehash261', 'Khach Hang 261', 'HCM', '0901234261', 'KhachHang', '2025-03-01 01:00:00'),
(262, 'khach262', '$2y$10$fakehash262', 'Khach Hang 262', 'Ha Noi', '0901234262', 'KhachHang', '2025-03-01 01:00:00'),
(263, 'khach263', '$2y$10$fakehash263', 'Khach Hang 263', 'Da Nang', '0901234263', 'KhachHang', '2025-03-01 01:00:00'),
(264, 'khach264', '$2y$10$fakehash264', 'Khach Hang 264', 'HCM', '0901234264', 'KhachHang', '2025-03-01 01:00:00'),
(265, 'khach265', '$2y$10$fakehash265', 'Khach Hang 265', 'Ha Noi', '0901234265', 'KhachHang', '2025-03-01 01:00:00'),
(266, 'khach266', '$2y$10$fakehash266', 'Khach Hang 266', 'Da Nang', '0901234266', 'KhachHang', '2025-03-01 01:00:00'),
(267, 'khach267', '$2y$10$fakehash267', 'Khach Hang 267', 'HCM', '0901234267', 'KhachHang', '2025-03-01 01:00:00'),
(268, 'khach268', '$2y$10$fakehash268', 'Khach Hang 268', 'Ha Noi', '0901234268', 'KhachHang', '2025-03-01 01:00:00'),
(269, 'khach269', '$2y$10$fakehash269', 'Khach Hang 269', 'Da Nang', '0901234269', 'KhachHang', '2025-03-01 01:00:00'),
(270, 'khach270', '$2y$10$fakehash270', 'Khach Hang 270', 'HCM', '0901234270', 'KhachHang', '2025-03-01 01:00:00'),
(271, 'khach271', '$2y$10$fakehash271', 'Khach Hang 271', 'Ha Noi', '0901234271', 'KhachHang', '2025-03-01 01:00:00'),
(272, 'khach272', '$2y$10$fakehash272', 'Khach Hang 272', 'Da Nang', '0901234272', 'KhachHang', '2025-03-01 01:00:00'),
(273, 'khach273', '$2y$10$fakehash273', 'Khach Hang 273', 'HCM', '0901234273', 'KhachHang', '2025-03-01 01:00:00'),
(274, 'khach274', '$2y$10$fakehash274', 'Khach Hang 274', 'Ha Noi', '0901234274', 'KhachHang', '2025-03-01 01:00:00'),
(275, 'khach275', '$2y$10$fakehash275', 'Khach Hang 275', 'Da Nang', '0901234275', 'KhachHang', '2025-03-01 01:00:00'),
(276, 'khach276', '$2y$10$fakehash276', 'Khach Hang 276', 'HCM', '0901234276', 'KhachHang', '2025-03-01 01:00:00'),
(277, 'khach277', '$2y$10$fakehash277', 'Khach Hang 277', 'Ha Noi', '0901234277', 'KhachHang', '2025-03-01 01:00:00'),
(278, 'khach278', '$2y$10$fakehash278', 'Khach Hang 278', 'Da Nang', '0901234278', 'KhachHang', '2025-03-01 01:00:00'),
(279, 'khach279', '$2y$10$fakehash279', 'Khach Hang 279', 'HCM', '0901234279', 'KhachHang', '2025-03-01 01:00:00'),
(280, 'khach280', '$2y$10$fakehash280', 'Khach Hang 280', 'Ha Noi', '0901234280', 'KhachHang', '2025-03-01 01:00:00'),
(281, 'khach281', '$2y$10$fakehash281', 'Khach Hang 281', 'Da Nang', '0901234281', 'KhachHang', '2025-03-01 01:00:00'),
(282, 'khach282', '$2y$10$fakehash282', 'Khach Hang 282', 'HCM', '0901234282', 'KhachHang', '2025-03-01 01:00:00'),
(283, 'khach283', '$2y$10$fakehash283', 'Khach Hang 283', 'Ha Noi', '0901234283', 'KhachHang', '2025-03-01 01:00:00'),
(284, 'khach284', '$2y$10$fakehash284', 'Khach Hang 284', 'Da Nang', '0901234284', 'KhachHang', '2025-03-01 01:00:00'),
(285, 'khach285', '$2y$10$fakehash285', 'Khach Hang 285', 'HCM', '0901234285', 'KhachHang', '2025-03-01 01:00:00'),
(286, 'khach286', '$2y$10$fakehash286', 'Khach Hang 286', 'Ha Noi', '0901234286', 'KhachHang', '2025-03-01 01:00:00'),
(287, 'khach287', '$2y$10$fakehash287', 'Khach Hang 287', 'Da Nang', '0901234287', 'KhachHang', '2025-03-01 01:00:00'),
(288, 'khach288', '$2y$10$fakehash288', 'Khach Hang 288', 'HCM', '0901234288', 'KhachHang', '2025-03-01 01:00:00'),
(289, 'khach289', '$2y$10$fakehash289', 'Khach Hang 289', 'Ha Noi', '0901234289', 'KhachHang', '2025-03-01 01:00:00'),
(290, 'khach290', '$2y$10$fakehash290', 'Khach Hang 290', 'Da Nang', '0901234290', 'KhachHang', '2025-03-01 01:00:00'),
(291, 'khach291', '$2y$10$fakehash291', 'Khach Hang 291', 'HCM', '0901234291', 'KhachHang', '2025-03-01 01:00:00'),
(292, 'khach292', '$2y$10$fakehash292', 'Khach Hang 292', 'Ha Noi', '0901234292', 'KhachHang', '2025-03-01 01:00:00'),
(293, 'khach293', '$2y$10$fakehash293', 'Khach Hang 293', 'Da Nang', '0901234293', 'KhachHang', '2025-03-01 01:00:00'),
(294, 'khach294', '$2y$10$fakehash294', 'Khach Hang 294', 'HCM', '0901234294', 'KhachHang', '2025-03-01 01:00:00'),
(295, 'khach295', '$2y$10$fakehash295', 'Khach Hang 295', 'Ha Noi', '0901234295', 'KhachHang', '2025-03-01 01:00:00'),
(296, 'khach296', '$2y$10$fakehash296', 'Khach Hang 296', 'Da Nang', '0901234296', 'KhachHang', '2025-03-01 01:00:00'),
(297, 'khach297', '$2y$10$fakehash297', 'Khach Hang 297', 'HCM', '0901234297', 'KhachHang', '2025-03-01 01:00:00'),
(298, 'khach298', '$2y$10$fakehash298', 'Khach Hang 298', 'Ha Noi', '0901234298', 'KhachHang', '2025-03-01 01:00:00'),
(299, 'khach299', '$2y$10$fakehash299', 'Khach Hang 299', 'Da Nang', '0901234299', 'KhachHang', '2025-03-01 01:00:00'),
(300, 'khach300', '$2y$10$fakehash300', 'Khach Hang 300', 'HCM', '0901234300', 'KhachHang', '2025-03-01 01:00:00'),
(301, 'khach301', '$2y$10$fakehash301', 'Khach Hang 301', 'Ha Noi', '0901234301', 'KhachHang', '2025-03-01 01:00:00'),
(302, 'khach302', '$2y$10$fakehash302', 'Khach Hang 302', 'Da Nang', '0901234302', 'KhachHang', '2025-03-01 01:00:00'),
(303, 'khach303', '$2y$10$fakehash303', 'Khach Hang 303', 'HCM', '0901234303', 'KhachHang', '2025-03-01 01:00:00'),
(304, 'khach304', '$2y$10$fakehash304', 'Khach Hang 304', 'Ha Noi', '0901234304', 'KhachHang', '2025-03-01 01:00:00'),
(305, 'khach305', '$2y$10$fakehash305', 'Khach Hang 305', 'Da Nang', '0901234305', 'KhachHang', '2025-03-01 01:00:00'),
(306, 'khach306', '$2y$10$fakehash306', 'Khach Hang 306', 'HCM', '0901234306', 'KhachHang', '2025-03-01 01:00:00'),
(307, 'khach307', '$2y$10$fakehash307', 'Khach Hang 307', 'Ha Noi', '0901234307', 'KhachHang', '2025-03-01 01:00:00'),
(308, 'khach308', '$2y$10$fakehash308', 'Khach Hang 308', 'Da Nang', '0901234308', 'KhachHang', '2025-03-01 01:00:00'),
(309, 'khach309', '$2y$10$fakehash309', 'Khach Hang 309', 'HCM', '0901234309', 'KhachHang', '2025-03-01 01:00:00'),
(310, 'khach310', '$2y$10$fakehash310', 'Khach Hang 310', 'Ha Noi', '0901234310', 'KhachHang', '2025-03-01 01:00:00'),
(311, 'khach311', '$2y$10$fakehash311', 'Khach Hang 311', 'Da Nang', '0901234311', 'KhachHang', '2025-03-01 01:00:00'),
(312, 'khach312', '$2y$10$fakehash312', 'Khach Hang 312', 'HCM', '0901234312', 'KhachHang', '2025-03-01 01:00:00'),
(313, 'khach313', '$2y$10$fakehash313', 'Khach Hang 313', 'Ha Noi', '0901234313', 'KhachHang', '2025-03-01 01:00:00'),
(314, 'khach314', '$2y$10$fakehash314', 'Khach Hang 314', 'Da Nang', '0901234314', 'KhachHang', '2025-03-01 01:00:00'),
(315, 'khach315', '$2y$10$fakehash315', 'Khach Hang 315', 'HCM', '0901234315', 'KhachHang', '2025-03-01 01:00:00'),
(316, 'khach316', '$2y$10$fakehash316', 'Khach Hang 316', 'Ha Noi', '0901234316', 'KhachHang', '2025-03-01 01:00:00'),
(317, 'khach317', '$2y$10$fakehash317', 'Khach Hang 317', 'Da Nang', '0901234317', 'KhachHang', '2025-03-01 01:00:00'),
(318, 'khach318', '$2y$10$fakehash318', 'Khach Hang 318', 'HCM', '0901234318', 'KhachHang', '2025-03-01 01:00:00'),
(319, 'khach319', '$2y$10$fakehash319', 'Khach Hang 319', 'Ha Noi', '0901234319', 'KhachHang', '2025-03-01 01:00:00'),
(320, 'khach320', '$2y$10$fakehash320', 'Khach Hang 320', 'Da Nang', '0901234320', 'KhachHang', '2025-03-01 01:00:00'),
(321, 'khach321', '$2y$10$fakehash321', 'Khach Hang 321', 'HCM', '0901234321', 'KhachHang', '2025-03-01 01:00:00'),
(322, 'khach322', '$2y$10$fakehash322', 'Khach Hang 322', 'Ha Noi', '0901234322', 'KhachHang', '2025-03-01 01:00:00'),
(323, 'khach323', '$2y$10$fakehash323', 'Khach Hang 323', 'Da Nang', '0901234323', 'KhachHang', '2025-03-01 01:00:00'),
(324, 'khach324', '$2y$10$fakehash324', 'Khach Hang 324', 'HCM', '0901234324', 'KhachHang', '2025-03-01 01:00:00'),
(325, 'khach325', '$2y$10$fakehash325', 'Khach Hang 325', 'Ha Noi', '0901234325', 'KhachHang', '2025-03-01 01:00:00'),
(326, 'khach326', '$2y$10$fakehash326', 'Khach Hang 326', 'Da Nang', '0901234326', 'KhachHang', '2025-03-01 01:00:00'),
(327, 'khach327', '$2y$10$fakehash327', 'Khach Hang 327', 'HCM', '0901234327', 'KhachHang', '2025-03-01 01:00:00'),
(328, 'khach328', '$2y$10$fakehash328', 'Khach Hang 328', 'Ha Noi', '0901234328', 'KhachHang', '2025-03-01 01:00:00'),
(329, 'khach329', '$2y$10$fakehash329', 'Khach Hang 329', 'Da Nang', '0901234329', 'KhachHang', '2025-03-01 01:00:00'),
(330, 'khach330', '$2y$10$fakehash330', 'Khach Hang 330', 'HCM', '0901234330', 'KhachHang', '2025-03-01 01:00:00'),
(331, 'khach331', '$2y$10$fakehash331', 'Khach Hang 331', 'Ha Noi', '0901234331', 'KhachHang', '2025-03-01 01:00:00'),
(332, 'khach332', '$2y$10$fakehash332', 'Khach Hang 332', 'Da Nang', '0901234332', 'KhachHang', '2025-03-01 01:00:00'),
(333, 'khach333', '$2y$10$fakehash333', 'Khach Hang 333', 'HCM', '0901234333', 'KhachHang', '2025-03-01 01:00:00'),
(334, 'khach334', '$2y$10$fakehash334', 'Khach Hang 334', 'Ha Noi', '0901234334', 'KhachHang', '2025-03-01 01:00:00'),
(335, 'khach335', '$2y$10$fakehash335', 'Khach Hang 335', 'Da Nang', '0901234335', 'KhachHang', '2025-03-01 01:00:00'),
(336, 'khach336', '$2y$10$fakehash336', 'Khach Hang 336', 'HCM', '0901234336', 'KhachHang', '2025-03-01 01:00:00'),
(337, 'khach337', '$2y$10$fakehash337', 'Khach Hang 337', 'Ha Noi', '0901234337', 'KhachHang', '2025-03-01 01:00:00'),
(338, 'khach338', '$2y$10$fakehash338', 'Khach Hang 338', 'Da Nang', '0901234338', 'KhachHang', '2025-03-01 01:00:00'),
(339, 'khach339', '$2y$10$fakehash339', 'Khach Hang 339', 'HCM', '0901234339', 'KhachHang', '2025-03-01 01:00:00'),
(340, 'khach340', '$2y$10$fakehash340', 'Khach Hang 340', 'Ha Noi', '0901234340', 'KhachHang', '2025-03-01 01:00:00'),
(341, 'khach341', '$2y$10$fakehash341', 'Khach Hang 341', 'Da Nang', '0901234341', 'KhachHang', '2025-03-01 01:00:00'),
(342, 'khach342', '$2y$10$fakehash342', 'Khach Hang 342', 'HCM', '0901234342', 'KhachHang', '2025-03-01 01:00:00'),
(343, 'khach343', '$2y$10$fakehash343', 'Khach Hang 343', 'Ha Noi', '0901234343', 'KhachHang', '2025-03-01 01:00:00'),
(344, 'khach344', '$2y$10$fakehash344', 'Khach Hang 344', 'Da Nang', '0901234344', 'KhachHang', '2025-03-01 01:00:00'),
(345, 'khach345', '$2y$10$fakehash345', 'Khach Hang 345', 'HCM', '0901234345', 'KhachHang', '2025-03-01 01:00:00'),
(346, 'khach346', '$2y$10$fakehash346', 'Khach Hang 346', 'Ha Noi', '0901234346', 'KhachHang', '2025-03-01 01:00:00'),
(347, 'khach347', '$2y$10$fakehash347', 'Khach Hang 347', 'Da Nang', '0901234347', 'KhachHang', '2025-03-01 01:00:00'),
(348, 'khach348', '$2y$10$fakehash348', 'Khach Hang 348', 'HCM', '0901234348', 'KhachHang', '2025-03-01 01:00:00'),
(349, 'khach349', '$2y$10$fakehash349', 'Khach Hang 349', 'Ha Noi', '0901234349', 'KhachHang', '2025-03-01 01:00:00'),
(350, 'khach350', '$2y$10$fakehash350', 'Khach Hang 350', 'Da Nang', '0901234350', 'KhachHang', '2025-03-01 01:00:00'),
(351, 'khach351', '$2y$10$fakehash351', 'Khach Hang 351', 'HCM', '0901234351', 'KhachHang', '2025-03-01 01:00:00'),
(352, 'khach352', '$2y$10$fakehash352', 'Khach Hang 352', 'Ha Noi', '0901234352', 'KhachHang', '2025-03-01 01:00:00'),
(353, 'khach353', '$2y$10$fakehash353', 'Khach Hang 353', 'Da Nang', '0901234353', 'KhachHang', '2025-03-01 01:00:00'),
(354, 'khach354', '$2y$10$fakehash354', 'Khach Hang 354', 'HCM', '0901234354', 'KhachHang', '2025-03-01 01:00:00'),
(355, 'khach355', '$2y$10$fakehash355', 'Khach Hang 355', 'Ha Noi', '0901234355', 'KhachHang', '2025-03-01 01:00:00'),
(356, 'khach356', '$2y$10$fakehash356', 'Khach Hang 356', 'Da Nang', '0901234356', 'KhachHang', '2025-03-01 01:00:00'),
(357, 'khach357', '$2y$10$fakehash357', 'Khach Hang 357', 'HCM', '0901234357', 'KhachHang', '2025-03-01 01:00:00'),
(358, 'khach358', '$2y$10$fakehash358', 'Khach Hang 358', 'Ha Noi', '0901234358', 'KhachHang', '2025-03-01 01:00:00'),
(359, 'khach359', '$2y$10$fakehash359', 'Khach Hang 359', 'Da Nang', '0901234359', 'KhachHang', '2025-03-01 01:00:00'),
(360, 'khach360', '$2y$10$fakehash360', 'Khach Hang 360', 'HCM', '0901234360', 'KhachHang', '2025-03-01 01:00:00'),
(361, 'khach361', '$2y$10$fakehash361', 'Khach Hang 361', 'Ha Noi', '0901234361', 'KhachHang', '2025-03-01 01:00:00'),
(362, 'khach362', '$2y$10$fakehash362', 'Khach Hang 362', 'Da Nang', '0901234362', 'KhachHang', '2025-03-01 01:00:00'),
(363, 'khach363', '$2y$10$fakehash363', 'Khach Hang 363', 'HCM', '0901234363', 'KhachHang', '2025-03-01 01:00:00'),
(364, 'khach364', '$2y$10$fakehash364', 'Khach Hang 364', 'Ha Noi', '0901234364', 'KhachHang', '2025-03-01 01:00:00'),
(365, 'khach365', '$2y$10$fakehash365', 'Khach Hang 365', 'Da Nang', '0901234365', 'KhachHang', '2025-03-01 01:00:00'),
(366, 'khach366', '$2y$10$fakehash366', 'Khach Hang 366', 'HCM', '0901234366', 'KhachHang', '2025-03-01 01:00:00'),
(367, 'khach367', '$2y$10$fakehash367', 'Khach Hang 367', 'Ha Noi', '0901234367', 'KhachHang', '2025-03-01 01:00:00'),
(368, 'khach368', '$2y$10$fakehash368', 'Khach Hang 368', 'Da Nang', '0901234368', 'KhachHang', '2025-03-01 01:00:00'),
(369, 'khach369', '$2y$10$fakehash369', 'Khach Hang 369', 'HCM', '0901234369', 'KhachHang', '2025-03-01 01:00:00'),
(370, 'khach370', '$2y$10$fakehash370', 'Khach Hang 370', 'Ha Noi', '0901234370', 'KhachHang', '2025-03-01 01:00:00'),
(371, 'khach371', '$2y$10$fakehash371', 'Khach Hang 371', 'Da Nang', '0901234371', 'KhachHang', '2025-03-01 01:00:00'),
(372, 'khach372', '$2y$10$fakehash372', 'Khach Hang 372', 'HCM', '0901234372', 'KhachHang', '2025-03-01 01:00:00'),
(373, 'khach373', '$2y$10$fakehash373', 'Khach Hang 373', 'Ha Noi', '0901234373', 'KhachHang', '2025-03-01 01:00:00'),
(374, 'khach374', '$2y$10$fakehash374', 'Khach Hang 374', 'Da Nang', '0901234374', 'KhachHang', '2025-03-01 01:00:00'),
(375, 'khach375', '$2y$10$fakehash375', 'Khach Hang 375', 'HCM', '0901234375', 'KhachHang', '2025-03-01 01:00:00'),
(376, 'khach376', '$2y$10$fakehash376', 'Khach Hang 376', 'Ha Noi', '0901234376', 'KhachHang', '2025-03-01 01:00:00'),
(377, 'khach377', '$2y$10$fakehash377', 'Khach Hang 377', 'Da Nang', '0901234377', 'KhachHang', '2025-03-01 01:00:00'),
(378, 'khach378', '$2y$10$fakehash378', 'Khach Hang 378', 'HCM', '0901234378', 'KhachHang', '2025-03-01 01:00:00'),
(379, 'khach379', '$2y$10$fakehash379', 'Khach Hang 379', 'Ha Noi', '0901234379', 'KhachHang', '2025-03-01 01:00:00'),
(380, 'khach380', '$2y$10$fakehash380', 'Khach Hang 380', 'Da Nang', '0901234380', 'KhachHang', '2025-03-01 01:00:00'),
(381, 'khach381', '$2y$10$fakehash381', 'Khach Hang 381', 'HCM', '0901234381', 'KhachHang', '2025-03-01 01:00:00'),
(382, 'khach382', '$2y$10$fakehash382', 'Khach Hang 382', 'Ha Noi', '0901234382', 'KhachHang', '2025-03-01 01:00:00'),
(383, 'khach383', '$2y$10$fakehash383', 'Khach Hang 383', 'Da Nang', '0901234383', 'KhachHang', '2025-03-01 01:00:00'),
(384, 'khach384', '$2y$10$fakehash384', 'Khach Hang 384', 'HCM', '0901234384', 'KhachHang', '2025-03-01 01:00:00'),
(385, 'khach385', '$2y$10$fakehash385', 'Khach Hang 385', 'Ha Noi', '0901234385', 'KhachHang', '2025-03-01 01:00:00'),
(386, 'khach386', '$2y$10$fakehash386', 'Khach Hang 386', 'Da Nang', '0901234386', 'KhachHang', '2025-03-01 01:00:00'),
(387, 'khach387', '$2y$10$fakehash387', 'Khach Hang 387', 'HCM', '0901234387', 'KhachHang', '2025-03-01 01:00:00'),
(388, 'khach388', '$2y$10$fakehash388', 'Khach Hang 388', 'Ha Noi', '0901234388', 'KhachHang', '2025-03-01 01:00:00'),
(389, 'khach389', '$2y$10$fakehash389', 'Khach Hang 389', 'Da Nang', '0901234389', 'KhachHang', '2025-03-01 01:00:00'),
(390, 'khach390', '$2y$10$fakehash390', 'Khach Hang 390', 'HCM', '0901234390', 'KhachHang', '2025-03-01 01:00:00'),
(391, 'khach391', '$2y$10$fakehash391', 'Khach Hang 391', 'Ha Noi', '0901234391', 'KhachHang', '2025-03-01 01:00:00'),
(392, 'khach392', '$2y$10$fakehash392', 'Khach Hang 392', 'Da Nang', '0901234392', 'KhachHang', '2025-03-01 01:00:00'),
(393, 'khach393', '$2y$10$fakehash393', 'Khach Hang 393', 'HCM', '0901234393', 'KhachHang', '2025-03-01 01:00:00'),
(394, 'khach394', '$2y$10$fakehash394', 'Khach Hang 394', 'Ha Noi', '0901234394', 'KhachHang', '2025-03-01 01:00:00'),
(395, 'khach395', '$2y$10$fakehash395', 'Khach Hang 395', 'Da Nang', '0901234395', 'KhachHang', '2025-03-01 01:00:00'),
(396, 'khach396', '$2y$10$fakehash396', 'Khach Hang 396', 'HCM', '0901234396', 'KhachHang', '2025-03-01 01:00:00'),
(397, 'khach397', '$2y$10$fakehash397', 'Khach Hang 397', 'Ha Noi', '0901234397', 'KhachHang', '2025-03-01 01:00:00'),
(398, 'khach398', '$2y$10$fakehash398', 'Khach Hang 398', 'Da Nang', '0901234398', 'KhachHang', '2025-03-01 01:00:00'),
(399, 'khach399', '$2y$10$fakehash399', 'Khach Hang 399', 'HCM', '0901234399', 'KhachHang', '2025-03-01 01:00:00'),
(400, 'khach400', '$2y$10$fakehash400', 'Khach Hang 400', 'Ha Noi', '0901234400', 'KhachHang', '2025-03-01 01:00:00'),
(401, 'khach401', '$2y$10$fakehash401', 'Khach Hang 401', 'Da Nang', '0901234401', 'KhachHang', '2025-03-01 01:00:00'),
(402, 'khach402', '$2y$10$fakehash402', 'Khach Hang 402', 'HCM', '0901234402', 'KhachHang', '2025-03-01 01:00:00'),
(403, 'khach403', '$2y$10$fakehash403', 'Khach Hang 403', 'Ha Noi', '0901234403', 'KhachHang', '2025-03-01 01:00:00'),
(404, 'khach404', '$2y$10$fakehash404', 'Khach Hang 404', 'Da Nang', '0901234404', 'KhachHang', '2025-03-01 01:00:00'),
(405, 'khach405', '$2y$10$fakehash405', 'Khach Hang 405', 'HCM', '0901234405', 'KhachHang', '2025-03-01 01:00:00'),
(406, 'khach406', '$2y$10$fakehash406', 'Khach Hang 406', 'Ha Noi', '0901234406', 'KhachHang', '2025-03-01 01:00:00'),
(407, 'khach407', '$2y$10$fakehash407', 'Khach Hang 407', 'Da Nang', '0901234407', 'KhachHang', '2025-03-01 01:00:00'),
(408, 'khach408', '$2y$10$fakehash408', 'Khach Hang 408', 'HCM', '0901234408', 'KhachHang', '2025-03-01 01:00:00'),
(409, 'khach409', '$2y$10$fakehash409', 'Khach Hang 409', 'Ha Noi', '0901234409', 'KhachHang', '2025-03-01 01:00:00'),
(410, 'khach410', '$2y$10$fakehash410', 'Khach Hang 410', 'Da Nang', '0901234410', 'KhachHang', '2025-03-01 01:00:00'),
(411, 'khach411', '$2y$10$fakehash411', 'Khach Hang 411', 'HCM', '0901234411', 'KhachHang', '2025-03-01 01:00:00'),
(412, 'khach412', '$2y$10$fakehash412', 'Khach Hang 412', 'Ha Noi', '0901234412', 'KhachHang', '2025-03-01 01:00:00'),
(413, 'khach413', '$2y$10$fakehash413', 'Khach Hang 413', 'Da Nang', '0901234413', 'KhachHang', '2025-03-01 01:00:00'),
(414, 'khach414', '$2y$10$fakehash414', 'Khach Hang 414', 'HCM', '0901234414', 'KhachHang', '2025-03-01 01:00:00'),
(415, 'khach415', '$2y$10$fakehash415', 'Khach Hang 415', 'Ha Noi', '0901234415', 'KhachHang', '2025-03-01 01:00:00'),
(416, 'khach416', '$2y$10$fakehash416', 'Khach Hang 416', 'Da Nang', '0901234416', 'KhachHang', '2025-03-01 01:00:00'),
(417, 'khach417', '$2y$10$fakehash417', 'Khach Hang 417', 'HCM', '0901234417', 'KhachHang', '2025-03-01 01:00:00'),
(418, 'khach418', '$2y$10$fakehash418', 'Khach Hang 418', 'Ha Noi', '0901234418', 'KhachHang', '2025-03-01 01:00:00'),
(419, 'khach419', '$2y$10$fakehash419', 'Khach Hang 419', 'Da Nang', '0901234419', 'KhachHang', '2025-03-01 01:00:00'),
(420, 'khach420', '$2y$10$fakehash420', 'Khach Hang 420', 'HCM', '0901234420', 'KhachHang', '2025-03-01 01:00:00'),
(421, 'khach421', '$2y$10$fakehash421', 'Khach Hang 421', 'Ha Noi', '0901234421', 'KhachHang', '2025-03-01 01:00:00'),
(422, 'khach422', '$2y$10$fakehash422', 'Khach Hang 422', 'Da Nang', '0901234422', 'KhachHang', '2025-03-01 01:00:00'),
(423, 'khach423', '$2y$10$fakehash423', 'Khach Hang 423', 'HCM', '0901234423', 'KhachHang', '2025-03-01 01:00:00'),
(424, 'khach424', '$2y$10$fakehash424', 'Khach Hang 424', 'Ha Noi', '0901234424', 'KhachHang', '2025-03-01 01:00:00'),
(425, 'khach425', '$2y$10$fakehash425', 'Khach Hang 425', 'Da Nang', '0901234425', 'KhachHang', '2025-03-01 01:00:00'),
(426, 'khach426', '$2y$10$fakehash426', 'Khach Hang 426', 'HCM', '0901234426', 'KhachHang', '2025-03-01 01:00:00'),
(427, 'khach427', '$2y$10$fakehash427', 'Khach Hang 427', 'Ha Noi', '0901234427', 'KhachHang', '2025-03-01 01:00:00'),
(428, 'khach428', '$2y$10$fakehash428', 'Khach Hang 428', 'Da Nang', '0901234428', 'KhachHang', '2025-03-01 01:00:00'),
(429, 'khach429', '$2y$10$fakehash429', 'Khach Hang 429', 'HCM', '0901234429', 'KhachHang', '2025-03-01 01:00:00'),
(430, 'khach430', '$2y$10$fakehash430', 'Khach Hang 430', 'Ha Noi', '0901234430', 'KhachHang', '2025-03-01 01:00:00'),
(431, 'khach431', '$2y$10$fakehash431', 'Khach Hang 431', 'Da Nang', '0901234431', 'KhachHang', '2025-03-01 01:00:00'),
(432, 'khach432', '$2y$10$fakehash432', 'Khach Hang 432', 'HCM', '0901234432', 'KhachHang', '2025-03-01 01:00:00');
INSERT INTO `nguoidung` (`MaNguoiDung`, `TenDangNhap`, `MatKhau`, `HoTen`, `DiaChi`, `SoDienThoai`, `VaiTro`, `NgayTao`) VALUES
(433, 'khach433', '$2y$10$fakehash433', 'Khach Hang 433', 'Ha Noi', '0901234433', 'KhachHang', '2025-03-01 01:00:00'),
(434, 'khach434', '$2y$10$fakehash434', 'Khach Hang 434', 'Da Nang', '0901234434', 'KhachHang', '2025-03-01 01:00:00'),
(435, 'khach435', '$2y$10$fakehash435', 'Khach Hang 435', 'HCM', '0901234435', 'KhachHang', '2025-03-01 01:00:00'),
(436, 'khach436', '$2y$10$fakehash436', 'Khach Hang 436', 'Ha Noi', '0901234436', 'KhachHang', '2025-03-01 01:00:00'),
(437, 'khach437', '$2y$10$fakehash437', 'Khach Hang 437', 'Da Nang', '0901234437', 'KhachHang', '2025-03-01 01:00:00'),
(438, 'khach438', '$2y$10$fakehash438', 'Khach Hang 438', 'HCM', '0901234438', 'KhachHang', '2025-03-01 01:00:00'),
(439, 'khach439', '$2y$10$fakehash439', 'Khach Hang 439', 'Ha Noi', '0901234439', 'KhachHang', '2025-03-01 01:00:00'),
(440, 'khach440', '$2y$10$fakehash440', 'Khach Hang 440', 'Da Nang', '0901234440', 'KhachHang', '2025-03-01 01:00:00'),
(441, 'khach441', '$2y$10$fakehash441', 'Khach Hang 441', 'HCM', '0901234441', 'KhachHang', '2025-03-01 01:00:00'),
(442, 'khach442', '$2y$10$fakehash442', 'Khach Hang 442', 'Ha Noi', '0901234442', 'KhachHang', '2025-03-01 01:00:00'),
(443, 'khach443', '$2y$10$fakehash443', 'Khach Hang 443', 'Da Nang', '0901234443', 'KhachHang', '2025-03-01 01:00:00'),
(444, 'khach444', '$2y$10$fakehash444', 'Khach Hang 444', 'HCM', '0901234444', 'KhachHang', '2025-03-01 01:00:00'),
(445, 'khach445', '$2y$10$fakehash445', 'Khach Hang 445', 'Ha Noi', '0901234445', 'KhachHang', '2025-03-01 01:00:00'),
(446, 'khach446', '$2y$10$fakehash446', 'Khach Hang 446', 'Da Nang', '0901234446', 'KhachHang', '2025-03-01 01:00:00'),
(447, 'khach447', '$2y$10$fakehash447', 'Khach Hang 447', 'HCM', '0901234447', 'KhachHang', '2025-03-01 01:00:00'),
(448, 'khach448', '$2y$10$fakehash448', 'Khach Hang 448', 'Ha Noi', '0901234448', 'KhachHang', '2025-03-01 01:00:00'),
(449, 'khach449', '$2y$10$fakehash449', 'Khach Hang 449', 'Da Nang', '0901234449', 'KhachHang', '2025-03-01 01:00:00'),
(450, 'khach450', '$2y$10$fakehash450', 'Khach Hang 450', 'HCM', '0901234450', 'KhachHang', '2025-03-01 01:00:00'),
(451, 'khach451', '$2y$10$fakehash451', 'Khach Hang 451', 'Ha Noi', '0901234451', 'KhachHang', '2025-03-01 01:00:00'),
(452, 'khach452', '$2y$10$fakehash452', 'Khach Hang 452', 'Da Nang', '0901234452', 'KhachHang', '2025-03-01 01:00:00'),
(453, 'khach453', '$2y$10$fakehash453', 'Khach Hang 453', 'HCM', '0901234453', 'KhachHang', '2025-03-01 01:00:00'),
(454, 'khach454', '$2y$10$fakehash454', 'Khach Hang 454', 'Ha Noi', '0901234454', 'KhachHang', '2025-03-01 01:00:00'),
(455, 'khach455', '$2y$10$fakehash455', 'Khach Hang 455', 'Da Nang', '0901234455', 'KhachHang', '2025-03-01 01:00:00'),
(456, 'khach456', '$2y$10$fakehash456', 'Khach Hang 456', 'HCM', '0901234456', 'KhachHang', '2025-03-01 01:00:00'),
(457, 'khach457', '$2y$10$fakehash457', 'Khach Hang 457', 'Ha Noi', '0901234457', 'KhachHang', '2025-03-01 01:00:00'),
(458, 'khach458', '$2y$10$fakehash458', 'Khach Hang 458', 'Da Nang', '0901234458', 'KhachHang', '2025-03-01 01:00:00'),
(459, 'khach459', '$2y$10$fakehash459', 'Khach Hang 459', 'HCM', '0901234459', 'KhachHang', '2025-03-01 01:00:00'),
(460, 'khach460', '$2y$10$fakehash460', 'Khach Hang 460', 'Ha Noi', '0901234460', 'KhachHang', '2025-03-01 01:00:00'),
(461, 'khach461', '$2y$10$fakehash461', 'Khach Hang 461', 'Da Nang', '0901234461', 'KhachHang', '2025-03-01 01:00:00'),
(462, 'khach462', '$2y$10$fakehash462', 'Khach Hang 462', 'HCM', '0901234462', 'KhachHang', '2025-03-01 01:00:00'),
(463, 'khach463', '$2y$10$fakehash463', 'Khach Hang 463', 'Ha Noi', '0901234463', 'KhachHang', '2025-03-01 01:00:00'),
(464, 'khach464', '$2y$10$fakehash464', 'Khach Hang 464', 'Da Nang', '0901234464', 'KhachHang', '2025-03-01 01:00:00'),
(465, 'khach465', '$2y$10$fakehash465', 'Khach Hang 465', 'HCM', '0901234465', 'KhachHang', '2025-03-01 01:00:00'),
(466, 'khach466', '$2y$10$fakehash466', 'Khach Hang 466', 'Ha Noi', '0901234466', 'KhachHang', '2025-03-01 01:00:00'),
(467, 'khach467', '$2y$10$fakehash467', 'Khach Hang 467', 'Da Nang', '0901234467', 'KhachHang', '2025-03-01 01:00:00'),
(468, 'khach468', '$2y$10$fakehash468', 'Khach Hang 468', 'HCM', '0901234468', 'KhachHang', '2025-03-01 01:00:00'),
(469, 'khach469', '$2y$10$fakehash469', 'Khach Hang 469', 'Ha Noi', '0901234469', 'KhachHang', '2025-03-01 01:00:00'),
(470, 'khach470', '$2y$10$fakehash470', 'Khach Hang 470', 'Da Nang', '0901234470', 'KhachHang', '2025-03-01 01:00:00'),
(471, 'khach471', '$2y$10$fakehash471', 'Khach Hang 471', 'HCM', '0901234471', 'KhachHang', '2025-03-01 01:00:00'),
(472, 'khach472', '$2y$10$fakehash472', 'Khach Hang 472', 'Ha Noi', '0901234472', 'KhachHang', '2025-03-01 01:00:00'),
(473, 'khach473', '$2y$10$fakehash473', 'Khach Hang 473', 'Da Nang', '0901234473', 'KhachHang', '2025-03-01 01:00:00'),
(474, 'khach474', '$2y$10$fakehash474', 'Khach Hang 474', 'HCM', '0901234474', 'KhachHang', '2025-03-01 01:00:00'),
(475, 'khach475', '$2y$10$fakehash475', 'Khach Hang 475', 'Ha Noi', '0901234475', 'KhachHang', '2025-03-01 01:00:00'),
(476, 'khach476', '$2y$10$fakehash476', 'Khach Hang 476', 'Da Nang', '0901234476', 'KhachHang', '2025-03-01 01:00:00'),
(477, 'khach477', '$2y$10$fakehash477', 'Khach Hang 477', 'HCM', '0901234477', 'KhachHang', '2025-03-01 01:00:00'),
(478, 'khach478', '$2y$10$fakehash478', 'Khach Hang 478', 'Ha Noi', '0901234478', 'KhachHang', '2025-03-01 01:00:00'),
(479, 'khach479', '$2y$10$fakehash479', 'Khach Hang 479', 'Da Nang', '0901234479', 'KhachHang', '2025-03-01 01:00:00'),
(480, 'khach480', '$2y$10$fakehash480', 'Khach Hang 480', 'HCM', '0901234480', 'KhachHang', '2025-03-01 01:00:00'),
(481, 'khach481', '$2y$10$fakehash481', 'Khach Hang 481', 'Ha Noi', '0901234481', 'KhachHang', '2025-03-01 01:00:00'),
(482, 'khach482', '$2y$10$fakehash482', 'Khach Hang 482', 'Da Nang', '0901234482', 'KhachHang', '2025-03-01 01:00:00'),
(483, 'khach483', '$2y$10$fakehash483', 'Khach Hang 483', 'HCM', '0901234483', 'KhachHang', '2025-03-01 01:00:00'),
(484, 'khach484', '$2y$10$fakehash484', 'Khach Hang 484', 'Ha Noi', '0901234484', 'KhachHang', '2025-03-01 01:00:00'),
(485, 'khach485', '$2y$10$fakehash485', 'Khach Hang 485', 'Da Nang', '0901234485', 'KhachHang', '2025-03-01 01:00:00'),
(486, 'khach486', '$2y$10$fakehash486', 'Khach Hang 486', 'HCM', '0901234486', 'KhachHang', '2025-03-01 01:00:00'),
(487, 'khach487', '$2y$10$fakehash487', 'Khach Hang 487', 'Ha Noi', '0901234487', 'KhachHang', '2025-03-01 01:00:00'),
(488, 'khach488', '$2y$10$fakehash488', 'Khach Hang 488', 'Da Nang', '0901234488', 'KhachHang', '2025-03-01 01:00:00'),
(489, 'khach489', '$2y$10$fakehash489', 'Khach Hang 489', 'HCM', '0901234489', 'KhachHang', '2025-03-01 01:00:00'),
(490, 'khach490', '$2y$10$fakehash490', 'Khach Hang 490', 'Ha Noi', '0901234490', 'KhachHang', '2025-03-01 01:00:00'),
(491, 'khach491', '$2y$10$fakehash491', 'Khach Hang 491', 'Da Nang', '0901234491', 'KhachHang', '2025-03-01 01:00:00'),
(492, 'khach492', '$2y$10$fakehash492', 'Khach Hang 492', 'HCM', '0901234492', 'KhachHang', '2025-03-01 01:00:00'),
(493, 'khach493', '$2y$10$fakehash493', 'Khach Hang 493', 'Ha Noi', '0901234493', 'KhachHang', '2025-03-01 01:00:00'),
(494, 'khach494', '$2y$10$fakehash494', 'Khach Hang 494', 'Da Nang', '0901234494', 'KhachHang', '2025-03-01 01:00:00'),
(495, 'khach495', '$2y$10$fakehash495', 'Khach Hang 495', 'HCM', '0901234495', 'KhachHang', '2025-03-01 01:00:00'),
(496, 'khach496', '$2y$10$fakehash496', 'Khach Hang 496', 'Ha Noi', '0901234496', 'KhachHang', '2025-03-01 01:00:00'),
(497, 'khach497', '$2y$10$fakehash497', 'Khach Hang 497', 'Da Nang', '0901234497', 'KhachHang', '2025-03-01 01:00:00'),
(498, 'khach498', '$2y$10$fakehash498', 'Khach Hang 498', 'HCM', '0901234498', 'KhachHang', '2025-03-01 01:00:00'),
(499, 'khach499', '$2y$10$fakehash499', 'Khach Hang 499', 'Ha Noi', '0901234499', 'KhachHang', '2025-03-01 01:00:00'),
(500, 'khach500', '$2y$10$fakehash500', 'Khach Hang 500', 'Da Nang', '0901234500', 'KhachHang', '2025-03-01 01:00:00'),
(501, 'khach501', '$2y$10$fakehash501', 'Khach Hang 501', 'HCM', '0901234501', 'KhachHang', '2025-03-01 01:00:00'),
(502, 'khach502', '$2y$10$fakehash502', 'Khach Hang 502', 'Ha Noi', '0901234502', 'KhachHang', '2025-03-01 01:00:00'),
(503, 'khach503', '$2y$10$fakehash503', 'Khach Hang 503', 'Da Nang', '0901234503', 'KhachHang', '2025-03-01 01:00:00'),
(504, 'khach504', '$2y$10$fakehash504', 'Khach Hang 504', 'HCM', '0901234504', 'KhachHang', '2025-03-01 01:00:00'),
(505, 'khach505', '$2y$10$fakehash505', 'Khach Hang 505', 'Ha Noi', '0901234505', 'KhachHang', '2025-03-01 01:00:00'),
(506, 'khach506', '$2y$10$fakehash506', 'Khach Hang 506', 'Da Nang', '0901234506', 'KhachHang', '2025-03-01 01:00:00'),
(507, 'khach507', '$2y$10$fakehash507', 'Khach Hang 507', 'HCM', '0901234507', 'KhachHang', '2025-03-01 01:00:00'),
(508, 'khach508', '$2y$10$fakehash508', 'Khach Hang 508', 'Ha Noi', '0901234508', 'KhachHang', '2025-03-01 01:00:00'),
(509, 'khach509', '$2y$10$fakehash509', 'Khach Hang 509', 'Da Nang', '0901234509', 'KhachHang', '2025-03-01 01:00:00'),
(510, 'khach510', '$2y$10$fakehash510', 'Khach Hang 510', 'HCM', '0901234510', 'KhachHang', '2025-03-01 01:00:00'),
(511, 'khach511', '$2y$10$fakehash511', 'Khach Hang 511', 'Ha Noi', '0901234511', 'KhachHang', '2025-03-01 01:00:00'),
(512, 'khach512', '$2y$10$fakehash512', 'Khach Hang 512', 'Da Nang', '0901234512', 'KhachHang', '2025-03-01 01:00:00'),
(513, 'khach513', '$2y$10$fakehash513', 'Khach Hang 513', 'HCM', '0901234513', 'KhachHang', '2025-03-01 01:00:00'),
(514, 'khach514', '$2y$10$fakehash514', 'Khach Hang 514', 'Ha Noi', '0901234514', 'KhachHang', '2025-03-01 01:00:00'),
(515, 'khach515', '$2y$10$fakehash515', 'Khach Hang 515', 'Da Nang', '0901234515', 'KhachHang', '2025-03-01 01:00:00'),
(516, 'khach516', '$2y$10$fakehash516', 'Khach Hang 516', 'HCM', '0901234516', 'KhachHang', '2025-03-01 01:00:00'),
(517, 'khach517', '$2y$10$fakehash517', 'Khach Hang 517', 'Ha Noi', '0901234517', 'KhachHang', '2025-03-01 01:00:00'),
(518, 'khach518', '$2y$10$fakehash518', 'Khach Hang 518', 'Da Nang', '0901234518', 'KhachHang', '2025-03-01 01:00:00'),
(519, 'khach519', '$2y$10$fakehash519', 'Khach Hang 519', 'HCM', '0901234519', 'KhachHang', '2025-03-01 01:00:00'),
(520, 'khach520', '$2y$10$fakehash520', 'Khach Hang 520', 'Ha Noi', '0901234520', 'KhachHang', '2025-03-01 01:00:00'),
(521, 'khach521', '$2y$10$fakehash521', 'Khach Hang 521', 'Da Nang', '0901234521', 'KhachHang', '2025-03-01 01:00:00'),
(522, 'khach522', '$2y$10$fakehash522', 'Khach Hang 522', 'HCM', '0901234522', 'KhachHang', '2025-03-01 01:00:00'),
(523, 'khach523', '$2y$10$fakehash523', 'Khach Hang 523', 'Ha Noi', '0901234523', 'KhachHang', '2025-03-01 01:00:00'),
(524, 'khach524', '$2y$10$fakehash524', 'Khach Hang 524', 'Da Nang', '0901234524', 'KhachHang', '2025-03-01 01:00:00'),
(525, 'khach525', '$2y$10$fakehash525', 'Khach Hang 525', 'HCM', '0901234525', 'KhachHang', '2025-03-01 01:00:00'),
(526, 'khach526', '$2y$10$fakehash526', 'Khach Hang 526', 'Ha Noi', '0901234526', 'KhachHang', '2025-03-01 01:00:00'),
(527, 'khach527', '$2y$10$fakehash527', 'Khach Hang 527', 'Da Nang', '0901234527', 'KhachHang', '2025-03-01 01:00:00'),
(528, 'khach528', '$2y$10$fakehash528', 'Khach Hang 528', 'HCM', '0901234528', 'KhachHang', '2025-03-01 01:00:00'),
(529, 'khach529', '$2y$10$fakehash529', 'Khach Hang 529', 'Ha Noi', '0901234529', 'KhachHang', '2025-03-01 01:00:00'),
(530, 'khach530', '$2y$10$fakehash530', 'Khach Hang 530', 'Da Nang', '0901234530', 'KhachHang', '2025-03-01 01:00:00'),
(531, 'khach531', '$2y$10$fakehash531', 'Khach Hang 531', 'HCM', '0901234531', 'KhachHang', '2025-03-01 01:00:00'),
(532, 'khach532', '$2y$10$fakehash532', 'Khach Hang 532', 'Ha Noi', '0901234532', 'KhachHang', '2025-03-01 01:00:00'),
(533, 'khach533', '$2y$10$fakehash533', 'Khach Hang 533', 'Da Nang', '0901234533', 'KhachHang', '2025-03-01 01:00:00'),
(534, 'khach534', '$2y$10$fakehash534', 'Khach Hang 534', 'HCM', '0901234534', 'KhachHang', '2025-03-01 01:00:00'),
(535, 'khach535', '$2y$10$fakehash535', 'Khach Hang 535', 'Ha Noi', '0901234535', 'KhachHang', '2025-03-01 01:00:00'),
(536, 'khach536', '$2y$10$fakehash536', 'Khach Hang 536', 'Da Nang', '0901234536', 'KhachHang', '2025-03-01 01:00:00'),
(537, 'khach537', '$2y$10$fakehash537', 'Khach Hang 537', 'HCM', '0901234537', 'KhachHang', '2025-03-01 01:00:00'),
(538, 'khach538', '$2y$10$fakehash538', 'Khach Hang 538', 'Ha Noi', '0901234538', 'KhachHang', '2025-03-01 01:00:00'),
(539, 'khach539', '$2y$10$fakehash539', 'Khach Hang 539', 'Da Nang', '0901234539', 'KhachHang', '2025-03-01 01:00:00'),
(540, 'khach540', '$2y$10$fakehash540', 'Khach Hang 540', 'HCM', '0901234540', 'KhachHang', '2025-03-01 01:00:00'),
(541, 'khach541', '$2y$10$fakehash541', 'Khach Hang 541', 'Ha Noi', '0901234541', 'KhachHang', '2025-03-01 01:00:00'),
(542, 'khach542', '$2y$10$fakehash542', 'Khach Hang 542', 'Da Nang', '0901234542', 'KhachHang', '2025-03-01 01:00:00'),
(543, 'khach543', '$2y$10$fakehash543', 'Khach Hang 543', 'HCM', '0901234543', 'KhachHang', '2025-03-01 01:00:00'),
(544, 'khach544', '$2y$10$fakehash544', 'Khach Hang 544', 'Ha Noi', '0901234544', 'KhachHang', '2025-03-01 01:00:00'),
(545, 'khach545', '$2y$10$fakehash545', 'Khach Hang 545', 'Da Nang', '0901234545', 'KhachHang', '2025-03-01 01:00:00'),
(546, 'khach546', '$2y$10$fakehash546', 'Khach Hang 546', 'HCM', '0901234546', 'KhachHang', '2025-03-01 01:00:00'),
(547, 'khach547', '$2y$10$fakehash547', 'Khach Hang 547', 'Ha Noi', '0901234547', 'KhachHang', '2025-03-01 01:00:00'),
(548, 'khach548', '$2y$10$fakehash548', 'Khach Hang 548', 'Da Nang', '0901234548', 'KhachHang', '2025-03-01 01:00:00'),
(549, 'khach549', '$2y$10$fakehash549', 'Khach Hang 549', 'HCM', '0901234549', 'KhachHang', '2025-03-01 01:00:00'),
(550, 'khach550', '$2y$10$fakehash550', 'Khach Hang 550', 'Ha Noi', '0901234550', 'KhachHang', '2025-03-01 01:00:00'),
(551, 'khach551', '$2y$10$fakehash551', 'Khach Hang 551', 'Da Nang', '0901234551', 'KhachHang', '2025-03-01 01:00:00'),
(552, 'khach552', '$2y$10$fakehash552', 'Khach Hang 552', 'HCM', '0901234552', 'KhachHang', '2025-03-01 01:00:00'),
(553, 'khach553', '$2y$10$fakehash553', 'Khach Hang 553', 'Ha Noi', '0901234553', 'KhachHang', '2025-03-01 01:00:00'),
(554, 'khach554', '$2y$10$fakehash554', 'Khach Hang 554', 'Da Nang', '0901234554', 'KhachHang', '2025-03-01 01:00:00'),
(555, 'khach555', '$2y$10$fakehash555', 'Khach Hang 555', 'HCM', '0901234555', 'KhachHang', '2025-03-01 01:00:00'),
(556, 'khach556', '$2y$10$fakehash556', 'Khach Hang 556', 'Ha Noi', '0901234556', 'KhachHang', '2025-03-01 01:00:00'),
(557, 'khach557', '$2y$10$fakehash557', 'Khach Hang 557', 'Da Nang', '0901234557', 'KhachHang', '2025-03-01 01:00:00'),
(558, 'khach558', '$2y$10$fakehash558', 'Khach Hang 558', 'HCM', '0901234558', 'KhachHang', '2025-03-01 01:00:00'),
(559, 'khach559', '$2y$10$fakehash559', 'Khach Hang 559', 'Ha Noi', '0901234559', 'KhachHang', '2025-03-01 01:00:00'),
(560, 'khach560', '$2y$10$fakehash560', 'Khach Hang 560', 'Da Nang', '0901234560', 'KhachHang', '2025-03-01 01:00:00'),
(561, 'khach561', '$2y$10$fakehash561', 'Khach Hang 561', 'HCM', '0901234561', 'KhachHang', '2025-03-01 01:00:00'),
(562, 'khach562', '$2y$10$fakehash562', 'Khach Hang 562', 'Ha Noi', '0901234562', 'KhachHang', '2025-03-01 01:00:00'),
(563, 'khach563', '$2y$10$fakehash563', 'Khach Hang 563', 'Da Nang', '0901234563', 'KhachHang', '2025-03-01 01:00:00'),
(564, 'khach564', '$2y$10$fakehash564', 'Khach Hang 564', 'HCM', '0901234564', 'KhachHang', '2025-03-01 01:00:00'),
(565, 'khach565', '$2y$10$fakehash565', 'Khach Hang 565', 'Ha Noi', '0901234565', 'KhachHang', '2025-03-01 01:00:00'),
(566, 'khach566', '$2y$10$fakehash566', 'Khach Hang 566', 'Da Nang', '0901234566', 'KhachHang', '2025-03-01 01:00:00'),
(567, 'khach567', '$2y$10$fakehash567', 'Khach Hang 567', 'HCM', '0901234567', 'KhachHang', '2025-03-01 01:00:00'),
(568, 'khach568', '$2y$10$fakehash568', 'Khach Hang 568', 'Ha Noi', '0901234568', 'KhachHang', '2025-03-01 01:00:00'),
(569, 'khach569', '$2y$10$fakehash569', 'Khach Hang 569', 'Da Nang', '0901234569', 'KhachHang', '2025-03-01 01:00:00'),
(570, 'khach570', '$2y$10$fakehash570', 'Khach Hang 570', 'HCM', '0901234570', 'KhachHang', '2025-03-01 01:00:00'),
(571, 'khach571', '$2y$10$fakehash571', 'Khach Hang 571', 'Ha Noi', '0901234571', 'KhachHang', '2025-03-01 01:00:00'),
(572, 'khach572', '$2y$10$fakehash572', 'Khach Hang 572', 'Da Nang', '0901234572', 'KhachHang', '2025-03-01 01:00:00'),
(573, 'khach573', '$2y$10$fakehash573', 'Khach Hang 573', 'HCM', '0901234573', 'KhachHang', '2025-03-01 01:00:00'),
(574, 'khach574', '$2y$10$fakehash574', 'Khach Hang 574', 'Ha Noi', '0901234574', 'KhachHang', '2025-03-01 01:00:00'),
(575, 'khach575', '$2y$10$fakehash575', 'Khach Hang 575', 'Da Nang', '0901234575', 'KhachHang', '2025-03-01 01:00:00'),
(576, 'khach576', '$2y$10$fakehash576', 'Khach Hang 576', 'HCM', '0901234576', 'KhachHang', '2025-03-01 01:00:00'),
(577, 'khach577', '$2y$10$fakehash577', 'Khach Hang 577', 'Ha Noi', '0901234577', 'KhachHang', '2025-03-01 01:00:00'),
(578, 'khach578', '$2y$10$fakehash578', 'Khach Hang 578', 'Da Nang', '0901234578', 'KhachHang', '2025-03-01 01:00:00'),
(579, 'khach579', '$2y$10$fakehash579', 'Khach Hang 579', 'HCM', '0901234579', 'KhachHang', '2025-03-01 01:00:00'),
(580, 'khach580', '$2y$10$fakehash580', 'Khach Hang 580', 'Ha Noi', '0901234580', 'KhachHang', '2025-03-01 01:00:00'),
(581, 'khach581', '$2y$10$fakehash581', 'Khach Hang 581', 'Da Nang', '0901234581', 'KhachHang', '2025-03-01 01:00:00'),
(582, 'khach582', '$2y$10$fakehash582', 'Khach Hang 582', 'HCM', '0901234582', 'KhachHang', '2025-03-01 01:00:00'),
(583, 'khach583', '$2y$10$fakehash583', 'Khach Hang 583', 'Ha Noi', '0901234583', 'KhachHang', '2025-03-01 01:00:00'),
(584, 'khach584', '$2y$10$fakehash584', 'Khach Hang 584', 'Da Nang', '0901234584', 'KhachHang', '2025-03-01 01:00:00'),
(585, 'khach585', '$2y$10$fakehash585', 'Khach Hang 585', 'HCM', '0901234585', 'KhachHang', '2025-03-01 01:00:00'),
(586, 'khach586', '$2y$10$fakehash586', 'Khach Hang 586', 'Ha Noi', '0901234586', 'KhachHang', '2025-03-01 01:00:00'),
(587, 'khach587', '$2y$10$fakehash587', 'Khach Hang 587', 'Da Nang', '0901234587', 'KhachHang', '2025-03-01 01:00:00'),
(588, 'khach588', '$2y$10$fakehash588', 'Khach Hang 588', 'HCM', '0901234588', 'KhachHang', '2025-03-01 01:00:00'),
(589, 'khach589', '$2y$10$fakehash589', 'Khach Hang 589', 'Ha Noi', '0901234589', 'KhachHang', '2025-03-01 01:00:00'),
(590, 'khach590', '$2y$10$fakehash590', 'Khach Hang 590', 'Da Nang', '0901234590', 'KhachHang', '2025-03-01 01:00:00'),
(591, 'khach591', '$2y$10$fakehash591', 'Khach Hang 591', 'HCM', '0901234591', 'KhachHang', '2025-03-01 01:00:00'),
(592, 'khach592', '$2y$10$fakehash592', 'Khach Hang 592', 'Ha Noi', '0901234592', 'KhachHang', '2025-03-01 01:00:00'),
(593, 'khach593', '$2y$10$fakehash593', 'Khach Hang 593', 'Da Nang', '0901234593', 'KhachHang', '2025-03-01 01:00:00'),
(594, 'khach594', '$2y$10$fakehash594', 'Khach Hang 594', 'HCM', '0901234594', 'KhachHang', '2025-03-01 01:00:00'),
(595, 'khach595', '$2y$10$fakehash595', 'Khach Hang 595', 'Ha Noi', '0901234595', 'KhachHang', '2025-03-01 01:00:00'),
(596, 'khach596', '$2y$10$fakehash596', 'Khach Hang 596', 'Da Nang', '0901234596', 'KhachHang', '2025-03-01 01:00:00'),
(597, 'khach597', '$2y$10$fakehash597', 'Khach Hang 597', 'HCM', '0901234597', 'KhachHang', '2025-03-01 01:00:00'),
(598, 'khach598', '$2y$10$fakehash598', 'Khach Hang 598', 'Ha Noi', '0901234598', 'KhachHang', '2025-03-01 01:00:00'),
(599, 'khach599', '$2y$10$fakehash599', 'Khach Hang 599', 'Da Nang', '0901234599', 'KhachHang', '2025-03-01 01:00:00'),
(600, 'khach600', '$2y$10$fakehash600', 'Khach Hang 600', 'HCM', '0901234600', 'KhachHang', '2025-03-01 01:00:00'),
(601, 'khach601', '$2y$10$fakehash601', 'Khach Hang 601', 'Ha Noi', '0901234601', 'KhachHang', '2025-03-01 01:00:00'),
(602, 'khach602', '$2y$10$fakehash602', 'Khach Hang 602', 'Da Nang', '0901234602', 'KhachHang', '2025-03-01 01:00:00'),
(603, 'khach603', '$2y$10$fakehash603', 'Khach Hang 603', 'HCM', '0901234603', 'KhachHang', '2025-03-01 01:00:00'),
(604, 'khach604', '$2y$10$fakehash604', 'Khach Hang 604', 'Ha Noi', '0901234604', 'KhachHang', '2025-03-01 01:00:00'),
(605, 'khach605', '$2y$10$fakehash605', 'Khach Hang 605', 'Da Nang', '0901234605', 'KhachHang', '2025-03-01 01:00:00'),
(606, 'khach606', '$2y$10$fakehash606', 'Khach Hang 606', 'HCM', '0901234606', 'KhachHang', '2025-03-01 01:00:00'),
(607, 'khach607', '$2y$10$fakehash607', 'Khach Hang 607', 'Ha Noi', '0901234607', 'KhachHang', '2025-03-01 01:00:00'),
(608, 'khach608', '$2y$10$fakehash608', 'Khach Hang 608', 'Da Nang', '0901234608', 'KhachHang', '2025-03-01 01:00:00'),
(609, 'khach609', '$2y$10$fakehash609', 'Khach Hang 609', 'HCM', '0901234609', 'KhachHang', '2025-03-01 01:00:00'),
(610, 'khach610', '$2y$10$fakehash610', 'Khach Hang 610', 'Ha Noi', '0901234610', 'KhachHang', '2025-03-01 01:00:00'),
(611, 'khach611', '$2y$10$fakehash611', 'Khach Hang 611', 'Da Nang', '0901234611', 'KhachHang', '2025-03-01 01:00:00'),
(612, 'khach612', '$2y$10$fakehash612', 'Khach Hang 612', 'HCM', '0901234612', 'KhachHang', '2025-03-01 01:00:00'),
(613, 'khach613', '$2y$10$fakehash613', 'Khach Hang 613', 'Ha Noi', '0901234613', 'KhachHang', '2025-03-01 01:00:00'),
(614, 'khach614', '$2y$10$fakehash614', 'Khach Hang 614', 'Da Nang', '0901234614', 'KhachHang', '2025-03-01 01:00:00'),
(615, 'khach615', '$2y$10$fakehash615', 'Khach Hang 615', 'HCM', '0901234615', 'KhachHang', '2025-03-01 01:00:00'),
(616, 'khach616', '$2y$10$fakehash616', 'Khach Hang 616', 'Ha Noi', '0901234616', 'KhachHang', '2025-03-01 01:00:00'),
(617, 'khach617', '$2y$10$fakehash617', 'Khach Hang 617', 'HCM', '0901234617', 'KhachHang', '2025-03-01 01:00:00'),
(618, 'khach618', '$2y$10$fakehash618', 'Khach Hang 618', 'HCM', '0901234618', 'KhachHang', '2025-03-01 01:00:00'),
(619, 'khach619', '$2y$10$fakehash619', 'Khach Hang 619', 'HCM', '0901234619', 'KhachHang', '2025-03-01 01:00:00'),
(620, 'khach620', '$2y$10$fakehash620', 'Khach Hang 620', 'HCM', '0901234620', 'KhachHang', '2025-03-01 01:00:00'),
(621, 'khach621', '$2y$10$fakehash621', 'Khach Hang 621', 'HCM', '0901234621', 'KhachHang', '2025-03-01 01:00:00'),
(622, 'khach622', '$2y$10$fakehash622', 'Khach Hang 622', 'HCM', '0901234622', 'KhachHang', '2025-03-01 01:00:00'),
(623, 'khach623', '$2y$10$fakehash623', 'Khach Hang 623', 'HCM', '0901234623', 'KhachHang', '2025-03-01 01:00:00'),
(624, 'khach624', '$2y$10$fakehash624', 'Khach Hang 624', 'HCM', '0901234624', 'KhachHang', '2025-03-01 01:00:00'),
(625, 'khach625', '$2y$10$fakehash625', 'Khach Hang 625', 'HCM', '0901234625', 'KhachHang', '2025-03-01 01:00:00'),
(626, 'khach626', '$2y$10$fakehash626', 'Khach Hang 626', 'HCM', '0901234626', 'KhachHang', '2025-03-01 01:00:00'),
(627, 'khach627', '$2y$10$fakehash627', 'Khach Hang 627', 'HCM', '0901234627', 'KhachHang', '2025-03-01 01:00:00'),
(628, 'khach628', '$2y$10$fakehash628', 'Khach Hang 628', 'HCM', '0901234628', 'KhachHang', '2025-03-01 01:00:00'),
(629, 'khach629', '$2y$10$fakehash629', 'Khach Hang 629', 'HCM', '0901234629', 'KhachHang', '2025-03-01 01:00:00'),
(630, 'khach630', '$2y$10$fakehash630', 'Khach Hang 630', 'HCM', '0901234630', 'KhachHang', '2025-03-01 01:00:00'),
(631, 'khach631', '$2y$10$fakehash631', 'Khach Hang 631', 'HCM', '0901234631', 'KhachHang', '2025-03-01 01:00:00'),
(632, 'khach632', '$2y$10$fakehash632', 'Khach Hang 632', 'HCM', '0901234632', 'KhachHang', '2025-03-01 01:00:00'),
(633, 'khach633', '$2y$10$fakehash633', 'Khach Hang 633', 'HCM', '0901234633', 'KhachHang', '2025-03-01 01:00:00'),
(634, 'khach634', '$2y$10$fakehash634', 'Khach Hang 634', 'Da Nang', '0901234634', 'KhachHang', '2025-03-01 01:00:00'),
(635, 'canguyen', '$2y$10$bJOTkArRzosnG8hRmde0p.dtCHv1pekqMC4kgvBfI36TSgP3iHt4y', 'Nguyễn Văn Tứ Ca', 'Châu Phú', '035256269853', 'KhachHang', '2025-05-22 00:40:23');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhap_hang`
--

CREATE TABLE `nhap_hang` (
  `MaNhapHang` int(11) NOT NULL,
  `MaSanPham` int(11) DEFAULT NULL,
  `SoLuongNhap` int(11) NOT NULL,
  `NgayNhap` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `nhap_hang`
--

INSERT INTO `nhap_hang` (`MaNhapHang`, `MaSanPham`, `SoLuongNhap`, `NgayNhap`) VALUES
(1, 1, 50, '2025-05-09 20:00:00'),
(2, 2, 30, '2025-05-10 22:00:00'),
(3, 3, 20, '2025-05-12 00:00:00'),
(4, 1, 20, '2025-05-12 19:00:00'),
(5, 4, 40, '2025-05-13 01:00:00'),
(6, 33, 1, '2025-05-13 08:15:06'),
(7, 26, 85, '2025-05-13 08:15:45'),
(8, 32, 20, '2025-05-14 00:41:43'),
(9, 31, 102, '2025-05-16 08:00:00'),
(10, 33, 99, '2025-05-16 08:00:00'),
(11, 3, 11, '2025-05-16 08:00:00'),
(12, 5, 218, '2025-05-16 08:00:00'),
(13, 6, 205, '2025-05-16 08:00:00'),
(14, 7, 100, '2025-05-16 08:00:00'),
(15, 34, 50, '2025-05-16 08:00:00'),
(16, 35, 60, '2025-05-16 08:00:00'),
(17, 36, 40, '2025-05-16 08:00:00'),
(18, 37, 70, '2025-05-16 08:00:00'),
(19, 38, 45, '2025-05-16 08:00:00'),
(20, 39, 30, '2025-05-16 08:00:00'),
(21, 1, 41, '2025-05-16 11:21:08'),
(22, 34, 50, '2025-05-16 11:21:15'),
(23, 2, 87, '2025-05-16 11:21:22'),
(24, 8, 103, '2025-05-16 11:21:29'),
(25, 4, 110, '2025-05-16 11:21:36'),
(26, 9, 105, '2025-05-16 11:21:45'),
(27, 14, 101, '2025-05-16 11:21:52'),
(28, 12, 107, '2025-05-16 11:22:01'),
(29, 13, 100, '2025-05-16 11:22:08'),
(30, 16, 100, '2025-05-16 11:22:18'),
(31, 11, 100, '2025-05-16 11:22:26'),
(32, 36, 60, '2025-05-16 11:22:34'),
(33, 15, 102, '2025-05-16 11:22:40'),
(34, 10, 112, '2025-05-16 11:22:49'),
(35, 18, 1000, '2025-05-16 11:22:55'),
(36, 19, 100, '2025-05-16 11:23:03'),
(37, 17, 100, '2025-05-16 11:23:12'),
(38, 20, 100, '2025-05-16 11:23:20'),
(39, 22, 100, '2025-05-16 11:23:26'),
(40, 23, 100, '2025-05-16 11:23:32'),
(41, 21, 100, '2025-05-16 11:23:40'),
(42, 27, 100, '2025-05-16 11:23:47'),
(43, 25, 100, '2025-05-16 11:23:56'),
(44, 24, 100, '2025-05-16 11:24:03'),
(45, 28, 100, '2025-05-16 11:24:13'),
(46, 29, 100, '2025-05-16 11:24:21'),
(47, 30, 101, '2025-05-16 11:24:29'),
(48, 39, 70, '2025-05-16 11:24:35'),
(49, 32, 81, '2025-05-16 11:24:46'),
(50, 3, 41, '2025-05-19 07:48:35'),
(51, 35, 10, '2025-05-19 07:48:43'),
(52, NULL, 500, '2025-05-21 06:01:13'),
(53, 1, 10, '2025-05-21 06:01:48');

--
-- Bẫy `nhap_hang`
--
DELIMITER $$
CREATE TRIGGER `after_nhap_hang_insert` AFTER INSERT ON `nhap_hang` FOR EACH ROW BEGIN
    IF EXISTS (SELECT 1 FROM thongke_sanpham WHERE MaSanPham = NEW.MaSanPham) THEN
        UPDATE thongke_sanpham 
        SET SoLuongNhap = SoLuongNhap + NEW.SoLuongNhap,
            NgayCapNhat = CURRENT_TIMESTAMP
        WHERE MaSanPham = NEW.MaSanPham;
    ELSE
        INSERT INTO thongke_sanpham (MaSanPham, LuotMua, SoLuongNhap, NgayCapNhat)
        VALUES (NEW.MaSanPham, 0, NEW.SoLuongNhap, CURRENT_TIMESTAMP);
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phuong_thuc_thanh_toan`
--

CREATE TABLE `phuong_thuc_thanh_toan` (
  `id` int(11) NOT NULL,
  `ma_don_hang` int(11) NOT NULL,
  `phuong_thuc` varchar(50) NOT NULL,
  `thong_tin_ngan_hang` varchar(255) DEFAULT NULL,
  `trang_thai` varchar(50) DEFAULT 'cho_xu_ly',
  `ngay_tao` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `phuong_thuc_thanh_toan`
--

INSERT INTO `phuong_thuc_thanh_toan` (`id`, `ma_don_hang`, `phuong_thuc`, `thong_tin_ngan_hang`, `trang_thai`, `ngay_tao`) VALUES
(1, 4, 'cod', '', 'cho_xu_ly', '2025-05-11 21:37:06'),
(2, 5, 'cod', '', 'cho_xu_ly', '2025-05-12 00:19:55'),
(3, 6, 'cod', '', 'cho_xu_ly', '2025-05-12 07:27:11'),
(4, 7, 'cod', '', 'cho_xu_ly', '2025-05-12 20:39:03'),
(5, 8, 'cod', '', 'cho_xu_ly', '2025-05-12 20:39:18'),
(6, 9, 'cod', '', 'cho_xu_ly', '2025-05-12 20:57:42'),
(7, 10, 'cod', '', 'cho_xu_ly', '2025-05-12 17:29:15'),
(8, 11, 'cod', '', 'cho_xu_ly', '2025-05-12 17:31:29'),
(9, 12, 'cod', '', 'cho_xu_ly', '2025-05-12 17:41:10'),
(10, 15, 'cod', '', 'cho_xu_ly', '2025-04-28 02:10:20'),
(11, 16, 'cod', '', 'cho_xu_ly', '2025-04-29 07:25:35'),
(12, 17, 'cod', '', 'cho_xu_ly', '2025-04-30 04:40:50'),
(13, 18, 'cod', '', 'cho_xu_ly', '2025-05-01 09:15:10'),
(14, 20, 'cod', '', 'cho_xu_ly', '2025-05-03 06:45:40'),
(15, 21, 'cod', '', 'cho_xu_ly', '2025-05-14 02:20:15'),
(16, 28, 'cod', '', 'cho_xu_ly', '2025-05-13 08:16:08'),
(17, 30, 'cod', '', 'cho_xu_ly', '2025-05-13 13:12:23'),
(18, 32, 'cod', '', 'cho_xu_ly', '2025-05-13 13:39:07'),
(19, 35, 'cod', '', 'cho_xu_ly', '2025-05-15 10:55:14'),
(20, 36, 'cod', '', 'cho_xu_ly', '2025-05-15 10:55:27'),
(21, 37, 'cod', '', 'cho_xu_ly', '2025-05-15 10:56:38'),
(22, 38, 'cod', '', 'cho_xu_ly', '2025-05-15 10:56:51'),
(23, 39, 'cod', '', 'cho_xu_ly', '2025-05-15 12:10:09'),
(24, 46, 'cod', '', 'cho_xu_ly', '2025-05-16 15:08:30'),
(25, 48, 'cod', '', 'cho_xu_ly', '2025-05-16 16:14:09'),
(26, 49, 'cod', '', 'cho_xu_ly', '2025-05-16 16:15:18'),
(27, 50, 'cod', '', 'cho_xu_ly', '2025-05-16 16:15:37'),
(28, 51, 'cod', '', 'cho_xu_ly', '2025-05-16 16:21:55'),
(29, 52, 'cod', '', 'cho_xu_ly', '2025-05-16 16:27:23'),
(30, 53, 'cod', '', 'cho_xu_ly', '2025-05-16 16:29:04'),
(31, 54, 'cod', '', 'cho_xu_ly', '2025-05-16 16:37:27'),
(32, 55, 'cod', '', 'cho_xu_ly', '2025-05-16 16:47:18'),
(33, 56, 'cod', '', 'cho_xu_ly', '2025-05-16 16:51:24'),
(34, 57, 'cod', '', 'cho_xu_ly', '2025-05-16 16:52:47'),
(35, 58, 'cod', '', 'cho_xu_ly', '2025-05-16 17:10:47'),
(36, 59, 'cod', '', 'cho_xu_ly', '2025-05-16 17:21:54'),
(37, 60, 'cod', '', 'cho_xu_ly', '2025-05-16 17:30:15'),
(38, 61, 'cod', '', 'cho_xu_ly', '2025-05-16 18:02:11'),
(39, 62, 'cod', '', 'cho_xu_ly', '2025-05-16 18:10:47'),
(40, 63, 'cod', '', 'cho_xu_ly', '2025-05-16 18:25:13'),
(41, 64, 'cod', '', 'cho_xu_ly', '2025-05-16 18:31:16'),
(42, 65, 'cod', '', 'cho_xu_ly', '2025-05-16 18:52:06'),
(43, 66, 'cod', '', 'cho_xu_ly', '2025-05-16 18:52:27'),
(44, 67, 'cod', '', 'cho_xu_ly', '2025-05-16 19:16:33'),
(45, 68, 'cod', '', 'cho_xu_ly', '2025-05-16 19:18:11'),
(46, 69, 'cod', '', 'cho_xu_ly', '2025-05-17 20:25:06'),
(47, 70, 'cod', '', 'cho_xu_ly', '2025-05-18 19:16:34'),
(48, 71, 'cod', '', 'cho_xu_ly', '2025-05-19 07:39:46'),
(49, 72, 'cod', '', 'cho_xu_ly', '2025-05-19 07:39:58'),
(50, 73, 'cod', '', 'cho_xu_ly', '2025-05-19 07:40:20'),
(51, 74, 'cod', '', 'cho_xu_ly', '2025-05-19 07:40:42'),
(52, 75, 'cod', '', 'cho_xu_ly', '2025-05-19 15:19:42'),
(53, 76, 'cod', '', 'cho_xu_ly', '2025-05-19 15:33:17'),
(54, 77, 'cod', '', 'cho_xu_ly', '2025-05-19 19:21:36'),
(55, 78, 'cod', '', 'cho_xu_ly', '2025-05-20 22:29:21'),
(56, 79, 'cod', '', 'cho_xu_ly', '2025-04-01 08:00:00'),
(57, 80, 'cod', '', 'cho_xu_ly', '2025-04-01 10:15:00'),
(58, 81, 'cod', '', 'cho_xu_ly', '2025-04-01 14:30:00'),
(59, 82, 'cod', '', 'cho_xu_ly', '2025-04-01 18:45:00'),
(60, 83, 'cod', '', 'cho_xu_ly', '2025-04-02 09:00:00'),
(61, 84, 'cod', '', 'cho_xu_ly', '2025-04-02 13:15:00'),
(62, 85, 'cod', '', 'cho_xu_ly', '2025-04-02 17:30:00'),
(63, 86, 'cod', '', 'cho_xu_ly', '2025-04-03 10:00:00'),
(64, 87, 'cod', '', 'cho_xu_ly', '2025-04-03 15:15:00'),
(65, 88, 'cod', '', 'cho_xu_ly', '2025-04-03 19:30:00'),
(66, 89, 'cod', '', 'cho_xu_ly', '2025-04-04 08:30:00'),
(67, 90, 'cod', '', 'cho_xu_ly', '2025-04-04 11:45:00'),
(68, 91, 'cod', '', 'cho_xu_ly', '2025-04-04 16:00:00'),
(69, 92, 'cod', '', 'cho_xu_ly', '2025-04-04 20:15:00'),
(70, 93, 'cod', '', 'cho_xu_ly', '2025-04-05 09:30:00'),
(71, 94, 'cod', '', 'cho_xu_ly', '2025-04-05 13:45:00'),
(72, 95, 'cod', '', 'cho_xu_ly', '2025-04-05 18:00:00'),
(73, 96, 'cod', '', 'cho_xu_ly', '2025-05-21 00:45:00'),
(74, 97, 'cod', '', 'cho_xu_ly', '2025-05-21 13:02:37'),
(75, 98, 'cod', '', 'cho_xu_ly', '2025-05-21 13:04:27'),
(76, 99, 'cod', '', 'cho_xu_ly', '2025-05-21 13:18:00'),
(77, 100, 'cod', '', 'cho_xu_ly', '2025-05-21 13:33:32'),
(78, 101, 'cod', '', 'cho_xu_ly', '2025-05-21 13:54:22'),
(79, 102, 'cod', '', 'cho_xu_ly', '2025-05-21 13:54:42'),
(80, 103, 'cod', '', 'cho_xu_ly', '2025-05-21 13:59:32'),
(81, 104, 'cod', '', 'cho_xu_ly', '2025-05-21 15:28:13'),
(82, 105, 'cod', '', 'cho_xu_ly', '2025-05-22 07:42:09'),
(83, 106, 'cod', '', 'cho_xu_ly', '2025-05-22 08:55:57'),
(84, 107, 'cod', '', 'cho_xu_ly', '2025-05-22 09:01:44'),
(85, 108, 'cod', '', 'cho_xu_ly', '2025-05-22 09:06:14'),
(86, 109, 'bank', 'Ngân hàng: MB Bank, Số tài khoản: 01110025555', 'cho_xu_ly', '2025-05-22 10:31:35'),
(87, 110, 'cod', '', 'cho_xu_ly', '2025-05-22 10:35:05'),
(88, 111, 'cod', '', 'cho_xu_ly', '2025-05-22 18:49:55'),
(89, 113, 'cod', '', 'cho_xu_ly', '2025-05-23 21:04:23'),
(90, 114, 'cod', '', 'cho_xu_ly', '2025-05-23 23:17:50'),
(91, 115, 'cod', '', 'cho_xu_ly', '2025-05-24 09:53:56'),
(92, 116, 'cod', '', 'cho_xu_ly', '2025-05-24 10:13:33'),
(93, 117, 'cod', '', 'cho_xu_ly', '2025-05-24 10:14:16');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sanpham`
--

CREATE TABLE `sanpham` (
  `MaSanPham` int(11) NOT NULL,
  `TenSanPham` varchar(100) NOT NULL,
  `MaLoai` int(11) DEFAULT NULL,
  `MaHang` int(11) DEFAULT NULL,
  `Gia` decimal(10,2) NOT NULL,
  `SoLuongTon` int(11) NOT NULL DEFAULT '0',
  `HinhAnh` varchar(255) DEFAULT NULL,
  `MoTa` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `sanpham`
--

INSERT INTO `sanpham` (`MaSanPham`, `TenSanPham`, `MaLoai`, `MaHang`, `Gia`, `SoLuongTon`, `HinhAnh`, `MoTa`) VALUES
(1, 'Snack O\'Star Tôm Cay', 1, 1, '18000.00', 94, 'ostartomcay.jpg', 'Snack tôm cay giòn rụm, vị cay nồng, đậm đà.'),
(2, 'Snack Swing Phô Mai', 1, 1, '16000.00', 73, 'swingphomai.jpg', 'Snack phô mai béo ngậy, giòn tan, thơm ngon.'),
(3, 'Snack Bibica Rong Biển', 1, 3, '17000.00', 23, 'bibicarongbien.jpg', 'Snack rong biển mặn nhẹ, thơm lừng, dễ ăn.'),
(4, 'Snack Hải Châu BBQ', 1, 4, '15000.00', 71, 'haichaubbq.jpg', 'Snack vị BBQ đậm đà, giòn rụm, hấp dẫn.'),
(5, 'Snack Orion Cá Cơm', 1, 1, '19000.00', 183, 'orioncacom.jpg', 'Snack cá cơm mặn mà, giòn tan, giàu dinh dưỡng.'),
(6, 'Choco Pie Orion Original', 2, 1, '22000.00', 202, 'chocopieorion.jpg', 'Bánh choco pie ngọt ngào, kem marshmallow mềm mịn.'),
(7, 'Snack Kinh Đô Custard', 2, 2, '20000.00', 97, 'kinhdocustard.jpg', 'Bánh custard ngọt dịu, béo nhẹ, thơm ngon.'),
(8, 'Snack Bibica Marshmallow', 2, 3, '18000.00', 88, 'bibicamarshmallow.jpg', 'Kẹo dẻo marshmallow ngọt thanh, mềm mại.'),
(9, 'Snack Vinamilk Sữa Chua', 2, 5, '19000.00', 93, 'vinamilksuachua.jpg', 'Snack sữa chua giòn tan, ngọt dịu, béo nhẹ.'),
(10, 'Kẹo Bibica Dẻo Trái Cây', 3, 3, '12000.00', 97, 'bibicadeotraicay.jpg', 'Kẹo dẻo trái cây mềm, đa vị, ngọt thanh.'),
(11, 'Kẹo Hải Châu Sữa Bò', 3, 4, '10000.00', 92, 'haichausuabo.jpg', 'Kẹo sữa bò béo thơm, tan chậm, ngọt dịu.'),
(12, 'Socola Bibica Đen 70%', 3, 3, '27000.00', 99, 'bibicasocoladen.jpg', 'Socola đen 70% đậm vị, béo mịn, tinh tế.'),
(13, 'Kẹo Vinamilk Sữa Dừa', 3, 5, '11000.00', 100, 'vinamilksuadua.jpg', 'Kẹo sữa dừa thơm bùi, ngọt ngào, dễ ăn.'),
(14, 'Kẹo Hải Châu Chanh', 3, 4, '13000.00', 100, 'haichauchanh.jpg', 'Kẹo chanh chua ngọt, tươi mát, kích thích.'),
(15, 'Bánh Quy Kinh Đô AFC', 4, 2, '21000.00', 100, 'kinhdoafc.jpg', 'Bánh quy AFC giòn tan, thơm béo, đậm vị.'),
(16, 'Bánh Trung Thu Kinh Đô', 4, 2, '30000.00', 100, 'kinhdotrungthu.jpg', 'Bánh trung thu nhân thập cẩm, ngọt thơm, truyền thống.'),
(17, 'Bánh Quy Bibica Vani', 4, 3, '20000.00', 100, 'bibicavani.jpg', 'Bánh quy vani giòn rụm, ngọt nhẹ, thơm lừng.'),
(18, 'Bánh Vinamilk Sponge Cake', 4, 5, '25000.00', 1000, 'vinamilkspongecake.jpg', 'Bánh sponge cake mềm mịn, ngọt thanh, béo nhẹ.'),
(19, 'Bánh Kinh Đô Cream Puff', 4, 2, '23000.00', 100, 'kinhdocreampuff.jpg', 'Bánh cream puff ngọt ngào, kem mềm, thơm ngon.'),
(20, 'Bánh Tráng Tân Tân Nướng', 5, 6, '15000.00', 100, 'tantannuong.jpg', 'Bánh tráng nướng giòn tan, thơm ngon, đậm vị.'),
(21, 'Bánh Tráng Tân Tân Muối Ớt', 5, 6, '14000.00', 100, 'tantanmuoiot.jpg', 'Bánh tráng muối ớt cay nhẹ, giòn rụm, hấp dẫn.'),
(22, 'Bánh Tráng Tân Tân Tôm', 5, 6, '16000.00', 100, 'tantantom.jpg', 'Bánh tráng tôm giòn, mặn ngọt, thơm hải sản.'),
(23, 'Bánh Tráng Tân Tân Phô Mai', 5, 6, '17000.00', 100, 'tantanphomai.jpg', 'Bánh tráng phô mai béo ngậy, giòn tan, độc đáo.'),
(24, 'Xoài Sấy Dẻo Rico', 6, 7, '32000.00', 100, 'ricoxoaisay.jpg', 'Xoài sấy dẻo ngọt thanh, dai mềm, giàu vitamin.'),
(25, 'Mận Sấy Rico', 6, 7, '30000.00', 100, 'ricomansay.jpg', 'Mận sấy chua ngọt, thơm ngon, tốt cho tiêu hóa.'),
(26, 'Nho Sấy Rico', 6, 7, '45000.00', 85, 'riconhosay.jpg', ''),
(27, 'Chuối Sấy Rico', 6, 7, '28000.00', 100, 'ricochuoisay.jpg', 'Chuối sấy ngọt thơm, dai nhẹ, bổ dưỡng.'),
(28, 'Hạt Điều Rico Rang Muối', 7, 7, '40000.00', 100, 'ricohatdieu.jpg', 'Hạt điều rang muối béo bùi, giòn tan, thơm ngon.'),
(29, 'Hạt Hạnh Nhân Rico', 7, 7, '45000.00', 100, 'ricohathanhnhan.jpg', 'Hạt hạnh nhân rang giòn, thơm bùi, giàu dinh dưỡng.'),
(30, 'Hạt Bí Rico Rang', 7, 7, '20000.00', 100, 'ricohatbi.jpg', 'Hạt bí rang giòn, mặn nhẹ, bổ dưỡng, dễ ăn.'),
(31, 'Snack Phô Mai Bắp', 1, 1, '15000.00', 100, 'snackngo.jpg', 'Bánh bắp ngon ngọt tuyệt vời'),
(32, 'Snack Tôm Thái', 1, 1, '15000.00', 100, 'snacktom.jpg', ''),
(33, 'Snack Khoai Tây', 1, 1, '10000.00', 100, 'snackkhoaitay.jpg', 'Nho sấy ngọt đậm, mềm dẻo, giàu chất xơ.'),
(34, 'Snack Orion Khoai Tây Xào', 1, 1, '20000.00', 100, 'khoaitayxao.png', 'Snack khoai tây xào giòn rụm, vị mặn ngọt hài hòa.'),
(35, 'Bánh Quy Kinh Đô Sữa', 4, 2, '18000.00', 70, 'banhquykinhdo.png', 'Bánh quy sữa thơm béo, giòn tan, dễ ăn.'),
(36, 'Kẹo Bibica Socola ', 3, 3, '15000.00', 100, 'keobibica.png', 'Kẹo socola trắng ngọt ngào, mịn màng.'),
(37, 'Bánh Tráng Tân Tân Gà Nướng', 5, 6, '17000.00', 68, 'banhtrang.png', 'Bánh tráng gà nướng thơm lừng, giòn rụm.'),
(38, 'Táo Sấy Rico', 6, 7, '35000.00', 43, 'taoxay.png', 'Táo sấy ngọt thanh, giòn nhẹ, giàu chất xơ.'),
(39, 'Hạt Óc Chó Rico', 7, 7, '50000.00', 100, 'hatoccho.png', 'Hạt óc chó rang giòn, bùi béo, tốt cho sức khỏe.');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `thongke_hoadon`
--

CREATE TABLE `thongke_hoadon` (
  `MaThongKe` int(11) NOT NULL,
  `MaHoaDon` int(11) DEFAULT NULL,
  `TongTien` decimal(15,2) DEFAULT NULL,
  `NgayThongKe` datetime DEFAULT NULL,
  `TrangThai` enum('ChoXacNhan','DaXacNhan','DangGiao','DaGiao','Huy') DEFAULT 'ChoXacNhan'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `thongke_hoadon`
--

INSERT INTO `thongke_hoadon` (`MaThongKe`, `MaHoaDon`, `TongTien`, `NgayThongKe`, `TrangThai`) VALUES
(9, 54, '105000.00', '2025-05-16 16:37:27', 'DangGiao'),
(11, 55, '135000.00', '2025-05-16 16:47:18', 'DaGiao'),
(25, 68, '94000.00', '2025-05-16 19:18:11', 'DaXacNhan'),
(27, 70, '92000.00', '2025-05-18 19:16:34', 'ChoXacNhan'),
(33, 76, '278000.00', '2025-05-19 15:33:17', 'ChoXacNhan'),
(34, 77, '19000.00', '2025-05-19 19:21:36', 'ChoXacNhan'),
(35, 78, '33000.00', '2025-05-20 22:29:21', 'ChoXacNhan'),
(36, 79, '0.00', '2025-04-01 08:00:00', 'ChoXacNhan'),
(37, 80, '0.00', '2025-04-01 10:15:00', 'DaXacNhan'),
(38, 81, '0.00', '2025-04-01 14:30:00', 'DangGiao'),
(39, 82, '0.00', '2025-04-01 18:45:00', 'DaGiao'),
(40, 84, '0.00', '2025-04-02 13:15:00', 'ChoXacNhan'),
(41, 85, '0.00', '2025-04-02 17:30:00', 'DaXacNhan'),
(42, 86, '0.00', '2025-04-03 10:00:00', 'DangGiao'),
(43, 87, '0.00', '2025-04-03 15:15:00', 'DaGiao'),
(44, 89, '0.00', '2025-04-04 08:30:00', 'ChoXacNhan'),
(45, 90, '0.00', '2025-04-04 11:45:00', 'DaXacNhan'),
(46, 91, '0.00', '2025-04-04 16:00:00', 'DangGiao'),
(47, 92, '0.00', '2025-04-04 20:15:00', 'DaGiao'),
(48, 94, '0.00', '2025-04-05 13:45:00', 'ChoXacNhan'),
(49, 95, '0.00', '2025-04-05 18:00:00', 'DaXacNhan'),
(51, 97, '288000.00', '2025-05-21 13:02:37', 'ChoXacNhan'),
(52, 98, '30000.00', '2025-05-21 13:04:27', 'ChoXacNhan'),
(53, 99, '172000.00', '2025-05-21 13:18:00', 'ChoXacNhan'),
(54, 100, '33000.00', '2025-05-21 13:33:32', 'ChoXacNhan'),
(55, 101, '72000.00', '2025-05-21 13:54:22', 'ChoXacNhan'),
(56, 102, '18000.00', '2025-05-21 13:54:42', 'ChoXacNhan'),
(58, 104, '68000.00', '2025-05-21 15:28:13', 'ChoXacNhan'),
(59, 105, '79000.00', '2025-05-22 07:42:09', 'ChoXacNhan'),
(60, 106, '331000.00', '2025-05-22 08:55:57', 'ChoXacNhan'),
(62, 108, '152000.00', '2025-05-22 09:06:14', 'ChoXacNhan'),
(64, 110, '99000.00', '2025-05-22 10:35:05', 'ChoXacNhan'),
(65, 111, '18000.00', '2025-05-22 18:49:55', 'ChoXacNhan'),
(66, 112, '0.00', '2025-01-01 00:00:00', 'DaGiao'),
(67, 113, '31000.00', '2025-05-23 21:04:23', 'DaGiao'),
(68, 114, '53000.00', '2025-05-23 23:17:50', 'ChoXacNhan'),
(69, 115, '114000.00', '2025-05-24 09:53:56', 'ChoXacNhan'),
(71, 117, '99000.00', '2025-05-24 10:14:16', 'ChoXacNhan');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `thongke_sanpham`
--

CREATE TABLE `thongke_sanpham` (
  `MaSanPham` int(11) NOT NULL,
  `LuotXem` int(11) DEFAULT '0',
  `LuotMua` int(11) DEFAULT '0',
  `NgayCapNhat` datetime DEFAULT NULL,
  `SoLuongNhap` int(11) DEFAULT '0',
  `NgayNhap` date DEFAULT NULL,
  `NgayMua` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Đang đổ dữ liệu cho bảng `thongke_sanpham`
--

INSERT INTO `thongke_sanpham` (`MaSanPham`, `LuotXem`, `LuotMua`, `NgayCapNhat`, `SoLuongNhap`, `NgayNhap`, `NgayMua`) VALUES
(1, 151, 143, '2025-05-23 23:17:50', 1897, '2025-05-16', '2025-05-21'),
(2, 134, 91, '2025-09-04 15:22:41', 2340, '2025-05-16', '2025-05-13'),
(3, 143, 153, '2025-05-24 10:14:16', 1800, '2025-05-19', '2025-05-18'),
(4, 221, 221, '2025-05-24 10:14:24', 6300, '2025-05-16', '2025-05-20'),
(5, 39, 40, '2025-05-23 14:02:05', 4578, '2025-05-16', '2025-05-15'),
(6, 124, 123, '2025-05-23 14:02:02', 4305, '2025-05-16', '2025-05-19'),
(7, 5, 4, '2025-05-24 09:53:56', 100, '2025-05-16', '2025-05-21'),
(8, 9, 16, '2025-05-24 10:14:24', 412, '2025-05-16', '2025-05-19'),
(9, 9, 15, '2025-05-24 09:53:56', 525, '2025-05-16', '2025-05-19'),
(10, 22, 25, '2025-05-22 09:06:14', 1120, '2025-05-16', '2025-05-15'),
(11, 7, 8, '2025-05-22 08:55:57', 200, '2025-05-16', '2025-05-19'),
(12, 7, 8, '2025-05-22 08:55:57', 214, '2025-05-16', '2025-05-14'),
(13, 0, 0, '2025-05-21 00:34:58', 100, '2025-05-16', NULL),
(14, 1, 1, '2025-05-21 00:34:58', 101, '2025-05-16', '2025-05-03'),
(15, 2, 2, '2025-05-21 00:34:58', 102, '2025-05-16', '2025-05-01'),
(16, 0, 0, '2025-05-21 00:34:58', 100, '2025-05-16', NULL),
(17, 1, 0, '2025-05-22 07:41:01', 100, '2025-05-16', NULL),
(18, 0, 0, '2025-05-21 00:34:58', 1000, '2025-05-16', NULL),
(19, 0, 0, '2025-05-21 00:34:58', 100, '2025-05-16', NULL),
(20, 0, 0, '2025-05-21 00:34:58', 100, '2025-05-16', NULL),
(21, 0, 0, '2025-05-21 00:34:58', 100, '2025-05-16', NULL),
(22, 0, 0, '2025-05-21 00:34:58', 100, '2025-05-16', NULL),
(23, 0, 0, '2025-05-21 00:34:58', 100, '2025-05-16', NULL),
(24, 0, 0, '2025-05-21 00:34:58', 100, '2025-05-16', NULL),
(25, 0, 0, '2025-05-21 00:34:58', 100, '2025-05-16', NULL),
(26, 1, 0, '2025-05-23 20:58:28', 85, '2025-05-13', '2025-05-17'),
(27, 0, 0, '2025-05-21 00:34:58', 100, '2025-05-16', NULL),
(28, 2, 0, '2025-05-23 20:58:43', 100, '2025-05-16', NULL),
(29, 0, 0, '2025-05-21 00:34:58', 100, '2025-05-16', NULL),
(30, 1, 1, '2025-05-21 12:14:10', 101, '2025-05-16', '2025-05-15'),
(31, 2, 2, '2025-05-21 00:34:58', 204, '2025-05-16', '2025-05-15'),
(32, 2, 2, '2025-05-21 00:34:58', 101, '2025-05-16', '2025-05-15'),
(33, 2, 2, '2025-05-21 00:34:58', 100, '2025-05-16', '2025-05-21'),
(34, 0, 0, '2025-05-21 00:34:58', 100, '2025-05-16', NULL),
(35, 0, 0, '2025-05-21 00:34:58', 70, '2025-05-19', NULL),
(36, 4, 2, '2025-05-24 09:52:24', 100, '2025-05-16', '2025-05-21'),
(37, 3, 2, '2025-05-24 10:14:16', 70, '2025-05-16', NULL),
(38, 1, 2, '2025-05-22 08:55:57', 45, '2025-05-16', NULL),
(39, 0, 0, '2025-05-21 00:34:58', 100, '2025-05-16', NULL);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `danh_gia`
--
ALTER TABLE `danh_gia`
  ADD PRIMARY KEY (`MaDanhGia`),
  ADD UNIQUE KEY `unique_rating` (`MaSanPham`,`MaNguoiDung`,`MaHoaDon`),
  ADD KEY `MaNguoiDung` (`MaNguoiDung`),
  ADD KEY `danh_gia_ibfk_3` (`MaHoaDon`);

--
-- Chỉ mục cho bảng `giohang`
--
ALTER TABLE `giohang`
  ADD PRIMARY KEY (`MaGioHang`),
  ADD KEY `MaNguoiDung` (`MaNguoiDung`),
  ADD KEY `MaSanPham` (`MaSanPham`);

--
-- Chỉ mục cho bảng `hangsanxuat`
--
ALTER TABLE `hangsanxuat`
  ADD PRIMARY KEY (`MaHang`);

--
-- Chỉ mục cho bảng `hoadon`
--
ALTER TABLE `hoadon`
  ADD PRIMARY KEY (`MaHoaDon`),
  ADD KEY `MaNguoiDung` (`MaNguoiDung`);

--
-- Chỉ mục cho bảng `hoadon_chitiet`
--
ALTER TABLE `hoadon_chitiet`
  ADD PRIMARY KEY (`MaChiTiet`),
  ADD KEY `MaHoaDon` (`MaHoaDon`),
  ADD KEY `MaSanPham` (`MaSanPham`);

--
-- Chỉ mục cho bảng `loaisanpham`
--
ALTER TABLE `loaisanpham`
  ADD PRIMARY KEY (`MaLoai`);

--
-- Chỉ mục cho bảng `nguoidung`
--
ALTER TABLE `nguoidung`
  ADD PRIMARY KEY (`MaNguoiDung`),
  ADD UNIQUE KEY `TenDangNhap` (`TenDangNhap`);

--
-- Chỉ mục cho bảng `nhap_hang`
--
ALTER TABLE `nhap_hang`
  ADD PRIMARY KEY (`MaNhapHang`),
  ADD KEY `MaSanPham` (`MaSanPham`);

--
-- Chỉ mục cho bảng `phuong_thuc_thanh_toan`
--
ALTER TABLE `phuong_thuc_thanh_toan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ma_don_hang` (`ma_don_hang`);

--
-- Chỉ mục cho bảng `sanpham`
--
ALTER TABLE `sanpham`
  ADD PRIMARY KEY (`MaSanPham`),
  ADD KEY `MaLoai` (`MaLoai`),
  ADD KEY `MaHang` (`MaHang`);

--
-- Chỉ mục cho bảng `thongke_hoadon`
--
ALTER TABLE `thongke_hoadon`
  ADD PRIMARY KEY (`MaThongKe`),
  ADD KEY `MaHoaDon` (`MaHoaDon`);

--
-- Chỉ mục cho bảng `thongke_sanpham`
--
ALTER TABLE `thongke_sanpham`
  ADD PRIMARY KEY (`MaSanPham`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `danh_gia`
--
ALTER TABLE `danh_gia`
  MODIFY `MaDanhGia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1563;

--
-- AUTO_INCREMENT cho bảng `giohang`
--
ALTER TABLE `giohang`
  MODIFY `MaGioHang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `hangsanxuat`
--
ALTER TABLE `hangsanxuat`
  MODIFY `MaHang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT cho bảng `hoadon`
--
ALTER TABLE `hoadon`
  MODIFY `MaHoaDon` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118;

--
-- AUTO_INCREMENT cho bảng `hoadon_chitiet`
--
ALTER TABLE `hoadon_chitiet`
  MODIFY `MaChiTiet` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=273;

--
-- AUTO_INCREMENT cho bảng `loaisanpham`
--
ALTER TABLE `loaisanpham`
  MODIFY `MaLoai` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `nguoidung`
--
ALTER TABLE `nguoidung`
  MODIFY `MaNguoiDung` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=636;

--
-- AUTO_INCREMENT cho bảng `nhap_hang`
--
ALTER TABLE `nhap_hang`
  MODIFY `MaNhapHang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT cho bảng `phuong_thuc_thanh_toan`
--
ALTER TABLE `phuong_thuc_thanh_toan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT cho bảng `sanpham`
--
ALTER TABLE `sanpham`
  MODIFY `MaSanPham` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT cho bảng `thongke_hoadon`
--
ALTER TABLE `thongke_hoadon`
  MODIFY `MaThongKe` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `danh_gia`
--
ALTER TABLE `danh_gia`
  ADD CONSTRAINT `danh_gia_ibfk_1` FOREIGN KEY (`MaSanPham`) REFERENCES `sanpham` (`MaSanPham`) ON DELETE CASCADE,
  ADD CONSTRAINT `danh_gia_ibfk_2` FOREIGN KEY (`MaNguoiDung`) REFERENCES `nguoidung` (`MaNguoiDung`) ON DELETE CASCADE,
  ADD CONSTRAINT `danh_gia_ibfk_3` FOREIGN KEY (`MaHoaDon`) REFERENCES `hoadon` (`MaHoaDon`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `giohang`
--
ALTER TABLE `giohang`
  ADD CONSTRAINT `giohang_ibfk_1` FOREIGN KEY (`MaNguoiDung`) REFERENCES `nguoidung` (`MaNguoiDung`) ON DELETE CASCADE,
  ADD CONSTRAINT `giohang_ibfk_2` FOREIGN KEY (`MaSanPham`) REFERENCES `sanpham` (`MaSanPham`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `hoadon`
--
ALTER TABLE `hoadon`
  ADD CONSTRAINT `hoadon_ibfk_1` FOREIGN KEY (`MaNguoiDung`) REFERENCES `nguoidung` (`MaNguoiDung`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `hoadon_chitiet`
--
ALTER TABLE `hoadon_chitiet`
  ADD CONSTRAINT `hoadon_chitiet_ibfk_1` FOREIGN KEY (`MaHoaDon`) REFERENCES `hoadon` (`MaHoaDon`) ON DELETE CASCADE,
  ADD CONSTRAINT `hoadon_chitiet_ibfk_2` FOREIGN KEY (`MaSanPham`) REFERENCES `sanpham` (`MaSanPham`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `nhap_hang`
--
ALTER TABLE `nhap_hang`
  ADD CONSTRAINT `nhap_hang_ibfk_1` FOREIGN KEY (`MaSanPham`) REFERENCES `sanpham` (`MaSanPham`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `phuong_thuc_thanh_toan`
--
ALTER TABLE `phuong_thuc_thanh_toan`
  ADD CONSTRAINT `phuong_thuc_thanh_toan_ibfk_1` FOREIGN KEY (`ma_don_hang`) REFERENCES `hoadon` (`MaHoaDon`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `sanpham`
--
ALTER TABLE `sanpham`
  ADD CONSTRAINT `sanpham_ibfk_1` FOREIGN KEY (`MaLoai`) REFERENCES `loaisanpham` (`MaLoai`) ON DELETE SET NULL,
  ADD CONSTRAINT `sanpham_ibfk_2` FOREIGN KEY (`MaHang`) REFERENCES `hangsanxuat` (`MaHang`) ON DELETE SET NULL;

--
-- Các ràng buộc cho bảng `thongke_hoadon`
--
ALTER TABLE `thongke_hoadon`
  ADD CONSTRAINT `thongke_hoadon_ibfk_1` FOREIGN KEY (`MaHoaDon`) REFERENCES `hoadon` (`MaHoaDon`);

--
-- Các ràng buộc cho bảng `thongke_sanpham`
--
ALTER TABLE `thongke_sanpham`
  ADD CONSTRAINT `thongke_sanpham_ibfk_1` FOREIGN KEY (`MaSanPham`) REFERENCES `sanpham` (`MaSanPham`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
