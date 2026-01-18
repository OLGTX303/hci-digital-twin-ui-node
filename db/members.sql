-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- 主机： localhost
-- 生成日期： 2026-01-02 16:48:36
-- 服务器版本： 9.0.1
-- PHP 版本： 8.1.31

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- 数据库： `chengfeng`
--

-- --------------------------------------------------------

--
-- 表的结构 `members`
--

CREATE TABLE `members` (
  `member_id` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `sex` enum('male','female') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `internal_num` varchar(18) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `card_id` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `identity_card` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `age` int DEFAULT NULL,
  `wechat` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `entry_date` date DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `phone_num` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `backup` text COLLATE utf8mb4_general_ci,
  `hint` text COLLATE utf8mb4_general_ci,
  `avatar` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `show_avatar` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `avatar_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `show_avatar_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `app_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `company` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `position` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `custom_person_id` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `custom_extends` text COLLATE utf8mb4_general_ci,
  `health_status` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `delete_time` datetime DEFAULT NULL,
  `person_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL
) ;

--
-- 转存表中的数据 `members`
--

INSERT INTO `members` (`member_id`, `name`, `sex`, `internal_num`, `card_id`, `identity_card`, `password`, `age`, `wechat`, `entry_date`, `birth_date`, `phone_num`, `email`, `backup`, `hint`, `avatar`, `show_avatar`, `avatar_path`, `show_avatar_path`, `app_id`, `company`, `position`, `custom_person_id`, `custom_extends`, `health_status`, `create_time`, `delete_time`, `person_id`) VALUES
('MEM_572173955719_276411', '武汶怡', 'female', '110101200505113523', NULL, NULL, '', 19, NULL, '2020-08-17', '2005-05-11', NULL, NULL, '北京市东城区', '', 'bfe9cd04d6074cc2ba4ab5941c0a610a', '', 'https://ai.baidu.com/chengfeng/api/v1/person/file/image/bfe9cd04d6074cc2ba4ab5941c0a610a', '', '572173955719', '太原市育英中学', '学生', NULL, NULL, NULL, '2025-03-18 17:41:31', '1999-12-31 16:00:00', 'MEM_572173955719_276411'),
('MEM_572173955719_276412', 'LI TING李婷', 'female', '130529200510115322', NULL, NULL, '', 19, NULL, '2020-08-17', '2005-10-11', NULL, NULL, '河北省邢台市巨鹿县', '', '38fe61942c3acb7e25b6ec5af73dca8b', '', 'https://ai.baidu.com/chengfeng/api/v1/person/file/image/38fe61942c3acb7e25b6ec5af73dca8b', '', '572173955719', '太原市育英中学', '学生', NULL, NULL, NULL, '2025-03-18 17:41:31', '1999-12-31 16:00:00', 'MEM_572173955719_276412'),
('MEM_572173955719_276413', '常斯源', 'male', '140105200410155035', NULL, NULL, '', 20, NULL, '2020-08-17', '2004-10-15', NULL, NULL, '山西省太原市小店区', '', '5e66f50b5b680c74c03795ebfa5d6b24', '', 'https://ai.baidu.com/chengfeng/api/v1/person/file/image/5e66f50b5b680c74c03795ebfa5d6b24', '', '572173955719', '太原市育英中学', '学生', NULL, NULL, NULL, '2025-03-18 17:41:31', '1999-12-31 16:00:00', 'MEM_572173955719_276413');

--
-- 转储表的索引
--

--
-- 表的索引 `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`member_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
