-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- 主机： localhost
-- 生成日期： 2026-01-02 16:46:54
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
-- 表的结构 `blacklist`
--

CREATE TABLE `blacklist` (
  `black_id` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `backup` text COLLATE utf8mb4_general_ci,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `hint` text COLLATE utf8mb4_general_ci,
  `avatar` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `show_avatar` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `avatar_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `show_avatar_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `app_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `delete_time` datetime DEFAULT NULL,
  `custom_person_id` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `custom_extends` text COLLATE utf8mb4_general_ci,
  `health_status` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `person_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- 表的结构 `blacklist_groups`
--

CREATE TABLE `blacklist_groups` (
  `id` int NOT NULL,
  `black_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `group_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `group_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- 表的结构 `daily_group_task_content`
--

CREATE TABLE `daily_group_task_content` (
  `id` int NOT NULL,
  `group_id` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `group_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `task_date` date NOT NULL,
  `task_content` text COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- 表的结构 `daily_group_task_summary`
--

CREATE TABLE `daily_group_task_summary` (
  `group_id` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `group_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `day` date NOT NULL,
  `task_count` int NOT NULL,
  `avg_load` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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

-- --------------------------------------------------------

--
-- 表的结构 `visitors`
--

CREATE TABLE `visitors` (
  `guest_id` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `purpose` text COLLATE utf8mb4_general_ci,
  `receive_mem_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `hint` text COLLATE utf8mb4_general_ci,
  `avatar` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `show_avatar` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `avatar_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `show_avatar_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `app_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `status` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `custom_person_id` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `custom_extends` text COLLATE utf8mb4_general_ci,
  `expired_clear_flag` tinyint(1) DEFAULT NULL,
  `health_status` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `delete_time` datetime DEFAULT NULL,
  `identity_card` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone_num` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `wechat` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `company` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `position` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `age` int DEFAULT NULL,
  `sex` enum('male','female') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `backup` text COLLATE utf8mb4_general_ci,
  `birth_date` date DEFAULT NULL,
  `qr_code` text COLLATE utf8mb4_general_ci,
  `person_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- 表的结构 `visitor_groups`
--

CREATE TABLE `visitor_groups` (
  `id` int NOT NULL,
  `guest_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `group_id` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `group_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ;

--
-- 转储表的索引
--

--
-- 表的索引 `blacklist`
--
ALTER TABLE `blacklist`
  ADD PRIMARY KEY (`black_id`);

--
-- 表的索引 `blacklist_groups`
--
ALTER TABLE `blacklist_groups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `black_id` (`black_id`);

--
-- 表的索引 `daily_group_task_content`
--
ALTER TABLE `daily_group_task_content`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `daily_group_task_summary`
--
ALTER TABLE `daily_group_task_summary`
  ADD PRIMARY KEY (`group_id`,`day`);

--
-- 表的索引 `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`member_id`);

--
-- 表的索引 `member_groups`
--
ALTER TABLE `member_groups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_id` (`member_id`);

--
-- 表的索引 `visitors`
--
ALTER TABLE `visitors`
  ADD PRIMARY KEY (`guest_id`);

--
-- 表的索引 `visitor_groups`
--
ALTER TABLE `visitor_groups`
  ADD PRIMARY KEY (`id`),
  ADD KEY `guest_id` (`guest_id`);

--
-- 在导出的表使用AUTO_INCREMENT
--

--
-- 使用表AUTO_INCREMENT `blacklist_groups`
--
ALTER TABLE `blacklist_groups`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `daily_group_task_content`
--
ALTER TABLE `daily_group_task_content`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_groups`
--
ALTER TABLE `member_groups`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `visitor_groups`
--
ALTER TABLE `visitor_groups`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- 限制导出的表
--

--
-- 限制表 `blacklist_groups`
--
ALTER TABLE `blacklist_groups`
  ADD CONSTRAINT `blacklist_groups_ibfk_1` FOREIGN KEY (`black_id`) REFERENCES `blacklist` (`black_id`) ON DELETE CASCADE;

--
-- 限制表 `member_groups`
--
ALTER TABLE `member_groups`
  ADD CONSTRAINT `member_groups_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`) ON DELETE CASCADE;

--
-- 限制表 `visitor_groups`
--
ALTER TABLE `visitor_groups`
  ADD CONSTRAINT `visitor_groups_ibfk_1` FOREIGN KEY (`guest_id`) REFERENCES `visitors` (`guest_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
