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
-- Database: `moonlinks_menu`
--

-- --------------------------------------------------------

--
-- Table structure for table `add_ons`
--

CREATE TABLE `add_ons` (
  `id` bigint(20) NOT NULL,
  `menu_id` char(36) NOT NULL,
  `addon_type` varchar(50) NOT NULL DEFAULT 'images',
  `quantity` int(11) NOT NULL DEFAULT 0,
  `starts_at` datetime NOT NULL DEFAULT current_timestamp(),
  `ends_at` datetime DEFAULT NULL,
  `stripe_payment_intent` varchar(255) DEFAULT NULL,
  `status` enum('active','expired','cancelled') NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `add_ons`
--

INSERT INTO `add_ons` (`id`, `menu_id`, `addon_type`, `quantity`, `starts_at`, `ends_at`, `stripe_payment_intent`, `status`) VALUES
(3, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', 'images', 400, '2026-01-29 14:17:37', '2026-04-01 14:17:37', 'si_TsfVnuIo7j8dmL', 'expired');

-- --------------------------------------------------------

--
-- Table structure for table `analytics`
--

CREATE TABLE `analytics` (
  `id` bigint(20) NOT NULL,
  `menu_uuid` char(36) NOT NULL,
  `event_date` date NOT NULL DEFAULT current_timestamp(),
  `clicks` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `analytics`
--

INSERT INTO `analytics` (`id`, `menu_uuid`, `event_date`, `clicks`) VALUES
(2, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', '2026-01-20', 3),
(5, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', '2026-01-21', 1);

-- --------------------------------------------------------

--
-- Table structure for table `assets`
--

CREATE TABLE `assets` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` enum('media','category') NOT NULL,
  `url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assets`
--

INSERT INTO `assets` (`id`, `name`, `type`, `url`) VALUES
(34, 'cat-icon-1', 'category', 'cat-icon-1.jpg'),
(35, 'cat-icon-2', 'category', 'cat-icon-2.jpg'),
(36, 'cat-icon-3', 'category', 'cat-icon-3.jpg'),
(37, 'cat-icon-4', 'category', 'cat-icon-4.jpg'),
(38, 'cat-icon-5', 'category', 'cat-icon-5.jpg'),
(69, 'whatsapp-1', 'media', 'whatsapp-1.svg'),
(70, 'whatsapp-2', 'media', 'whatsapp-2.svg'),
(71, 'instagram-1', 'media', 'instagram-1.svg'),
(72, 'instagram-2', 'media', 'instagram-2.svg'),
(73, 'facebook-1', 'media', 'facebook-1.svg'),
(74, 'facebook-2', 'media', 'facebook-2.svg'),
(75, 'website-1', 'media', 'website-1.svg'),
(76, 'website-2', 'media', 'website-2.svg'),
(77, 'youtube-1', 'media', 'youtube-1.svg'),
(78, 'youtube-2', 'media', 'youtube-2.svg'),
(79, 'tiktok-1', 'media', 'tiktok-1.svg'),
(80, 'tiktok-2', 'media', 'tiktok-2.svg'),
(81, 'snapchat-1', 'media', 'snapchat-1.svg'),
(82, 'snapchat-2', 'media', 'snapchat-2.svg'),
(83, 'telegram-1', 'media', 'telegram-1.svg'),
(84, 'telegram-2', 'media', 'telegram-2.svg'),
(85, 'x-twitter-1', 'media', 'x-twitter-1.svg'),
(86, 'x-twitter-2', 'media', 'x-twitter-2.svg'),
(87, 'linkedin-1', 'media', 'linkedin-1.svg'),
(88, 'linkedin-2', 'media', 'linkedin-2.svg'),
(89, 'appstore-1', 'media', 'appstore-1.svg'),
(90, 'appstore-2', 'media', 'appstore-2.svg'),
(91, 'playstore-1', 'media', 'playstore-1.svg'),
(92, 'playstore-2', 'media', 'playstore-2.svg'),
(93, 'phone-1', 'media', 'phone-1.svg'),
(94, 'phone-2', 'media', 'phone-2.svg'),
(95, 'mobile-1', 'media', 'mobile-1.svg'),
(96, 'mobile-2', 'media', 'mobile-2.svg'),
(97, 'location-1', 'media', 'location-1.svg'),
(98, 'location-2', 'media', 'location-2.svg'),
(99, 'shop-1', 'media', 'shop-1.svg'),
(100, 'shop-2', 'media', 'shop-2.svg'),
(101, 'pinterest-1', 'media', 'pinterest-1.svg'),
(102, 'pinterest-2', 'media', 'pinterest-2.svg'),
(103, 'test-icon', 'category', 'appstore-1.svg'),
(104, 'test-2', 'category', 'burger-02.svg');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `uuid` varchar(50) NOT NULL,
  `menu_uuid` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `icon_key` varchar(100) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`uuid`, `menu_uuid`, `title`, `icon_key`, `image_url`) VALUES
('cat-eb2c0bb5-adc4-4f01-9dd6-0610d79f118f', 'f60edab5-4ead-489b-b7fe-221ac70c76ef', 'FOOD', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `categories_translations`
--

CREATE TABLE `categories_translations` (
  `id` int(11) NOT NULL,
  `category_uuid` varchar(50) NOT NULL,
  `menu_translation_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `uuid` varchar(50) NOT NULL,
  `subcategory_uuid` varchar(50) NOT NULL,
  `title` text NOT NULL,
  `description` text DEFAULT NULL,
  `main_image_url` text DEFAULT NULL,
  `badges` longtext NOT NULL DEFAULT '[]',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `display_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`uuid`, `subcategory_uuid`, `title`, `description`, `main_image_url`, `badges`, `is_active`, `display_order`) VALUES
('item-b395940a-eae1-45a6-a8b5-044aa4ef2332', 'sub-89589d5b-a77a-44fe-bde0-48fcad961308', '121', '121', NULL, '[{\"type\":\"isNew\",\"value\":false},{\"type\":\"offer\",\"value\":false,\"percent\":null}]', 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `items_translations`
--

CREATE TABLE `items_translations` (
  `id` int(11) NOT NULL,
  `item_uuid` varchar(50) NOT NULL,
  `subcategory_translation_id` int(11) NOT NULL,
  `title` text NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `item_images`
--

CREATE TABLE `item_images` (
  `uuid` varchar(50) NOT NULL,
  `item_uuid` varchar(50) NOT NULL,
  `url` text NOT NULL,
  `alt` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `item_prices`
--

CREATE TABLE `item_prices` (
  `uuid` varchar(50) NOT NULL,
  `item_uuid` varchar(50) NOT NULL,
  `label` varchar(100) NOT NULL,
  `amount` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `item_types`
--

CREATE TABLE `item_types` (
  `uuid` varchar(50) NOT NULL,
  `item_uuid` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `item_types_translations`
--

CREATE TABLE `item_types_translations` (
  `id` int(11) NOT NULL,
  `item_type_uuid` varchar(50) NOT NULL,
  `item_translation_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

CREATE TABLE `menu` (
  `uuid` varchar(50) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `name_lower` varchar(255) GENERATED ALWAYS AS (lcase(`name`)) STORED,
  `logo` varchar(255) NOT NULL,
  `design` longtext NOT NULL DEFAULT json_object(),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `status` varchar(16) NOT NULL DEFAULT 'draft',
  `image_counter` int(11) NOT NULL DEFAULT 0,
  `main_lang` varchar(10) DEFAULT NULL,
  `currency` char(3) DEFAULT NULL,
  `direction` enum('ltr','rtl') NOT NULL DEFAULT 'ltr'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`uuid`, `user_id`, `name`, `logo`, `design`, `created_at`, `updated_at`, `status`, `image_counter`, `main_lang`, `currency`, `direction`) VALUES
('f60edab5-4ead-489b-b7fe-221ac70c76ef', 14, 'MOON-LINKS-Cafe', '', '{\"primary-color\":4294901764,\"secondary-color\":4278247167,\"title-color\":4278255382,\"text-color\":4294950656,\"category-primary\":4294967295,\"category-secondary\":4294644242}', '2025-12-24 11:43:04.841848', '2026-02-10 13:17:25.812418', 'published', 0, 'En', '$', 'ltr');

-- --------------------------------------------------------

--
-- Table structure for table `menu_country_branches`
--

CREATE TABLE `menu_country_branches` (
  `id` int(11) NOT NULL,
  `menu_feature_id` int(11) NOT NULL,
  `country` varchar(100) NOT NULL,
  `branch_name` varchar(100) NOT NULL,
  `branch_link` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_country_branches`
--

INSERT INTO `menu_country_branches` (`id`, `menu_feature_id`, `country`, `branch_name`, `branch_link`) VALUES
(16, 1, '11', '12', '12');

-- --------------------------------------------------------

--
-- Table structure for table `menu_features`
--

CREATE TABLE `menu_features` (
  `id` int(11) NOT NULL,
  `menu_uuid` varchar(50) NOT NULL,
  `banner_url` varchar(255) DEFAULT NULL,
  `feedback_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `openclose_hours` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_features`
--

INSERT INTO `menu_features` (`id`, `menu_uuid`, `banner_url`, `feedback_enabled`, `openclose_hours`) VALUES
(1, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(2, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(3, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(4, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(5, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(6, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(7, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(8, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(9, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(10, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(11, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(12, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(13, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(14, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(15, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(18, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(19, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(20, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(21, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(34, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(35, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:00 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(36, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(37, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:00 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(38, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(39, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:00 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(40, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(41, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:00 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(42, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(43, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:00 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(44, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(45, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:00 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(46, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(47, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:00 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(48, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(49, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:00 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(50, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(51, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:00 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(52, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(53, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:00 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(54, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(55, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:00 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(56, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(57, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:00 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(58, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(59, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(60, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(61, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(62, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(63, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(64, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(65, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(66, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(67, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(68, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(69, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(70, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(71, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(72, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(73, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(74, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(75, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(76, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(77, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(78, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(79, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(80, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(81, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(82, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(83, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(84, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(85, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(86, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(87, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(88, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(89, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(90, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(91, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(92, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(93, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(94, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(95, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(96, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(97, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"2:00 PM\",\"to\":\"2:05 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(98, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(99, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(100, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(101, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(102, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(103, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(104, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(105, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(106, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(107, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(108, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(109, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(110, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(111, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(112, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(113, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(114, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(115, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(116, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(117, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(118, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(119, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(120, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(121, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":null,\"to\":null},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(122, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(123, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"12:44 PM\",\"to\":\"12:45 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(124, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(125, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"12:44 PM\",\"to\":\"12:45 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(126, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(127, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"12:44 PM\",\"to\":\"12:45 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]'),
(128, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 1, NULL),
(129, 'f60edab5-4ead-489b-b7fe-221ac70c76ef', NULL, 0, '[{\"day\":\"Monday\",\"from\":\"12:44 PM\",\"to\":\"12:45 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]');

-- --------------------------------------------------------

--
-- Table structure for table `menu_snapshots`
--

CREATE TABLE `menu_snapshots` (
  `uuid` varchar(50) NOT NULL,
  `menu_uuid` varchar(50) NOT NULL,
  `version` int(11) NOT NULL,
  `payload` longtext NOT NULL,
  `searched_before` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_snapshots`
--

INSERT INTO `menu_snapshots` (`uuid`, `menu_uuid`, `version`, `payload`, `searched_before`, `created_at`) VALUES
('snap-99b99f66-d721-4d78-aede-4d9c72502ad8', 'f60edab5-4ead-489b-b7fe-221ac70c76ef', 69, '{\"categories\":[{\"uuid\":\"cat-eb2c0bb5-adc4-4f01-9dd6-0610d79f118f\",\"title\":\"FOOD\",\"icon_key\":\"cat-icon-1.jpg\",\"image_url\":null,\"subcategories\":[{\"uuid\":\"sub-89589d5b-a77a-44fe-bde0-48fcad961308\",\"title\":\"Burger\",\"items\":[{\"uuid\":\"item-b395940a-eae1-45a6-a8b5-044aa4ef2332\",\"title\":\"121\",\"description\":\"121\",\"main_image_url\":\"/menu_generator/clients/14/96x96-1769759215086-4942.webp\",\"badges\":[{\"type\":\"isNew\",\"value\":false},{\"type\":\"offer\",\"value\":false,\"percent\":null}],\"is_active\":1,\"display_order\":0,\"types\":[],\"prices\":[],\"images\":[\"/menu_generator/clients/14/phone-1769759233380-5412.webp\"]}]}]}],\"logo\":\"\",\"design\":{\"primary-color\":4294901764,\"secondary-color\":4278247167,\"title-color\":4278255382,\"text-color\":4294950656,\"category-primary\":4294967295,\"category-secondary\":4294644242},\"banner\":\"\",\"status\":\"inactive\",\"main_lang\":\"En\",\"currency\":\"$\",\"feedback\":true,\"openclose\":{\"enabled\":true,\"hours\":[{\"day\":\"Monday\",\"from\":\"12:44 PM\",\"to\":\"12:45 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]},\"country-branch\":{\"enabled\":false,\"countries\":[]},\"social_media\":{\"enabled\":true,\"media\":[]},\"font\":\"franklin\",\"analytics\":1,\"offer\":\"/menu_generator/clients/14/96x96-1769499744984-172.webp\",\"animation\":\"opacity\",\"inner-banner\":\"/menu_generator/clients/14/96x96-1769497770581-5092.webp\",\"loader\":\"/menu_generator/clients/14/96x96-1769499730768-8288.webp\",\"bio\":\"\",\"order\":{\"countryCode\":\"+1264\",\"countryISOCode\":\"AI\",\"number\":\"1111112\",\"platforms\":[]},\"google\":\"5552\"}', 0, '2026-02-13 10:11:49.953134'),
('snap-cb6ffc54-fcd6-4005-984e-ffd87c5c579b', 'f60edab5-4ead-489b-b7fe-221ac70c76ef', 70, '{\"categories\":[{\"uuid\":\"cat-eb2c0bb5-adc4-4f01-9dd6-0610d79f118f\",\"title\":\"FOOD\",\"icon_key\":\"cat-icon-1.jpg\",\"image_url\":null,\"subcategories\":[{\"uuid\":\"sub-89589d5b-a77a-44fe-bde0-48fcad961308\",\"title\":\"Burger\",\"items\":[{\"uuid\":\"item-b395940a-eae1-45a6-a8b5-044aa4ef2332\",\"title\":\"121\",\"description\":\"121\",\"main_image_url\":\"/menu_generator/clients/14/96x96-1769759215086-4942.webp\",\"badges\":[{\"type\":\"isNew\",\"value\":false},{\"type\":\"offer\",\"value\":false,\"percent\":null}],\"is_active\":1,\"display_order\":0,\"types\":[],\"prices\":[],\"images\":[\"/menu_generator/clients/14/phone-1769759233380-5412.webp\"]}]}]}],\"logo\":\"\",\"design\":{\"primary-color\":4294901764,\"secondary-color\":4278247167,\"title-color\":4278255382,\"text-color\":4294950656,\"category-primary\":4294967295,\"category-secondary\":4294644242},\"banner\":\"\",\"status\":\"inactive\",\"main_lang\":\"En\",\"currency\":\"$\",\"feedback\":true,\"openclose\":{\"enabled\":true,\"hours\":[{\"day\":\"Monday\",\"from\":\"12:44 PM\",\"to\":\"12:45 PM\"},{\"day\":\"Tuesday\",\"from\":null,\"to\":null},{\"day\":\"Wednesday\",\"from\":null,\"to\":null},{\"day\":\"Thursday\",\"from\":null,\"to\":null},{\"day\":\"Friday\",\"from\":null,\"to\":null},{\"day\":\"Saturday\",\"from\":null,\"to\":null},{\"day\":\"Sunday\",\"from\":null,\"to\":null}]},\"country-branch\":{\"enabled\":false,\"countries\":[]},\"social_media\":{\"enabled\":true,\"media\":[]},\"font\":\"franklin\",\"analytics\":1,\"offer\":\"/menu_generator/clients/14/96x96-1769499744984-172.webp\",\"animation\":\"opacity\",\"inner-banner\":\"/menu_generator/clients/14/96x96-1769497770581-5092.webp\",\"loader\":\"/menu_generator/clients/14/96x96-1769499730768-8288.webp\",\"bio\":\"\",\"order\":{\"countryCode\":\"+1264\",\"countryISOCode\":\"AI\",\"number\":\"1111112\",\"platforms\":[]},\"google\":\"\"}', 0, '2026-02-13 10:14:30.349054');

-- --------------------------------------------------------

--
-- Table structure for table `menu_social_media`
--

CREATE TABLE `menu_social_media` (
  `id` int(11) NOT NULL,
  `menu_feature_id` int(11) NOT NULL,
  `platform` varchar(50) NOT NULL,
  `url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menu_translations`
--

CREATE TABLE `menu_translations` (
  `id` int(11) NOT NULL,
  `menu_uuid` varchar(50) NOT NULL,
  `lang_code` char(5) NOT NULL,
  `name` varchar(255) NOT NULL,
  `direction` enum('ltr','rtl') NOT NULL DEFAULT 'ltr',
  `currency` char(3) DEFAULT NULL,
  `multiplier_currency` decimal(10,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subcategories`
--

CREATE TABLE `subcategories` (
  `uuid` varchar(50) NOT NULL,
  `category_uuid` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subcategories`
--

INSERT INTO `subcategories` (`uuid`, `category_uuid`, `title`) VALUES
('sub-89589d5b-a77a-44fe-bde0-48fcad961308', 'cat-eb2c0bb5-adc4-4f01-9dd6-0610d79f118f', 'Burger');

-- --------------------------------------------------------

--
-- Table structure for table `subcategories_translations`
--

CREATE TABLE `subcategories_translations` (
  `id` int(11) NOT NULL,
  `subcategory_uuid` varchar(50) NOT NULL,
  `category_translation_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `add_ons`
--
ALTER TABLE `add_ons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `menu_id` (`menu_id`);

--
-- Indexes for table `analytics`
--
ALTER TABLE `analytics`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_menu_day` (`menu_uuid`,`event_date`);

--
-- Indexes for table `assets`
--
ALTER TABLE `assets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_name_type` (`name`,`type`),
  ADD KEY `idx_type` (`type`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`uuid`),
  ADD KEY `fk_categories_menu` (`menu_uuid`);

--
-- Indexes for table `categories_translations`
--
ALTER TABLE `categories_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_categories_translations_category` (`category_uuid`),
  ADD KEY `fk_categories_translations_menu_translation` (`menu_translation_id`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`uuid`),
  ADD KEY `fk_items_subcategory` (`subcategory_uuid`);

--
-- Indexes for table `items_translations`
--
ALTER TABLE `items_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_items_translations_item` (`item_uuid`),
  ADD KEY `fk_items_translations_subcategory_translation` (`subcategory_translation_id`);

--
-- Indexes for table `item_images`
--
ALTER TABLE `item_images`
  ADD PRIMARY KEY (`uuid`),
  ADD KEY `fk_item_images_item` (`item_uuid`);

--
-- Indexes for table `item_prices`
--
ALTER TABLE `item_prices`
  ADD PRIMARY KEY (`uuid`),
  ADD KEY `fk_item_prices_item` (`item_uuid`);

--
-- Indexes for table `item_types`
--
ALTER TABLE `item_types`
  ADD PRIMARY KEY (`uuid`),
  ADD KEY `fk_item_types_item` (`item_uuid`);

--
-- Indexes for table `item_types_translations`
--
ALTER TABLE `item_types_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_item_types_translations_type` (`item_type_uuid`),
  ADD KEY `fk_item_types_translations_item_translation` (`item_translation_id`);

--
-- Indexes for table `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`uuid`),
  ADD UNIQUE KEY `ux_menu_user` (`user_id`),
  ADD UNIQUE KEY `ux_menu_name` (`name_lower`);

--
-- Indexes for table `menu_country_branches`
--
ALTER TABLE `menu_country_branches`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_menu_country_branches_feature` (`menu_feature_id`);

--
-- Indexes for table `menu_features`
--
ALTER TABLE `menu_features`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_menu_features_menu` (`menu_uuid`);

--
-- Indexes for table `menu_snapshots`
--
ALTER TABLE `menu_snapshots`
  ADD PRIMARY KEY (`uuid`),
  ADD UNIQUE KEY `ux_menu_version` (`menu_uuid`,`version`);

--
-- Indexes for table `menu_social_media`
--
ALTER TABLE `menu_social_media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_menu_social_media_feature` (`menu_feature_id`);

--
-- Indexes for table `menu_translations`
--
ALTER TABLE `menu_translations`
  ADD PRIMARY KEY (`id`,`menu_uuid`,`lang_code`),
  ADD KEY `fk_menu_translations_menu` (`menu_uuid`);

--
-- Indexes for table `subcategories`
--
ALTER TABLE `subcategories`
  ADD PRIMARY KEY (`uuid`),
  ADD KEY `fk_subcategories_category` (`category_uuid`);

--
-- Indexes for table `subcategories_translations`
--
ALTER TABLE `subcategories_translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_subcategories_translations_subcategory` (`subcategory_uuid`),
  ADD KEY `fk_subcategories_translations_category_translation` (`category_translation_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `add_ons`
--
ALTER TABLE `add_ons`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `analytics`
--
ALTER TABLE `analytics`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `assets`
--
ALTER TABLE `assets`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=106;

--
-- AUTO_INCREMENT for table `categories_translations`
--
ALTER TABLE `categories_translations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `items_translations`
--
ALTER TABLE `items_translations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `item_types_translations`
--
ALTER TABLE `item_types_translations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menu_country_branches`
--
ALTER TABLE `menu_country_branches`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `menu_features`
--
ALTER TABLE `menu_features`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=130;

--
-- AUTO_INCREMENT for table `menu_social_media`
--
ALTER TABLE `menu_social_media`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `menu_translations`
--
ALTER TABLE `menu_translations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subcategories_translations`
--
ALTER TABLE `subcategories_translations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `add_ons`
--
ALTER TABLE `add_ons`
  ADD CONSTRAINT `add_ons_ibfk_1` FOREIGN KEY (`menu_id`) REFERENCES `menu` (`uuid`);

--
-- Constraints for table `analytics`
--
ALTER TABLE `analytics`
  ADD CONSTRAINT `fk_menu_uuid` FOREIGN KEY (`menu_uuid`) REFERENCES `menu` (`uuid`);

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `fk_categories_menu` FOREIGN KEY (`menu_uuid`) REFERENCES `menu` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `categories_translations`
--
ALTER TABLE `categories_translations`
  ADD CONSTRAINT `fk_categories_translations_category` FOREIGN KEY (`category_uuid`) REFERENCES `categories` (`uuid`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_categories_translations_menu_translation` FOREIGN KEY (`menu_translation_id`) REFERENCES `menu_translations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `items`
--
ALTER TABLE `items`
  ADD CONSTRAINT `fk_items_subcategory` FOREIGN KEY (`subcategory_uuid`) REFERENCES `subcategories` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `items_translations`
--
ALTER TABLE `items_translations`
  ADD CONSTRAINT `fk_items_translations_item` FOREIGN KEY (`item_uuid`) REFERENCES `items` (`uuid`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_items_translations_subcategory_translation` FOREIGN KEY (`subcategory_translation_id`) REFERENCES `subcategories_translations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `item_images`
--
ALTER TABLE `item_images`
  ADD CONSTRAINT `fk_item_images_item` FOREIGN KEY (`item_uuid`) REFERENCES `items` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `item_prices`
--
ALTER TABLE `item_prices`
  ADD CONSTRAINT `fk_item_prices_item` FOREIGN KEY (`item_uuid`) REFERENCES `items` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `item_types`
--
ALTER TABLE `item_types`
  ADD CONSTRAINT `fk_item_types_item` FOREIGN KEY (`item_uuid`) REFERENCES `items` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `item_types_translations`
--
ALTER TABLE `item_types_translations`
  ADD CONSTRAINT `fk_item_types_translations_item_translation` FOREIGN KEY (`item_translation_id`) REFERENCES `items_translations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_item_types_translations_type` FOREIGN KEY (`item_type_uuid`) REFERENCES `item_types` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `menu_country_branches`
--
ALTER TABLE `menu_country_branches`
  ADD CONSTRAINT `fk_menu_country_branches_feature` FOREIGN KEY (`menu_feature_id`) REFERENCES `menu_features` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menu_features`
--
ALTER TABLE `menu_features`
  ADD CONSTRAINT `fk_menu_features_menu` FOREIGN KEY (`menu_uuid`) REFERENCES `menu` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `menu_snapshots`
--
ALTER TABLE `menu_snapshots`
  ADD CONSTRAINT `fk_menu_snapshots` FOREIGN KEY (`menu_uuid`) REFERENCES `menu` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `menu_social_media`
--
ALTER TABLE `menu_social_media`
  ADD CONSTRAINT `fk_menu_social_media_feature` FOREIGN KEY (`menu_feature_id`) REFERENCES `menu_features` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menu_translations`
--
ALTER TABLE `menu_translations`
  ADD CONSTRAINT `fk_menu_translations_menu` FOREIGN KEY (`menu_uuid`) REFERENCES `menu` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `subcategories`
--
ALTER TABLE `subcategories`
  ADD CONSTRAINT `fk_subcategories_category` FOREIGN KEY (`category_uuid`) REFERENCES `categories` (`uuid`) ON DELETE CASCADE;

--
-- Constraints for table `subcategories_translations`
--
ALTER TABLE `subcategories_translations`
  ADD CONSTRAINT `fk_subcategories_translations_category_translation` FOREIGN KEY (`category_translation_id`) REFERENCES `categories_translations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_subcategories_translations_subcategory` FOREIGN KEY (`subcategory_uuid`) REFERENCES `subcategories` (`uuid`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
