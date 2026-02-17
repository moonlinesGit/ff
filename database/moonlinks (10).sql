-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 16, 2026 at 11:26 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `moonlinks`
--

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `image` varchar(500) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `newsletter`
--

CREATE TABLE `newsletter` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `joined_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `plan_type` enum('pro','premium','vip','standard') NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration_type` enum('year','6months','month') NOT NULL DEFAULT 'year',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `stripe_product_id` varchar(255) DEFAULT NULL,
  `stripe_price_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `package_services`
--

CREATE TABLE `package_services` (
  `id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `servicecategories`
--

CREATE TABLE `servicecategories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `servicecategories`
--

INSERT INTO `servicecategories` (`id`, `name`) VALUES
(1, 'Restaurants');

-- --------------------------------------------------------

--
-- Table structure for table `servicecategorymapping`
--

CREATE TABLE `servicecategorymapping` (
  `service_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `servicecategorymapping`
--

INSERT INTO `servicecategorymapping` (`service_id`, `category_id`) VALUES
(1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `servicefeatures`
--

CREATE TABLE `servicefeatures` (
  `id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `feature_key` varchar(50) NOT NULL,
  `feature_value` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `servicefeatures`
--

INSERT INTO `servicefeatures` (`id`, `service_id`, `feature_key`, `feature_value`) VALUES
(1, 1, 'total_image', 30),
(2, 2, 'total_image', 30),
(3, 3, 'total_image', 30),
(4, 4, 'total_image', 150),
(5, 4, 'openclose_enabled', 1),
(6, 4, 'feedback_enabled', 1),
(7, 4, 'social_media', 4),
(8, 5, 'total_image', 150),
(9, 5, 'openclose_enabled', 1),
(10, 5, 'feedback_enabled', 1),
(11, 5, 'social_media', 4),
(12, 6, 'total_image', 150),
(13, 6, 'openclose_enabled', 1),
(14, 6, 'feedback_enabled', 1),
(15, 6, 'social_media', 4),
(16, 7, 'category_image_enabled', 1),
(17, 7, 'total_image', 300),
(18, 7, 'openclose_enabled', 1),
(19, 7, 'feedback_enabled', 1),
(20, 7, 'country_branch_enabled', 1),
(21, 7, 'social_media', 20),
(22, 8, 'category_image_enabled', 1),
(23, 8, 'total_image', 300),
(24, 8, 'openclose_enabled', 1),
(25, 8, 'feedback_enabled', 1),
(26, 8, 'country_branch_enabled', 1),
(27, 8, 'social_media', 20),
(28, 9, 'category_image_enabled', 1),
(29, 9, 'total_image', 300),
(30, 9, 'openclose_enabled', 1),
(31, 9, 'feedback_enabled', 1),
(32, 9, 'country_branch_enabled', 1),
(33, 9, 'social_media', 20),
(34, 1, 'social_media', 2),
(35, 2, 'social_media', 2),
(36, 3, 'social_media', 2),
(37, 7, 'analytics', 1),
(38, 8, 'analytics', 1),
(39, 9, 'analytics', 1),
(40, 7, 'animation', 1),
(41, 8, 'animation', 1),
(42, 9, 'animation', 1);

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `accepts_employees` tinyint(1) NOT NULL DEFAULT 0,
  `stripe_product_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `code`, `name`, `accepts_employees`, `stripe_product_id`) VALUES
(1, 'menu_generator', 'Menu Generator', 0, 'prod_TXcI03UGXD4wuS');

-- --------------------------------------------------------

--
-- Table structure for table `service_plans`
--

CREATE TABLE `service_plans` (
  `id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `plan_type` enum('pro','premium','vip','standard') NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration_type` enum('year','6months','month') NOT NULL DEFAULT 'year',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `stripe_price_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_plans`
--

INSERT INTO `service_plans` (`id`, `service_id`, `name`, `plan_type`, `price`, `duration_type`, `is_active`, `stripe_price_id`) VALUES
(1, 1, 'Standard Menu Generator - Monthly', 'standard', 6.00, 'month', 1, 'price_1SaX3lKkSmHDaVfOZo1aMFnr'),
(2, 1, 'Standard Menu Generator - 6 Months', 'standard', 33.00, '6months', 1, 'price_1SaXGlKkSmHDaVfO1osFOFhd'),
(3, 1, 'Standard Menu Generator - Yearly', 'standard', 59.88, 'year', 1, 'price_1SaXGlKkSmHDaVfOCQR51qBQ'),
(4, 1, 'Pro Menu Generator - Monthly', 'pro', 12.00, 'month', 1, 'price_1SaXGlKkSmHDaVfORlmv6ydJ'),
(5, 1, 'Pro Menu Generator - 6 Months', 'pro', 66.00, '6months', 1, 'price_1SaXGlKkSmHDaVfO9MgPNHHt'),
(6, 1, 'Pro Menu Generator - Yearly', 'pro', 119.88, 'year', 1, 'price_1SaXGlKkSmHDaVfOt1yppZZB'),
(7, 1, 'Premium Menu Generator - Monthly', 'premium', 30.00, 'month', 1, 'price_1SaXGlKkSmHDaVfO9ItG8Dm5'),
(8, 1, 'Premium Menu Generator - 6 Months', 'premium', 162.00, '6months', 1, 'price_1SaXGlKkSmHDaVfOOyIz82za'),
(9, 1, 'Premium Menu Generator - Yearly', 'premium', 299.88, 'year', 1, 'price_1SaXGlKkSmHDaVfOsJwY27Gd');

-- --------------------------------------------------------

--
-- Table structure for table `service_role_mapping`
--

CREATE TABLE `service_role_mapping` (
  `id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscribedservices`
--

CREATE TABLE `subscribedservices` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `subscription_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `type` enum('service','package') NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_cancelled` tinyint(1) NOT NULL DEFAULT 0,
  `stripe_subscription_item_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subscribedservices`
--

INSERT INTO `subscribedservices` (`id`, `user_id`, `subscription_id`, `service_id`, `type`, `start_date`, `end_date`, `price`, `is_active`, `is_cancelled`, `stripe_subscription_item_id`) VALUES
(23, 14, 23, 9, 'service', '2025-12-24', '2026-12-24', 299.23, 1, 0, 'si_Tf8s4pwxyPZBMP');

-- --------------------------------------------------------

--
-- Table structure for table `subscribedservice_users`
--

CREATE TABLE `subscribedservice_users` (
  `id` int(11) NOT NULL,
  `subscribedservice_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `main_role` enum('admin','user') NOT NULL DEFAULT 'user',
  `status` enum('active','invited','requested','removed') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `role_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

CREATE TABLE `subscriptions` (
  `id` int(11) NOT NULL,
  `admin_user_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `total_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subscriptions`
--

INSERT INTO `subscriptions` (`id`, `admin_user_id`, `start_date`, `total_price`) VALUES
(1, 14, '0000-00-00', 299.88),
(2, 14, '0000-00-00', 299.88),
(3, 14, '0000-00-00', 299.88),
(4, 14, '0000-00-00', 59.88),
(5, 14, '0000-00-00', 59.88),
(6, 14, '0000-00-00', 33.00),
(7, 14, '0000-00-00', 33.00),
(8, 14, '0000-00-00', 33.00),
(12, 14, '0000-00-00', 59.88),
(13, 14, '0000-00-00', 59.88),
(14, 14, '0000-00-00', 33.00),
(15, 14, '0000-00-00', 33.00),
(16, 14, '0000-00-00', 59.88),
(17, 14, '0000-00-00', 59.88),
(18, 14, '0000-00-00', 59.88),
(20, 14, '0000-00-00', 59.88),
(21, 14, '0000-00-00', 59.88),
(23, 14, '0000-00-00', 59.88);

-- --------------------------------------------------------

--
-- Table structure for table `superadmins`
--

CREATE TABLE `superadmins` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `cred` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `superadmin_logs`
--

CREATE TABLE `superadmin_logs` (
  `id` int(10) UNSIGNED NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  `admin_id` int(10) UNSIGNED NOT NULL,
  `action_type` enum('create_service','update_service','create_role','update_role','create_category','update_category','link_service_category','other') NOT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `device` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `usagestats`
--

CREATE TABLE `usagestats` (
  `id` int(11) NOT NULL,
  `subscription_id` int(11) NOT NULL,
  `service_feature_id` int(11) NOT NULL,
  `used_value` int(11) NOT NULL DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `userrole`
--

CREATE TABLE `userrole` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `cred` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `verified` tinyint(1) DEFAULT 0,
  `creation_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `stripe_customer_id` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `cred`, `password`, `verified`, `creation_date`, `stripe_customer_id`) VALUES
(14, 'test', 'moonlinesagency@gmail.com', '$2b$10$SFQHOfe.SCfk/7FUzjur6eZL4VtmTJPdm5wihBrsW7xH8vOJYE7Q6', 1, '2025-12-08 08:33:15', 'cus_TbmR5VmyMk0sqk');

-- --------------------------------------------------------

--
-- Table structure for table `user_links`
--

CREATE TABLE `user_links` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  `type` enum('invite','request') NOT NULL,
  `status` enum('pending','accepted','rejected') DEFAULT 'pending',
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_sessions`
--

CREATE TABLE `user_sessions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `device_name` varchar(255) NOT NULL,
  `jwt_token` text NOT NULL,
  `last_active` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_sessions`
--

INSERT INTO `user_sessions` (`id`, `user_id`, `device_name`, `jwt_token`, `last_active`, `created_at`) VALUES
(8, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiIxNCIsInNlc3Npb25JZCI6IjMyYzU0NTJlLTEzYjktNGMxYy05YTQ1LThhZjdiYzYyM2ZhZCIsImlhdCI6MTc2NTE4MjgwOH0.qGQXlLvjFH5_3KvyOGDNzi07G6CiHcMbz6gxrDORWnY', '2025-12-08 10:33:28', '2025-12-08 10:33:28'),
(10, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1NzA0NDBlMC1jZWFiLTRkNGItOWE2OS01YzhhOTA4ZDI0ZGYiLCJpYXQiOjE3NjUxODUxNjB9.L7r6btshsvjMDQbJoscr0j-64CwcH7cRyUCh6ufqCGc', '2025-12-08 11:12:40', '2025-12-08 11:12:40'),
(11, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIwMzRhMjdhZC0zODA0LTQ1YzQtYjBjMi1kYTVlYTA0OTA3MTkiLCJpYXQiOjE3NjUxODkzMDB9.IoMDsp-0hDLeueCTEroUejTeW14Esq3qHTBK1qTQ9KQ', '2025-12-08 12:21:40', '2025-12-08 12:21:40'),
(12, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4YWJjNThhZC05MGVkLTRlZWEtOGViNy05YTZkNzkwNDE4ODIiLCJpYXQiOjE3NjUxODk2MzF9.kQm3BpjlLOVnOo2J77iZAdoa0HgYGaq_NdSCxMfGXsQ', '2025-12-08 12:27:11', '2025-12-08 12:27:11'),
(13, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyMDZhNzI5ZC0wOTRjLTQyMjktODk4ZS03NGE1ZWIxZjMwYjQiLCJpYXQiOjE3NjUxOTA4NDN9.2DiFiZSWMahVOHXVhrMuuRl6NPhLx7tqAcVIrgy3Cd4', '2025-12-08 12:47:23', '2025-12-08 12:47:23'),
(14, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4ODE5YTgyOS0zMzEyLTQ3MWUtYWQ3Yy1lYzA0ZWE2NGI3YjAiLCJpYXQiOjE3NjUxOTIyNjZ9.r1TDDLgZv9TQE0U-EwgLNbd7iz8Cy8Gw-y8WB6fKwSk', '2025-12-08 13:11:06', '2025-12-08 13:11:06'),
(15, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJjZjBjYTI5YS1mNGM2LTQzYTgtOWFlMS05N2NlZGFjMzg4YTEiLCJpYXQiOjE3NjU0NDU4Mjd9.2wAV7XePqYOtNrdm6nwUU9oxPe8Dev8qaAbkathEU6Q', '2025-12-11 11:37:07', '2025-12-11 11:37:07'),
(16, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyNzhiMjE1Mi1jOWNlLTQzNDItODgzNS00NTYyYjM4ZDM3NTEiLCJpYXQiOjE3NjU0NDYxODV9.PzegIYk1xztc4RZPWzn2Z64nwPlUq-a5Z9l96NG48Lg', '2025-12-11 11:43:05', '2025-12-11 11:43:05'),
(17, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1ZjZkYWMwZS0zZWM1LTRkYmQtYjVjMi1iYmEyNzNkODlhZjAiLCJpYXQiOjE3NjU0NDc3NjR9.ORNKh_ldp4kvYSc_2id9IoiUk9pjUutqIIAdLRKuOjw', '2025-12-11 12:09:24', '2025-12-11 12:09:24'),
(18, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI2ZDE5ZDNlMS0zY2VkLTQ1MTYtOTgwMi1jMjA5MWU1NjRkODAiLCJpYXQiOjE3NjU3ODQzMzl9.xFxw2uG0laJIeC_8O8l9FJ8glLtisFu-dvG6cTw6Uh0', '2025-12-15 09:38:59', '2025-12-15 09:38:59'),
(19, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4YjdiZTNjZi0zNTFjLTQzMzYtOGI2MS1kZTNhNzA4NThhMDYiLCJpYXQiOjE3NjU3ODUyODl9.29VFpVMb3db2E2CjgFTZdPAl2h7HSD7JfpVaIypIn0c', '2025-12-15 09:54:49', '2025-12-15 09:54:49'),
(21, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1NjM5NmJjYy1mODg3LTRhZGItOWEwOS0yNGNmZDU0MTViMDgiLCJpYXQiOjE3NjU3OTI5NjF9.D5BrDx5VOOzGy0MrEFRToNjbuNGuveUjluelz1JGF-E', '2025-12-15 12:02:41', '2025-12-15 12:02:41'),
(22, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1MWU2NGQzNC0yMjJjLTRhOTAtODM0ZC0xNDMwNjI1MzMyNzgiLCJpYXQiOjE3NjU3OTM0MTN9.pDwK1rAhLWj1obRYVeFIQ62DYiAx4CJVrj6FD_fScuU', '2025-12-15 12:10:13', '2025-12-15 12:10:13'),
(23, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyOGRjZGJlNC1lODI0LTQyNmQtOTkxYy02NjI5ZTFiYjdhMGEiLCJpYXQiOjE3NjU3OTY5OTV9.9XWJU-d-YC-6NcFCL6hp8TbTLbKHMv4UkZH63SYhg-g', '2025-12-15 13:09:55', '2025-12-15 13:09:55'),
(24, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI3MGZhMjg1ZC0xYjZiLTQ0YTItYjRmZS1jNWVkZjRiMmNhY2YiLCJpYXQiOjE3NjU3OTcwNDd9.3l6hzVef7F4lQ_8OyMqP_AA4FHmHVsB89ZjzhFSu8tM', '2025-12-15 13:10:47', '2025-12-15 13:10:47'),
(25, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0ZTc2NzRiZi1mNTgxLTQ5ZTctYmIzOS05MTMzMzU0YzNjODkiLCJpYXQiOjE3NjU3OTc2MjZ9.c1UdLccfsebAVwuPMN8NE4xkaWEU0laSp6STpbuBHUI', '2025-12-15 13:20:26', '2025-12-15 13:20:26'),
(26, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI2Y2ZmMmVkNC00MDY1LTRlZWItODYwNy05OTM2NTcwNzc0YTEiLCJpYXQiOjE3NjU3OTk0NTR9.nyQTvlhhmfkS4dNyjx280uvs6QB1fhVNCqQx623gK5s', '2025-12-15 13:50:54', '2025-12-15 13:50:54'),
(27, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1Njc5YmQ5MC0yNjkzLTQ5MDctOThiZC03YWEyY2U5OGJiZjciLCJpYXQiOjE3NjU3OTk5MzN9.7mgyWA1-sBuUx61nByJ0WiDajNPKvjbXjBsNsgfn7W8', '2025-12-15 13:58:53', '2025-12-15 13:58:53'),
(28, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0Yjc1NmQyZi0xMzM4LTQ4YWUtOGQ2MC0wMGE2ZGUyZTVjNzQiLCJpYXQiOjE3NjU5NTYyNjl9.m_gABjDfMkDnNvQG2DAGfpTLRaDRoAhK8ZTuqXNy5yU', '2025-12-17 09:24:29', '2025-12-17 09:24:29'),
(32, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyZDQwOGFjNC04YTVmLTQ3M2YtYmNmNS01Y2ViZDBiMzEzYzIiLCJpYXQiOjE3NjU5NTg2Njd9.bW4Wo5K2JwtPpjdCV_JlFJF4x4SVxXcNTdi6aCHZg0k', '2025-12-17 10:04:27', '2025-12-17 10:04:27'),
(33, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0YmRmOTVhYy1mYTY0LTRiZjMtODhhZS0wMGMxNTJkMGQwYjkiLCJpYXQiOjE3NjU5NTk1MjJ9.mDEYk8pMpLwqk82sFueP48ksm23O2qW3sZsfgkFREFE', '2025-12-17 10:18:42', '2025-12-17 10:18:42'),
(36, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyMzVlNWI5Yy0wYmExLTQ1MjEtYTZlMi00NWZkMTMwZDg2ZTQiLCJpYXQiOjE3NjU5NzEwNzd9.6zg4e3uRlk2TO-etxfodQy7c9elwN9kvOLXfcApFyn0', '2025-12-17 13:31:17', '2025-12-17 13:31:17'),
(37, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI3NjJiNTVmZC05MWI3LTQ5ZjYtOGYxZC1kYzcxZGYxNDQ4MDIiLCJpYXQiOjE3NjU5NzEwOTl9.EapHKGY-FF3h48ZbaMYrTax2OkdmRmdd6sRk5fafzSA', '2025-12-17 13:31:39', '2025-12-17 13:31:39'),
(38, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1MWY2MDg3OC1hOTI5LTQ0MjItYmM2ZC1kZDM1YmIxZDVkOGUiLCJpYXQiOjE3NjU5NzExMzN9.pFwIN6hwlKE_PuVTAW5CjTloxzJhAMYDbY028Q_ktnE', '2025-12-17 13:32:13', '2025-12-17 13:32:13'),
(39, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiNDZmZDhjMS1hOWFlLTQ2MGYtYjE2Ni05MDQ3OTBjOWE1NGEiLCJpYXQiOjE3NjU5NzE2NTZ9.yYj-_bE616XgGCg3NtozQQffqkN0t_Wd1elH7i3PFEE', '2025-12-17 13:40:56', '2025-12-17 13:40:56'),
(42, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1OGRiMTUwOC01M2FhLTQxZDUtOTI3NS0yOTI1NTBiNTlkYmMiLCJpYXQiOjE3NjU5NzI1NjV9.MRi_OCkmQYM459Hk-bHx62vMmAlTIfDvUy3Xg9-AUG0', '2025-12-17 13:56:05', '2025-12-17 13:56:05'),
(45, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5NmY4ZjQ1NC0wNjFhLTQyZGItYWFmNC02MTk1OThiNmVjYTYiLCJpYXQiOjE3NjU5NzQzOTF9.DiqaN8RKuQdp7Vr6anr4UQ9tQ0n-DoLj7yxoscWUFG4', '2025-12-17 14:26:31', '2025-12-17 14:26:31'),
(46, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiOWMxN2UwYy05NTNlLTQ2MTktOTJjZS1hNTgxZDBhMGYyNDgiLCJpYXQiOjE3NjU5NzU3NDd9.ftdhLgulP-WWaqvjGcJCz6KREJmlt0QMN3qYgLTAcfU', '2025-12-17 14:49:07', '2025-12-17 14:49:07'),
(47, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJkMTRjMmE1NC03ZTY2LTRkMDgtOGM5OS1hOGMxMjYyODcwODUiLCJpYXQiOjE3NjU5NzYxNTJ9.liZ-0cGkVGiXU-QL7ySltUb0VZ1zJt1GLrgIDEsS430', '2025-12-17 14:55:52', '2025-12-17 14:55:52'),
(48, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlYzc5MTFlNC0zODA4LTQ1YzEtOTAwMy1lM2QzMTEyMjk3OTAiLCJpYXQiOjE3NjYwNDI3OTF9.eJtkQ2J5XmUOCX6tBQ63IexEfOol4PE7jb1L9rhb14g', '2025-12-18 09:26:31', '2025-12-18 09:26:31'),
(49, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0NWEzODk3YS04NWNmLTQ2YmQtOWM0My1kYTZhODBkZWJjNWMiLCJpYXQiOjE3NjYwNDM2MTh9.1651wPaLYuN_hl1H_hF8lcgKsMAf80UVByL80uV3zZs', '2025-12-18 09:40:18', '2025-12-18 09:40:18'),
(50, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlNTlmYTQxMC0xYThlLTRjNzEtYTI3OC0xMGRhNDE3OTRiZDgiLCJpYXQiOjE3NjYwNDQyODV9.D0rz1jUP_4BFIZiYUGx8TQx6k3b5SKv9eYSBvz5AKKs', '2025-12-18 09:51:25', '2025-12-18 09:51:25'),
(51, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyMzIxNjZlNi00YWRjLTRjMmQtODQ5Yy1lYWQ0OWI0ZjE1NWQiLCJpYXQiOjE3NjYwNDg1NzV9.VPBDuMUWz7ic_PjYDBOyHqxM3Dto9DaHhElm2QZEaIA', '2025-12-18 11:02:55', '2025-12-18 11:02:55'),
(52, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlZTk3ZGE2Ny1hZjMzLTRjM2EtOWJhYS05ZWI5MzBlNGQxYTkiLCJpYXQiOjE3NjYwNDkzNDZ9.6OTFQeXH0Oum_D-rMX7KVijLkNd8h0kHEFK_FQfEue4', '2025-12-18 11:15:46', '2025-12-18 11:15:46'),
(53, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0OGZkNDJmOC1mNGFmLTRhMDAtYjhlMi1iNTU4NGVmYWQwMGQiLCJpYXQiOjE3NjYwNDk5ODl9.KNag2W7DzJ9IVGSlfn6ImDQ_cWRcfdrpAlmAn3E0foA', '2025-12-18 11:26:29', '2025-12-18 11:26:29'),
(54, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0Mjg5NjA2YS1hZTkyLTQzNWItYWNiZC01OTI2OWJjZmIwNWEiLCJpYXQiOjE3NjYwNTA2NTB9.g_0hjmyLYqJzstP-bRD0g-ySxIqFcOpLMi0EKJdEvF4', '2025-12-18 11:37:30', '2025-12-18 11:37:30'),
(55, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI3ODhlMjJiMi1jZTA0LTQ2NGQtYjJkOS0wNWYzYTAwOThmMGUiLCJpYXQiOjE3NjYwNTA4NTJ9.gfetkWnTPwkDxxx1nC-zYc9mJbkpTT3D6C2a6wRGyoE', '2025-12-18 11:40:52', '2025-12-18 11:40:52'),
(56, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1MjFkNjQwNS02ZDY4LTQ1YzQtOWU1OS0wZTdlYmZhMTZhNTAiLCJpYXQiOjE3NjYwNTEyOTl9.A9-w9J362Qk86ueVSe8S8jViWuOG4rFhrniSZ-OxiaY', '2025-12-18 11:48:19', '2025-12-18 11:48:19'),
(57, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlZjFiYWIyNy05M2FiLTRhMGYtYjEwYy1jY2ZkYjBhYzVmMDUiLCJpYXQiOjE3NjYwNTI3MTN9.V4pUNBhvmxeIJWRGZlMRVMjPQV4YKVWYnsut2XoVb2Y', '2025-12-18 12:11:53', '2025-12-18 12:11:53'),
(58, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJkMTA2YTk1Yy1kZGRlLTRmMmQtYjQ4Zi0wNTdiN2ZlOGQ5MjgiLCJpYXQiOjE3NjYwNTQwNDh9.Ksl0pc0l7ho3g6h1LlxaeXycBZj2XboWkRafI8NjdP8', '2025-12-18 12:34:08', '2025-12-18 12:34:08'),
(63, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIxZTRkOGYwZi0zYzM0LTQ3YjgtODBkOC1mYjZiYmNjMWRmZWQiLCJpYXQiOjE3NjYwNTYyOTB9.gzApQw6SIGKwxRSmgBDdojxzCD3qRZQNf-f7yjR_ea0', '2025-12-18 13:11:30', '2025-12-18 13:11:30'),
(64, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1YWViNjRhNy1hM2E5LTQwMTEtOTVlMS0yYTI0MzVkZTU3YWEiLCJpYXQiOjE3NjYwNTcwNzZ9.s16o0SzQh4jwMU2qRmsKhzGa9rldpJYd2Yax5Fd1OjI', '2025-12-18 13:24:36', '2025-12-18 13:24:36'),
(65, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5YjViYzRiOS1kYzRiLTRlZTAtOTg2ZS1hYjAzOWI3MjM4MzUiLCJpYXQiOjE3NjYwNTc0ODJ9.hzR931f8sGxtDdp46i7QQ6lvlpJNiLYBBk3SzbdFZFY', '2025-12-18 13:31:22', '2025-12-18 13:31:22'),
(67, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzYWI2ZGRiZS0yZjk1LTQyYmUtYmM0NS0zZGQ4NTM4Mjk1MGYiLCJpYXQiOjE3NjYwNTgwOTN9.kpvaNdAMGbETwYxck1p1BZa5Tsx_Mcod7lGqCft15KQ', '2025-12-18 13:41:33', '2025-12-18 13:41:33'),
(72, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5MGM5YmE3YS1mZjQ3LTQ0OTUtOGJkZS1mZWY2NDJjODFkNzQiLCJpYXQiOjE3NjYwNTg4NjZ9._0C1LqGUTB1Kvm-TEh8Fr2BjikCDuqk5EdwOMjcHKO8', '2025-12-18 13:54:26', '2025-12-18 13:54:26'),
(73, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhNzc1NDU3Ni1iZmMyLTQ3MDMtOTE0MS1iMWM1NjA1Mzg5ZjYiLCJpYXQiOjE3NjYwNTk5NDJ9.gL4KrFsI_GtCDm5z2IcSf6vVc-KWj9r5aU7pQHCa2L8', '2025-12-18 14:12:22', '2025-12-18 14:12:22'),
(74, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlNmIzNzM0ZS0zMzAzLTRkZjMtYjlmNC00MTU4OTVlYWM4ZjciLCJpYXQiOjE3NjYxMjkyOTZ9.Uwg9BqMBLeE0H9_vFmdyypOoIo25sI-omEIWpx4nyIE', '2025-12-19 09:28:16', '2025-12-19 09:28:16'),
(75, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1M2IwODkwOC1mMWFjLTQzNDAtOTlmZS1jYTI3ZDcxOWEyYTciLCJpYXQiOjE3NjYxMzEwMDl9.bXgAvrMnzPyzCNzJIbwxgunTY2753wdFOqHEXPXhlsY', '2025-12-19 09:56:49', '2025-12-19 09:56:49'),
(76, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIwNjE5MWM2My03Y2E5LTQ0YzgtOTc2NC0wYzNhNWY2OGMxMmMiLCJpYXQiOjE3NjYxMzE2MTd9.wftSG7kD4Cp21TZ4z4c8Ourr4rIhvczDnvryp19zzdw', '2025-12-19 10:06:57', '2025-12-19 10:06:57'),
(77, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiNTc1YmFjNi05MTc1LTRkM2YtODI5OS0wZDlkMGZlZmQ0MWQiLCJpYXQiOjE3NjYxMzE5ODh9.1uyl-XLtg3ZU4QopxqbLwCXA82h0IkBzHS3hT8HHn4I', '2025-12-19 10:13:08', '2025-12-19 10:13:08'),
(78, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzODYwZWUyOC00NWRiLTQxZDctOGFjMS1jNTcyODk4NTAwMDUiLCJpYXQiOjE3NjYxMzI4NzR9.NFFAHkDmIE7PvHlktsSbM5ETWxZv_mP5lVgMzBu3Nr4', '2025-12-19 10:27:54', '2025-12-19 10:27:54'),
(79, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzYmRhYjRkMy1jZTYzLTRhYTgtODdjZi0zOGNkNmFmMTk1YzQiLCJpYXQiOjE3NjYxMzQzMjB9.Ib1IIxWtmDKkF02wIwWWSL70idA2rK_tYrFlz9bi3NU', '2025-12-19 10:52:00', '2025-12-19 10:52:00'),
(80, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0YTA5ODFhYy1kNWUxLTRlZDAtYTAwNi04MzU0NTVhZGE1MTYiLCJpYXQiOjE3NjYxMzUxMDJ9.RZKKr3LXwrEVo7nZBrQv7VEz9DY4YM6AFGJOeKbp9Yc', '2025-12-19 11:05:02', '2025-12-19 11:05:02'),
(81, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlZDkxM2EyNi02NGZkLTQzYjgtYTg2MC03YzU4ZWE1MzYyYmMiLCJpYXQiOjE3NjYxMzU3MTl9.-ewKjtANpunfcOMv29uxDpsOZkRTh-6JvzvUOwPHAJ8', '2025-12-19 11:15:19', '2025-12-19 11:15:19'),
(82, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5MWViOTNjNC0xNzQyLTRlNzItYjg0ZC01YWY5ZjhiYjExNGYiLCJpYXQiOjE3NjYxMzYzNDJ9.l2pfD508cB9T8XJ1rcKSw1bvQiJzhlkUkwvuqZeZYN0', '2025-12-19 11:25:42', '2025-12-19 11:25:42'),
(83, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJmNjc3OTFmNC1lMzUwLTRiYjQtYjFmMC00ZWEyZTRmM2RmYWEiLCJpYXQiOjE3NjYxMzcxMzB9.M3vHk4875DHgo8WXpuKPSEjd0sh6ekQl1AxmtIeyrZM', '2025-12-19 11:38:50', '2025-12-19 11:38:50'),
(84, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIwY2E4YTJlYi0wMzY3LTRmODgtYjI5Yy0xMGYzZDIzN2E5ZGIiLCJpYXQiOjE3NjYxMzkzNTJ9.2HM_xHSQlJSe0e5PJdZ_6zb7hHA3wJ9GU6vXReUn_lk', '2025-12-19 12:15:52', '2025-12-19 12:15:52'),
(85, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJkOWMzZjE0My0wMmFhLTQxYzItODgwNC0zNTA2YWI4OTM0ZDgiLCJpYXQiOjE3NjYxNDE5ODF9.kR5d7jHmXZ-j8ZxlH8ZxmlHeCuM2o6F4zsoYvgMt_XE', '2025-12-19 12:59:41', '2025-12-19 12:59:41'),
(86, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJjMWFhNGNjNi1jZjk1LTQ1NWYtODgyMi04ZWE0NjQzOTZlZDkiLCJpYXQiOjE3NjYxNDIyNzd9.lAofIf4hAZn_xDbww76jSZ2ZlHYyXSw4GnejqArz8H4', '2025-12-19 13:04:37', '2025-12-19 13:04:37'),
(87, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzOTVmZjA5NC1kMGE3LTQ4OTktOWRlYS00Y2QwZjU3MTYyZjYiLCJpYXQiOjE3NjYxNDMwODd9.pn9QbanKzXXXGSnNdLuOWazPwyMxBXbN17yLjfRCDtM', '2025-12-19 13:18:07', '2025-12-19 13:18:07'),
(88, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5OTcxMmU5Yy1kMjRmLTQzMmYtOTU2OS05OTg2MjBmNjk1MjIiLCJpYXQiOjE3NjYxNDM2OTV9._hosIdLIV2E8XmCCGTP05yl0ZyokXDTVsoLcIsKCVnE', '2025-12-19 13:28:15', '2025-12-19 13:28:15'),
(89, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzMGIxMWM3NS1kMzE4LTQxOTItYWM1MC03YTM3NWRiYzViNWIiLCJpYXQiOjE3NjYxNDQyNTV9.DGsPiLfhFQrxzyf6_GTYSu96UYdJov76qeaNtC15c8E', '2025-12-19 13:37:35', '2025-12-19 13:37:35'),
(90, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhMGZiZGFlZC0zNWM0LTQ0NDQtOWIwOS1lNTBjZTJkOGZlOGEiLCJpYXQiOjE3NjYxNDUxMTR9.3dRNl5AdhoIe31MVONZMmaJJoWVUegqFCKeWIwjAX-0', '2025-12-19 13:51:54', '2025-12-19 13:51:54'),
(91, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyNjhkMDU2ZS03NDkxLTRiMWMtOGZlMi0yNDA2Mzc1ZDIxNzgiLCJpYXQiOjE3NjYxNDU0MDl9.3fCf5HRY6eYA4NhgZ-IV6mS_4aH4CRKlixsGR-rDMNc', '2025-12-19 13:56:49', '2025-12-19 13:56:49'),
(92, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIwZjRmODE5Ni05NzMwLTQ1MGMtOTBmOC1hNzBhMTI4NmI3NmUiLCJpYXQiOjE3NjYxNDU4NDd9.fK3JDLIRbaasjHLuS6ztJh-SFrNMJDP13WWSKY3xc3I', '2025-12-19 14:04:07', '2025-12-19 14:04:07'),
(93, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5ODQxMzk4Yy0yNDU1LTRkY2UtYTkwMi04MWU5ZWVlMzc1MjEiLCJpYXQiOjE3NjYxNDYwOTh9.BFLHnjZfcHBEs9FeELqIQn_QmiQhpsGVTApd6fToiTM', '2025-12-19 14:08:18', '2025-12-19 14:08:18'),
(94, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzZTQ2NjJiNC1kMTJjLTRkYzUtYmQ4Ny0zZjU4YjE4MzFlOGEiLCJpYXQiOjE3NjYxNDg1MzV9.ynFo-J2_KnQClKau_5QalYT-LIMr1WjSI5kzBtMTvVs', '2025-12-19 14:48:55', '2025-12-19 14:48:55'),
(95, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlM2U4NTBjOS01MWZkLTQ4MDUtOWE2OS1lYzBkMzJkNzhkY2MiLCJpYXQiOjE3NjYzOTI3MjR9.38CZ3h54Z7h0P63C8Pau4ojNLWSHvNxEieLnSOij3U8', '2025-12-22 10:38:44', '2025-12-22 10:38:44'),
(96, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiNjk1MTVkNi0xNjk2LTQzZTItYTE0OS1mYzZhYzgzNzUyZTkiLCJpYXQiOjE3NjYzOTczMDR9.IWXO6PtGtGqbY_b1pQUgTRx8UZTpBi8ZTIWriEULoug', '2025-12-22 11:55:04', '2025-12-22 11:55:04'),
(97, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhN2VmZGM1Yi1hMzU1LTQ3ZTEtYWY0NC1lYWRhMTE1N2RlMDkiLCJpYXQiOjE3NjYzOTc2MDB9.jLonJjIjQbjfE4zAbQO4Evj-3dlEfbfjNaMJRZWh1Yc', '2025-12-22 12:00:00', '2025-12-22 12:00:00'),
(98, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzZjAzMmQ2Ny0xNGZkLTRjMjMtYTY1Mi00ZDE2ZDY3YmJjOWEiLCJpYXQiOjE3NjY0MDAyMTl9.QCbDJLhiM-2ietwizNf2KcAXXSFknJY0nj-mNDaUKMY', '2025-12-22 12:43:39', '2025-12-22 12:43:39'),
(99, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlZmY2OGExOS05MWM2LTQ3YmYtYmFiMi03MDNiYmQ1ZDg3M2IiLCJpYXQiOjE3NjY0MDA5NzB9.G2nphpXeY_QgZo_4UJrdA3mOM30MFq4FHXqhIPPG0_8', '2025-12-22 12:56:10', '2025-12-22 12:56:10'),
(100, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJmYzMzNDE0My05NjI5LTQxN2EtODU2Yy0yZjRjZmZjY2YwYmYiLCJpYXQiOjE3NjY0MDE4OTN9.KeZfNC5bmcRnyruGf_MydR0qWZhREw9ni_ix2fAMSzQ', '2025-12-22 13:11:33', '2025-12-22 13:11:33'),
(101, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJjYTM1MmM5OS0xMjI1LTQ4OTEtYTM4ZC00YTVhNDhiZjc5M2QiLCJpYXQiOjE3NjY0MDIzMzN9.l5VcqYFkW4l7ABeDKi8rCZkiXmTNN9WoBi_FUHojIn0', '2025-12-22 13:18:53', '2025-12-22 13:18:53'),
(102, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1MjM2NTMzZi0xMWVmLTQ0YWMtYjBlOC1lNTAxZWM4YjdmNDAiLCJpYXQiOjE3NjY0MDcyODB9.CjzuyE0EYZ7RqLyUAHfxgutidSnLzv_JMjVq6kAlf58', '2025-12-22 14:41:20', '2025-12-22 14:41:20'),
(103, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzZDVkZmM4NS05ODAzLTQ5N2YtOTVlMy03OThhYzQ3NjNmNWEiLCJpYXQiOjE3NjY1NjE0MDl9.K3mvX69AuFd7WfR4rfj5oncKuPR6bznENsODoBXdV6A', '2025-12-24 09:30:09', '2025-12-24 09:30:09'),
(104, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI2ZGQ2ZGE5MC1kYWFmLTQ1MTYtOTMzNi02ZGRlMzQ5MDNjNTUiLCJpYXQiOjE3NjY1NjMwNzZ9.kwso6mOb10Ff1QELfrOYlBd1qk21JTf5wE7xrfCoLYc', '2025-12-24 09:57:56', '2025-12-24 09:57:56'),
(105, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyMTQ0YzU2OS1lMWFlLTRhMWItOGYwYi0zNDdjZWU1OTI4YjgiLCJpYXQiOjE3NjY1NjM1NDd9.UJ4rwRUBBb0XoeXwxBwSXpd9nm0F_LLyc8ZW88n12PE', '2025-12-24 10:05:47', '2025-12-24 10:05:47'),
(106, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1OWFiNjBhNi0xNDA1LTQzNDUtYTkzZS01ODk4MzdjYzZhNTkiLCJpYXQiOjE3NjY1NjQ2MjV9.gYZhnPt80v0Y6Sv38G8NOkBCILDDBK0axsqYYGdhKiI', '2025-12-24 10:23:45', '2025-12-24 10:23:45'),
(107, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI3Y2U0MTU4My0zNzYwLTQyN2QtOWI5MC0xZDZiYTE0YTNhNTUiLCJpYXQiOjE3NjY1NjQ4NTd9.zuCqWol8G1tE9ykFKjPKz9UVSe_P2USMiD4YnIXanwg', '2025-12-24 10:27:37', '2025-12-24 10:27:37'),
(108, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1NmZkZDhhZS1jY2VlLTQ3NjItOTQzYi1kMGNjYjI0ZGUwYWMiLCJpYXQiOjE3NjY1NjUwOTl9.OlripOOBnGVVN883eK2aS1cgM_x6OFq0XCHfEFJba30', '2025-12-24 10:31:39', '2025-12-24 10:31:39'),
(109, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4YTQxY2QxYS0zZTg0LTQ2NTctOGM3OS0wMjUyZTdmNmNiZmIiLCJpYXQiOjE3NjY1NjYwNDZ9.rCQ-IUIm2zgtVR-yYgZswMSOnFy49kenY00kTi44Go0', '2025-12-24 10:47:26', '2025-12-24 10:47:26'),
(112, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJjZDM3ZDJjMC1iOTQ2LTQwNGMtOWJmZC0xNzIwZDRiNTQyY2YiLCJpYXQiOjE3NjY1NjkxNDd9.5Zz3IKElv3gppwCEBINwGB1TDF7jHtoji2PTbk0cltU', '2025-12-24 11:39:07', '2025-12-24 11:39:07'),
(113, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlNWViMmJlZi1iNmVlLTQzZTAtOTU4Yy0yMTc5OGE1NGRhMGMiLCJpYXQiOjE3NjY1Njk2MDV9.23LeMoZp6IOVaeCrtVKeScakr60yuy3ymzHEf3R7d9E', '2025-12-24 11:46:45', '2025-12-24 11:46:45'),
(114, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhNjdlYzBlZC1lNjE5LTRjYmItYWZjNC1iZjBiMjMwZDFjY2MiLCJpYXQiOjE3NjY1NzAyODl9.XJEDfVEu6YgBdBJ2nU_qrO5FD8kBw_OAUUX9TLGuC-M', '2025-12-24 11:58:09', '2025-12-24 11:58:09'),
(115, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJmNTVkMWY2Zi0xZTcyLTQ5NzktYTZhNy1mZDQzMzAwOGQ0NDAiLCJpYXQiOjE3NjY1NzA5MDV9.UKDJVk0vUnN7prpTHdxvJVFE7OGLNBcbhj7pTnrwmhM', '2025-12-24 12:08:25', '2025-12-24 12:08:25'),
(116, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJmZDNhOGYxMC1lZDJkLTQ2ODItOTM0MS0zYjZhNzExMGJiNjYiLCJpYXQiOjE3NjY1NzE2ODJ9.WJWY0hAx0JuvzGh0TznFlupw0emU0ocJoQD2KPbdhSo', '2025-12-24 12:21:22', '2025-12-24 12:21:22'),
(117, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI2NDU0Y2JmNi1lZjQ3LTQ5Y2ItYjVmYi1hOGQzZDg0ZTJjMGQiLCJpYXQiOjE3NjY2NDYzOTZ9.FYrAZPlwjjtkQ1D1hIHP88qiK8syTQ-HtJaBZFrObC8', '2025-12-25 09:06:36', '2025-12-25 09:06:36'),
(118, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzODEwZGViOS0zNjQyLTQzYTctOWZmMC02OTE3NDMzZWM4ZGQiLCJpYXQiOjE3NjY2NTQ1MzN9.Xc_sif1UG8YcMahn6nMaMtzvZK__0wXNqtx6kB6m6PQ', '2025-12-25 11:22:13', '2025-12-25 11:22:13'),
(119, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhMjA2MDkzNi03ZGRkLTQxOWQtYTgyOS1lODM5MDYzMGQ4YjQiLCJpYXQiOjE3NjY2NTQ4NzB9.pU8GYHHVsRusSBGQx5pGzQyzS_Uz8Pz3cIPkRl93-8k', '2025-12-25 11:27:50', '2025-12-25 11:27:50'),
(120, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0ZmYzMzAyOS0yMGY4LTRkYWMtYjQ5Ny0wZDM1NjQ5M2EzY2YiLCJpYXQiOjE3NjY2NTcwNzR9.60qEzYhx1O2OJ7EMyVkRsKtmBbwPk1_1EjkRwgz0NME', '2025-12-25 12:04:34', '2025-12-25 12:04:34'),
(121, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIxZWRmYjFjMS1iNGYwLTRiMDktYWY1MC1iNDI1NjQ5YWVhYWEiLCJpYXQiOjE3NjY2NTc1NzF9.n0M6OU24gqJCMfdrPccHoY6wB92DCQBPQUabdrsg1cw', '2025-12-25 12:12:51', '2025-12-25 12:12:51'),
(122, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzZjdiMjE5MC03MTQ0LTQ5ZTktYjkyOS0wMTY5NzNhMmEzMTgiLCJpYXQiOjE3NjY2NTc2ODV9.a_6o-M2p8O0P9AxlmcwgOqPPHQK5Fo6lR5MP0u5eqUc', '2025-12-25 12:14:45', '2025-12-25 12:14:45'),
(123, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJkYmRkOWExNS01MWJmLTQ1MWItYjgwNS1hOTMxNzI1MWUwYWQiLCJpYXQiOjE3NjY2NTgxOTN9._WCdmM34FZ88ElWPWPOb_k0nVo5QWXvHkZGOkmEtjUY', '2025-12-25 12:23:13', '2025-12-25 12:23:13'),
(124, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4NTVjMjE3OC1iYTg2LTQyNjctYWU5MC1lMjEzZTIwYmMwODYiLCJpYXQiOjE3NjY2NTgyODB9.TIw6ezA9tZz8o5UzlPexsW1pUlRQXQNKz9yG4NHeLpQ', '2025-12-25 12:24:40', '2025-12-25 12:24:40'),
(125, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4ZWY5OTUyMy00ZmRhLTQ5ZjItODk3NS1lZGJhZGEzMWRjZDciLCJpYXQiOjE3NjY2NTg3NjJ9.ZVbbeuodXeV0GcHijHpURgS05R5AUGEHdXDTh0FmnOo', '2025-12-25 12:32:42', '2025-12-25 12:32:42'),
(126, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJkZDkyNGVkNi00YmI5LTQ3ODAtODEyNC1lNzRmYmU3NjU2MmEiLCJpYXQiOjE3NjY2NTkzMjV9.Hi8ps59pJXjcXa0wP1q2tGjG6HsvkA0VHKUjO519Cc4', '2025-12-25 12:42:05', '2025-12-25 12:42:05'),
(127, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhYzNkMWM5Ni1jYzJmLTRkMGItYTQ4Ni00OWJlNGE5NTMzMWQiLCJpYXQiOjE3NjY2NjAyMjZ9.QCRQedm3M6mYzoxyVCHdEaYi8x6USeTJ8GyV3_8iMWI', '2025-12-25 12:57:06', '2025-12-25 12:57:06'),
(128, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4ZWRiM2M2Mi03Njc2LTQ1MzQtYTkyNi0yMDk0ZjkxMTg0OTciLCJpYXQiOjE3NjY2NjA2NDB9.t-kQcT4-q1HDkQmpOccyPEQ39dp6UldUmGpGLqJagz0', '2025-12-25 13:04:00', '2025-12-25 13:04:00'),
(129, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIxZGExNDc4Zi0yNjJlLTQ5NzUtOWZiYy04MWQxYzcxMDQ1MjEiLCJpYXQiOjE3NjY2NjExNzl9.QBydjrOqzepbcuzSBTC9k6ZG1jXtHjT6JJXKF1vMJPE', '2025-12-25 13:12:59', '2025-12-25 13:12:59'),
(130, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1MGIwNzdkZi00MTZmLTQ3ODUtYTI0My0zZmNiNWZlOTNlMWYiLCJpYXQiOjE3NjY2NjI1NDd9.pDIPExCQ1GvvSsFnuWRdXWWwTFMXy-DQUmgeLpU9D70', '2025-12-25 13:35:47', '2025-12-25 13:35:47'),
(131, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI2ZTRlYjQzZS03ZWE2LTRiOWQtYTBiMy0yZWI2ZGUzZTZlYTIiLCJpYXQiOjE3NjY2NjM2Njd9.ey4cSVIp8sno0f9GAemT00gbhCh7UXnKpPfTHke0xhA', '2025-12-25 13:54:27', '2025-12-25 13:54:27'),
(132, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5MjZlODg2Mi03NDhmLTQ0NDYtOTRkMS0yMDZjMzIxN2Y4N2MiLCJpYXQiOjE3NjY2NjQzMDR9._sg0UE5zlUbXx0xFotSBVV09XVXnY3BP4IY9He8XP0U', '2025-12-25 14:05:04', '2025-12-25 14:05:04'),
(133, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5Njk3NmVlMC05NmI3LTRlZmYtYmUwMy0yNTRkN2MzMGI0NzYiLCJpYXQiOjE3NjY2NjQ4MTB9.G7LPfo6PCKZxXiv2ow2SbRrBoZuVCHByk3WsIQ37aOk', '2025-12-25 14:13:30', '2025-12-25 14:13:30'),
(134, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiZDVjMjNkYi02MWFmLTQyMWItYWY0ZS01ZmUzMjZjMGY2N2YiLCJpYXQiOjE3NjY2NjY2MDF9.ZReZahBdcFbXkpcrof1p_xjZtn-_8WbjjHWbyJkv6no', '2025-12-25 14:43:21', '2025-12-25 14:43:21'),
(135, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJkNzBjYjUzYi1kZTRiLTRhNjctYjc2NC0zMmFiZGQ2NGZjZjAiLCJpYXQiOjE3NjY2Njc2MDB9.qrMpg1y3JSIGRMXGE4NWGbItLw2ATspt6Flf0ty_a7c', '2025-12-25 15:00:00', '2025-12-25 15:00:00'),
(136, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJkN2YyZTZjMy02ZDUxLTRjOWMtOThlYi1iMmMyMTNhZjlhMzYiLCJpYXQiOjE3NjcwODU4MjZ9.OC_rSFOZ6BbEt2idIazfaBj1YesoVKiyjbV5QW9eaDw', '2025-12-30 11:10:26', '2025-12-30 11:10:26'),
(137, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5NzJkNzc4YS00MzhlLTRmYWEtOWYwNS01MTczMjIzNmVhM2MiLCJpYXQiOjE3NjcwODY2MTh9.8yqQAgFPOGSXsYBxSvcegOKJAa5Z5LV7N75DL7MIYmg', '2025-12-30 11:23:38', '2025-12-30 11:23:38'),
(138, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIxNjFiOTgyNC0wOTU5LTRlMTktOWE4YS0xODQxMDU0MmYyZGIiLCJpYXQiOjE3NjcwODY5ODV9.BFFXZcwpaJXdiNQKAe5ULFecEvEGR3_07F5yUQJhnIQ', '2025-12-30 11:29:45', '2025-12-30 11:29:45'),
(139, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI3NTIxYjBlMy1lZTBmLTRjMDAtYTE5OS1iZDc3OThhYjQzZTMiLCJpYXQiOjE3NjcwODcyNjZ9.pu_x68XnkOkdHjvdT4bKg7KNj57JK9-tZdDnEZ48UqY', '2025-12-30 11:34:26', '2025-12-30 11:34:26'),
(140, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5NjkyNDdmMy0xMGJiLTQ2N2EtYTNiYS0zZmVlMDZkZWY3MWQiLCJpYXQiOjE3NjcwODgzNDN9.8U2wxLaAs8ry-QHdiRpNmAajf58rvAI-CSwfcXBkygU', '2025-12-30 11:52:23', '2025-12-30 11:52:23'),
(141, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiNGM0NWVhYi0xNWQxLTQyODYtYTIxOS04MWQ3YzUxMmRhYzUiLCJpYXQiOjE3NjcwODg0OTd9.4IQ0fQ_e5G4jvV_ZEAuOHRhGVGSw2LPcWli5vXNk4j0', '2025-12-30 11:54:57', '2025-12-30 11:54:57'),
(142, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIwOWM5NjBjYS1iN2M4LTQ5ZjMtODFjNi0wZDE4OGZkY2RiMGQiLCJpYXQiOjE3NjcwODk2NTF9.6Q1j9Fn5O4NIi3CbY9UyE94tGbrFGccRR6AZS2qSKK8', '2025-12-30 12:14:11', '2025-12-30 12:14:11'),
(143, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI3NTRjODZmYy01ZjJkLTRkMjUtODI0Ny1lMTk3MzFmMDU5ODAiLCJpYXQiOjE3NjcwOTAwNTV9.ng7ou4Pl5_q5Yykx7I2TESSj2SWYVRyAK83U-sVnyMY', '2025-12-30 12:20:55', '2025-12-30 12:20:55'),
(144, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1OGIyMTEzOC1mZGFjLTRhYWUtOTc0My0zYzVjOWMwNDRhMDMiLCJpYXQiOjE3NjcwOTEyMzl9.IHDWtFgs_jxnR5nBTD6h4Ku_boCxS-uh2KV6GDIWIsU', '2025-12-30 12:40:39', '2025-12-30 12:40:39'),
(145, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiMGQyOWZkYi1lOTQ3LTQwOTgtOTE5ZC0xM2ZmNDljZTJlODgiLCJpYXQiOjE3NjcwOTIxNjN9.PQdytp8qoW1Fiz2uE7Xvsg_YlX4Jq7LspvYRCGYxD5w', '2025-12-30 12:56:03', '2025-12-30 12:56:03'),
(146, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJkMjUyYzUxMS1hZTcxLTQ0MjgtYTYxMi03ZmExOTcyNGU0ZDciLCJpYXQiOjE3NjcwOTI2MDZ9.USf94mfu1w2xR2Q-CyEwgXhTONQkTidFJgOpOoluCis', '2025-12-30 13:03:26', '2025-12-30 13:03:26'),
(147, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIwZWI2Y2E4Ni00MmJjLTQ5ZTgtOTgxMC1lODAwMzY4YjBhM2UiLCJpYXQiOjE3NjcwOTI3OTV9.0Fx8HrBorp3qy4_Jrs-viNAtTEf5Xp_bcr9OXn3AMKU', '2025-12-30 13:06:35', '2025-12-30 13:06:35'),
(148, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4MWI5YTE2OC01YzZmLTQ3MTUtOGY2OC0xOTBiZDBlNmEwM2IiLCJpYXQiOjE3NjcwOTM4NzR9.vZM1TRERFAg4y4HL-R7rDKi7yRICqLaFYBZENJUQAgU', '2025-12-30 13:24:34', '2025-12-30 13:24:34'),
(149, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0NWU1YmM5ZS0yY2I5LTQwMjAtYmI0OC01MTdjMTU5MDU3OTciLCJpYXQiOjE3NjcwOTQxMDF9.w-yZpKTfKxR5SFn02avGQHddrrzEMWAhGJ9sZH_g8ec', '2025-12-30 13:28:21', '2025-12-30 13:28:21'),
(150, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4OTFkMWM4MS1lODQ3LTQ0ZGMtYjU3MS0zZDFiN2UxMzQyOTQiLCJpYXQiOjE3NjcwOTQ0MTV9.hmwmRvB5-vp50KMUwmRN1qaOtmgkbsikX-0KCpBUQOI', '2025-12-30 13:33:35', '2025-12-30 13:33:35'),
(151, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI2YmExZTM2Ny02YTViLTRiY2UtYjQ1MC0zNGZjNWQ0OTRiY2UiLCJpYXQiOjE3NjcwOTQ5MTV9.B41NKqSl88xCd4gbLuuzO3C1Z09yTds8azrN-W2uzCM', '2025-12-30 13:41:55', '2025-12-30 13:41:55'),
(152, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI3NWFhZjQxMy0yYmMwLTRjZWYtOTlmNC03OWNhNTMxMjE1OTUiLCJpYXQiOjE3NjcwOTU5Nzd9.ThdMMbLVi2Wkgq2nfUqkPLU3hx0Iel7isPHaUZGbAz4', '2025-12-30 13:59:37', '2025-12-30 13:59:37'),
(153, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIxMmM3N2QxNi0yMTQ2LTQwNmMtOTBlOS04NzczNzU2YTI5NDYiLCJpYXQiOjE3NjcwOTcxNDV9._9PDCzBvp5WsYqgLkOtV9Q3k1Zn7DTt8xpzKNToatk0', '2025-12-30 14:19:05', '2025-12-30 14:19:05'),
(154, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4YWM5ZDM5ZS04N2Y2LTRhM2EtOGE4Zi0yNDY5NDYxMDhhNGIiLCJpYXQiOjE3Njc2MDMyNjF9.fAlWx2iKldWH-k9PZKxlvHeFHz5mYfRCDJj6xNwwDGc', '2026-01-05 10:54:21', '2026-01-05 10:54:21'),
(155, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI2NmFjMjA1My04ZjQxLTRkYjAtYTA4OC0yMzAwMmY4YTg1ODYiLCJpYXQiOjE3Njc2MTEzMTV9.B3fgz-lEZFAEP1oWDaW2PY3LdP7O7nh-TBMJRDOZ244', '2026-01-05 13:08:35', '2026-01-05 13:08:35'),
(156, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJjYzhiMDgwYi0wNTNkLTRkOGItOGQ4Mi1kZDMwNDE1MjA1N2QiLCJpYXQiOjE3Njc2OTE4NjB9.KGK2zYwtClZp8slwPM0I0KRvDGZra54-5omDUu_P9tg', '2026-01-06 11:31:00', '2026-01-06 11:31:00'),
(157, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4MDFkNmQxYy1kNzY3LTQyNmYtOTUyOC1kODIwODY5OGE0ZDkiLCJpYXQiOjE3Njc2OTI3NjJ9.6o72t0KjNi6Jv3vX5flIvT-O1fxeIKlm6bbXjhsBZD8', '2026-01-06 11:46:02', '2026-01-06 11:46:02'),
(158, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI2NjA3MDhhZC1hZDgyLTQ0ZDEtOWFmYy05OTYyNjBjMzdlYzUiLCJpYXQiOjE3Njc2OTQ1MTJ9.EZjWY1KxQl2JYuDTEkEPxfH21AlFtbcYAAQCysTPtks', '2026-01-06 12:15:12', '2026-01-06 12:15:12'),
(159, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiODIyNzEwYy1kMGM1LTQ0OTYtODk1Zi01YjllZmE2Nzc3ZWIiLCJpYXQiOjE3Njc2OTQ4Njd9.Qh_GCG2HQyZeIiSmnSJSmMmLxRYFEGSIdliOlNlFfaQ', '2026-01-06 12:21:07', '2026-01-06 12:21:07'),
(160, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhNjYyODkwMy1lODNlLTQzYmMtYTgwMC0wODI4MWFjYzQ2YWMiLCJpYXQiOjE3Njc2OTU0MDd9.122G843cqyeGBaHP5JPBVRo2r4rIdhBALGK-ItYCI3c', '2026-01-06 12:30:07', '2026-01-06 12:30:07'),
(161, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiODk0MTEyMy03NWUwLTQ3ZWItODI4NC0xODQ3NjFjY2M4ZDQiLCJpYXQiOjE3Njc2OTYzMzh9.juIgFL-P4dj5qXLFS2tBSxnLbq_pKADSuZbUPVZ3eX4', '2026-01-06 12:45:38', '2026-01-06 12:45:38'),
(162, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIwNTkxYWM1OC0yZmRlLTQ3YjAtOGQ4Yi0xY2MzZDhmM2JlMzMiLCJpYXQiOjE3Njc2OTY5Njh9.g6fDoTebW-mpeTBVkQJL--MLvMb05OVHhvHxxJWzPlg', '2026-01-06 12:56:08', '2026-01-06 12:56:08'),
(163, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0Y2Q3MWE3OC04MDM4LTRiOTAtOTdjMS03MmU2NDlkNDk3MTMiLCJpYXQiOjE3Njc3NzQ3NTZ9.JfmM8ZwWLF2ljOCdzqZSL47MNxg_0YXmjLS9qs628VY', '2026-01-07 10:32:36', '2026-01-07 10:32:36'),
(164, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiNTk1YzdkOS0yZTE2LTQ4Y2MtYjRhMy1kNGYxOGQ0YjkwMDkiLCJpYXQiOjE3Njc3NzQ5MDB9.7_2_ZM8myLOdWi3MOL5BYxgKWVUgueVSXedDwzxTgko', '2026-01-07 10:35:00', '2026-01-07 10:35:00'),
(165, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiMWY0MmRiNi1iZjg4LTRjM2ItODQ2Ni0wZDlmN2I0MDg4ZDgiLCJpYXQiOjE3Njc3NzUyOTN9.EOmWNDX8zKSpkDQbGATzmTFFrwYrWdnc1oN8d1LhGRQ', '2026-01-07 10:41:33', '2026-01-07 10:41:33'),
(166, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzYWUxZmFlNC1mOWE1LTRkNmEtODkxNS00NzAxMzU5ZDFiODciLCJpYXQiOjE3Njc3NzU0NTB9.CV2nOpLjiS1IGcaL0XJzh966VeGtD8i4PKq96SJZ4x0', '2026-01-07 10:44:10', '2026-01-07 10:44:10'),
(167, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhMzI0ZTU4NC0wYWVkLTRjNzQtOWVhOC0zMjY0NWZmYzQyNDIiLCJpYXQiOjE3Njc3NzYwMjR9.HN_0-fLf_EhsIeRmLuRE8q3zTNJyHCrQI3Tbzx6FoFI', '2026-01-07 10:53:44', '2026-01-07 10:53:44'),
(168, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhNzVmZjk4Mi0yOWFlLTRhZDUtOGVmZC1iNTdjZmNlZWUxZTMiLCJpYXQiOjE3Njc3NzcxNDl9.CMWQUx0R6ngSeybNTTZ72E-qwe78UoUJL2MUvpBXs1E', '2026-01-07 11:12:29', '2026-01-07 11:12:29'),
(170, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJjMzk5ODdjMS01NDkwLTRmNWQtYjFkMC04NTEwZDRkNmFmMTAiLCJpYXQiOjE3Njc3ODUzOTJ9.q2IDqMFONXCRsj1huuCv4PySASwPEeoyd1TtbT0cJAc', '2026-01-07 13:29:52', '2026-01-07 13:29:52'),
(171, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlZGY3MjBiMS1iMGJkLTQyNmItOWI3Ny0xNjI5MTQ3ODlmNTYiLCJpYXQiOjE3Njc3ODYwMDB9.qQyeGPB-bsdS3xRp8r6ENGAONC0l59yYmR85CVLDpBE', '2026-01-07 13:40:00', '2026-01-07 13:40:00'),
(172, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyMmYyOTE3Zi00OTUwLTQyYzQtYWFiZS1kNzYzYmRhZjNkYzIiLCJpYXQiOjE3Njc3ODY5MDR9.cXQwFL_ghqgSpbbZbsezrvIWf0WD-u72QzZBMUM2YHE', '2026-01-07 13:55:04', '2026-01-07 13:55:04'),
(173, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0ZTk4NDUyMy03NWQwLTQ2NTQtODBlYS02YWUzN2Y3ZjBhYjAiLCJpYXQiOjE3Njc5NDc5MzN9.7we3qWZa-odRpILX1hboZmJA_A8ZugZgPKhoJPzpaTE', '2026-01-09 10:38:53', '2026-01-09 10:38:53'),
(174, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhZGQ0Yzg0Yi01ZThmLTRmOTctYTYzMi04MjRhM2U3NjFiZmUiLCJpYXQiOjE3Njc5NTEyMjl9.3Muj4-4jHmdesoEJDw9VGQZkNC3SKTWorJgbSbvSUy8', '2026-01-09 11:33:49', '2026-01-09 11:33:49'),
(175, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyYWFiN2EzMy0zZTkyLTQyYWEtYThiZC0wNzRhYjU3NzcwNTUiLCJpYXQiOjE3Njc5NTE4OTJ9.otZUc11J2fUSPT5-Ju3C72v7jdCLU9fiBAqEyy5OtpE', '2026-01-09 11:44:52', '2026-01-09 11:44:52'),
(176, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4MWYyOTEzZi1lNzg0LTRhMDctOThhYS0xYmM1ZDljMjMxZDIiLCJpYXQiOjE3Njc5NTIwNjZ9.Z4WJnrxZ4htLIE1UOx70pxtEhn7__WrpAhIpkmy77nU', '2026-01-09 11:47:46', '2026-01-09 11:47:46'),
(177, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiZWEyNGJkNy1hZWZmLTRiNzgtOGY3Zi1jNDYyZDlkNTgxZDYiLCJpYXQiOjE3Njc5NTI0OTh9.3ODKh46fODeIX2BYMLt86Lzsjum077ChpbuM6nBVLPA', '2026-01-09 11:54:58', '2026-01-09 11:54:58'),
(178, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiNjBiOTU4Ni02MzgwLTQ0ZTgtYTQ5MC1hZDUxZDI3OTMxNTAiLCJpYXQiOjE3Njc5NTMwNTl9._PXHe2k6Jiv6BpFvk_0GTfLYvNZVRr1FCuqLymWp-OY', '2026-01-09 12:04:19', '2026-01-09 12:04:19'),
(179, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJmYzAwNmQ5Yi03NzBiLTRmOTEtYTRlOC1kNzkwNjc4OThhMzIiLCJpYXQiOjE3Njc5NTUwMDl9.6zwWFbv042m_Z9eCuq12OGXrPYWF8W8IEmDFNd5emJw', '2026-01-09 12:36:49', '2026-01-09 12:36:49'),
(180, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIwNDMwZDdjZC02NmRlLTQ4NzQtYmIxZC04ZTk0OTg5MDNlZDAiLCJpYXQiOjE3Njc5NTYzMzF9.Yyj-l0wVLkyBJyJis9HZh-vUoyByXF4Y1xMkscFSgac', '2026-01-09 12:58:51', '2026-01-09 12:58:51'),
(181, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJkNmFkYzM3ZC1iMjI2LTRjYjgtYWRiMS00NWU3ZjE3YzNmZDgiLCJpYXQiOjE3Njc5NTY3MTR9.WugkcHEB7pxcKbIsT3ldWeG9fRmFz7RjWiaFnsFej0U', '2026-01-09 13:05:14', '2026-01-09 13:05:14'),
(182, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJkOWQwMTk0ZS00NGQ3LTQ1YjQtOTE2NS01YjdkZWNmMDRlYjUiLCJpYXQiOjE3Njc5NTg0NTN9.IGMkX8ehUTUSUgOeiaoxhtF2aMez7Fka92evQh9hsVE', '2026-01-09 13:34:13', '2026-01-09 13:34:13'),
(183, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5Zjc3NTgzOS05NzY5LTQyMjMtOGZmMS02MTQ4MjA3YWQyNGQiLCJpYXQiOjE3Njc5NTg5NDB9.WIuN0ysx0FKe5l4qcgNBSd-CFeUwcmNDWkmqyTHHtzQ', '2026-01-09 13:42:20', '2026-01-09 13:42:20'),
(184, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1ZTNmZGIzZi0zOWZjLTRkZDQtOGVlYy1kODIyMTRhNjRhZGQiLCJpYXQiOjE3Njc5NTk0MTF9.Rcd37kQ9XINsjq1t1xIetucAFZOpg5zkqeMqGSaN_5g', '2026-01-09 13:50:11', '2026-01-09 13:50:11'),
(185, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiYWFlMGVjNi02OTZjLTQ4ZTQtYjNlYy02ZDRkZmE2ZGJiNzMiLCJpYXQiOjE3NjgyMDM1OTR9.SrZcYIqZ58IfYVbKttGG5D1V8DG7ELP5Qd44EU3ilMA', '2026-01-12 09:39:54', '2026-01-12 09:39:54'),
(186, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1NWNhMDQwOC1lY2Q2LTQ2NjQtYjQzOS04ODQyYWM2Y2UxZTUiLCJpYXQiOjE3NjgyMDQ1OTR9.R2lfB1rHtaex06yZZcAdGZpGmlx4jF6EoHb2s5xpM0A', '2026-01-12 09:56:34', '2026-01-12 09:56:34'),
(187, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJjNmNiNDk1ZS05ZTlhLTQxNjQtOTNhZC0xZGUwZmFiNTBlMWYiLCJpYXQiOjE3NjgyMDY0MTN9.6x9qnBcfP6HerdqsVxWdVH4o200s3-gzYNo7zGl9xXk', '2026-01-12 10:26:53', '2026-01-12 10:26:53'),
(188, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0OTM3M2IyYy01YWI1LTQzYWUtOTUxZS01NTBjMGI2YjAxNjEiLCJpYXQiOjE3NjgyOTc4NzZ9.2ojAQLtZpEtn_-uZidP2UqK_kjntEdOWhjMwlbB5nFY', '2026-01-13 11:51:16', '2026-01-13 11:51:16'),
(189, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI3NzJmODMwZC1hMmJjLTQ1Y2UtOGY2OC00YTUwOGNjMzBiY2MiLCJpYXQiOjE3NjgyOTg4NTB9.cwZk2kWp4h1YdC60DAu8X2oFC1BvwA1MLYUPF84kmKQ', '2026-01-13 12:07:30', '2026-01-13 12:07:30'),
(190, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4M2E0N2I3MS1iOWIyLTQ4NjYtOTQ3NS0wMDdjNGMzNzI4NGEiLCJpYXQiOjE3NjgyOTkyNjF9.lrgvkFxrvHVGbpenkiAgZd60UrAOw1q8vuNAhVZLasE', '2026-01-13 12:14:21', '2026-01-13 12:14:21'),
(191, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhNDhjZDQ5MC1mMTVjLTQyMzktOTU4ZS05N2Y4NTk5MzU4NjUiLCJpYXQiOjE3NjgzMDEwMDV9.Y0EJDj0Ozkpov2KVkfTLByox6QoakTddD0GLKmhWsss', '2026-01-13 12:43:25', '2026-01-13 12:43:25'),
(192, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiZTI0MmYzZS05NmViLTQ1N2MtYTAzMy05YmVkMmY0NDM2MjUiLCJpYXQiOjE3NjgzMDExNzN9.YkCqmoEJudwvT9Gh94o8udb8XE8pHsfC5NapIATFQMY', '2026-01-13 12:46:13', '2026-01-13 12:46:13'),
(193, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlZTFmZGMyYy0zNTRjLTRhNDMtYjcxMy01MGRjNTBkOThiNGMiLCJpYXQiOjE3NjgzMDEyMjB9.pCd4WhqsODTHt4ABBVEfnQlmbHG9u2e9nwITWtcFAFw', '2026-01-13 12:47:00', '2026-01-13 12:47:00'),
(194, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIwZGQ0OWFhMy0wYzc5LTRjNzktOGNiOS0wZjcwZjE2ZmUwODUiLCJpYXQiOjE3NjgzMDE5OTF9.Q86ppBcGi1Zl8LO4O5XOoEbO67bN7BpJKz9wooHIwp0', '2026-01-13 12:59:51', '2026-01-13 12:59:51'),
(195, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI3NWIxMDM4ZS0zZWQ1LTQxMDEtYjI4OS0zZTk5Njk1NzAwYjQiLCJpYXQiOjE3NjgzMDIzMTh9.95PwMpaVRT-RhZ1py8TgppzD9FXzftX73lHRqsXO2zc', '2026-01-13 13:05:18', '2026-01-13 13:05:18'),
(196, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJmNTRhN2MwMy1kYjc3LTQ1NGQtODA3OS1hZWI3YmM1ZTcxZDIiLCJpYXQiOjE3NjgzMDIzODJ9.W9uBpETAMDUW5qihr1kXq0Reo3uYkZheoANhJrfb4ps', '2026-01-13 13:06:22', '2026-01-13 13:06:22'),
(197, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1OTU4M2Y2MC02Mjg1LTQ5YTgtYTEyOC1mOGNmMTM3OTRmNjYiLCJpYXQiOjE3NjgzMDI5OTN9.X8kdVgrzS5RCgAsX30G4k71EAPORmdEKsyM_n2ijPrw', '2026-01-13 13:16:33', '2026-01-13 13:16:33'),
(198, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyZmNhY2MwOC04ZGE4LTRlZjctOWZiOC02NTEyMmE4NjNkNDEiLCJpYXQiOjE3NjgzMDM1MDd9.tBFBVCQn1OubtrhhO2Yl4g8e-UWKBG_mnJDHiYgdUxU', '2026-01-13 13:25:07', '2026-01-13 13:25:07'),
(199, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5NjMwZTFkYy04ODZiLTQwOTYtOWMxMS00ZTI1YjcwYTc1ZmQiLCJpYXQiOjE3NjgzODM4NTh9.MpLCEkwIr3VdPgr-dCEfV5GANxWtwfeOCuQwXRCNq88', '2026-01-14 11:44:18', '2026-01-14 11:44:18'),
(200, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiM2Y0ODA2OS1lMmYxLTQ5YTQtODRlMy1jZjM3Zjk1ZGEyNzgiLCJpYXQiOjE3NjgzODQ0MjB9.5_XNlOzVWjcUnm5XwZFno0UUD09OwL_UlDiTxmJsGa8', '2026-01-14 11:53:40', '2026-01-14 11:53:40'),
(201, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhNjU0Y2ZkNS03ZTljLTRlOTktOTYyYS1jZmUyYzM2ODU1M2QiLCJpYXQiOjE3Njg1NzAzMjV9.vgRfKorihrhYJ9B7DkVpFT62sdOkd854C0UzelxP4wA', '2026-01-16 15:32:05', '2026-01-16 15:32:05'),
(202, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhYjFkMjVmOS00YzRmLTQ5MzctODMzZi0wYzRhN2UwY2U3Y2EiLCJpYXQiOjE3Njg4MTAxMTB9.bu_3zvW2QtvWKAZM-tmu8Tkv-85_J019SV-LeMSRhgw', '2026-01-19 10:08:30', '2026-01-19 10:08:30'),
(203, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzY2I4YTJhNS1iNzAyLTQ2Y2QtOWFmNy01NGZmMGQyM2UxYTQiLCJpYXQiOjE3Njg4MjY4MTR9.F1Fr-H7wTOZpIm2P6_mYPPqhJq_HLwunpHDrV1kUVrY', '2026-01-19 14:46:54', '2026-01-19 14:46:54'),
(204, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhMDE5ZjRkNC0zN2VmLTRhNWYtYjkzYS05MWY2ZDhlY2ZhNTciLCJpYXQiOjE3Njg4Mjc2NDB9.GCiCGEy54REo8zKEnTc4bq2Fj_0dpEu1aKYNvHWWkiU', '2026-01-19 15:00:40', '2026-01-19 15:00:40'),
(205, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlNjJlYmJlYS0xMmZiLTRkNmUtYmJiNy1hNTliYWY2YTg1MDAiLCJpYXQiOjE3Njg4MjgzNTd9.y1lEbmC4ug53azrKz8mgC6AkxL-PRn3SSAQNo44Mk10', '2026-01-19 15:12:37', '2026-01-19 15:12:37'),
(206, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJjMjcyM2EzYS01ZjJlLTRlNDAtYTkyMy1iMjY0NDQ3YzhmOGQiLCJpYXQiOjE3Njg4MjkzNDd9.toJWmna3BzOl_6JWT2dSaoU-IeYJvDahQMG1HP1WWsA', '2026-01-19 15:29:07', '2026-01-19 15:29:07'),
(207, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzNDg3MThlZS0xMmYyLTQ3ODMtOTBkNC03NWQ5NGJlYzFhNTUiLCJpYXQiOjE3Njg5MDAzOTV9.QwlcsaCBRBE-aAcBHH7AMmn_3M5JZzz_wySGUDUP76M', '2026-01-20 11:13:15', '2026-01-20 11:13:15'),
(208, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJmMzJkNDljOC05NDI4LTQ4YmUtYjI1MC1kN2Y3ZDk3NThkZDUiLCJpYXQiOjE3Njg5MDEwNzd9.h7ZXc6naWnbFo9xMgWscnlkaXggl-Z3THoOdN9h33-o', '2026-01-20 11:24:37', '2026-01-20 11:24:37'),
(209, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI2NzAzZmQzMy03NjU3LTRjZjktYTkyNi0wZTM2YzgwNzgyNTUiLCJpYXQiOjE3Njg5MDI1MzR9.Pnbwl3Pe4aURGMNqqBfG4n2gEALnwyr2JbfbCF19bh4', '2026-01-20 11:48:54', '2026-01-20 11:48:54'),
(210, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1MTdjNTVlOC1mNmExLTRjNjEtODIzYi03M2QxOTM0OWMxYmEiLCJpYXQiOjE3Njg5MDQxNTR9.Aycimuzpfw0z6T3Jz6ZkroeKvIdTTWVi1hlZpbklec4', '2026-01-20 12:15:54', '2026-01-20 12:15:54'),
(211, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzMjlhMjEwMi0zMDJhLTQwNTctYTBkYS1iNjM2NTAyNDEwZWUiLCJpYXQiOjE3Njg5MDQ2MDF9.A2gI1nYXMEUVhUMYr7dVFO427nb5dfAFgnbc522-624', '2026-01-20 12:23:21', '2026-01-20 12:23:21'),
(212, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0NzBhMTNkMi1jZWNjLTQ3ODUtOTYyYS1iMjMwMTIxYjBmNzgiLCJpYXQiOjE3Njg5MDQ4Mzl9.WkgzIEvh7mwdUJYW4LNgJDZ7BIGMPqFccPSnPVMarfw', '2026-01-20 12:27:19', '2026-01-20 12:27:19'),
(213, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJjZmU4ZWVhZC0wNjgxLTRlYTktODQ2Ni00MGY2MTJmMGE2YjMiLCJpYXQiOjE3Njg5MDU4MTJ9.ZO8uxlpU4ICxNieVkFf9tlk-Pt1oY5BRFV7_2SEsmyw', '2026-01-20 12:43:32', '2026-01-20 12:43:32'),
(214, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJjYWIzYmQ2OC1mZmM2LTRjZDgtOTc2Yy03MDk1NGE2MTg4ZTMiLCJpYXQiOjE3Njg5MTAxNDR9.fupGsXG79EF8mm03im5uEVGolptT5MYrVhi9mudQ_bA', '2026-01-20 13:55:44', '2026-01-20 13:55:44'),
(215, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyMDk4MDI5MS0yZTQzLTQ0MGMtYmViMS1iNjVjYWNmMGRmMGUiLCJpYXQiOjE3Njg5MTEyODB9.OPOOkKcTJdbZMbcnwqIxcjZ_2rI3nF3pDAO-3YqtSjc', '2026-01-20 14:14:40', '2026-01-20 14:14:40'),
(216, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI2NTczZjk0ZC1iZjU1LTRhZTQtODU0NC1iMDRiZmMwYTJjNzMiLCJpYXQiOjE3Njg5ODAyMTd9.5Gh3BbcbvhNwb3yia94FPgqo-yf4N_UO5bEyAhQSqA8', '2026-01-21 09:23:37', '2026-01-21 09:23:37'),
(217, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1N2VlODVmMC0wMGJlLTQzOTYtYjBkZS1lOTQyODBhYjk5ZTkiLCJpYXQiOjE3Njg5ODE0OTZ9.nmzdrQzf_iKrwn1No_dhkHjT-mGSHcO1aUF216ckpRU', '2026-01-21 09:44:56', '2026-01-21 09:44:56'),
(218, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4MDZhMjlmNC1iMTU5LTRiNmQtOThiMi1lMWJhYzk0YTFhMjEiLCJpYXQiOjE3Njg5ODE3OTN9.E-8iiMKiTW87a5SqbTY0NC7pv-ZtuUuSO8evSLRPSSI', '2026-01-21 09:49:53', '2026-01-21 09:49:53'),
(219, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzNTNjNmU0Ni0wNzljLTRlZmYtYjEzNy1mNjMzMDI5NTBlZjAiLCJpYXQiOjE3Njg5ODI2OTN9.RcF38acZXTOZER1uDbmiajWs06FnUEdf529VK3cSsAs', '2026-01-21 10:04:53', '2026-01-21 10:04:53'),
(220, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzN2M1OWE4OC1lNGVjLTQ2MWItYWYyNy0zNzBmNzdiZmZlOGEiLCJpYXQiOjE3Njg5ODYxMTF9.vSQxg90n8MuDiDECh1xM8L24mBTrNM2AsfTRkOXN2Ug', '2026-01-21 11:01:51', '2026-01-21 11:01:51'),
(221, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI3MDc5Yjk2Ny05OGQ4LTQwODQtYWQ5Yi1iZjNiMTRiZjYzNTYiLCJpYXQiOjE3Njg5ODY0OTF9.ruyaxlp654KCU2aPZ7nL_WguKLdu_zNkEsY4kSz6x98', '2026-01-21 11:08:11', '2026-01-21 11:08:11'),
(222, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1OTY2NDA2ZC1lODE4LTQxY2YtYTA2Ny03Y2IyYTdkMjc5MGUiLCJpYXQiOjE3Njg5ODgyMjZ9.GNGC76TuYxdno2ECwmW5s_O8P6vcXxHF5j9epS_u3cc', '2026-01-21 11:37:06', '2026-01-21 11:37:06'),
(223, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlZTA5MmFiOC0yMDJiLTQ5ZjYtODE4NC1kYWE0NTUyZGUzMjkiLCJpYXQiOjE3Njg5ODg4ODR9.fTYjCqgfOwXGpgg2z_12d4L56vNVFD28NCRm5WP-NLQ', '2026-01-21 11:48:04', '2026-01-21 11:48:04'),
(224, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI2NWU2MDIwMS03OTdlLTQ1YjYtYWUwNC1mYjQyMzAwMzYzYWIiLCJpYXQiOjE3Njg5ODkyOTF9.qjCI3Qv-KJaHeh-QE2lWp1YCY1nzQidcVP61imewF_U', '2026-01-21 11:54:51', '2026-01-21 11:54:51'),
(225, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzMmVjMDgyYi0xMGRkLTQ1NGUtYWM4OC1lZDdkNTVmY2Y1NzQiLCJpYXQiOjE3Njg5ODk0OTJ9.VcMmC_fV_33BDjtU5zOql83p5qm3Mqw9nB7VcwEcYZ0', '2026-01-21 11:58:12', '2026-01-21 11:58:12'),
(226, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1YWJjN2Q2YS1lMGQ4LTQ3OTctOTlmMS04YjMzNWNjMjE1NGIiLCJpYXQiOjE3Njg5OTExODF9.-JgAt1-e_tQA4ZskqPGEw7K8QM_f1mdb-MUtuCfaRec', '2026-01-21 12:26:21', '2026-01-21 12:26:21'),
(227, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlNzNkMmVlMC1lYTY4LTQwZTQtYTE4YS1jOWEwZjBlNjNhZTUiLCJpYXQiOjE3Njg5OTI0NDR9.CNMWme6YM5WNuFnsiupdOipdT0rJRwJXVr9LUQwwK7k', '2026-01-21 12:47:24', '2026-01-21 12:47:24'),
(228, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI3YmM5YWE5NS0wMmQ4LTQ1NDEtYTIzYi0xNGY2YzMyN2UzODEiLCJpYXQiOjE3Njg5OTM3OTF9.XiVo4wnybhNbEgnSnFEA2rJM3E643DNBllRw93qU9p8', '2026-01-21 13:09:51', '2026-01-21 13:09:51');
INSERT INTO `user_sessions` (`id`, `user_id`, `device_name`, `jwt_token`, `last_active`, `created_at`) VALUES
(229, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlNWNhZjMzZS0yZTg2LTRlM2MtOWZkZS1kOWUxZDE2MjNhNzUiLCJpYXQiOjE3Njg5OTQ1ODR9.Fum2Z_kNOPH17BLXsKn7NMqZMexN6-T2WUtabblzDnI', '2026-01-21 13:23:04', '2026-01-21 13:23:04'),
(230, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4NjA0ZmJmYi0wNzllLTQ1MWYtOWEzOS1kMGVkMDQyOTUxNTAiLCJpYXQiOjE3Njg5OTQ5NTl9.4Q6ZtaoPaY4bDVfBUgOSEOsxd1Ddn6AICO_UV98-RIg', '2026-01-21 13:29:19', '2026-01-21 13:29:19'),
(231, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiMjE2YzBkMC00MmYzLTQyMDctYTJjYi05NTFjMWMwYTkxNTMiLCJpYXQiOjE3Njg5OTU4Njh9.rgcn-nViY9Y48g35_d7rr6Q8puF5vZQhNmVJ74VJjYY', '2026-01-21 13:44:28', '2026-01-21 13:44:28'),
(232, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyMzBiYzU5OS0wMDQ5LTQ1YmYtYjI3YS1iM2ZiOGRhMGIxMzEiLCJpYXQiOjE3Njg5OTY5NzR9.guECQFWa849BWaRYQDqxDyOP_2rDY0mBmU_0oO1xa_A', '2026-01-21 14:02:54', '2026-01-21 14:02:54'),
(233, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIwMjMyM2JmYS1iMzdiLTQzODAtOTMwNS0yNjgzNjYyOGM4OWQiLCJpYXQiOjE3Njg5OTc2Mjh9.auTafzcjfkOtHRF1M0MeoWe6HaVjLUvo4_50GCDRxUs', '2026-01-21 14:13:48', '2026-01-21 14:13:48'),
(234, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIwMWQ5N2NjOC05ZGZhLTQ4MjEtYTIxOS04ZTY3MTc5MWE4N2MiLCJpYXQiOjE3NjkwNjgwMjN9.uWeEpPl-_VLS8ihfiuqXNr1jtsqNB249EEIClAmWuqI', '2026-01-22 09:47:03', '2026-01-22 09:47:03'),
(235, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5ZjNhMjdkZS02MTU4LTRhMzktODE1OS01NDE0ZDAzZmFmYmUiLCJpYXQiOjE3NjkwNjkzNDl9.AHqt_cHCPSeks_kSQvb3082-t8nsfXTiiCpYbf19TXc', '2026-01-22 10:09:09', '2026-01-22 10:09:09'),
(236, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4ZDY2ZDM5OS01NjdhLTQwNWEtOGM5NC1iNmZmNWJhNzBjNDAiLCJpYXQiOjE3NjkwNzM5NTB9.nZWe7jn9M43pnEHJCwefQa17vavDTM1_IHkd90O70eE', '2026-01-22 11:25:50', '2026-01-22 11:25:50'),
(237, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI0MWE1ZjNkMi03ZGJhLTQxNTYtYjQ2OS03ODY3OWRmZTJhNGQiLCJpYXQiOjE3NjkwNzcwNjZ9.DzZ3g6k4J39I6oTBivYaI8BmV5zRRbAi_psLs3FQtbE', '2026-01-22 12:17:46', '2026-01-22 12:17:46'),
(238, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhMWQ2MDY4My01ODg5LTQ2MTEtYjc3MS0wODcxNGVlZDFkZjYiLCJpYXQiOjE3NjkxNTM4NDJ9.aoXNgNkKaE7FfSDg34yWqOE7d3X5mlrDYaMzqEjBX4k', '2026-01-23 09:37:22', '2026-01-23 09:37:22'),
(239, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJjZDRhYTkzNS1iNGEwLTQzYWUtODM1Ny0xNzY2MzZjODkwZTciLCJpYXQiOjE3NjkxNTQ2MTd9.k9z6iUiBfCBmiT5BcUyOPTsV6QjBAFQcjs1mYagwwNY', '2026-01-23 09:50:17', '2026-01-23 09:50:17'),
(240, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyYmUyZTJmMC1mN2Q4LTQ5ZDUtYjVmNy01ZDE5MTE3MWI3MGQiLCJpYXQiOjE3NjkxNTU5NzF9.1f_ozlHBbWtKpx6u2QjeaOUKV7Lz-7gi3Bnf7B9MFBg', '2026-01-23 10:12:51', '2026-01-23 10:12:51'),
(241, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI3OTEzYzhlNS04ZjhkLTRjZTUtYmExMC1iNTI1OGUxMDUwMWUiLCJpYXQiOjE3NjkxNTYzNTF9.190BMeL_YMaL-puOTC1PJlzblLjbHSL81lgHVaQFUmw', '2026-01-23 10:19:11', '2026-01-23 10:19:11'),
(242, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJkYzU1N2Y2Yy1jZDIzLTRmNDEtOTI4My00MzE2OTU4ZWM0ZTMiLCJpYXQiOjE3NjkxNTYzOTR9.e1oP75gSisc1AHKB-U4hj63aGEqySEBfYztCDjE39DM', '2026-01-23 10:19:54', '2026-01-23 10:19:54'),
(243, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIxYzQ0MDRhNi1lNjA2LTQwNDEtYmVhNi05OTNjMmRmMmU1Y2UiLCJpYXQiOjE3NjkxNTY1OTh9.4dyozqu7752osxKu_TgYHv7e9TnM709d0IZljnem1AU', '2026-01-23 10:23:18', '2026-01-23 10:23:18'),
(244, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJmMDVkYmMyNC1mYWEzLTQ5MWEtODlmYi1iODIyMjU3OWVjMzUiLCJpYXQiOjE3NjkxNTg0NDV9._88Icg5h6Cv3zt9qtV2zSERBJuKeChV3tU00JtCNia4', '2026-01-23 10:54:05', '2026-01-23 10:54:05'),
(245, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIwNWYxMzdiYi1iOGQyLTQ5ZGYtYjYxOC1hMWNiYzFkZGViZTYiLCJpYXQiOjE3NjkxNTkwMDd9.vmHxa1uZgGlYrpNlGmggmFCZGBZdVX0z6GqNhBcTEnY', '2026-01-23 11:03:27', '2026-01-23 11:03:27'),
(246, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIzZjZlYmE4MS0wZGVmLTRlYzctYjhkOC0zY2ZlNzAyNGU1YjgiLCJpYXQiOjE3NjkxNjAzMDd9.FCySpzwj8aj5GHIxevCW-dy8u9jQStVAdrvKHLX1bcc', '2026-01-23 11:25:07', '2026-01-23 11:25:07'),
(247, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJjZTYyNmIzZC1iYjI2LTRiYzQtODMyMC1lMmRlYWI1YzRkYzgiLCJpYXQiOjE3NjkxNjA3OTN9.bCyP680DenPrDDavt3C1XVzWZ4QIDuiIhFUE6EGs8bI', '2026-01-23 11:33:13', '2026-01-23 11:33:13'),
(248, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5YzVkYjkxMS0zMTg5LTQwZWQtODY1NS0zYjIwNGMyMmZjNTQiLCJpYXQiOjE3NjkxNjM4Nzd9.lnKNuQJ6xRhH-_Ha642JdFq0uSp9EvAL5eAnCn2A2QI', '2026-01-23 12:24:37', '2026-01-23 12:24:37'),
(249, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5ZjFiMWFmNi1kODE2LTRmNWItOTY5MC0wMDkwZjMxZGZjYzkiLCJpYXQiOjE3NjkxNjc4MzB9.27wKDk7RIgaWdO-I7sd2Whsonl6rTrY8ex-BDtnyP54', '2026-01-23 13:30:30', '2026-01-23 13:30:30'),
(250, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIwYzhjNDU1Ny05NjM1LTQxOGEtOThlMS1lNjBmMTJjMTQ4MjEiLCJpYXQiOjE3Njk0MTUwODh9.0e7XCqkLj58Vby7cfrhv8dB77UW_hK8C7knRw1EJqNA', '2026-01-26 10:11:28', '2026-01-26 10:11:28'),
(251, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJmZDhmNjQwMi01MWY4LTRmYTAtOGU4ZS1lMmNhYjM1YTI3MGUiLCJpYXQiOjE3Njk0MTU1NjZ9.itghqN9UlwwRSDKHDu4QFMegf5xDPi_kf44rvjpQdxE', '2026-01-26 10:19:26', '2026-01-26 10:19:26'),
(252, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJlNTdjMzgwNC0wZTE5LTQzODEtOGM0OC00Zjk2MzQxN2E4NjUiLCJpYXQiOjE3Njk0MTczNjN9.Kjn1T0cJkOz48kHJ8A30uOZ9NpfQOr5PhsifiEVSEiA', '2026-01-26 10:49:23', '2026-01-26 10:49:23'),
(253, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5OThiOTljMC03YzI2LTRjNzMtOTMyYS05OWY4ODA5MTZlM2MiLCJpYXQiOjE3Njk0MTg5MjN9.ne2SflEoXl0Q3s29zwLV4Vh-GwS9s5No-oqVg7np-Wo', '2026-01-26 11:15:23', '2026-01-26 11:15:23'),
(254, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiMTlhZjYwNS04MTFkLTQxYzktOTU5Yi1kOWNkYjBkY2MyNTciLCJpYXQiOjE3Njk0MTkxNTd9.qPhhHYvaGIZp5Ay6qxZhHpy2D9hOl4PsYXTUEjJ7NbM', '2026-01-26 11:19:17', '2026-01-26 11:19:17'),
(255, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI3ZTYxYjJjZS05MTk0LTRjZDgtYTdhYy1jYTM5MzQ2NTcyMTciLCJpYXQiOjE3Njk0MjAwNTV9.71Ct1XenYb95Q7H1bbe_SbDGV1OCS7x7ByPmXuBWrTY', '2026-01-26 11:34:15', '2026-01-26 11:34:15'),
(256, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI4YWExMDg4MC1iYWQ3LTQ3Y2UtYWI4Yy1jZmM3YjJkZWNiZmUiLCJpYXQiOjE3Njk0MjA1OTB9.1OrpSXKx8qMB9piOYIEb6TZzFzQFNkFF7SvDJKV2nIg', '2026-01-26 11:43:10', '2026-01-26 11:43:10'),
(257, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyMzQ0OWMyNi02MTA1LTQxNjEtOGFiOC1jOWZhYjQ3OWNmYjQiLCJpYXQiOjE3Njk0MjI5NDh9.6eqTsUR-cYj7gNzFQ0eXJVQv3OOP3ymzQlP8D5ekHbs', '2026-01-26 12:22:28', '2026-01-26 12:22:28'),
(258, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJhYjMxYTFkYS04OTE2LTQ1ZGQtOGUyYi03MjNmZTFmNTg3ZTciLCJpYXQiOjE3Njk0MjY3NjR9.CvnJgAwz0Tv9aCPcm5iH41n6VlfoxnHi8rf1ThOcLrw', '2026-01-26 13:26:04', '2026-01-26 13:26:04'),
(259, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJkMTRlOTFkNC0zMzFiLTQ5ODUtODczZi1kNGY3MjYyNzhkMjAiLCJpYXQiOjE3Njk0MjcwNjl9.j5Ib79CJnQ1m_zHptRYAQX05hTOu6SOV_l5xrC9sCfo', '2026-01-26 13:31:09', '2026-01-26 13:31:09'),
(260, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1YWVlMTY2OS00YWNlLTQwOTktYmY5YS04ZTdhMDM3YTA2MWYiLCJpYXQiOjE3Njk0Mjc0MjJ9.JYvYeDObGoA-NBY8WZGBRw_4ekbFWr_7pfhGFKngG0Q', '2026-01-26 13:37:02', '2026-01-26 13:37:02'),
(261, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5OTJhMzcyNi00OGU3LTQ0OTMtOGFhNy00NzA4OGMwNDQwNjIiLCJpYXQiOjE3Njk0Mjg0Njd9.azvtV0w4q6T0NJQDR6kfE3uU1zklU2OD_wBIh513dB8', '2026-01-26 13:54:27', '2026-01-26 13:54:27'),
(262, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJmYjQ1ZDdiOC01Y2YwLTRiZWItOTlhMC03YmNhYWE1YTU1NDYiLCJpYXQiOjE3Njk0Mjg2NzR9.kOBs3qBR7QQnShYefgVLqNoAVqybEnz36KaV1dGGse0', '2026-01-26 13:57:54', '2026-01-26 13:57:54'),
(263, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI2NWM2MDNlYS1kNmFlLTQ3YjYtOWUwYi1hM2JmMzE1MTIxZTgiLCJpYXQiOjE3Njk0MjkzNTF9._uQd3wBXix0RvVn7ty5RE5tk6v0k2Px8dof0yrt8VvA', '2026-01-26 14:09:11', '2026-01-26 14:09:11'),
(264, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1OTNlM2ZlNC1jMGMxLTQ1ZDItYjI4ZC1jZTY2MTM1ZDkxOGYiLCJpYXQiOjE3Njk0Mjk3Mjl9.oW16ra2tmnRVjft4iXRMFcE9MhfMpd3cyq07Z2fQRtU', '2026-01-26 14:15:29', '2026-01-26 14:15:29'),
(265, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJmNTFhZjJkNi00YzUwLTRhYmEtODVkOC1jM2RkYzg2YmE5YjUiLCJpYXQiOjE3Njk0OTc3NTV9.vZkwBGHsvVAaebP1QONrc2A-etB4Ot00N1GU5YoFAyY', '2026-01-27 09:09:15', '2026-01-27 09:09:15'),
(266, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiIyMzFkOWMwMC0xZTY1LTRiZjQtYjdkMy1jZWViMWM5YmVjMmYiLCJpYXQiOjE3Njk0OTk0MTh9.-ATRoM4EdOwInxL5_EmpBI2qxw8eWBnSWGQpJzh7CEQ', '2026-01-27 09:36:58', '2026-01-27 09:36:58'),
(267, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJiNjEyM2YzZC1jYzUyLTRkYTEtOTNkNi1jOWIwNTMyMzg5ZTAiLCJpYXQiOjE3Njk1OTExODV9.vwprDFW0Q-IZJrAoQ5Ii0Xq1p1PD7U5oSgNFz7XNSdU', '2026-01-28 11:06:25', '2026-01-28 11:06:25'),
(268, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI1Y2Y3Yzc2ZS00MmE2LTQxZmEtYjE2YS05NTU5N2UyNWRiYWIiLCJpYXQiOjE3Njk2NzUxMjV9.kiqzugLW4byUEgyy9mezoL8Yf4gk2V_3_TO6yI6tdHk', '2026-01-29 10:25:25', '2026-01-29 10:25:25'),
(269, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiJkMjI0YTExYS1mMGQyLTQ2NzctYjc0OC1iYTZlNDUzNDE1NjUiLCJpYXQiOjE3Njk2NzU4NTh9.KqJKE43xK-do7q0CgCiQ_JFb5-CiCKKVjOweA4Xo1hg', '2026-01-29 10:37:38', '2026-01-29 10:37:38'),
(270, 14, '', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjE0LCJzZXNzaW9uSWQiOiI5Y2IzZjIwMy1lMzUxLTRhOWUtYjU4Mi01NDMwYWIzODNkOTEiLCJpYXQiOjE3Njk2NzYyODN9.22XpEGC469rrInCyusqrnB7xBcpqQp9PPjc6_k1qunA', '2026-01-29 10:44:43', '2026-01-29 10:44:43');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `newsletter`
--
ALTER TABLE `newsletter`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `package_services`
--
ALTER TABLE `package_services`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_package_service` (`package_id`,`service_id`),
  ADD KEY `fk_package` (`package_id`),
  ADD KEY `fk_service` (`service_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_role_code` (`code`);

--
-- Indexes for table `servicecategories`
--
ALTER TABLE `servicecategories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_servicecategory_name` (`name`);

--
-- Indexes for table `servicecategorymapping`
--
ALTER TABLE `servicecategorymapping`
  ADD PRIMARY KEY (`service_id`,`category_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `servicefeatures`
--
ALTER TABLE `servicefeatures`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_service_features_service_plan` (`service_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_service_code` (`code`);

--
-- Indexes for table `service_plans`
--
ALTER TABLE `service_plans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_service_plan_type_duration` (`service_id`,`plan_type`,`duration_type`),
  ADD KEY `fk_service_plan_service` (`service_id`);

--
-- Indexes for table `service_role_mapping`
--
ALTER TABLE `service_role_mapping`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_service_role` (`service_id`,`role_id`),
  ADD KEY `role_id` (`role_id`);

--
-- Indexes for table `subscribedservices`
--
ALTER TABLE `subscribedservices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_subscribedservices_subscription` (`subscription_id`),
  ADD KEY `fk_subscribedservices_service_plan` (`service_id`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Indexes for table `subscribedservice_users`
--
ALTER TABLE `subscribedservice_users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subscribedservice_id` (`subscribedservice_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `fk_role` (`role_id`);

--
-- Indexes for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_subscriptions_admin_user` (`admin_user_id`);

--
-- Indexes for table `superadmins`
--
ALTER TABLE `superadmins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cred` (`cred`);

--
-- Indexes for table `superadmin_logs`
--
ALTER TABLE `superadmin_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Indexes for table `usagestats`
--
ALTER TABLE `usagestats`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_subscription_feature` (`subscription_id`,`service_feature_id`),
  ADD KEY `service_feature_id` (`service_feature_id`);

--
-- Indexes for table `userrole`
--
ALTER TABLE `userrole`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_userrole_user` (`user_id`),
  ADD KEY `fk_userrole_role` (`role_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`cred`),
  ADD UNIQUE KEY `cred` (`cred`);

--
-- Indexes for table `user_links`
--
ALTER TABLE `user_links`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_sender_type` (`sender_id`,`type`),
  ADD KEY `idx_receiver_type_status` (`receiver_id`,`type`,`status`);

--
-- Indexes for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `newsletter`
--
ALTER TABLE `newsletter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `packages`
--
ALTER TABLE `packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `package_services`
--
ALTER TABLE `package_services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `servicecategories`
--
ALTER TABLE `servicecategories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `servicefeatures`
--
ALTER TABLE `servicefeatures`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `service_plans`
--
ALTER TABLE `service_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `service_role_mapping`
--
ALTER TABLE `service_role_mapping`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscribedservices`
--
ALTER TABLE `subscribedservices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `subscribedservice_users`
--
ALTER TABLE `subscribedservice_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `superadmins`
--
ALTER TABLE `superadmins`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `superadmin_logs`
--
ALTER TABLE `superadmin_logs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `usagestats`
--
ALTER TABLE `usagestats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `userrole`
--
ALTER TABLE `userrole`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `user_links`
--
ALTER TABLE `user_links`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user_sessions`
--
ALTER TABLE `user_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=271;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `package_services`
--
ALTER TABLE `package_services`
  ADD CONSTRAINT `fk_package_services_package` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_package_services_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `servicecategorymapping`
--
ALTER TABLE `servicecategorymapping`
  ADD CONSTRAINT `servicecategorymapping_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `servicecategorymapping_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `servicecategories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `servicefeatures`
--
ALTER TABLE `servicefeatures`
  ADD CONSTRAINT `fk_service_features_service_plan` FOREIGN KEY (`service_id`) REFERENCES `service_plans` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `service_plans`
--
ALTER TABLE `service_plans`
  ADD CONSTRAINT `fk_service_plan_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `service_role_mapping`
--
ALTER TABLE `service_role_mapping`
  ADD CONSTRAINT `service_role_mapping_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `service_role_mapping_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `subscribedservices`
--
ALTER TABLE `subscribedservices`
  ADD CONSTRAINT `fk_subscribedservices_service_plan` FOREIGN KEY (`service_id`) REFERENCES `service_plans` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_subscribedservices_subscription` FOREIGN KEY (`subscription_id`) REFERENCES `subscriptions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_subscribedservices_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `subscribedservice_users`
--
ALTER TABLE `subscribedservice_users`
  ADD CONSTRAINT `fk_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  ADD CONSTRAINT `subscribedservice_users_ibfk_1` FOREIGN KEY (`subscribedservice_id`) REFERENCES `subscribedservices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `subscribedservice_users_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD CONSTRAINT `fk_subscriptions_admin_user` FOREIGN KEY (`admin_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `superadmin_logs`
--
ALTER TABLE `superadmin_logs`
  ADD CONSTRAINT `superadmin_logs_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `superadmins` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `usagestats`
--
ALTER TABLE `usagestats`
  ADD CONSTRAINT `usagestats_ibfk_1` FOREIGN KEY (`subscription_id`) REFERENCES `subscriptions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `usagestats_ibfk_2` FOREIGN KEY (`service_feature_id`) REFERENCES `servicefeatures` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `userrole`
--
ALTER TABLE `userrole`
  ADD CONSTRAINT `fk_userrole_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_userrole_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_links`
--
ALTER TABLE `user_links`
  ADD CONSTRAINT `fk_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_sender` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD CONSTRAINT `user_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
