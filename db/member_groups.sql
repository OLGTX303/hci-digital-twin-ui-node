-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- 主机： localhost
-- 生成日期： 2026-01-02 16:50:38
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
-- 表的结构 `member_groups`
--

CREATE TABLE `member_groups` (
  `id` int NOT NULL,
  `member_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `group_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `group_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ;

--
-- 转存表中的数据 `member_groups`
--

INSERT INTO `member_groups` (`id`, `member_id`, `group_id`, `group_name`) VALUES
(1, 'MEM_572173955719_276786', 'MEM_572173955719_5003', '2009'),
(2, 'MEM_572173955719_276785', 'MEM_572173955719_5017', '2003'),
(3, 'MEM_572173955719_276784', 'MEM_572173955719_5000', '2007');

--
-- 转储表的索引
--

--
-- 表的索引 `member_groups`
--
ALTER TABLE `member_groups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_id` (`member_id`);

--
-- 在导出的表使用AUTO_INCREMENT
--

--
-- 使用表AUTO_INCREMENT `member_groups`
--
ALTER TABLE `member_groups`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- 限制导出的表
--

--
-- 限制表 `member_groups`
--
ALTER TABLE `member_groups`
  ADD CONSTRAINT `member_groups_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
