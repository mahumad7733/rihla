-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Host: sql107.epizy.com
-- Generation Time: 28 أغسطس 2026 الساعة 10:53
-- إصدار الخادم: 11.4.12-MariaDB
-- PHP Version: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `epiz_31987070_rihla`
--

-- --------------------------------------------------------

--
-- بنية الجدول `accounts`
--

CREATE TABLE `accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `account_code` varchar(64) NOT NULL,
  `name_ar` varchar(180) NOT NULL,
  `account_type` enum('asset','liability','income','expense','equity') NOT NULL,
  `current_balance` decimal(14,2) NOT NULL DEFAULT 0.00,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `accounts`
--

INSERT INTO `accounts` (`id`, `company_id`, `currency_id`, `account_code`, `name_ar`, `account_type`, `current_balance`, `is_active`) VALUES
(1, 1, 1, 'customer_collections', 'متحصلات العملاء', 'asset', '80000.00', 1);

-- --------------------------------------------------------

--
-- بنية الجدول `account_transactions`
--

CREATE TABLE `account_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `account_id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_type` varchar(64) NOT NULL,
  `debit_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `credit_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `reference_type` varchar(64) DEFAULT NULL,
  `reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `note_ar` varchar(500) DEFAULT NULL,
  `created_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `account_transactions`
--

INSERT INTO `account_transactions` (`id`, `account_id`, `booking_id`, `transaction_type`, `debit_amount`, `credit_amount`, `reference_type`, `reference_id`, `note_ar`, `created_by_user_id`, `created_at`) VALUES
(1, 1, 35, 'booking_payment_received', '20000.00', '0.00', 'payment', 1, 'استلام دفعة الحجز BK-2026-754122', 1, '2026-08-27 01:14:39'),
(2, 1, 36, 'booking_payment_received', '20000.00', '0.00', 'payment', 2, 'استلام دفعة الحجز BK-2026-257818', 1, '2026-08-27 01:14:39'),
(3, 1, 38, 'booking_payment_received', '20000.00', '0.00', 'payment', 3, 'استلام دفعة الحجز BK-2026-112062', 1, '2026-08-27 01:15:23'),
(4, 1, 39, 'booking_payment_received', '20000.00', '0.00', 'payment', 4, 'استلام دفعة الحجز BK-2026-091397', 1, '2026-08-27 01:15:23');

-- --------------------------------------------------------

--
-- بنية الجدول `agents`
--

CREATE TABLE `agents` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `agent_code` char(10) DEFAULT NULL,
  `country_id` bigint(20) UNSIGNED NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `commission_type` enum('percentage','fixed') NOT NULL DEFAULT 'percentage',
  `commission_value` decimal(12,4) NOT NULL DEFAULT 0.0000,
  `status` enum('active','financially_blocked','suspended') NOT NULL DEFAULT 'active',
  `credit_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `block_at_minimum_balance` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `agents`
--

INSERT INTO `agents` (`id`, `company_id`, `user_id`, `agent_code`, `country_id`, `latitude`, `longitude`, `commission_type`, `commission_value`, `status`, `credit_enabled`, `block_at_minimum_balance`, `created_at`, `updated_at`) VALUES
(3, 1, 12, '7381558611', 1, NULL, NULL, 'percentage', '0.0000', 'active', 0, 0, '2026-08-27 00:13:35', '2026-08-27 00:13:35');

-- --------------------------------------------------------

--
-- بنية الجدول `agent_commissions`
--

CREATE TABLE `agent_commissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` bigint(20) UNSIGNED NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `commission_type` enum('percentage','fixed') NOT NULL,
  `rate_value` decimal(12,4) NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `status` enum('pending','payable','paid','cancelled') NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `agent_commissions`
--

INSERT INTO `agent_commissions` (`id`, `agent_id`, `booking_id`, `currency_id`, `commission_type`, `rate_value`, `amount`, `status`, `created_at`) VALUES
(1, 3, 40, 1, 'percentage', '0.0000', '0.00', 'payable', '2026-08-27 01:15:23');

-- --------------------------------------------------------

--
-- بنية الجدول `agent_wallets`
--

CREATE TABLE `agent_wallets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `balance` decimal(14,2) NOT NULL DEFAULT 0.00,
  `credit_limit` decimal(14,2) NOT NULL DEFAULT 0.00,
  `used_debt` decimal(14,2) NOT NULL DEFAULT 0.00,
  `minimum_balance` decimal(14,2) NOT NULL DEFAULT 0.00,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `agent_wallets`
--

INSERT INTO `agent_wallets` (`id`, `agent_id`, `currency_id`, `balance`, `credit_limit`, `used_debt`, `minimum_balance`, `updated_at`) VALUES
(3, 3, 2, '0.00', '0.00', '0.00', '0.00', '2026-08-27 00:13:35'),
(4, 3, 1, '80000.00', '0.00', '0.00', '0.00', '2026-08-27 01:35:57');

-- --------------------------------------------------------

--
-- بنية الجدول `agent_wallet_transactions`
--

CREATE TABLE `agent_wallet_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `agent_wallet_id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_type` enum('top_up','deduction','booking','credit_usage','debt_payment','refund','settlement','commission','admin_adjustment') NOT NULL,
  `debit_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `credit_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `balance_before` decimal(14,2) NOT NULL,
  `balance_after` decimal(14,2) NOT NULL,
  `debt_before` decimal(14,2) NOT NULL,
  `debt_after` decimal(14,2) NOT NULL,
  `performed_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reason` varchar(500) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `agent_wallet_transactions`
--

INSERT INTO `agent_wallet_transactions` (`id`, `agent_wallet_id`, `booking_id`, `transaction_type`, `debit_amount`, `credit_amount`, `balance_before`, `balance_after`, `debt_before`, `debt_after`, `performed_by_user_id`, `reason`, `created_at`) VALUES
(1, 4, NULL, 'top_up', '0.00', '50000.00', '0.00', '50000.00', '0.00', '0.00', 1, 'تحويل', '2026-08-27 00:40:40'),
(2, 4, NULL, 'top_up', '0.00', '50000.00', '50000.00', '100000.00', '0.00', '0.00', 1, 'تحويل', '2026-08-27 00:40:41'),
(3, 4, 40, 'booking', '20000.00', '0.00', '100000.00', '80000.00', '0.00', '0.00', 1, 'تأكيد الحجز BK-2026-677629', '2026-08-27 01:15:23');

-- --------------------------------------------------------

--
-- بنية الجدول `api_tokens`
--

CREATE TABLE `api_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `token_name` varchar(120) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `last_used_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(100) NOT NULL,
  `entity_id` bigint(20) UNSIGNED DEFAULT NULL,
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL
) ;

--
-- إرجاع أو استيراد بيانات الجدول `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `company_id`, `action`, `entity_type`, `entity_id`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '127.0.0.1', '', '2026-08-26 19:52:11'),
(2, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 19:54:42'),
(3, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 19:58:09'),
(4, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 19:58:23'),
(5, 1, NULL, 'customer_created_by_admin', 'user', 2, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 19:59:26'),
(6, 1, 2, 'company_created', 'company', 2, NULL, '{\"trade_name\":\"شركة المتصدار\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 20:24:10'),
(7, 1, NULL, 'user_logged_out', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 20:25:07'),
(8, 1, NULL, 'user_logged_out', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 20:30:58'),
(9, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 20:33:50'),
(10, 1, 2, 'company_updated', 'company', 2, NULL, '{\"trade_name\":\"شركة المتصدار\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 20:35:58'),
(11, 1, 2, 'company_logo_updated', 'company', 2, NULL, '{\"logo_path\":\"uploads\\/companies\\/2\\/logo.png\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 20:35:59'),
(12, 1, 2, 'company_updated', 'company', 2, NULL, '{\"trade_name\":\"شركة المتصدار\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 20:36:49'),
(13, 1, 2, 'company_cover_updated', 'company', 2, NULL, '{\"cover_image_path\":\"uploads\\/companies\\/2\\/cover.jpg\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 20:36:50'),
(14, 1, 2, 'company_gallery_updated', 'company', 2, NULL, '{\"image_id\":3,\"image_order\":1,\"image_path\":\"uploads\\/companies\\/2\\/gallery\\/image-1.jpg\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 20:36:50'),
(15, 1, 2, 'company_gallery_updated', 'company', 2, NULL, '{\"image_id\":4,\"image_order\":2,\"image_path\":\"uploads\\/companies\\/2\\/gallery\\/image-2.jpg\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 20:36:51'),
(16, 1, 2, 'company_gallery_updated', 'company', 2, NULL, '{\"image_id\":5,\"image_order\":3,\"image_path\":\"uploads\\/companies\\/2\\/gallery\\/image-3.jpg\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 20:36:52'),
(17, 1, 2, 'company_gallery_updated', 'company', 2, NULL, '{\"image_id\":6,\"image_order\":4,\"image_path\":\"uploads\\/companies\\/2\\/gallery\\/image-4.jpg\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 20:36:53'),
(18, 1, 2, 'company_gallery_updated', 'company', 2, NULL, '{\"image_id\":7,\"image_order\":5,\"image_path\":\"uploads\\/companies\\/2\\/gallery\\/image-5.jpg\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 20:36:53'),
(19, 1, 2, 'company_gallery_updated', 'company', 2, NULL, '{\"image_id\":8,\"image_order\":6,\"image_path\":\"uploads\\/companies\\/2\\/gallery\\/image-6.jpg\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 20:36:54'),
(20, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 20:37:13'),
(21, 3, NULL, 'customer_registered', 'user', 3, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 20:38:35'),
(22, 1, NULL, 'country_status_updated', 'country', 1, NULL, '{\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 20:39:07'),
(23, 1, NULL, 'user_logged_out', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 20:40:39'),
(24, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 20:41:44'),
(25, 1, NULL, 'country_created', 'country', 2, NULL, '{\"code\":\"SR\",\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 20:43:09'),
(26, 1, NULL, 'user_logged_out', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 20:44:04'),
(27, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 20:45:03'),
(28, 1, NULL, 'country_created', 'country', 3, NULL, '{\"code\":\"FF\",\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 20:49:01'),
(29, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 20:49:40'),
(30, 1, NULL, 'city_created', 'city', 3, NULL, '{\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 21:05:57'),
(31, 1, NULL, 'user_logged_out', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 21:17:21'),
(32, 1, NULL, 'city_created', 'city', 4, NULL, '{\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 21:23:12'),
(33, 1, NULL, 'city_created', 'city', 5, NULL, '{\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 21:23:23'),
(34, 1, NULL, 'city_created', 'city', 6, NULL, '{\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 21:23:34'),
(35, 4, NULL, 'customer_registered', 'user', 4, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 21:24:23'),
(36, 4, NULL, 'user_logged_out', 'user', 4, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 21:27:15'),
(37, 1, NULL, 'city_updated', 'city', 3, NULL, '{\"name_ar\":\"جده\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 21:28:26'),
(38, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 21:30:40'),
(39, 1, NULL, 'user_logged_out', 'user', 1, NULL, NULL, '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 21:30:57'),
(40, 1, NULL, 'country_created', 'country', 4, NULL, '{\"code\":\"ZZ\",\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 21:31:00'),
(41, 1, NULL, 'user_logged_out', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 21:35:47'),
(42, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 21:38:04'),
(43, 1, NULL, 'city_created', 'city', 7, NULL, '{\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 21:39:49'),
(44, 1, NULL, 'city_created', 'city', 8, NULL, '{\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 21:40:09'),
(45, 1, NULL, 'city_status_updated', 'city', 7, NULL, '{\"status\":\"inactive\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 21:40:29'),
(46, 1, NULL, 'city_status_updated', 'city', 7, NULL, '{\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 21:40:35'),
(47, 1, NULL, 'city_updated', 'city', 8, NULL, '{\"name_ar\":\"مدينة اختبار محدثة\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 21:41:15'),
(48, 1, NULL, 'subroute_created', 'route_subroute', 2, NULL, '{\"origin_city_id\":1,\"destination_city_id\":3,\"company_amount\":40000,\"amount\":50000,\"currency_id\":1,\"times\":{\"origin_arrival_time\":null,\"origin_departure_time\":\"22:14:00\",\"destination_arrival_time\":\"21:44:00\",\"destination_departure_time\":null}}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 21:44:23'),
(49, 1, NULL, 'subroute_created', 'route_subroute', 3, NULL, '{\"origin_city_id\":4,\"destination_city_id\":3,\"company_amount\":40000,\"amount\":45000,\"currency_id\":1,\"times\":{\"origin_arrival_time\":null,\"origin_departure_time\":\"23:15:00\",\"destination_arrival_time\":\"22:45:00\",\"destination_departure_time\":null}}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 21:45:13'),
(50, 1, NULL, 'reference_created', 'currencies', 2, NULL, '{\"code\":\"TST\",\"name_ar\":\"عملة اختبار\",\"symbol_ar\":\"ت\",\"decimal_places\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 21:46:03'),
(51, 1, NULL, 'reference_created', 'exchange-rates', 1, NULL, '{\"base_currency_id\":1,\"quote_currency_id\":2,\"rate\":250,\"effective_at\":\"2026-08-26 18:46:03\",\"expires_at\":null,\"created_by\":1}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 21:46:03'),
(52, 1, 2, 'route_composed_from_subroutes', 'route', 7, NULL, '{\"code\":\"RT-000007\",\"subroute_ids\":[2,3],\"currency_id\":1,\"composition\":\"common_destination_branch\"}', '', '', '2026-08-26 22:02:29'),
(53, 1, 2, 'main_route_created', 'route', 7, NULL, '{\"code\":\"RT-000007\",\"route_type\":\"normal\",\"status\":\"active\",\"subroute_ids\":[2,3]}', '', '', '2026-08-26 22:02:29'),
(54, 1, 2, 'main_route_updated', 'route', 7, '{\"id\":7,\"company_id\":2,\"code\":\"RT-000007\",\"name_ar\":\"مسار تجريبي المتصدار\",\"route_type\":\"normal\",\"journey_type\":\"indirect\",\"status\":\"active\"}', '{\"name_ar\":\"صنعاء - جده\",\"route_type\":\"normal\",\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 22:03:43'),
(55, 1, 2, 'recurring_trips_created', 'trip_recurrence', NULL, NULL, '{\"recurrence_group\":\"RG-5A24659939F9\",\"count\":2,\"route_id\":7,\"route_subroute_id\":2,\"bus_id\":null}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 22:04:31'),
(56, 1, NULL, 'user_logged_out', 'user', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', '2026-08-26 22:19:38'),
(57, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:24:40'),
(58, 1, NULL, 'site_brand_media_updated', 'site_settings', 1, NULL, '{\"slot\":\"logo\",\"path\":\"uploads\\/site\\/logo.png\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:25'),
(59, 5, NULL, 'customer_registered', 'user', 5, NULL, NULL, '::1', 'curl/8.21.0', '2026-08-26 22:25:28'),
(60, 1, NULL, 'site_brand_media_updated', 'site_settings', 1, NULL, '{\"slot\":\"icon\",\"path\":\"uploads\\/site\\/icon.png\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:31'),
(61, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلة\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:34'),
(62, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلة\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:38'),
(63, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلة\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:42'),
(64, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلة\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:43'),
(65, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلة\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:44'),
(66, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلة\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:45'),
(67, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلة\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:45'),
(68, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلة\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:46'),
(69, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلة\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:52'),
(70, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلة\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:58'),
(71, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلة\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:59'),
(72, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلة\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '192.168.0.48', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:25:59'),
(73, 5, NULL, 'user_profile_updated', 'user', 5, NULL, '{\"password_changed\":false}', '::1', 'curl/8.21.0', '2026-08-26 22:26:06'),
(74, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلة\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 22:26:10'),
(75, 5, NULL, 'user_logged_in', 'user', 5, NULL, NULL, '::1', 'curl/8.21.0', '2026-08-26 22:26:22'),
(76, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '::1', 'curl/8.21.0', '2026-08-26 22:26:57'),
(77, 5, 2, 'booking_created', 'booking', 1, NULL, '{\"status\":\"pending\",\"booking_number\":\"BK-2026-001171\"}', '::1', 'curl/8.21.0', '2026-08-26 22:29:56'),
(78, 6, NULL, 'customer_registered', 'user', 6, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 22:30:00'),
(79, 6, NULL, 'user_profile_image_updated', 'user', 6, NULL, '{\"path\":\"uploads\\/profiles\\/user_6_62b69ea3d2.jpg\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 22:30:01');
INSERT INTO `audit_logs` (`id`, `user_id`, `company_id`, `action`, `entity_type`, `entity_id`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`) VALUES
(80, 5, NULL, 'user_logged_in', 'user', 5, NULL, NULL, '::1', 'curl/8.21.0', '2026-08-26 22:30:34'),
(81, 1, NULL, 'customer_updated_by_admin', 'customer', 4, NULL, NULL, '::1', 'curl/8.21.0', '2026-08-26 22:31:46'),
(82, 1, NULL, 'customer_updated_by_admin', 'customer', 4, NULL, NULL, '::1', 'curl/8.21.0', '2026-08-26 22:31:49'),
(83, 1, NULL, 'customer_updated_by_admin', 'customer', 1, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-08-26 22:33:50'),
(84, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '10.158.235.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 20:40:27'),
(85, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '10.158.235.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36; Manus-User/1.0', '2026-08-26 20:49:37'),
(86, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 21:27:36'),
(87, 1, 2, 'trip_prices_bulk_updated', 'trip', 3, NULL, '{\"from\":\"2026-08-27\",\"to\":\"2026-08-29\"}', '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 21:39:24'),
(88, 1, 1, 'trip_created', 'trip', 4, NULL, '{\"trip_number\":\"TEST-COMM-004442\",\"route_subroute_id\":1}', '', '', '2026-08-26 21:44:42'),
(93, 1, 1, 'trip_prices_bulk_updated', 'trip', 1, NULL, '{\"from\":\"2026-08-27\",\"to\":\"2026-08-27\"}', '', '', '2026-08-26 22:14:10'),
(94, 1, 1, 'trip_prices_bulk_updated', 'trip', 1, NULL, '{\"from\":\"2026-08-27\",\"to\":\"2026-08-27\"}', '', '', '2026-08-26 22:14:10'),
(95, 9, NULL, 'customer_registered', 'user', 9, NULL, NULL, '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', '2026-08-26 22:15:48'),
(96, 9, 2, 'booking_created', 'booking', 5, NULL, '{\"status\":\"pending\",\"booking_number\":\"BK-2026-860382\"}', '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Mobile Safari/537.36', '2026-08-26 22:18:09'),
(97, 1, 2, 'booking_confirmed', 'booking', 5, '{\"status\":\"pending\"}', '{\"status\":\"confirmed\"}', '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 22:20:53'),
(98, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36; Manus-User/1.0', '2026-08-26 22:28:26'),
(99, 1, NULL, 'user_logged_out', 'user', 1, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36; Manus-User/1.0', '2026-08-26 22:50:22'),
(100, NULL, NULL, 'customer_registered', 'user', 10, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36; Manus-User/1.0', '2026-08-26 22:51:48'),
(101, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36; Manus-User/1.0', '2026-08-26 22:53:10'),
(102, NULL, 2, 'booking_expired_on_request', 'booking', 1, '{\"status\":\"pending\"}', '{\"status\":\"expired\"}', '127.0.0.1', 'curl/8.5.0', '2026-08-26 23:02:34'),
(103, 1, 2, 'ticket_updated', 'ticket', 1, '{\"seat_id\":33}', '{\"seat_id\":33,\"gender\":\"female\"}', '10.16.114.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36; Manus-User/1.0', '2026-08-26 23:05:20'),
(104, 1, 2, 'ticket_updated', 'ticket', 1, '{\"seat_id\":33}', '{\"seat_id\":33,\"gender\":\"female\"}', '10.16.114.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36; Manus-User/1.0', '2026-08-26 23:06:58'),
(105, 11, NULL, 'customer_registered', 'user', 11, NULL, NULL, '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/30.0 Chrome/143.0.0.0 Mobile Safari/537.36', '2026-08-26 23:10:33'),
(106, 11, 2, 'booking_created', 'booking', 31, NULL, '{\"status\":\"pending\",\"booking_number\":\"BK-2026-761472\",\"customer_name\":\"محمد محمد حسين الغزالي\"}', '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/30.0 Chrome/143.0.0.0 Mobile Safari/537.36', '2026-08-26 23:11:51'),
(107, 1, 2, 'booking_confirmed', 'booking', 31, '{\"status\":\"pending\"}', '{\"status\":\"confirmed\"}', '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-26 23:12:33'),
(108, 11, NULL, 'user_profile_updated', 'user', 11, NULL, '{\"password_changed\":false}', '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/30.0 Chrome/143.0.0.0 Mobile Safari/537.36', '2026-08-26 23:25:37'),
(109, 11, NULL, 'user_profile_image_updated', 'user', 11, NULL, '{\"path\":\"uploads\\/profiles\\/user_11_cb0974350f.jpg\"}', '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/30.0 Chrome/143.0.0.0 Mobile Safari/537.36', '2026-08-26 23:25:38'),
(110, 1, 1, 'agent_created_by_admin', 'agent', 3, NULL, NULL, '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-27 00:13:35'),
(111, 1, NULL, 'reference_created', 'stations', 5, NULL, '{\"city_id\":4,\"name_ar\":\"الغزالي معبر\",\"address\":\"الغزالي معبر\",\"latitude\":null,\"longitude\":null,\"station_type\":\"company\",\"company_id\":2,\"agent_id\":null}', '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-27 00:14:51'),
(112, 12, 1, 'user_logged_in', 'user', 12, NULL, NULL, '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-27 00:23:27'),
(113, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلتي\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-27 00:29:39'),
(114, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلتي\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-27 00:29:43'),
(115, 1, 1, 'agent_wallet_credited', 'agent_wallet', 4, '{\"balance\":0}', '{\"balance\":\"50000.00\",\"reason\":\"تحويل\"}', '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-27 00:40:40'),
(116, 1, 1, 'agent_wallet_credited', 'agent_wallet', 4, '{\"balance\":50000}', '{\"balance\":\"100000.00\",\"reason\":\"تحويل\"}', '10.16.114.1', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-27 00:40:41'),
(117, 1, 1, 'booking_created', 'booking', 35, NULL, '{\"status\":\"pending\",\"booking_number\":\"BK-2026-754122\",\"customer_name\":\"عميل غير مسمى\"}', '', '', '2026-08-27 01:14:39'),
(118, 1, 1, 'payment_received', 'payment', 1, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"company\"}', '', '', '2026-08-27 01:14:39'),
(119, 1, 1, 'booking_confirmed', 'booking', 35, '{\"status\":\"pending\"}', '{\"status\":\"confirmed\"}', '', '', '2026-08-27 01:14:39'),
(120, 1, 1, 'booking_created', 'booking', 36, NULL, '{\"status\":\"pending\",\"booking_number\":\"BK-2026-257818\",\"customer_name\":\"عميل غير مسمى\"}', '', '', '2026-08-27 01:14:39'),
(121, 1, 1, 'payment_received', 'payment', 2, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"bank_transfer\"}', '', '', '2026-08-27 01:14:39'),
(122, 1, 1, 'booking_confirmed', 'booking', 36, '{\"status\":\"pending\"}', '{\"status\":\"confirmed\"}', '', '', '2026-08-27 01:14:39'),
(123, 1, 1, 'booking_created', 'booking', 38, NULL, '{\"status\":\"pending\",\"booking_number\":\"BK-2026-112062\",\"customer_name\":\"عميل غير مسمى\"}', '', '', '2026-08-27 01:15:23'),
(124, 1, 1, 'payment_received', 'payment', 3, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"company\"}', '', '', '2026-08-27 01:15:23'),
(125, 1, 1, 'booking_confirmed', 'booking', 38, '{\"status\":\"pending\"}', '{\"status\":\"confirmed\"}', '', '', '2026-08-27 01:15:23'),
(126, 1, 1, 'booking_created', 'booking', 39, NULL, '{\"status\":\"pending\",\"booking_number\":\"BK-2026-091397\",\"customer_name\":\"عميل غير مسمى\"}', '', '', '2026-08-27 01:15:23'),
(127, 1, 1, 'payment_received', 'payment', 4, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"bank_transfer\"}', '', '', '2026-08-27 01:15:23'),
(128, 1, 1, 'booking_confirmed', 'booking', 39, '{\"status\":\"pending\"}', '{\"status\":\"confirmed\"}', '', '', '2026-08-27 01:15:23'),
(129, 12, 1, 'booking_created', 'booking', 40, NULL, '{\"status\":\"pending\",\"booking_number\":\"BK-2026-677629\",\"customer_name\":\"عميل غير مسمى\"}', '', '', '2026-08-27 01:15:23'),
(130, 1, 1, 'payment_received', 'payment', 5, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"agent\"}', '', '', '2026-08-27 01:15:23'),
(131, 1, 1, 'booking_confirmed', 'booking', 40, '{\"status\":\"pending\"}', '{\"status\":\"confirmed\"}', '', '', '2026-08-27 01:15:23'),
(133, 1, 1, 'payment_received', 'payment', 6, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"company\"}', '', '', '2026-08-27 01:15:59'),
(136, 1, 1, 'payment_received', 'payment', 7, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"bank_transfer\"}', '', '', '2026-08-27 01:15:59'),
(139, 1, 1, 'payment_received', 'payment', 8, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"agent\"}', '', '', '2026-08-27 01:15:59'),
(142, 1, 1, 'payment_received', 'payment', 9, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"company\"}', '', '', '2026-08-27 01:16:14'),
(145, 1, 1, 'payment_received', 'payment', 10, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"bank_transfer\"}', '', '', '2026-08-27 01:16:14'),
(148, 1, 1, 'payment_received', 'payment', 11, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"agent\"}', '', '', '2026-08-27 01:16:14'),
(155, 1, 1, 'payment_received', 'payment', 14, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"company\"}', '', '', '2026-08-27 01:35:57'),
(158, 1, 1, 'payment_received', 'payment', 15, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"bank_transfer\"}', '', '', '2026-08-27 01:35:57'),
(161, 1, 1, 'payment_received', 'payment', 16, '{\"status\":\"pending\"}', '{\"status\":\"completed\",\"channel\":\"agent\"}', '', '', '2026-08-27 01:35:57'),
(163, 1, NULL, 'site_settings_updated', 'site_settings', 1, NULL, '{\"site_name_ar\":\"منصة رحلتي\",\"tagline_ar\":\"احجز رحلتك بسهولة وأمان\",\"footer_text_ar\":\"© 2026 منصة رحلة\"}', '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36; Manus-User/1.0', '2026-08-27 01:51:52'),
(166, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '185.97.92.116', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36; Manus-User/1.0', '2026-08-27 08:53:33'),
(167, 1, NULL, 'user_logged_out', 'user', 1, NULL, NULL, '196.188.224.101', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36; Manus-User/1.0', '2026-08-27 09:28:05'),
(168, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '196.188.224.101', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36; Manus-User/1.0', '2026-08-27 09:28:28'),
(169, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '31.31.191.242', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-27 09:37:56'),
(170, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '185.80.143.163', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-27 14:50:52'),
(171, 1, 2, 'trip_status_updated', 'trip', 3, NULL, '{\"status\":\"expired\"}', '185.80.143.163', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-27 15:00:42'),
(172, 1, 2, 'recurring_trips_created', 'trip_recurrence', NULL, NULL, '{\"recurrence_group\":\"RG-CA1AB2652DAD\",\"count\":3,\"route_id\":7,\"route_subroute_id\":2,\"bus_id\":null}', '185.80.143.163', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-27 15:01:49'),
(173, 1, 2, 'booking_created', 'booking', 61, NULL, '{\"status\":\"pending\",\"booking_number\":\"BK-2026-147267\",\"customer_name\":\"عميل غير مسمى\"}', '185.80.143.163', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-27 15:04:43'),
(174, 13, NULL, 'customer_registered', 'user', 13, NULL, NULL, '196.217.87.103', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36; Manus-User/1.0', '2026-08-27 18:28:21'),
(175, 13, 2, 'booking_created', 'booking', 62, NULL, '{\"status\":\"pending\",\"booking_number\":\"BK-2026-321289\",\"customer_name\":\"سارة اختبار\"}', '196.217.87.103', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36; Manus-User/1.0', '2026-08-27 18:32:29'),
(176, 1, NULL, 'user_logged_in', 'user', 1, NULL, NULL, '185.80.143.183', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Mobile Safari/537.36', '2026-08-27 18:35:46');

-- --------------------------------------------------------

--
-- بنية الجدول `banks`
--

CREATE TABLE `banks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name_ar` varchar(180) NOT NULL,
  `account_name_ar` varchar(180) NOT NULL,
  `account_number` varchar(128) NOT NULL,
  `iban` varchar(128) DEFAULT NULL,
  `branch_name_ar` varchar(180) DEFAULT NULL,
  `notes_ar` varchar(500) DEFAULT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `banks`
--

INSERT INTO `banks` (`id`, `name_ar`, `account_name_ar`, `account_number`, `iban`, `branch_name_ar`, `notes_ar`, `currency_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'الكريمي', 'الغزالي للسفريات والسياحة', '75767864', NULL, 'معبر', NULL, 1, 1, '2026-08-27 01:07:20', '2026-08-27 01:07:20');

-- --------------------------------------------------------

--
-- بنية الجدول `bookings`
--

CREATE TABLE `bookings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_number` varchar(32) NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `trip_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `agent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by_user_id` bigint(20) UNSIGNED NOT NULL,
  `source` enum('website','admin','agent','android','iphone','api') NOT NULL DEFAULT 'website',
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `subtotal_amount` decimal(14,2) NOT NULL,
  `discount_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `commission_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `agent_commission_type` enum('percentage','fixed') DEFAULT NULL,
  `agent_commission_rate` decimal(12,4) NOT NULL DEFAULT 0.0000,
  `company_cost_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `company_payable_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `platform_commission_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(14,2) NOT NULL,
  `tax_amount` decimal(14,2) DEFAULT NULL,
  `tax_rate` decimal(9,4) DEFAULT NULL,
  `tax_snapshot_json` longtext DEFAULT NULL,
  `exchange_rate_used` decimal(18,8) DEFAULT NULL,
  `status` enum('pending','confirmed','cancelled','rejected','completed','expired') NOT NULL DEFAULT 'pending',
  `payment_status` enum('unpaid','pending','paid','refunded') NOT NULL DEFAULT 'unpaid',
  `held_until` datetime NOT NULL,
  `confirmed_at` datetime DEFAULT NULL,
  `rejected_at` datetime DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  `cancellation_reason` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `bookings`
--

INSERT INTO `bookings` (`id`, `booking_number`, `company_id`, `trip_id`, `customer_id`, `agent_id`, `created_by_user_id`, `source`, `currency_id`, `subtotal_amount`, `discount_amount`, `commission_amount`, `agent_commission_type`, `agent_commission_rate`, `company_cost_amount`, `company_payable_amount`, `platform_commission_amount`, `total_amount`, `tax_amount`, `tax_rate`, `tax_snapshot_json`, `exchange_rate_used`, `status`, `payment_status`, `held_until`, `confirmed_at`, `rejected_at`, `cancelled_at`, `cancellation_reason`, `created_at`, `updated_at`) VALUES
(1, 'BK-2026-001171', 2, 3, 4, NULL, 5, 'website', 1, '45000.00', '0.00', '0.00', NULL, '0.0000', '40000.00', '40000.00', '5000.00', '45000.00', NULL, NULL, NULL, NULL, 'expired', 'unpaid', '2026-08-26 22:59:56', NULL, NULL, '2026-08-26 23:02:34', 'انتهت مهلة تأكيد الحجز وتم تحرير المقاعد.', '2026-08-26 22:29:56', '2026-08-26 23:02:34'),
(5, 'BK-2026-860382', 2, 3, 6, NULL, 9, 'website', 1, '50000.00', '0.00', '0.00', NULL, '0.0000', '40000.00', '40000.00', '10000.00', '50000.00', NULL, NULL, NULL, NULL, 'confirmed', 'pending', '2026-08-27 01:48:09', '2026-08-26 22:20:53', NULL, NULL, NULL, '2026-08-26 22:18:09', '2026-08-26 22:20:53'),
(31, 'BK-2026-761472', 2, 3, 8, NULL, 11, 'website', 1, '60000.00', '0.00', '0.00', NULL, '0.0000', '40000.00', '40000.00', '20000.00', '60000.00', NULL, NULL, NULL, NULL, 'confirmed', 'pending', '2026-08-27 02:41:51', '2026-08-26 23:12:33', NULL, NULL, NULL, '2026-08-26 23:11:51', '2026-08-26 23:12:33'),
(35, 'BK-2026-754122', 1, 1, NULL, NULL, 1, 'admin', 1, '20000.00', '0.00', '0.00', NULL, '0.0000', '15000.00', '15000.00', '5000.00', '20000.00', NULL, NULL, NULL, NULL, 'confirmed', 'paid', '2026-08-27 04:44:39', '2026-08-27 01:14:39', NULL, NULL, NULL, '2026-08-27 01:14:39', '2026-08-27 01:14:39'),
(36, 'BK-2026-257818', 1, 1, NULL, NULL, 1, 'admin', 1, '20000.00', '0.00', '0.00', NULL, '0.0000', '15000.00', '15000.00', '5000.00', '20000.00', NULL, NULL, NULL, NULL, 'confirmed', 'paid', '2026-08-27 04:44:39', '2026-08-27 01:14:39', NULL, NULL, NULL, '2026-08-27 01:14:39', '2026-08-27 01:14:39'),
(38, 'BK-2026-112062', 1, 1, NULL, NULL, 1, 'admin', 1, '20000.00', '0.00', '0.00', NULL, '0.0000', '15000.00', '15000.00', '5000.00', '20000.00', NULL, NULL, NULL, NULL, 'confirmed', 'paid', '2026-08-27 04:45:23', '2026-08-27 01:15:23', NULL, NULL, NULL, '2026-08-27 01:15:23', '2026-08-27 01:15:23'),
(39, 'BK-2026-091397', 1, 1, NULL, NULL, 1, 'admin', 1, '20000.00', '0.00', '0.00', NULL, '0.0000', '15000.00', '15000.00', '5000.00', '20000.00', NULL, NULL, NULL, NULL, 'confirmed', 'paid', '2026-08-27 04:45:23', '2026-08-27 01:15:23', NULL, NULL, NULL, '2026-08-27 01:15:23', '2026-08-27 01:15:23'),
(40, 'BK-2026-677629', 1, 1, NULL, 3, 12, 'agent', 1, '20000.00', '0.00', '0.00', 'percentage', '0.0000', '15000.00', '15000.00', '5000.00', '20000.00', NULL, NULL, NULL, NULL, 'confirmed', 'paid', '2026-08-27 04:45:23', '2026-08-27 01:15:23', NULL, NULL, NULL, '2026-08-27 01:15:23', '2026-08-27 01:15:23'),
(41, 'BK-2026-757733', 1, 1, NULL, NULL, 1, 'admin', 1, '20000.00', '0.00', '0.00', NULL, '0.0000', '15000.00', '15000.00', '5000.00', '20000.00', NULL, NULL, NULL, NULL, 'confirmed', 'paid', '2026-08-27 04:45:59', '2026-08-27 01:15:59', NULL, NULL, NULL, '2026-08-27 01:15:59', '2026-08-27 01:15:59'),
(42, 'BK-2026-395192', 1, 1, NULL, NULL, 1, 'admin', 1, '20000.00', '0.00', '0.00', NULL, '0.0000', '15000.00', '15000.00', '5000.00', '20000.00', NULL, NULL, NULL, NULL, 'confirmed', 'paid', '2026-08-27 04:45:59', '2026-08-27 01:15:59', NULL, NULL, NULL, '2026-08-27 01:15:59', '2026-08-27 01:15:59'),
(43, 'BK-2026-364073', 1, 1, NULL, 3, 12, 'agent', 1, '20000.00', '0.00', '0.00', 'percentage', '0.0000', '15000.00', '15000.00', '5000.00', '20000.00', NULL, NULL, NULL, NULL, 'confirmed', 'paid', '2026-08-27 04:45:59', '2026-08-27 01:15:59', NULL, NULL, NULL, '2026-08-27 01:15:59', '2026-08-27 01:15:59'),
(61, 'BK-2026-147267', 2, 7, NULL, NULL, 1, 'admin', 1, '50000.00', '0.00', '0.00', NULL, '0.0000', '40000.00', '40000.00', '10000.00', '50000.00', NULL, NULL, NULL, NULL, 'pending', 'unpaid', '2026-08-28 01:34:42', NULL, NULL, NULL, NULL, '2026-08-27 15:04:43', '2026-08-27 15:04:43'),
(62, 'BK-2026-321289', 2, 7, 9, NULL, 13, 'website', 1, '50000.00', '0.00', '0.00', NULL, '0.0000', '40000.00', '40000.00', '10000.00', '50000.00', '0.00', NULL, '{\"enabled\":0,\"tax_rate\":null,\"tax_label_ar\":null,\"subtotal\":\"50000.00\",\"tax_amount\":\"0.00\",\"total\":\"50000.00\"}', NULL, 'pending', 'unpaid', '2026-08-28 05:02:29', NULL, NULL, NULL, NULL, '2026-08-27 18:32:29', '2026-08-27 18:32:29');

-- --------------------------------------------------------

--
-- بنية الجدول `booking_passengers`
--

CREATE TABLE `booking_passengers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` bigint(20) UNSIGNED NOT NULL,
  `passenger_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `booking_passengers`
--

INSERT INTO `booking_passengers` (`id`, `booking_id`, `passenger_id`, `created_at`) VALUES
(1, 1, 1, '2026-08-26 22:29:56'),
(4, 5, 4, '2026-08-26 22:18:09'),
(5, 31, 5, '2026-08-26 23:11:51'),
(6, 35, 6, '2026-08-27 01:14:39'),
(7, 36, 7, '2026-08-27 01:14:39'),
(8, 38, 8, '2026-08-27 01:15:23'),
(9, 39, 9, '2026-08-27 01:15:23'),
(10, 40, 10, '2026-08-27 01:15:23'),
(11, 41, 11, '2026-08-27 01:15:59'),
(12, 42, 12, '2026-08-27 01:15:59'),
(13, 43, 13, '2026-08-27 01:15:59'),
(24, 61, 24, '2026-08-27 15:04:43'),
(25, 62, 25, '2026-08-27 18:32:29');

-- --------------------------------------------------------

--
-- بنية الجدول `booking_seats`
--

CREATE TABLE `booking_seats` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` bigint(20) UNSIGNED NOT NULL,
  `booking_passenger_id` bigint(20) UNSIGNED NOT NULL,
  `bus_seat_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `booking_seats`
--

INSERT INTO `booking_seats` (`id`, `booking_id`, `booking_passenger_id`, `bus_seat_id`, `created_at`) VALUES
(1, 1, 1, 32, '2026-08-26 22:29:56'),
(4, 5, 4, 33, '2026-08-26 22:18:09'),
(5, 31, 5, 32, '2026-08-26 23:11:51'),
(6, 35, 6, 1, '2026-08-27 01:14:39'),
(7, 36, 7, 2, '2026-08-27 01:14:39'),
(8, 38, 8, 3, '2026-08-27 01:15:23'),
(9, 39, 9, 4, '2026-08-27 01:15:23'),
(10, 40, 10, 5, '2026-08-27 01:15:23'),
(11, 41, 11, 6, '2026-08-27 01:15:59'),
(12, 42, 12, 7, '2026-08-27 01:15:59'),
(13, 43, 13, 8, '2026-08-27 01:15:59'),
(24, 61, 24, 60, '2026-08-27 15:04:43'),
(25, 62, 25, 32, '2026-08-27 18:32:29');

-- --------------------------------------------------------

--
-- بنية الجدول `booking_segments`
--

CREATE TABLE `booking_segments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` bigint(20) UNSIGNED NOT NULL,
  `route_segment_id` bigint(20) UNSIGNED NOT NULL,
  `origin_stop_order` smallint(5) UNSIGNED NOT NULL,
  `destination_stop_order` smallint(5) UNSIGNED NOT NULL,
  `origin_name_ar` varchar(180) NOT NULL,
  `destination_name_ar` varchar(180) NOT NULL,
  `company_unit_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `unit_amount` decimal(14,2) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `booking_segments`
--

INSERT INTO `booking_segments` (`id`, `booking_id`, `route_segment_id`, `origin_stop_order`, `destination_stop_order`, `origin_name_ar`, `destination_name_ar`, `company_unit_amount`, `unit_amount`, `created_at`) VALUES
(1, 1, 3, 2, 3, 'محطة معبر', 'محطة جده', '40000.00', '45000.00', '2026-08-26 22:29:56'),
(5, 5, 3, 2, 3, 'محطة معبر', 'محطة جده', '40000.00', '50000.00', '2026-08-26 22:18:09'),
(31, 31, 2, 1, 3, 'محطة صنعاء المركزية', 'محطة جده', '40000.00', '60000.00', '2026-08-26 23:11:51'),
(35, 35, 1, 1, 2, 'محطة صنعاء المركزية', 'محطة تعز الرئيسية', '15000.00', '20000.00', '2026-08-27 01:14:39'),
(36, 36, 1, 1, 2, 'محطة صنعاء المركزية', 'محطة تعز الرئيسية', '15000.00', '20000.00', '2026-08-27 01:14:39'),
(38, 38, 1, 1, 2, 'محطة صنعاء المركزية', 'محطة تعز الرئيسية', '15000.00', '20000.00', '2026-08-27 01:15:23'),
(39, 39, 1, 1, 2, 'محطة صنعاء المركزية', 'محطة تعز الرئيسية', '15000.00', '20000.00', '2026-08-27 01:15:23'),
(40, 40, 1, 1, 2, 'محطة صنعاء المركزية', 'محطة تعز الرئيسية', '15000.00', '20000.00', '2026-08-27 01:15:23'),
(41, 41, 1, 1, 2, 'محطة صنعاء المركزية', 'محطة تعز الرئيسية', '15000.00', '20000.00', '2026-08-27 01:15:59'),
(42, 42, 1, 1, 2, 'محطة صنعاء المركزية', 'محطة تعز الرئيسية', '15000.00', '20000.00', '2026-08-27 01:15:59'),
(43, 43, 1, 1, 2, 'محطة صنعاء المركزية', 'محطة تعز الرئيسية', '15000.00', '20000.00', '2026-08-27 01:15:59'),
(61, 61, 2, 1, 3, 'محطة صنعاء المركزية', 'محطة جده', '40000.00', '50000.00', '2026-08-27 15:04:43'),
(62, 62, 2, 1, 3, 'محطة صنعاء المركزية', 'محطة جده', '40000.00', '50000.00', '2026-08-27 18:32:29');

-- --------------------------------------------------------

--
-- بنية الجدول `buses`
--

CREATE TABLE `buses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `name_ar` varchar(160) NOT NULL,
  `bus_number` varchar(64) NOT NULL,
  `plate_number` varchar(64) NOT NULL,
  `bus_type` varchar(100) DEFAULT NULL,
  `interior_image_path` varchar(500) DEFAULT NULL,
  `exterior_image_path` varchar(500) DEFAULT NULL,
  `model_year` smallint(5) UNSIGNED DEFAULT NULL,
  `seat_count` smallint(5) UNSIGNED NOT NULL,
  `status` enum('active','maintenance','inactive') NOT NULL DEFAULT 'active',
  `is_virtual` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `buses`
--

INSERT INTO `buses` (`id`, `company_id`, `name_ar`, `bus_number`, `plate_number`, `bus_type`, `interior_image_path`, `exterior_image_path`, `model_year`, `seat_count`, `status`, `is_virtual`, `created_at`, `updated_at`) VALUES
(1, 1, 'باص النور السياحي', 'NOOR-20', 'يمن-20-001', 'VIP', 'uploads/companies/noor/bus-interior.png', 'uploads/companies/noor/bus-exterior.png', 2024, 20, 'active', 0, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(2, 2, 'مخزون مقاعد الوسيط', 'BROKER-2', 'BROKER-2', 'broker_seat_pool', NULL, NULL, NULL, 40, 'active', 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(3, 1, 'مخزون مقاعد الوسيط', 'BROKER-1', 'BROKER-1', 'broker_seat_pool', NULL, NULL, NULL, 2, 'active', 1, '2026-08-26 21:44:42', '2026-08-26 21:44:42');

-- --------------------------------------------------------

--
-- بنية الجدول `bus_seats`
--

CREATE TABLE `bus_seats` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `bus_id` bigint(20) UNSIGNED NOT NULL,
  `seat_code` varchar(16) NOT NULL,
  `seat_row` smallint(5) UNSIGNED NOT NULL,
  `column_code` varchar(8) NOT NULL,
  `seat_type` enum('regular','vip','female_only','disabled') NOT NULL DEFAULT 'regular',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `bus_seats`
--

INSERT INTO `bus_seats` (`id`, `bus_id`, `seat_code`, `seat_row`, `column_code`, `seat_type`, `is_active`, `created_at`) VALUES
(1, 1, 'A1', 1, 'A', 'regular', 1, '2026-08-26 19:36:29'),
(2, 1, 'B1', 1, 'B', 'regular', 1, '2026-08-26 19:36:29'),
(3, 1, 'C1', 1, 'C', 'regular', 1, '2026-08-26 19:36:29'),
(4, 1, 'D1', 1, 'D', 'regular', 1, '2026-08-26 19:36:29'),
(5, 1, 'A2', 2, 'A', 'regular', 1, '2026-08-26 19:36:29'),
(6, 1, 'B2', 2, 'B', 'regular', 1, '2026-08-26 19:36:29'),
(7, 1, 'C2', 2, 'C', 'regular', 1, '2026-08-26 19:36:29'),
(8, 1, 'D2', 2, 'D', 'regular', 1, '2026-08-26 19:36:29'),
(9, 1, 'A3', 3, 'A', 'regular', 1, '2026-08-26 19:36:29'),
(10, 1, 'B3', 3, 'B', 'regular', 1, '2026-08-26 19:36:29'),
(11, 1, 'C3', 3, 'C', 'regular', 1, '2026-08-26 19:36:29'),
(12, 1, 'D3', 3, 'D', 'regular', 1, '2026-08-26 19:36:29'),
(13, 1, 'A4', 4, 'A', 'regular', 1, '2026-08-26 19:36:29'),
(14, 1, 'B4', 4, 'B', 'regular', 1, '2026-08-26 19:36:29'),
(15, 1, 'C4', 4, 'C', 'regular', 1, '2026-08-26 19:36:29'),
(16, 1, 'D4', 4, 'D', 'regular', 1, '2026-08-26 19:36:29'),
(17, 1, 'A5', 5, 'A', 'regular', 1, '2026-08-26 19:36:29'),
(18, 1, 'B5', 5, 'B', 'regular', 1, '2026-08-26 19:36:29'),
(19, 1, 'C5', 5, 'C', 'regular', 1, '2026-08-26 19:36:29'),
(20, 1, 'D5', 5, 'D', 'regular', 1, '2026-08-26 19:36:29'),
(32, 2, 'V001', 1, 'A', 'regular', 1, '2026-08-26 22:04:31'),
(33, 2, 'V002', 1, 'B', 'regular', 1, '2026-08-26 22:04:31'),
(34, 2, 'V003', 1, 'C', 'regular', 1, '2026-08-26 22:04:31'),
(35, 2, 'V004', 1, 'D', 'regular', 1, '2026-08-26 22:04:31'),
(36, 2, 'V005', 2, 'A', 'regular', 1, '2026-08-26 22:04:31'),
(37, 2, 'V006', 2, 'B', 'regular', 1, '2026-08-26 22:04:31'),
(38, 2, 'V007', 2, 'C', 'regular', 1, '2026-08-26 22:04:31'),
(39, 2, 'V008', 2, 'D', 'regular', 1, '2026-08-26 22:04:31'),
(40, 2, 'V009', 3, 'A', 'regular', 1, '2026-08-26 22:04:31'),
(41, 2, 'V010', 3, 'B', 'regular', 1, '2026-08-26 22:04:31'),
(42, 2, 'V011', 3, 'C', 'regular', 1, '2026-08-26 22:04:31'),
(43, 2, 'V012', 3, 'D', 'regular', 1, '2026-08-26 22:04:31'),
(44, 2, 'V013', 4, 'A', 'regular', 1, '2026-08-26 22:04:31'),
(45, 2, 'V014', 4, 'B', 'regular', 1, '2026-08-26 22:04:31'),
(46, 2, 'V015', 4, 'C', 'regular', 1, '2026-08-26 22:04:31'),
(47, 2, 'V016', 4, 'D', 'regular', 1, '2026-08-26 22:04:31'),
(48, 2, 'V017', 5, 'A', 'regular', 1, '2026-08-26 22:04:31'),
(49, 2, 'V018', 5, 'B', 'regular', 1, '2026-08-26 22:04:31'),
(50, 2, 'V019', 5, 'C', 'regular', 1, '2026-08-26 22:04:31'),
(51, 2, 'V020', 5, 'D', 'regular', 1, '2026-08-26 22:04:31'),
(52, 2, 'V021', 6, 'A', 'regular', 1, '2026-08-26 22:04:31'),
(53, 2, 'V022', 6, 'B', 'regular', 1, '2026-08-26 22:04:31'),
(54, 2, 'V023', 6, 'C', 'regular', 1, '2026-08-26 22:04:31'),
(55, 2, 'V024', 6, 'D', 'regular', 1, '2026-08-26 22:04:31'),
(56, 2, 'V025', 7, 'A', 'regular', 1, '2026-08-26 22:04:31'),
(57, 2, 'V026', 7, 'B', 'regular', 1, '2026-08-26 22:04:31'),
(58, 2, 'V027', 7, 'C', 'regular', 1, '2026-08-26 22:04:31'),
(59, 2, 'V028', 7, 'D', 'regular', 1, '2026-08-26 22:04:31'),
(60, 2, 'V029', 8, 'A', 'regular', 1, '2026-08-26 22:04:31'),
(61, 2, 'V030', 8, 'B', 'regular', 1, '2026-08-26 22:04:31'),
(62, 2, 'V031', 8, 'C', 'regular', 1, '2026-08-26 22:04:31'),
(63, 2, 'V032', 8, 'D', 'regular', 1, '2026-08-26 22:04:31'),
(64, 2, 'V033', 9, 'A', 'regular', 1, '2026-08-26 22:04:31'),
(65, 2, 'V034', 9, 'B', 'regular', 1, '2026-08-26 22:04:31'),
(66, 2, 'V035', 9, 'C', 'regular', 1, '2026-08-26 22:04:31'),
(67, 2, 'V036', 9, 'D', 'regular', 1, '2026-08-26 22:04:31'),
(68, 2, 'V037', 10, 'A', 'regular', 1, '2026-08-26 22:04:31'),
(69, 2, 'V038', 10, 'B', 'regular', 1, '2026-08-26 22:04:31'),
(70, 2, 'V039', 10, 'C', 'regular', 1, '2026-08-26 22:04:31'),
(71, 2, 'V040', 10, 'D', 'regular', 1, '2026-08-26 22:04:31'),
(72, 3, 'V001', 1, 'A', 'regular', 1, '2026-08-26 21:44:42'),
(73, 3, 'V002', 1, 'B', 'regular', 1, '2026-08-26 21:44:42');

-- --------------------------------------------------------

--
-- بنية الجدول `cities`
--

CREATE TABLE `cities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country_id` bigint(20) UNSIGNED NOT NULL,
  `name_ar` varchar(140) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `cities`
--

INSERT INTO `cities` (`id`, `country_id`, `name_ar`, `is_active`, `created_at`) VALUES
(1, 1, 'صنعاء', 1, '2026-08-26 19:36:29'),
(2, 1, 'تعز', 1, '2026-08-26 19:36:29'),
(3, 2, 'جده', 1, '2026-08-26 21:05:57'),
(4, 1, 'معبر', 1, '2026-08-26 21:23:12'),
(5, 1, 'ذمار', 1, '2026-08-26 21:23:23'),
(6, 1, 'اب', 1, '2026-08-26 21:23:34'),
(7, 2, 'الرياض', 1, '2026-08-26 21:39:49'),
(8, 4, 'مدينة اختبار محدثة', 1, '2026-08-26 21:40:09');

-- --------------------------------------------------------

--
-- بنية الجدول `companies`
--

CREATE TABLE `companies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `legal_name` varchar(180) NOT NULL,
  `trade_name` varchar(180) NOT NULL,
  `logo_path` varchar(500) DEFAULT NULL,
  `cover_image_path` varchar(500) DEFAULT NULL,
  `country_id` bigint(20) UNSIGNED NOT NULL,
  `city_id` bigint(20) UNSIGNED DEFAULT NULL,
  `address` varchar(500) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `phone` varchar(32) DEFAULT NULL,
  `email` varchar(190) DEFAULT NULL,
  `base_currency_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('active','suspended') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `companies`
--

INSERT INTO `companies` (`id`, `legal_name`, `trade_name`, `logo_path`, `cover_image_path`, `country_id`, `city_id`, `address`, `latitude`, `longitude`, `phone`, `email`, `base_currency_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'شركة النور اليمنية للنقل والسياحة', 'شركة النور للنقل', 'uploads/companies/noor/logo.png', 'uploads/companies/noor/cover.png', 1, 1, 'صنعاء، الجمهورية اليمنية', NULL, NULL, '+967 1 234 567', 'support@noor-transport.local', 1, 'active', '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(2, 'شركة المصتدر', 'شركة المتصدار', 'uploads/companies/2/logo.png', 'uploads/companies/2/cover.jpg', 1, 1, NULL, NULL, NULL, NULL, NULL, 1, 'active', '2026-08-26 20:24:10', '2026-08-26 20:36:50');

-- --------------------------------------------------------

--
-- بنية الجدول `company_financial_settings`
--

CREATE TABLE `company_financial_settings` (
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `settlement_cycle_days` smallint(5) UNSIGNED NOT NULL DEFAULT 7,
  `payment_due_days` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `credit_limit_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `allow_agent_credit` tinyint(1) NOT NULL DEFAULT 0,
  `notes_ar` varchar(500) DEFAULT NULL,
  `updated_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `company_images`
--

CREATE TABLE `company_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `image_path` varchar(500) NOT NULL,
  `image_order` tinyint(3) UNSIGNED NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `company_images`
--

INSERT INTO `company_images` (`id`, `company_id`, `image_path`, `image_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'uploads/companies/noor/gallery-1.png', 1, 'active', '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(2, 1, 'uploads/companies/noor/gallery-2.png', 2, 'active', '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(3, 2, 'uploads/companies/2/gallery/image-1.jpg', 1, 'active', '2026-08-26 20:36:50', '2026-08-26 20:36:50'),
(4, 2, 'uploads/companies/2/gallery/image-2.jpg', 2, 'active', '2026-08-26 20:36:51', '2026-08-26 20:36:51'),
(5, 2, 'uploads/companies/2/gallery/image-3.jpg', 3, 'active', '2026-08-26 20:36:52', '2026-08-26 20:36:52'),
(6, 2, 'uploads/companies/2/gallery/image-4.jpg', 4, 'active', '2026-08-26 20:36:53', '2026-08-26 20:36:53'),
(7, 2, 'uploads/companies/2/gallery/image-5.jpg', 5, 'active', '2026-08-26 20:36:53', '2026-08-26 20:36:53'),
(8, 2, 'uploads/companies/2/gallery/image-6.jpg', 6, 'active', '2026-08-26 20:36:54', '2026-08-26 20:36:54');

-- --------------------------------------------------------

--
-- بنية الجدول `company_settlements`
--

CREATE TABLE `company_settlements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `agent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `total_sales` decimal(14,2) NOT NULL DEFAULT 0.00,
  `total_commissions` decimal(14,2) NOT NULL DEFAULT 0.00,
  `total_paid` decimal(14,2) NOT NULL DEFAULT 0.00,
  `outstanding_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `settled_at` datetime DEFAULT NULL,
  `status` enum('draft','settled','cancelled') NOT NULL DEFAULT 'draft',
  `created_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `company_users`
--

CREATE TABLE `company_users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `employee_code` varchar(64) DEFAULT NULL,
  `status` enum('active','suspended') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `contact_channels`
--

CREATE TABLE `contact_channels` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(40) NOT NULL,
  `title_ar` varchar(160) NOT NULL,
  `value` varchar(500) NOT NULL,
  `description_ar` varchar(500) DEFAULT NULL,
  `icon` varchar(80) DEFAULT NULL,
  `sort_order` smallint(6) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `contact_channels`
--

INSERT INTO `contact_channels` (`id`, `type`, `title_ar`, `value`, `description_ar`, `icon`, `sort_order`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'phone', 'الهاتف', '+967 1 234 567', 'الدعم والحجوزات من 08:00 إلى 20:00', 'bi-telephone', 1, 'active', NULL, NULL, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(2, 'whatsapp', 'واتساب', '+967 777 123 456', 'رسائل سريعة لخدمة العملاء', 'bi-whatsapp', 2, 'active', NULL, NULL, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(3, 'email', 'البريد الإلكتروني', 'support@rihla.local', 'نستقبل استفساراتكم وطلبات الدعم', 'bi-envelope', 3, 'active', NULL, NULL, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(4, 'location', 'موقع المكتب', 'صنعاء، الجمهورية اليمنية', 'مكتب خدمة العملاء الرئيسي', 'bi-geo-alt', 4, 'inactive', NULL, NULL, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(5, 'hours', 'ساعات العمل', 'يوميًا 08:00 — 20:00', 'عدا العطلات الرسمية', 'bi-clock', 5, 'active', NULL, NULL, '2026-08-26 19:36:29', '2026-08-26 19:36:29');

-- --------------------------------------------------------

--
-- بنية الجدول `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `phone` varchar(40) NOT NULL,
  `email` varchar(190) NOT NULL,
  `subject` varchar(180) NOT NULL,
  `message` text NOT NULL,
  `status` enum('new','in_progress','resolved','failed','cancelled') NOT NULL DEFAULT 'new',
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `countries`
--

CREATE TABLE `countries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` char(2) NOT NULL,
  `name_ar` varchar(120) NOT NULL,
  `phone_code` varchar(10) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `countries`
--

INSERT INTO `countries` (`id`, `code`, `name_ar`, `phone_code`, `is_active`, `created_at`) VALUES
(1, 'YE', 'اليمن', '+967', 1, '2026-08-26 19:36:29'),
(2, 'SR', 'السعودي', '+966', 1, '2026-08-26 20:43:09'),
(3, 'JJ', 'الامارت', '+965', 1, '2026-08-26 20:49:01'),
(4, 'ZZ', 'دولة اختبار نهائية', '+999', 1, '2026-08-26 21:31:00');

-- --------------------------------------------------------

--
-- بنية الجدول `currencies`
--

CREATE TABLE `currencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` char(3) NOT NULL,
  `name_ar` varchar(120) NOT NULL,
  `symbol_ar` varchar(16) NOT NULL,
  `decimal_places` tinyint(3) UNSIGNED NOT NULL DEFAULT 2,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `currencies`
--

INSERT INTO `currencies` (`id`, `code`, `name_ar`, `symbol_ar`, `decimal_places`, `is_default`, `is_active`, `created_at`) VALUES
(1, 'YER', 'الريال اليمني', 'ر.ي', 0, 1, 1, '2026-08-26 19:36:29'),
(2, 'TST', 'عملة اختبار محدثة', 'ت', 2, 0, 1, '2026-08-26 21:46:03');

-- --------------------------------------------------------

--
-- بنية الجدول `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `country_id` bigint(20) UNSIGNED NOT NULL,
  `city_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `customers`
--

INSERT INTO `customers` (`id`, `user_id`, `country_id`, `city_id`, `created_at`) VALUES
(1, 2, 1, 2, '2026-08-26 19:59:26'),
(2, 3, 1, 1, '2026-08-26 20:38:35'),
(3, 4, 1, 1, '2026-08-26 21:24:23'),
(4, 5, 1, 1, '2026-08-26 22:25:28'),
(5, 6, 1, 1, '2026-08-26 22:30:00'),
(6, 9, 1, 1, '2026-08-26 22:15:48'),
(8, 11, 1, 1, '2026-08-26 23:10:33'),
(9, 13, 1, 1, '2026-08-27 18:28:21');

-- --------------------------------------------------------

--
-- بنية الجدول `exchange_rates`
--

CREATE TABLE `exchange_rates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `base_currency_id` bigint(20) UNSIGNED NOT NULL,
  `quote_currency_id` bigint(20) UNSIGNED NOT NULL,
  `rate` decimal(18,8) NOT NULL,
  `effective_at` datetime NOT NULL,
  `expires_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `exchange_rates`
--

INSERT INTO `exchange_rates` (`id`, `base_currency_id`, `quote_currency_id`, `rate`, `effective_at`, `expires_at`, `is_active`, `created_by`, `created_at`) VALUES
(1, 1, 2, '250.00000000', '2026-08-26 18:46:03', NULL, 1, 1, '2026-08-26 21:46:03');

-- --------------------------------------------------------

--
-- بنية الجدول `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `category_ar` varchar(160) NOT NULL,
  `description_ar` varchar(500) DEFAULT NULL,
  `expense_date` date NOT NULL,
  `recorded_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `languages`
--

CREATE TABLE `languages` (
  `id` smallint(5) UNSIGNED NOT NULL,
  `name_ar` varchar(120) NOT NULL,
  `name_native` varchar(120) NOT NULL,
  `code` varchar(16) NOT NULL,
  `direction` enum('rtl','ltr') NOT NULL DEFAULT 'ltr',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `languages`
--

INSERT INTO `languages` (`id`, `name_ar`, `name_native`, `code`, `direction`, `is_active`, `is_default`, `created_at`, `updated_at`) VALUES
(1, 'العربية', 'العربية', 'ar', 'rtl', 1, 1, '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(2, 'الإنجليزية', 'English', 'en', 'ltr', 1, 0, '2026-08-27 23:10:12', '2026-08-27 23:10:12');

-- --------------------------------------------------------

--
-- بنية الجدول `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(190) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `was_successful` tinyint(1) NOT NULL DEFAULT 0,
  `attempted_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `login_attempts`
--

INSERT INTO `login_attempts` (`id`, `email`, `ip_address`, `was_successful`, `attempted_at`) VALUES
(7, 'محمد', '127.0.0.1', 1, '2026-08-26 19:54:41'),
(8, 'محمد', '::1', 1, '2026-08-26 19:58:09'),
(9, 'محمد', '::1', 1, '2026-08-26 19:58:23'),
(10, 'محمد', '192.168.0.48', 1, '2026-08-26 20:33:50'),
(11, 'محمد', '::1', 1, '2026-08-26 20:37:13'),
(12, 'محمد', '::1', 1, '2026-08-26 20:41:44'),
(13, 'محمد', '::1', 1, '2026-08-26 20:45:03'),
(14, 'محمد', '::1', 1, '2026-08-26 20:49:40'),
(15, 'محمد', '::1', 1, '2026-08-26 21:30:40'),
(16, 'محمد', '::1', 1, '2026-08-26 21:38:04'),
(17, 'محمد', '192.168.0.48', 1, '2026-08-26 22:24:40'),
(18, 'e2e.customer.2018192@example.com', '::1', 0, '2026-08-26 22:26:21'),
(19, 'e2e.customer.2018192@example.com', '::1', 1, '2026-08-26 22:26:22'),
(20, 'محمد', '::1', 1, '2026-08-26 22:26:57'),
(21, 'e2e.customer.2018192@example.com', '::1', 1, '2026-08-26 22:30:34'),
(22, 'e2e.customer.2018192@example.com', '::1', 0, '2026-08-26 22:31:48'),
(23, 'محمد', '10.158.235.1', 1, '2026-08-26 20:40:27'),
(24, 'محمد', '10.158.235.1', 1, '2026-08-26 20:49:37'),
(25, 'محمد', '10.16.114.1', 1, '2026-08-26 21:27:36'),
(26, 'محمد', '127.0.0.1', 1, '2026-08-26 22:28:26'),
(27, 'محمد', '127.0.0.1', 1, '2026-08-26 22:53:10'),
(28, 'الغزالي', '10.16.114.1', 1, '2026-08-27 00:23:27'),
(29, 'محمد', '185.97.92.116', 1, '2026-08-27 08:53:33'),
(30, 'محمد', '196.188.224.101', 1, '2026-08-27 09:28:28'),
(31, 'محمد', '31.31.191.242', 0, '2026-08-27 09:37:44'),
(32, 'محمد', '31.31.191.242', 0, '2026-08-27 09:37:45'),
(33, 'محمد', '31.31.191.242', 1, '2026-08-27 09:37:56'),
(34, 'محمد', '185.80.143.163', 1, '2026-08-27 14:50:52'),
(35, 'محمد', '185.80.143.183', 1, '2026-08-27 18:35:46');

-- --------------------------------------------------------

--
-- بنية الجدول `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` varchar(64) NOT NULL,
  `title_ar` varchar(180) NOT NULL,
  `body_ar` varchar(500) NOT NULL,
  `reference_type` varchar(64) DEFAULT NULL,
  `reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `company_id`, `type`, `title_ar`, `body_ar`, `reference_type`, `reference_id`, `read_at`, `created_at`) VALUES
(1, 5, 2, 'booking_created', 'تم إرسال طلب الحجز', 'تم إنشاء طلب الحجز رقم BK-2026-001171 وهو بانتظار تأكيد الإدارة.', 'booking', 1, NULL, '2026-08-26 22:29:56'),
(2, 1, 2, 'new_booking', 'حجز جديد يحتاج المراجعة', 'وصل طلب حجز جديد رقم BK-2026-001171 ويحتاج إلى المراجعة والتأكيد.', 'booking', 1, '2026-08-26 22:38:46', '2026-08-26 22:29:56'),
(7, 9, 2, 'booking_created', 'تم إرسال طلب الحجز', 'تم إنشاء طلب الحجز رقم BK-2026-860382 وهو بانتظار تأكيد الإدارة.', 'booking', 5, '2026-08-26 22:54:53', '2026-08-26 22:18:09'),
(8, 1, 2, 'new_booking', 'حجز جديد يحتاج المراجعة', 'وصل طلب حجز جديد رقم BK-2026-860382 ويحتاج إلى المراجعة والتأكيد.', 'booking', 5, '2026-08-26 22:33:39', '2026-08-26 22:18:09'),
(9, 9, 2, 'ticket_issued', 'تم إصدار التذاكر', 'تم إصدار تذاكر الحجز رقم BK-2026-860382 وهي جاهزة للعرض.', 'booking', 5, '2026-08-26 22:54:53', '2026-08-26 22:20:53'),
(10, 9, 2, 'booking_confirmed', 'تم تأكيد الحجز', 'تم تأكيد حجزك رقم BK-2026-860382 وإصدار التذاكر.', 'booking', 5, '2026-08-26 22:54:53', '2026-08-26 22:20:53'),
(14, 5, 2, 'booking_expired', 'انتهت مهلة الحجز', 'انتهت مهلة تأكيد الطلب وتم تحرير المقاعد المختارة.', 'booking', 1, NULL, '2026-08-26 23:02:34'),
(15, 11, 2, 'booking_created', 'تم إرسال طلب الحجز', 'تم إنشاء طلب الحجز رقم BK-2026-761472 للعميل محمد محمد حسين الغزالي، والحالة: قيد الانتظار.', 'booking', 31, '2026-08-26 23:12:02', '2026-08-26 23:11:51'),
(16, 1, 2, 'new_booking', 'حجز جديد — محمد محمد حسين الغزالي', 'العميل: محمد محمد حسين الغزالي · رقم الحجز: BK-2026-761472 · الحالة: قيد الانتظار. افتح التفاصيل للمراجعة والتأكيد.', 'booking', 31, '2026-08-27 01:08:44', '2026-08-26 23:11:51'),
(17, 11, 2, 'ticket_issued', 'تم إصدار التذاكر', 'تم إصدار تذاكر الحجز رقم BK-2026-761472 وهي جاهزة للعرض.', 'booking', 31, '2026-08-26 23:12:56', '2026-08-26 23:12:33'),
(18, 11, 2, 'booking_confirmed', 'تم تأكيد الحجز', 'تم تأكيد حجزك رقم BK-2026-761472 وإصدار التذاكر.', 'booking', 31, '2026-08-26 23:12:56', '2026-08-26 23:12:33'),
(19, 12, 1, 'wallet_top_up', 'تمت إضافة رصيد إلى الحساب', 'تمت إضافة رصيد إلى محفظتك. السبب: تحويل', 'agent_wallet', 4, NULL, '2026-08-27 00:40:40'),
(20, 12, 1, 'wallet_top_up', 'تمت إضافة رصيد إلى الحساب', 'تمت إضافة رصيد إلى محفظتك. السبب: تحويل', 'agent_wallet', 4, NULL, '2026-08-27 00:40:41'),
(21, 1, 1, 'booking_created', 'تم إرسال طلب الحجز', 'تم إنشاء طلب الحجز رقم BK-2026-754122 للعميل عميل غير مسمى، والحالة: قيد الانتظار.', 'booking', 35, '2026-08-27 15:52:15', '2026-08-27 01:14:39'),
(22, 1, 1, 'booking_created', 'تم إرسال طلب الحجز', 'تم إنشاء طلب الحجز رقم BK-2026-257818 للعميل عميل غير مسمى، والحالة: قيد الانتظار.', 'booking', 36, '2026-08-27 15:52:15', '2026-08-27 01:14:39'),
(23, 1, 1, 'booking_created', 'تم إرسال طلب الحجز', 'تم إنشاء طلب الحجز رقم BK-2026-112062 للعميل عميل غير مسمى، والحالة: قيد الانتظار.', 'booking', 38, '2026-08-27 15:52:15', '2026-08-27 01:15:23'),
(24, 1, 1, 'booking_created', 'تم إرسال طلب الحجز', 'تم إنشاء طلب الحجز رقم BK-2026-091397 للعميل عميل غير مسمى، والحالة: قيد الانتظار.', 'booking', 39, '2026-08-27 15:52:15', '2026-08-27 01:15:23'),
(25, 12, 1, 'booking_created', 'تم إرسال طلب الحجز', 'تم إنشاء طلب الحجز رقم BK-2026-677629 للعميل عميل غير مسمى، والحالة: قيد الانتظار.', 'booking', 40, NULL, '2026-08-27 01:15:23'),
(26, 1, 1, 'new_booking', 'حجز جديد — عميل غير مسمى', 'العميل: عميل غير مسمى · رقم الحجز: BK-2026-677629 · الحالة: قيد الانتظار. افتح التفاصيل للمراجعة والتأكيد.', 'booking', 40, '2026-08-27 01:17:24', '2026-08-27 01:15:23'),
(27, 12, 1, 'wallet_updated', 'تم تحديث الحساب المالي', 'تم خصم قيمة الحجز رقم BK-2026-677629 من حسابك.', 'booking', 40, NULL, '2026-08-27 01:15:23'),
(28, 12, 1, 'payment_received', 'تم تأكيد استلام الدفع', 'تم تأكيد استلام دفعة الحجز رقم BK-2026-677629.', 'booking', 40, NULL, '2026-08-27 01:15:23'),
(29, 12, 1, 'ticket_issued', 'تم إصدار التذاكر', 'تم إصدار تذاكر الحجز رقم BK-2026-677629 وهي جاهزة للعرض.', 'booking', 40, NULL, '2026-08-27 01:15:23'),
(30, 12, 1, 'booking_confirmed', 'تم تأكيد الحجز', 'تم تأكيد حجزك رقم BK-2026-677629 وإصدار التذاكر.', 'booking', 40, NULL, '2026-08-27 01:15:23'),
(61, 1, 2, 'booking_created', 'تم إرسال طلب الحجز', 'تم إنشاء طلب الحجز رقم BK-2026-348089 للعميل عميل غير مسمى، والحالة: قيد الانتظار.', 'booking', 56, '2026-08-27 15:52:15', '2026-08-27 02:25:50'),
(62, 1, 2, 'booking_created', 'تم إرسال طلب الحجز', 'تم إنشاء طلب الحجز رقم BK-2026-457848 للعميل عميل غير مسمى، والحالة: قيد الانتظار.', 'booking', 57, '2026-08-27 15:52:15', '2026-08-27 02:28:39'),
(63, 9, 2, 'trip_status_changed', 'تغيرت حالة الرحلة', 'تم تحديث حالة رحلتك إلى: منتهية.', 'booking', 5, NULL, '2026-08-27 15:00:42'),
(64, 11, 2, 'trip_status_changed', 'تغيرت حالة الرحلة', 'تم تحديث حالة رحلتك إلى: منتهية.', 'booking', 31, NULL, '2026-08-27 15:00:42'),
(65, 1, 2, 'booking_created', 'تم إرسال طلب الحجز', 'تم إنشاء طلب الحجز رقم BK-2026-147267 للعميل عميل غير مسمى، والحالة: قيد الانتظار.', 'booking', 61, '2026-08-27 15:52:14', '2026-08-27 15:04:43'),
(66, 1, NULL, 'new_customer', 'عميل جديد', 'تم إنشاء حساب العميل سارة اختبار ويحتاج إلى المتابعة من إدارة العملاء.', 'customer', 13, '2026-08-27 18:31:42', '2026-08-27 18:28:21'),
(67, 13, 2, 'booking_created', 'تم إرسال طلب الحجز', 'تم إنشاء طلب الحجز رقم BK-2026-321289 للعميل سارة اختبار، والحالة: قيد الانتظار.', 'booking', 62, '2026-08-27 18:33:45', '2026-08-27 18:32:29'),
(68, 1, 2, 'new_booking', 'حجز جديد — سارة اختبار', 'العميل: سارة اختبار · رقم الحجز: BK-2026-321289 · الحالة: قيد الانتظار. افتح التفاصيل للمراجعة والتأكيد.', 'booking', 62, NULL, '2026-08-27 18:32:29');

-- --------------------------------------------------------

--
-- بنية الجدول `otp_challenges`
--

CREATE TABLE `otp_challenges` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `challenge_id` char(64) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `purpose` enum('registration','login','phone_change','email_change','test') NOT NULL,
  `channel` enum('whatsapp','sms','email') NOT NULL,
  `destination` varchar(190) NOT NULL,
  `destination_hash` char(64) NOT NULL,
  `code_hash` char(64) NOT NULL,
  `status` enum('sent','verified','expired','failed','locked') NOT NULL DEFAULT 'sent',
  `attempts` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `send_count` smallint(5) UNSIGNED NOT NULL DEFAULT 1,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `last_sent_at` datetime NOT NULL DEFAULT current_timestamp(),
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `failure_reason` varchar(190) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `otp_provider_settings`
--

CREATE TABLE `otp_provider_settings` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `whatsapp_provider` varchar(80) DEFAULT NULL,
  `whatsapp_api_url` varchar(500) DEFAULT NULL,
  `whatsapp_api_token` text DEFAULT NULL,
  `whatsapp_phone_number_id` varchar(180) DEFAULT NULL,
  `whatsapp_template_name` varchar(180) DEFAULT NULL,
  `whatsapp_language` varchar(40) NOT NULL DEFAULT 'ar',
  `sms_provider` varchar(80) DEFAULT NULL,
  `sms_api_url` varchar(500) DEFAULT NULL,
  `sms_api_key` text DEFAULT NULL,
  `sms_sender_id` varchar(120) DEFAULT NULL,
  `smtp_host` varchar(255) DEFAULT NULL,
  `smtp_port` smallint(5) UNSIGNED NOT NULL DEFAULT 587,
  `smtp_username` varchar(255) DEFAULT NULL,
  `smtp_password` text DEFAULT NULL,
  `smtp_encryption` enum('none','tls','ssl') NOT NULL DEFAULT 'tls',
  `from_email` varchar(190) DEFAULT NULL,
  `from_name` varchar(180) DEFAULT NULL,
  `updated_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `otp_provider_settings`
--

INSERT INTO `otp_provider_settings` (`id`, `whatsapp_provider`, `whatsapp_api_url`, `whatsapp_api_token`, `whatsapp_phone_number_id`, `whatsapp_template_name`, `whatsapp_language`, `sms_provider`, `sms_api_url`, `sms_api_key`, `sms_sender_id`, `smtp_host`, `smtp_port`, `smtp_username`, `smtp_password`, `smtp_encryption`, `from_email`, `from_name`, `updated_by_user_id`, `updated_at`) VALUES
(1, NULL, NULL, NULL, NULL, NULL, 'ar', NULL, NULL, NULL, NULL, NULL, 587, NULL, NULL, 'tls', NULL, NULL, NULL, '2026-08-27 02:13:35');

-- --------------------------------------------------------

--
-- بنية الجدول `otp_registration_payloads`
--

CREATE TABLE `otp_registration_payloads` (
  `challenge_id` char(64) NOT NULL,
  `full_name` varchar(180) NOT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(32) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `country_id` bigint(20) UNSIGNED NOT NULL,
  `city_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `otp_settings`
--

CREATE TABLE `otp_settings` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT 0,
  `code_length` tinyint(3) UNSIGNED NOT NULL DEFAULT 6,
  `ttl_minutes` smallint(5) UNSIGNED NOT NULL DEFAULT 5,
  `resend_after_seconds` smallint(5) UNSIGNED NOT NULL DEFAULT 60,
  `max_attempts` tinyint(3) UNSIGNED NOT NULL DEFAULT 5,
  `max_sends_per_hour` tinyint(3) UNSIGNED NOT NULL DEFAULT 5,
  `max_sends_per_day` smallint(5) UNSIGNED NOT NULL DEFAULT 20,
  `whatsapp_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `sms_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `email_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `updated_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `otp_settings`
--

INSERT INTO `otp_settings` (`id`, `enabled`, `code_length`, `ttl_minutes`, `resend_after_seconds`, `max_attempts`, `max_sends_per_hour`, `max_sends_per_day`, `whatsapp_enabled`, `sms_enabled`, `email_enabled`, `updated_by_user_id`, `updated_at`) VALUES
(1, 0, 6, 5, 60, 5, 5, 20, 0, 0, 1, NULL, '2026-08-27 02:18:51');

-- --------------------------------------------------------

--
-- بنية الجدول `passengers`
--

CREATE TABLE `passengers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `full_name_ar` varchar(220) NOT NULL,
  `gender` enum('male','female') DEFAULT NULL,
  `phone_country_code` varchar(10) NOT NULL,
  `phone` varchar(32) NOT NULL,
  `passport_number` varchar(64) NOT NULL,
  `birth_date` date NOT NULL,
  `birth_place` varchar(180) NOT NULL,
  `passport_issue_date` date NOT NULL,
  `passport_issue_place` varchar(180) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `passengers`
--

INSERT INTO `passengers` (`id`, `customer_id`, `full_name_ar`, `gender`, `phone_country_code`, `phone`, `passport_number`, `birth_date`, `birth_place`, `passport_issue_date`, `passport_issue_place`, `created_at`, `updated_at`) VALUES
(1, 4, 'عميل اختبار دورة كاملة محدث', NULL, '+967', '7782018192', 'E2E2018192', '1990-01-01', 'صنعاء', '2020-01-01', 'صنعاء', '2026-08-26 22:29:56', '2026-08-26 22:29:56'),
(4, 6, 'اصيله محمد حسين الغزالي', 'female', '+967', '737987541', '92567360', '2026-08-27', 'معبر', '2026-08-27', 'عدن', '2026-08-26 22:18:09', '2026-08-26 22:18:09'),
(5, 8, 'صلاح', 'female', '+967', '770105284', '7382727', '2026-08-27', 'ذمار', '2026-08-27', 'عدن', '2026-08-26 23:11:51', '2026-08-26 23:11:51'),
(6, NULL, 'مسافر اختبار الدفع 1', 'male', '+967', '700000001', 'TESTPAY2608270414391', '1990-01-01', 'صنعاء', '2020-01-01', 'صنعاء', '2026-08-27 01:14:39', '2026-08-27 01:14:39'),
(7, NULL, 'مسافر اختبار الدفع 3', 'male', '+967', '700000003', 'TESTPAY2608270414393', '1990-01-01', 'صنعاء', '2020-01-01', 'صنعاء', '2026-08-27 01:14:39', '2026-08-27 01:14:39'),
(8, NULL, 'مسافر اختبار الدفع 1', 'male', '+967', '700000001', 'TESTPAY2608270415231', '1990-01-01', 'صنعاء', '2020-01-01', 'صنعاء', '2026-08-27 01:15:23', '2026-08-27 01:15:23'),
(9, NULL, 'مسافر اختبار الدفع 3', 'male', '+967', '700000003', 'TESTPAY2608270415233', '1990-01-01', 'صنعاء', '2020-01-01', 'صنعاء', '2026-08-27 01:15:23', '2026-08-27 01:15:23'),
(10, NULL, 'مسافر اختبار الدفع 5', 'male', '+967', '700000005', 'TESTPAY2608270415235', '1990-01-01', 'صنعاء', '2020-01-01', 'صنعاء', '2026-08-27 01:15:23', '2026-08-27 01:15:23'),
(11, NULL, 'مسافر اختبار الدفع 1', 'male', '+967', '700000001', 'TESTPAY2608270415591', '1990-01-01', 'صنعاء', '2020-01-01', 'صنعاء', '2026-08-27 01:15:59', '2026-08-27 01:15:59'),
(12, NULL, 'مسافر اختبار الدفع 3', 'male', '+967', '700000003', 'TESTPAY2608270415593', '1990-01-01', 'صنعاء', '2020-01-01', 'صنعاء', '2026-08-27 01:15:59', '2026-08-27 01:15:59'),
(13, NULL, 'مسافر اختبار الدفع 5', 'male', '+967', '700000005', 'TESTPAY2608270415595', '1990-01-01', 'صنعاء', '2020-01-01', 'صنعاء', '2026-08-27 01:15:59', '2026-08-27 01:15:59'),
(24, NULL, 'حجز تجريي', 'female', '+967', '738155861', '38052945', '2026-08-28', 'معبر', '2026-08-28', 'عدن', '2026-08-27 15:04:43', '2026-08-27 15:04:43'),
(25, 9, 'سارة اختبار', 'female', '+967', '777000002', 'YTTEST20260002', '1990-01-01', 'صنعاء', '2020-01-01', 'صنعاء', '2026-08-27 18:32:29', '2026-08-27 18:32:29');

-- --------------------------------------------------------

--
-- بنية الجدول `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` bigint(20) UNSIGNED NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `payment_method` enum('cash','bank_transfer','wallet','card','other') NOT NULL,
  `payment_channel` varchar(32) DEFAULT NULL,
  `bank_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('pending','completed','failed','refunded') NOT NULL DEFAULT 'pending',
  `reference_number` varchar(128) DEFAULT NULL,
  `receipt_image_path` varchar(500) DEFAULT NULL,
  `received_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `payments`
--

INSERT INTO `payments` (`id`, `booking_id`, `currency_id`, `amount`, `payment_method`, `payment_channel`, `bank_id`, `status`, `reference_number`, `receipt_image_path`, `received_by_user_id`, `created_at`) VALUES
(1, 35, 1, '20000.00', 'cash', 'company', NULL, 'completed', 'TEST-COMPANY', NULL, 1, '2026-08-27 01:14:39'),
(2, 36, 1, '20000.00', 'bank_transfer', 'bank_transfer', 2, 'completed', 'TEST-BANK_TRANSFER', NULL, 1, '2026-08-27 01:14:39'),
(3, 38, 1, '20000.00', 'cash', 'company', NULL, 'completed', 'TEST-COMPANY', NULL, 1, '2026-08-27 01:15:23'),
(4, 39, 1, '20000.00', 'bank_transfer', 'bank_transfer', 3, 'completed', 'TEST-BANK_TRANSFER', NULL, 1, '2026-08-27 01:15:23'),
(5, 40, 1, '20000.00', 'cash', 'agent', NULL, 'completed', 'TEST-AGENT', NULL, 1, '2026-08-27 01:15:23'),
(6, 41, 1, '20000.00', 'cash', 'company', NULL, 'completed', 'TEST-COMPANY', NULL, 1, '2026-08-27 01:15:59'),
(7, 42, 1, '20000.00', 'bank_transfer', 'bank_transfer', 4, 'completed', 'TEST-BANK_TRANSFER', NULL, 1, '2026-08-27 01:15:59'),
(8, 43, 1, '20000.00', 'cash', 'agent', NULL, 'completed', 'TEST-AGENT', NULL, 1, '2026-08-27 01:15:59'),
(19, 61, 1, '50000.00', 'cash', 'agent', NULL, 'pending', NULL, NULL, NULL, '2026-08-27 15:04:43'),
(20, 62, 1, '50000.00', 'cash', 'agent', NULL, 'pending', NULL, NULL, NULL, '2026-08-27 18:32:29');

-- --------------------------------------------------------

--
-- بنية الجدول `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(80) NOT NULL,
  `name_ar` varchar(160) NOT NULL,
  `module_code` varchar(64) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `permissions`
--

INSERT INTO `permissions` (`id`, `code`, `name_ar`, `module_code`, `created_at`) VALUES
(1, 'create_booking', 'إنشاء حجز', 'bookings', '2026-08-26 19:36:29'),
(2, 'manage_roles_permissions', 'إدارة الأدوار والصلاحيات', 'users', '2026-08-27 00:12:19'),
(3, 'manage_users', 'إدارة المستخدمين', 'users', '2026-08-27 00:12:19'),
(4, 'view_all_bookings', 'عرض جميع الحجوزات', 'bookings', '2026-08-27 00:12:19'),
(5, 'view_company_bookings', 'عرض حجوزات الشركة', 'bookings', '2026-08-27 00:12:19'),
(7, 'confirm_booking', 'تأكيد الحجز وإصدار التذاكر', 'bookings', '2026-08-27 00:12:19'),
(8, 'reject_booking', 'رفض أو إلغاء الحجز بسبب', 'bookings', '2026-08-27 00:12:19'),
(9, 'manage_payments', 'إدارة الدفع والمبالغ الداخلية', 'finance', '2026-08-27 00:12:19'),
(10, 'view_financial_reports', 'عرض التقارير المالية', 'finance', '2026-08-27 00:12:19'),
(11, 'view_reports', 'عرض التقارير التشغيلية', 'reports', '2026-08-27 00:12:19'),
(12, 'manage_trips', 'إدارة الرحلات', 'trips', '2026-08-27 00:12:19'),
(13, 'manage_routes', 'إدارة المسارات', 'routes', '2026-08-27 00:12:19'),
(14, 'manage_companies', 'إدارة الشركات', 'companies', '2026-08-27 00:12:19'),
(15, 'manage_agents', 'إدارة الوكلاء', 'agents', '2026-08-27 00:12:19'),
(16, 'manage_buses', 'إدارة الباصات', 'buses', '2026-08-27 00:12:19'),
(17, 'manage_countries', 'إدارة الدول والمدن', 'references', '2026-08-27 00:12:19'),
(18, 'manage_settings', 'إدارة الإعدادات والبيانات المرجعية', 'settings', '2026-08-27 00:12:19'),
(8119, 'receive_payment', 'تأكيد استلام الدفع وتسجيل الحركة المالية', 'finance', '2026-08-27 00:57:51'),
(37819, 'view_payments', 'عرض سجل المدفوعات ومحاولاتها', 'finance', '2026-08-27 17:37:35'),
(37820, 'manage_payment_settings', 'إدارة إعدادات بوابات الدفع', 'finance', '2026-08-27 17:37:35'),
(37821, 'refund_payments', 'تنفيذ أو طلب استرداد المدفوعات', 'finance', '2026-08-27 17:37:35'),
(37822, 'view_invoices', 'عرض الفواتير واللقطات الضريبية', 'finance', '2026-08-27 17:37:35'),
(37823, 'manage_tax_settings', 'إدارة إعدادات الضريبة والفوترة', 'finance', '2026-08-27 17:37:35'),
(46873, 'languages.view', 'عرض إدارة اللغات', 'languages', '2026-08-27 22:27:15'),
(46874, 'languages.create', 'إضافة لغة', 'languages', '2026-08-27 22:27:15'),
(46875, 'languages.update', 'تعديل اللغات', 'languages', '2026-08-27 22:27:15'),
(46876, 'languages.delete', 'تعطيل اللغات', 'languages', '2026-08-27 22:27:15'),
(46877, 'translations.view', 'عرض الترجمة المركزية', 'translations', '2026-08-27 22:27:15'),
(46878, 'translations.update', 'تعديل الترجمات', 'translations', '2026-08-27 22:27:15');

-- --------------------------------------------------------

--
-- بنية الجدول `public_page_settings`
--

CREATE TABLE `public_page_settings` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `page_key` varchar(40) NOT NULL,
  `is_visible` tinyint(1) NOT NULL DEFAULT 1,
  `title_ar` varchar(180) NOT NULL,
  `intro_ar` varchar(500) DEFAULT NULL,
  `body_ar` text DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `public_page_settings`
--

INSERT INTO `public_page_settings` (`id`, `page_key`, `is_visible`, `title_ar`, `intro_ar`, `body_ar`, `updated_by`, `updated_at`) VALUES
(1, 'about', 1, 'من نحن', 'منصة رقمية تساعد المسافرين على البحث عن الرحلات وإرسال طلبات الحجز بسهولة.', 'ابدأ بتحديد مدينة الانطلاق ومدينة الوصول وتاريخ السفر، ثم اختر الرحلة والمقاعد المناسبة وأكمل بيانات المسافرين.', NULL, '2026-08-27 23:48:23'),
(2, 'contact', 1, 'اتصل بنا', 'قنوات التواصل المعتمدة التي يديرها المشرف من لوحة التحكم.', 'يمكنك التواصل مع فريق منصة رِحلة عبر القنوات النشطة الظاهرة في هذه الصفحة.', NULL, '2026-08-27 23:48:23'),
(3, 'privacy', 1, 'السياسة والخصوصية', 'نحافظ على بيانات الحساب والحجز ونستخدمها لتقديم خدمات المنصة.', 'يتطلب إتمام طلب الحجز تسجيل الدخول وإدخال بيانات المسافرين المطلوبة للتذكرة. لا تعرض هذه الصفحة وعودًا أو قنوات اتصال غير منشورة في النظام.', NULL, '2026-08-27 23:48:23'),
(4, 'developers', 1, 'مركز المطورين وواجهة API', 'توثيق التكامل الفعلي مع منصة رِحلة.', 'يمكن لشركات النقل والمطورين ربط أنظمتهم مع منصة رِحلة باستخدام واجهات API وفق الصلاحيات وقواعد الأمان المعتمدة.', NULL, '2026-08-27 23:48:23');

-- --------------------------------------------------------

--
-- بنية الجدول `refunds`
--

CREATE TABLE `refunds` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payment_id` bigint(20) UNSIGNED NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `reason_ar` varchar(500) NOT NULL,
  `approved_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(64) NOT NULL,
  `name_ar` varchar(120) NOT NULL,
  `is_system` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `roles`
--

INSERT INTO `roles` (`id`, `code`, `name_ar`, `is_system`, `created_at`) VALUES
(1, 'customer', 'عميل', 0, '2026-08-26 19:36:29'),
(2, 'agent', 'وكيل', 1, '2026-08-26 19:36:29'),
(3, 'super_admin', 'مدير النظام', 1, '2026-08-26 19:52:00'),
(4, 'company_admin', 'مدير شركة', 1, '2026-08-27 00:12:19'),
(5, 'booking_officer', 'موظف حجوزات', 1, '2026-08-27 00:12:19'),
(6, 'accountant', 'محاسب', 1, '2026-08-27 00:12:19'),
(7, 'support', 'موظف دعم', 1, '2026-08-27 00:12:19');

-- --------------------------------------------------------

--
-- بنية الجدول `role_permissions`
--

CREATE TABLE `role_permissions` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `role_permissions`
--

INSERT INTO `role_permissions` (`role_id`, `permission_id`) VALUES
(1, 1),
(2, 1),
(4, 1),
(5, 1),
(4, 5),
(5, 5),
(6, 5),
(7, 5),
(4, 7),
(5, 7),
(4, 8),
(5, 8),
(6, 9),
(6, 10),
(4, 11),
(7, 11),
(4, 12),
(4, 13),
(4, 15),
(6, 8119),
(6, 37819),
(6, 37820),
(6, 37821),
(6, 37822),
(6, 37823);

-- --------------------------------------------------------

--
-- بنية الجدول `routes`
--

CREATE TABLE `routes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(64) NOT NULL,
  `name_ar` varchar(220) NOT NULL,
  `route_type` enum('normal','tourist') NOT NULL DEFAULT 'normal',
  `journey_type` enum('direct','indirect') NOT NULL DEFAULT 'direct',
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `routes`
--

INSERT INTO `routes` (`id`, `company_id`, `code`, `name_ar`, `route_type`, `journey_type`, `status`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'Sanaa-Taiz', 'صنعاء ← تعز', 'normal', 'direct', 'active', NULL, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(7, 2, 'RT-000007', 'صنعاء - جده', 'normal', 'indirect', 'active', 1, '2026-08-26 22:02:29', '2026-08-26 22:03:43');

-- --------------------------------------------------------

--
-- بنية الجدول `route_segments`
--

CREATE TABLE `route_segments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `route_id` bigint(20) UNSIGNED NOT NULL,
  `origin_stop_id` bigint(20) UNSIGNED NOT NULL,
  `destination_stop_id` bigint(20) UNSIGNED NOT NULL,
  `origin_order` smallint(5) UNSIGNED NOT NULL,
  `destination_order` smallint(5) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `route_segments`
--

INSERT INTO `route_segments` (`id`, `route_id`, `origin_stop_id`, `destination_stop_id`, `origin_order`, `destination_order`, `is_active`, `created_at`) VALUES
(1, 1, 1, 2, 1, 2, 1, '2026-08-26 19:36:29'),
(2, 7, 3, 5, 1, 3, 1, '2026-08-26 22:02:29'),
(3, 7, 4, 5, 2, 3, 1, '2026-08-26 22:02:29');

-- --------------------------------------------------------

--
-- بنية الجدول `route_stops`
--

CREATE TABLE `route_stops` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `route_id` bigint(20) UNSIGNED NOT NULL,
  `station_id` bigint(20) UNSIGNED NOT NULL,
  `stop_order` smallint(5) UNSIGNED NOT NULL,
  `arrival_offset_minutes` int(11) DEFAULT NULL,
  `departure_offset_minutes` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `route_stops`
--

INSERT INTO `route_stops` (`id`, `route_id`, `station_id`, `stop_order`, `arrival_offset_minutes`, `departure_offset_minutes`, `created_at`) VALUES
(1, 1, 1, 1, 0, 0, '2026-08-26 19:36:29'),
(2, 1, 2, 2, 480, 480, '2026-08-26 19:36:29'),
(3, 7, 1, 1, 0, 0, '2026-08-26 22:02:29'),
(4, 7, 3, 2, 0, 61, '2026-08-26 22:02:29'),
(5, 7, 4, 3, 31, 0, '2026-08-26 22:02:29');

-- --------------------------------------------------------

--
-- بنية الجدول `route_subroutes`
--

CREATE TABLE `route_subroutes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `origin_city_id` bigint(20) UNSIGNED NOT NULL,
  `destination_city_id` bigint(20) UNSIGNED NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `company_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `amount` decimal(14,2) NOT NULL,
  `origin_arrival_time` time DEFAULT NULL,
  `origin_departure_time` time DEFAULT NULL,
  `destination_arrival_time` time DEFAULT NULL,
  `destination_departure_time` time DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `route_subroutes`
--

INSERT INTO `route_subroutes` (`id`, `company_id`, `origin_city_id`, `destination_city_id`, `currency_id`, `company_amount`, `amount`, `origin_arrival_time`, `origin_departure_time`, `destination_arrival_time`, `destination_departure_time`, `status`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 2, 1, '15000.00', '20000.00', '07:30:00', '08:00:00', '16:00:00', '16:15:00', 'active', NULL, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(2, NULL, 1, 3, 1, '40000.00', '50000.00', NULL, '22:14:00', '21:44:00', NULL, 'active', 1, '2026-08-26 21:44:23', '2026-08-26 21:44:23'),
(3, NULL, 4, 3, 1, '40000.00', '45000.00', NULL, '23:15:00', '22:45:00', NULL, 'active', 1, '2026-08-26 21:45:13', '2026-08-26 21:45:13');

-- --------------------------------------------------------

--
-- بنية الجدول `route_subroute_links`
--

CREATE TABLE `route_subroute_links` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `route_id` bigint(20) UNSIGNED NOT NULL,
  `subroute_id` bigint(20) UNSIGNED NOT NULL,
  `route_segment_id` bigint(20) UNSIGNED NOT NULL,
  `stop_order` smallint(5) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `route_subroute_links`
--

INSERT INTO `route_subroute_links` (`id`, `route_id`, `subroute_id`, `route_segment_id`, `stop_order`, `created_at`) VALUES
(1, 1, 1, 1, 1, '2026-08-26 19:36:29'),
(2, 7, 2, 2, 1, '2026-08-26 22:02:29'),
(3, 7, 3, 3, 2, '2026-08-26 22:02:29');

-- --------------------------------------------------------

--
-- بنية الجدول `segment_prices`
--

CREATE TABLE `segment_prices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `route_segment_id` bigint(20) UNSIGNED NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `starts_at` datetime NOT NULL,
  `ends_at` datetime DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `segment_prices`
--

INSERT INTO `segment_prices` (`id`, `company_id`, `route_segment_id`, `currency_id`, `amount`, `starts_at`, `ends_at`, `status`, `created_by`, `created_at`) VALUES
(1, 1, 1, 1, '20000.00', '2026-01-01 00:00:00', NULL, 'active', NULL, '2026-08-26 19:36:29'),
(2, 2, 2, 1, '50000.00', '2026-08-26 22:02:29', NULL, 'active', 1, '2026-08-26 22:02:29'),
(3, 2, 3, 1, '45000.00', '2026-08-26 22:02:29', NULL, 'active', 1, '2026-08-26 22:02:29');

-- --------------------------------------------------------

--
-- بنية الجدول `site_settings`
--

CREATE TABLE `site_settings` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `site_name_ar` varchar(180) NOT NULL,
  `tagline_ar` varchar(255) DEFAULT NULL,
  `logo_path` varchar(255) DEFAULT NULL,
  `icon_path` varchar(255) DEFAULT NULL,
  `footer_text_ar` varchar(255) NOT NULL,
  `password_policy` enum('normal','medium','complex') NOT NULL DEFAULT 'medium',
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `site_settings`
--

INSERT INTO `site_settings` (`id`, `site_name_ar`, `tagline_ar`, `logo_path`, `icon_path`, `footer_text_ar`, `password_policy`, `updated_by`, `updated_at`) VALUES
(1, 'منصة رحلتي', 'احجز رحلتك بسهولة وأمان', 'uploads/site/logo.png', 'uploads/site/icon.png', '© 2026 منصة رحلة', 'medium', 1, '2026-08-27 00:29:39');

-- --------------------------------------------------------

--
-- بنية الجدول `stations`
--

CREATE TABLE `stations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `city_id` bigint(20) UNSIGNED NOT NULL,
  `name_ar` varchar(180) NOT NULL,
  `address` varchar(400) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `station_type` enum('company','agent') NOT NULL DEFAULT 'company',
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `agent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `stations`
--

INSERT INTO `stations` (`id`, `city_id`, `name_ar`, `address`, `latitude`, `longitude`, `station_type`, `company_id`, `agent_id`, `is_active`, `created_at`) VALUES
(1, 1, 'محطة صنعاء المركزية', 'شارع الستين، صنعاء', NULL, NULL, 'company', NULL, NULL, 1, '2026-08-26 19:36:29'),
(2, 2, 'محطة تعز الرئيسية', 'شارع جمال، تعز', NULL, NULL, 'company', NULL, NULL, 1, '2026-08-26 19:36:29'),
(3, 4, 'محطة معبر', NULL, NULL, NULL, 'company', NULL, NULL, 1, '2026-08-26 22:02:29'),
(4, 3, 'محطة جده', NULL, NULL, NULL, 'company', NULL, NULL, 1, '2026-08-26 22:02:29'),
(5, 4, 'الغزالي معبر', 'الغزالي معبر', NULL, NULL, 'company', 2, NULL, 1, '2026-08-27 00:14:51');

-- --------------------------------------------------------

--
-- بنية الجدول `tickets`
--

CREATE TABLE `tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ticket_number` varchar(32) NOT NULL,
  `booking_id` bigint(20) UNSIGNED NOT NULL,
  `booking_passenger_id` bigint(20) UNSIGNED NOT NULL,
  `booking_seat_id` bigint(20) UNSIGNED NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `status` enum('active','used','cancelled','void') NOT NULL DEFAULT 'active',
  `qr_token` char(64) NOT NULL,
  `issued_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `tickets`
--

INSERT INTO `tickets` (`id`, `ticket_number`, `booking_id`, `booking_passenger_id`, `booking_seat_id`, `currency_id`, `amount`, `status`, `qr_token`, `issued_at`) VALUES
(1, 'TK-2026-773363', 5, 4, 4, 1, '50000.00', 'active', 'aaf98fe51d110c88a45d1e2944e5c3f0b44a6f730481f709a2650dddfc0b25c0', '2026-08-26 22:20:53'),
(2, 'TK-2026-749570', 31, 5, 5, 1, '60000.00', 'active', '102a2d3b6004573569ddd365974b7241b0fad36fd9bee560e17e14993ed70ee3', '2026-08-26 23:12:33'),
(3, 'TK-2026-721814', 35, 6, 6, 1, '20000.00', 'active', '471c761ee6b5c125c28c12be32bdcaa55afd73866592844e2b27699e624e66ea', '2026-08-27 01:14:39'),
(4, 'TK-2026-799030', 36, 7, 7, 1, '20000.00', 'active', '9a05dcf53d9cb9aaa11fc94fa3b96b1a677c0fed13aad7575279e4b6c12b250a', '2026-08-27 01:14:39'),
(5, 'TK-2026-196981', 38, 8, 8, 1, '20000.00', 'active', '5a7b0b8b52bc68039b4a2cbf33fc92e4d9e109da47d1ca52f8449794c8eb9ffd', '2026-08-27 01:15:23'),
(6, 'TK-2026-874397', 39, 9, 9, 1, '20000.00', 'active', '0c3456040230a4499c26f1c58c9d5317443abf8809e429939ad70103b820ba82', '2026-08-27 01:15:23'),
(7, 'TK-2026-382486', 40, 10, 10, 1, '20000.00', 'active', '52232969dbf27c475b9e25cf44bebbede96e535d17552dcfe75d268e9b866be5', '2026-08-27 01:15:23'),
(8, 'TK-2026-218310', 41, 11, 11, 1, '20000.00', 'active', 'dfa63288cb367d9a771025e0b49c1623d4c98f81e099a91b2d19df38b310ed16', '2026-08-27 01:15:59'),
(9, 'TK-2026-481111', 42, 12, 12, 1, '20000.00', 'active', '764bcf529053e7218bf1f50792741afd4b960ffe7c8ca5b076be515ed9e635f5', '2026-08-27 01:15:59'),
(10, 'TK-2026-150197', 43, 13, 13, 1, '20000.00', 'active', 'e58d42559900f58a92ec277e5f38ac81351e4f5f5158a0177a6d130f28b28b67', '2026-08-27 01:15:59');

-- --------------------------------------------------------

--
-- بنية الجدول `translations`
--

CREATE TABLE `translations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `language_id` smallint(5) UNSIGNED NOT NULL,
  `translation_key_id` bigint(20) UNSIGNED NOT NULL,
  `value` text DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `translations`
--

INSERT INTO `translations` (`id`, `language_id`, `translation_key_id`, `value`, `updated_by`, `updated_at`) VALUES
(1, 1, 14, 'تسجيل الدخول', NULL, '2026-08-27 23:10:12'),
(2, 1, 15, 'إنشاء حساب', NULL, '2026-08-27 23:10:12'),
(3, 1, 17, 'إلغاء الحجز', NULL, '2026-08-27 23:10:12'),
(4, 1, 16, 'تأكيد الحجز', NULL, '2026-08-27 23:10:12'),
(5, 1, 18, 'تم إنشاء الحجز بنجاح.', NULL, '2026-08-27 23:10:12'),
(6, 1, 7, 'العربية', NULL, '2026-08-27 23:10:12'),
(7, 1, 3, 'إلغاء', NULL, '2026-08-27 23:10:12'),
(8, 1, 1, 'إغلاق', NULL, '2026-08-27 23:10:12'),
(9, 1, 8, 'الإنجليزية', NULL, '2026-08-27 23:10:12'),
(10, 1, 6, 'اللغة', NULL, '2026-08-27 23:10:12'),
(11, 1, 4, 'جارٍ التحميل…', NULL, '2026-08-27 23:10:12'),
(12, 1, 2, 'حفظ', NULL, '2026-08-27 23:10:12'),
(13, 1, 5, 'بحث', NULL, '2026-08-27 23:10:12'),
(14, 1, 20, 'تهيئة النظام', NULL, '2026-08-27 23:10:12'),
(15, 1, 19, 'لوحة التحكم', NULL, '2026-08-27 23:10:12'),
(16, 1, 25, 'نشطة', NULL, '2026-08-27 23:10:12'),
(17, 1, 22, 'إضافة لغة', NULL, '2026-08-27 23:10:12'),
(18, 1, 23, 'كود اللغة', NULL, '2026-08-27 23:10:12'),
(19, 1, 26, 'اللغة الافتراضية', NULL, '2026-08-27 23:10:12'),
(20, 1, 24, 'اتجاه اللغة', NULL, '2026-08-27 23:10:12'),
(21, 1, 21, 'إدارة اللغات', NULL, '2026-08-27 23:10:12'),
(22, 1, 10, 'الحجوزات', NULL, '2026-08-27 23:10:12'),
(23, 1, 9, 'الرئيسية', NULL, '2026-08-27 23:10:12'),
(24, 1, 12, 'إدارة اللغات', NULL, '2026-08-27 23:10:12'),
(25, 1, 13, 'الترجمة المركزية', NULL, '2026-08-27 23:10:12'),
(26, 1, 11, 'الرحلات', NULL, '2026-08-27 23:10:12'),
(27, 1, 29, 'مكتملة', NULL, '2026-08-27 23:10:12'),
(28, 1, 30, 'ناقصة', NULL, '2026-08-27 23:10:12'),
(29, 1, 28, 'مفتاح الترجمة', NULL, '2026-08-27 23:10:12'),
(30, 1, 27, 'الترجمة المركزية', NULL, '2026-08-27 23:10:12'),
(31, 1, 31, 'غير مترجمة', NULL, '2026-08-27 23:10:12'),
(32, 2, 14, 'Sign in', NULL, '2026-08-27 23:10:12'),
(33, 2, 15, 'Create account', NULL, '2026-08-27 23:10:12'),
(34, 2, 17, 'Cancel booking', NULL, '2026-08-27 23:10:12'),
(35, 2, 16, 'Confirm booking', NULL, '2026-08-27 23:10:12'),
(36, 2, 18, 'Booking created successfully.', NULL, '2026-08-27 23:10:12'),
(37, 2, 7, 'Arabic', NULL, '2026-08-27 23:10:12'),
(38, 2, 3, 'Cancel', NULL, '2026-08-27 23:10:12'),
(39, 2, 1, 'Close', NULL, '2026-08-27 23:10:12'),
(40, 2, 8, 'English', NULL, '2026-08-27 23:10:12'),
(41, 2, 6, 'Language', NULL, '2026-08-27 23:10:12'),
(42, 2, 4, 'Loading…', NULL, '2026-08-27 23:10:12'),
(43, 2, 2, 'Save', NULL, '2026-08-27 23:10:12'),
(44, 2, 5, 'Search', NULL, '2026-08-27 23:10:12'),
(45, 2, 20, 'System setup', NULL, '2026-08-27 23:10:12'),
(46, 2, 19, 'Dashboard', NULL, '2026-08-27 23:10:12'),
(47, 2, 25, 'Active', NULL, '2026-08-27 23:10:12'),
(48, 2, 22, 'Add language', NULL, '2026-08-27 23:10:12'),
(49, 2, 23, 'Language code', NULL, '2026-08-27 23:10:12'),
(50, 2, 26, 'Default language', NULL, '2026-08-27 23:10:12'),
(51, 2, 24, 'Text direction', NULL, '2026-08-27 23:10:12'),
(52, 2, 21, 'Language management', NULL, '2026-08-27 23:10:12'),
(53, 2, 10, 'Bookings', NULL, '2026-08-27 23:10:12'),
(54, 2, 9, 'Home', NULL, '2026-08-27 23:10:12'),
(55, 2, 12, 'Languages', NULL, '2026-08-27 23:10:12'),
(56, 2, 13, 'Central translations', NULL, '2026-08-27 23:10:12'),
(57, 2, 11, 'Trips', NULL, '2026-08-27 23:10:12'),
(58, 2, 29, 'Complete', NULL, '2026-08-27 23:10:12'),
(59, 2, 30, 'Incomplete', NULL, '2026-08-27 23:10:12'),
(60, 2, 28, 'Translation key', NULL, '2026-08-27 23:10:12'),
(61, 2, 27, 'Central translations', NULL, '2026-08-27 23:10:12'),
(62, 2, 31, 'Untranslated', NULL, '2026-08-27 23:10:12'),
(63, 1, 32, 'من نحن', NULL, '2026-08-27 23:10:12'),
(64, 2, 32, 'About us', NULL, '2026-08-27 23:10:12'),
(65, 1, 33, 'اتصل بنا', NULL, '2026-08-27 23:10:12'),
(66, 2, 33, 'Contact us', NULL, '2026-08-27 23:10:12'),
(67, 1, 34, 'السياسة والخصوصية', NULL, '2026-08-27 23:10:12'),
(68, 2, 34, 'Privacy policy', NULL, '2026-08-27 23:10:12');

-- --------------------------------------------------------

--
-- بنية الجدول `translation_keys`
--

CREATE TABLE `translation_keys` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key_name` varchar(190) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `context` varchar(80) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `translation_keys`
--

INSERT INTO `translation_keys` (`id`, `key_name`, `description`, `context`, `created_at`, `updated_at`) VALUES
(1, 'common.close', 'إغلاق النوافذ', 'common', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(2, 'common.save', 'زر الحفظ', 'common', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(3, 'common.cancel', 'زر الإلغاء', 'common', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(4, 'common.loading', 'رسالة التحميل', 'common', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(5, 'common.search', 'حقل البحث', 'common', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(6, 'common.language', 'اسم اللغة', 'common', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(7, 'common.arabic', 'العربية', 'common', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(8, 'common.english', 'الإنجليزية', 'common', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(9, 'nav.home', 'الرئيسية', 'navigation', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(10, 'nav.bookings', 'الحجوزات', 'navigation', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(11, 'nav.trips', 'الرحلات', 'navigation', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(12, 'nav.languages', 'إدارة اللغات', 'navigation', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(13, 'nav.translations', 'الترجمة المركزية', 'navigation', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(14, 'auth.login', 'تسجيل الدخول', 'auth', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(15, 'auth.register', 'إنشاء حساب', 'auth', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(16, 'booking.confirm', 'تأكيد الحجز', 'booking', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(17, 'booking.cancel', 'إلغاء الحجز', 'booking', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(18, 'booking.success', 'تم إنشاء الحجز بنجاح.', 'booking', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(19, 'dashboard.title', 'لوحة التحكم', 'admin', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(20, 'dashboard.system_setup', 'تهيئة النظام', 'admin', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(21, 'languages.title', 'إدارة اللغات', 'admin', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(22, 'languages.add', 'إضافة لغة', 'admin', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(23, 'languages.code', 'كود اللغة', 'admin', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(24, 'languages.direction', 'اتجاه اللغة', 'admin', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(25, 'languages.active', 'نشطة', 'admin', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(26, 'languages.default', 'اللغة الافتراضية', 'admin', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(27, 'translations.title', 'الترجمة المركزية', 'admin', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(28, 'translations.key', 'مفتاح الترجمة', 'admin', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(29, 'translations.complete', 'مكتملة', 'admin', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(30, 'translations.incomplete', 'ناقصة', 'admin', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(31, 'translations.untranslated', 'غير مترجمة', 'admin', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(32, 'nav.about', 'صفحة من نحن', 'navigation', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(33, 'nav.contact', 'صفحة اتصل بنا', 'navigation', '2026-08-27 23:10:12', '2026-08-27 23:10:12'),
(34, 'nav.privacy', 'صفحة السياسة والخصوصية', 'navigation', '2026-08-27 23:10:12', '2026-08-27 23:10:12');

-- --------------------------------------------------------

--
-- بنية الجدول `trips`
--

CREATE TABLE `trips` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `route_id` bigint(20) UNSIGNED NOT NULL,
  `route_subroute_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bus_id` bigint(20) UNSIGNED NOT NULL,
  `trip_number` varchar(64) NOT NULL,
  `trip_type` varchar(30) NOT NULL DEFAULT 'local',
  `bus_type` varchar(100) DEFAULT NULL,
  `agent_commission_type` enum('percentage','fixed') DEFAULT NULL,
  `agent_commission_value` decimal(12,4) DEFAULT NULL,
  `seat_count` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `recurrence_group` varchar(64) DEFAULT NULL,
  `recurrence_index` smallint(5) UNSIGNED DEFAULT NULL,
  `departure_at` datetime NOT NULL,
  `arrival_at` datetime NOT NULL,
  `booking_open_at` datetime DEFAULT NULL,
  `booking_close_at` datetime DEFAULT NULL,
  `status` enum('scheduled','open','boarding','completed','cancelled','expired') NOT NULL DEFAULT 'scheduled',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `trips`
--

INSERT INTO `trips` (`id`, `company_id`, `route_id`, `route_subroute_id`, `bus_id`, `trip_number`, `trip_type`, `bus_type`, `agent_commission_type`, `agent_commission_value`, `seat_count`, `recurrence_group`, `recurrence_index`, `departure_at`, `arrival_at`, `booking_open_at`, `booking_close_at`, `status`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 1, 'NO-1001', 'local', NULL, NULL, NULL, 0, NULL, NULL, '2026-08-27 08:00:00', '2026-08-27 16:00:00', '2026-08-26 19:36:29', '2026-08-27 07:30:00', 'open', NULL, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(2, 2, 7, 2, 2, 'TR-000001', 'international', 'VIP', NULL, NULL, 40, 'RG-5A24659939F9', 1, '2026-08-26 22:14:00', '2026-08-27 21:44:00', '2026-08-26 22:04:31', '2026-08-26 21:44:00', 'open', 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(3, 2, 7, 2, 2, 'TR-000002', 'international', 'VIP', NULL, NULL, 40, 'RG-5A24659939F9', 2, '2026-08-27 22:14:00', '2026-08-28 21:44:00', '2026-08-26 22:04:31', '2026-08-27 21:44:00', 'expired', 1, '2026-08-26 22:04:31', '2026-08-27 15:00:42'),
(7, 2, 7, 2, 2, 'TR-000003', 'international', 'VIP', 'percentage', '10.0000', 40, 'RG-CA1AB2652DAD', 1, '2026-08-29 22:14:00', '2026-08-30 21:44:00', '2026-08-27 15:01:49', '2026-08-29 21:44:00', 'open', 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(8, 2, 7, 2, 2, 'TR-000004', 'international', 'VIP', 'percentage', '10.0000', 40, 'RG-CA1AB2652DAD', 2, '2026-08-30 22:14:00', '2026-08-31 21:44:00', '2026-08-27 15:01:49', '2026-08-30 21:44:00', 'open', 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(9, 2, 7, 2, 2, 'TR-000005', 'international', 'VIP', 'percentage', '10.0000', 40, 'RG-CA1AB2652DAD', 3, '2026-08-31 22:14:00', '2026-09-01 21:44:00', '2026-08-27 15:01:49', '2026-08-31 21:44:00', 'open', 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49');

-- --------------------------------------------------------

--
-- بنية الجدول `trip_display_settings`
--

CREATE TABLE `trip_display_settings` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `show_company_cost` tinyint(1) NOT NULL DEFAULT 0,
  `show_available_seats` tinyint(1) NOT NULL DEFAULT 1,
  `show_bookings_button` tinyint(1) NOT NULL DEFAULT 1,
  `show_agent_commission` tinyint(1) NOT NULL DEFAULT 1,
  `show_price_change_badge` tinyint(1) NOT NULL DEFAULT 0,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `allow_agent_payment` tinyint(1) NOT NULL DEFAULT 1,
  `allow_company_payment` tinyint(1) NOT NULL DEFAULT 1,
  `allow_bank_transfer` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `trip_display_settings`
--

INSERT INTO `trip_display_settings` (`id`, `show_company_cost`, `show_available_seats`, `show_bookings_button`, `show_agent_commission`, `show_price_change_badge`, `updated_by`, `updated_at`, `allow_agent_payment`, `allow_company_payment`, `allow_bank_transfer`) VALUES
(1, 0, 1, 1, 1, 0, 1, '2026-08-26 21:56:15', 1, 1, 1);

-- --------------------------------------------------------

--
-- بنية الجدول `trip_price_change_logs`
--

CREATE TABLE `trip_price_change_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `trip_id` bigint(20) UNSIGNED NOT NULL,
  `route_segment_id` bigint(20) UNSIGNED NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `previous_amount` decimal(14,2) NOT NULL,
  `current_amount` decimal(14,2) NOT NULL,
  `change_type` enum('increase','decrease') NOT NULL,
  `changed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `trip_reviews`
--

CREATE TABLE `trip_reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `trip_id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `company_rating` tinyint(3) UNSIGNED DEFAULT NULL,
  `agent_rating` tinyint(3) UNSIGNED DEFAULT NULL,
  `recommendation` tinyint(1) NOT NULL DEFAULT 1,
  `comment` varchar(1000) DEFAULT NULL,
  `status` enum('published','hidden') NOT NULL DEFAULT 'published',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `trip_seat_inventory`
--

CREATE TABLE `trip_seat_inventory` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `trip_id` bigint(20) UNSIGNED NOT NULL,
  `bus_seat_id` bigint(20) UNSIGNED NOT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `trip_seat_inventory`
--

INSERT INTO `trip_seat_inventory` (`id`, `trip_id`, `bus_seat_id`, `is_available`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(2, 1, 2, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(3, 1, 3, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(4, 1, 4, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(5, 1, 5, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(6, 1, 6, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(7, 1, 7, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(8, 1, 8, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(9, 1, 9, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(10, 1, 10, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(11, 1, 11, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(12, 1, 12, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(13, 1, 13, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(14, 1, 14, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(15, 1, 15, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(16, 1, 16, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(17, 1, 17, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(18, 1, 18, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(19, 1, 19, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(20, 1, 20, 1, '2026-08-26 19:36:29', '2026-08-26 19:36:29'),
(32, 2, 32, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(33, 2, 33, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(34, 2, 34, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(35, 2, 35, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(36, 2, 36, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(37, 2, 37, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(38, 2, 38, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(39, 2, 39, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(40, 2, 40, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(41, 2, 41, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(42, 2, 42, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(43, 2, 43, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(44, 2, 44, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(45, 2, 45, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(46, 2, 46, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(47, 2, 47, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(48, 2, 48, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(49, 2, 49, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(50, 2, 50, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(51, 2, 51, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(52, 2, 52, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(53, 2, 53, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(54, 2, 54, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(55, 2, 55, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(56, 2, 56, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(57, 2, 57, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(58, 2, 58, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(59, 2, 59, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(60, 2, 60, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(61, 2, 61, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(62, 2, 62, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(63, 2, 63, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(64, 2, 64, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(65, 2, 65, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(66, 2, 66, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(67, 2, 67, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(68, 2, 68, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(69, 2, 69, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(70, 2, 70, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(71, 2, 71, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(95, 3, 32, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(96, 3, 33, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(97, 3, 34, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(98, 3, 35, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(99, 3, 36, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(100, 3, 37, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(101, 3, 38, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(102, 3, 39, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(103, 3, 40, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(104, 3, 41, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(105, 3, 42, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(106, 3, 43, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(107, 3, 44, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(108, 3, 45, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(109, 3, 46, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(110, 3, 47, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(111, 3, 48, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(112, 3, 49, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(113, 3, 50, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(114, 3, 51, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(115, 3, 52, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(116, 3, 53, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(117, 3, 54, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(118, 3, 55, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(119, 3, 56, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(120, 3, 57, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(121, 3, 58, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(122, 3, 59, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(123, 3, 60, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(124, 3, 61, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(125, 3, 62, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(126, 3, 63, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(127, 3, 64, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(128, 3, 65, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(129, 3, 66, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(130, 3, 67, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(131, 3, 68, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(132, 3, 69, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(133, 3, 70, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(134, 3, 71, 1, '2026-08-26 22:04:31', '2026-08-26 22:04:31'),
(167, 7, 32, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(168, 7, 33, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(169, 7, 34, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(170, 7, 35, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(171, 7, 36, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(172, 7, 37, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(173, 7, 38, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(174, 7, 39, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(175, 7, 40, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(176, 7, 41, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(177, 7, 42, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(178, 7, 43, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(179, 7, 44, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(180, 7, 45, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(181, 7, 46, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(182, 7, 47, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(183, 7, 48, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(184, 7, 49, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(185, 7, 50, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(186, 7, 51, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(187, 7, 52, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(188, 7, 53, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(189, 7, 54, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(190, 7, 55, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(191, 7, 56, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(192, 7, 57, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(193, 7, 58, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(194, 7, 59, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(195, 7, 60, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(196, 7, 61, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(197, 7, 62, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(198, 7, 63, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(199, 7, 64, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(200, 7, 65, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(201, 7, 66, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(202, 7, 67, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(203, 7, 68, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(204, 7, 69, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(205, 7, 70, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(206, 7, 71, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(230, 8, 32, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(231, 8, 33, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(232, 8, 34, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(233, 8, 35, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(234, 8, 36, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(235, 8, 37, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(236, 8, 38, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(237, 8, 39, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(238, 8, 40, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(239, 8, 41, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(240, 8, 42, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(241, 8, 43, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(242, 8, 44, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(243, 8, 45, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(244, 8, 46, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(245, 8, 47, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(246, 8, 48, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(247, 8, 49, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(248, 8, 50, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(249, 8, 51, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(250, 8, 52, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(251, 8, 53, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(252, 8, 54, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(253, 8, 55, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(254, 8, 56, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(255, 8, 57, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(256, 8, 58, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(257, 8, 59, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(258, 8, 60, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(259, 8, 61, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(260, 8, 62, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(261, 8, 63, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(262, 8, 64, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(263, 8, 65, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(264, 8, 66, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(265, 8, 67, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(266, 8, 68, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(267, 8, 69, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(268, 8, 70, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(269, 8, 71, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(293, 9, 32, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(294, 9, 33, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(295, 9, 34, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(296, 9, 35, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(297, 9, 36, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(298, 9, 37, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(299, 9, 38, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(300, 9, 39, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(301, 9, 40, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(302, 9, 41, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(303, 9, 42, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(304, 9, 43, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(305, 9, 44, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(306, 9, 45, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(307, 9, 46, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(308, 9, 47, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(309, 9, 48, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(310, 9, 49, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(311, 9, 50, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(312, 9, 51, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(313, 9, 52, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(314, 9, 53, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(315, 9, 54, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(316, 9, 55, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(317, 9, 56, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(318, 9, 57, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(319, 9, 58, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(320, 9, 59, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(321, 9, 60, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(322, 9, 61, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(323, 9, 62, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(324, 9, 63, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(325, 9, 64, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(326, 9, 65, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(327, 9, 66, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(328, 9, 67, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(329, 9, 68, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(330, 9, 69, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(331, 9, 70, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49'),
(332, 9, 71, 1, '2026-08-27 15:01:49', '2026-08-27 15:01:49');

-- --------------------------------------------------------

--
-- بنية الجدول `trip_segment_prices`
--

CREATE TABLE `trip_segment_prices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `trip_id` bigint(20) UNSIGNED NOT NULL,
  `route_segment_id` bigint(20) UNSIGNED NOT NULL,
  `currency_id` bigint(20) UNSIGNED NOT NULL,
  `company_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `amount` decimal(14,2) NOT NULL,
  `source_price_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `trip_segment_prices`
--

INSERT INTO `trip_segment_prices` (`id`, `trip_id`, `route_segment_id`, `currency_id`, `company_amount`, `amount`, `source_price_id`, `created_at`) VALUES
(1, 1, 1, 1, '15000.00', '20000.00', 1, '2026-08-26 19:36:29'),
(2, 2, 2, 1, '40000.00', '50000.00', 2, '2026-08-26 22:04:31'),
(3, 2, 3, 1, '40000.00', '45000.00', 3, '2026-08-26 22:04:31'),
(5, 3, 2, 1, '40000.00', '60000.00', 2, '2026-08-26 22:04:31'),
(6, 3, 3, 1, '40000.00', '50000.00', 3, '2026-08-26 22:04:31'),
(11, 7, 2, 1, '40000.00', '50000.00', 2, '2026-08-27 15:01:49'),
(12, 7, 3, 1, '40000.00', '45000.00', 3, '2026-08-27 15:01:49'),
(14, 8, 2, 1, '40000.00', '50000.00', 2, '2026-08-27 15:01:49'),
(15, 8, 3, 1, '40000.00', '45000.00', 3, '2026-08-27 15:01:49'),
(17, 9, 2, 1, '40000.00', '50000.00', 2, '2026-08-27 15:01:49'),
(18, 9, 3, 1, '40000.00', '45000.00', 3, '2026-08-27 15:01:49');

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(180) NOT NULL,
  `username` varchar(80) DEFAULT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(32) DEFAULT NULL,
  `profile_image_path` varchar(255) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `status` enum('active','suspended','pending') NOT NULL DEFAULT 'active',
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `users`
--

INSERT INTO `users` (`id`, `full_name`, `username`, `email`, `phone`, `profile_image_path`, `password_hash`, `status`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 'محمد', 'محمد', 'mohammad@rihla.local', NULL, NULL, '$2y$10$8cG5DpwtX7jfX1IJphp9AOvELBcOvsL82HiXSUstLJnYgqEYKz6J.', 'active', '2026-08-27 18:35:46', '2026-08-26 19:52:00', '2026-08-27 18:35:46'),
(2, 'الغزالي محمدمحمدحسين', NULL, 'mahumad7733@gmail.com', '0770105284', NULL, '$2y$10$Bz/0WfFBiwrC.sCo.FCy1OBlYO3ZXGWU8F/YEvJRk0qt76EUlbnt2', 'active', NULL, '2026-08-26 19:59:26', '2026-08-26 22:33:50'),
(3, 'مستخدم اختبار', NULL, 'test-20260826@example.com', '777000001', NULL, '$2y$10$Ptd4924rv5u/2JQDDtJCQu0uc2pB3hqoM9haIG64p4PYBt48jloLS', 'active', NULL, '2026-08-26 20:38:35', '2026-08-26 20:38:35'),
(4, 'عميل صورة تجريبي', NULL, 'test-profile-20260826@example.com', '777000027', NULL, '$2y$10$EfDeE/yfWwv9.M6nOS27ruJScfywPnBePjxJTYFPQudJD9lOV3JDi', 'active', NULL, '2026-08-26 21:24:23', '2026-08-26 21:24:23'),
(5, 'عميل اختبار دورة كاملة محدث', NULL, 'e2e.customer.2018192@example.com', '7782018192', NULL, '$2y$10$Hop48F3Q9N8Qw5q.Rxb5guXdN3VB5Y.RiT4HaYSXiO.x1Tyfn6aGy', 'active', '2026-08-26 22:30:34', '2026-08-26 22:25:28', '2026-08-26 22:31:49'),
(6, 'محمد علي', NULL, 'ss738155ku@gmail.com', '770105284', 'uploads/profiles/user_6_62b69ea3d2.jpg', '$2y$10$TJVP3ED5S7R2b3uuEKJ26eIC5w1eYS55pUqzrFWJa/fPxqHkqHVrO', 'active', NULL, '2026-08-26 22:30:00', '2026-08-26 22:30:01'),
(9, 'اصيله', NULL, 'huh02326@gmail.com', '737987541', NULL, '$2y$10$4VRi4FYBRbEmWmJhzwySBu4TzEoQ55X2X1y6QZDipy7wRdvD7hGQS', 'active', NULL, '2026-08-26 22:15:48', '2026-08-26 22:15:48'),
(11, 'محمد محمد حسين الغزالي', NULL, 'mahumad776633@gmail.com', '770105286457', 'uploads/profiles/user_11_cb0974350f.jpg', '$2y$10$uk0/lOkqKn3HvNeeA1b4P./pVeQSqDPCUUgPkJ3SK9y2ltv2oIqBG', 'active', NULL, '2026-08-26 23:10:33', '2026-08-26 23:25:38'),
(12, 'الغزالي', 'الغزالي', 'mahumad77333@gmail.com', '07701057284', NULL, '$2y$10$j9wsrs111NLr5rKmEmFVb.978RfMvgWk4Ju/6mV4xBAXBSKVrnbW.', 'active', '2026-08-27 00:23:27', '2026-08-27 00:13:35', '2026-08-27 00:23:27'),
(13, 'سارة اختبار', NULL, 'qa.rihla.20260828.02@example.com', '777000002', NULL, '$2y$10$Ek16OMpGNX98I.MmrSWx9eqAGl/In/ZOopCYeAyj2dZwoMElphrBq', 'active', NULL, '2026-08-27 18:28:21', '2026-08-27 18:28:21');

-- --------------------------------------------------------

--
-- بنية الجدول `user_devices`
--

CREATE TABLE `user_devices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `device_identifier` char(64) NOT NULL,
  `device_type` varchar(50) DEFAULT NULL,
  `operating_system` varchar(100) DEFAULT NULL,
  `browser` varchar(100) DEFAULT NULL,
  `last_ip_address` varchar(45) DEFAULT NULL,
  `last_seen_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `user_language_preferences`
--

CREATE TABLE `user_language_preferences` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `language_id` smallint(5) UNSIGNED NOT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `user_roles`
--

CREATE TABLE `user_roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `user_roles`
--

INSERT INTO `user_roles` (`id`, `user_id`, `role_id`, `company_id`, `created_at`) VALUES
(1, 1, 3, NULL, '2026-08-26 19:52:00'),
(2, 2, 1, NULL, '2026-08-26 19:59:26'),
(3, 3, 1, NULL, '2026-08-26 20:38:35'),
(4, 4, 1, NULL, '2026-08-26 21:24:23'),
(5, 5, 1, NULL, '2026-08-26 22:25:28'),
(6, 6, 1, NULL, '2026-08-26 22:30:00'),
(7, 9, 1, NULL, '2026-08-26 22:15:48'),
(9, 11, 1, NULL, '2026-08-26 23:10:33'),
(10, 12, 2, 1, '2026-08-27 00:13:35'),
(11, 13, 1, NULL, '2026-08-27 18:28:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_accounts_company_code_currency` (`company_id`,`account_code`,`currency_id`),
  ADD KEY `fk_accounts_currency` (`currency_id`);

--
-- Indexes for table `account_transactions`
--
ALTER TABLE `account_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_account_transactions_account_date` (`account_id`,`created_at`),
  ADD KEY `fk_account_transactions_booking` (`booking_id`),
  ADD KEY `fk_account_transactions_user` (`created_by_user_id`);

--
-- Indexes for table `agents`
--
ALTER TABLE `agents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD UNIQUE KEY `uq_agents_agent_code` (`agent_code`),
  ADD KEY `fk_agents_company` (`company_id`),
  ADD KEY `fk_agents_country` (`country_id`);

--
-- Indexes for table `agent_commissions`
--
ALTER TABLE `agent_commissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_agent_commission_booking` (`agent_id`,`booking_id`),
  ADD KEY `fk_agent_commissions_booking` (`booking_id`),
  ADD KEY `fk_agent_commissions_currency` (`currency_id`);

--
-- Indexes for table `agent_wallets`
--
ALTER TABLE `agent_wallets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_agent_wallet_currency` (`agent_id`,`currency_id`),
  ADD KEY `fk_agent_wallet_currency` (`currency_id`);

--
-- Indexes for table `agent_wallet_transactions`
--
ALTER TABLE `agent_wallet_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_wallet_transactions_wallet_date` (`agent_wallet_id`,`created_at`),
  ADD KEY `fk_wallet_transactions_booking` (`booking_id`),
  ADD KEY `fk_wallet_transactions_user` (`performed_by_user_id`);

--
-- Indexes for table `api_tokens`
--
ALTER TABLE `api_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `fk_api_tokens_user` (`user_id`);

--
-- Indexes for table `banks`
--
ALTER TABLE `banks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_banks_active_name` (`is_active`,`name_ar`),
  ADD KEY `fk_banks_currency` (`currency_id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `booking_number` (`booking_number`),
  ADD KEY `idx_bookings_company_status` (`company_id`,`status`,`created_at`),
  ADD KEY `idx_bookings_customer` (`customer_id`,`created_at`),
  ADD KEY `idx_bookings_agent` (`agent_id`,`created_at`),
  ADD KEY `idx_bookings_trip_status` (`trip_id`,`status`,`held_until`),
  ADD KEY `fk_bookings_creator` (`created_by_user_id`),
  ADD KEY `fk_bookings_currency` (`currency_id`);

--
-- Indexes for table `booking_passengers`
--
ALTER TABLE `booking_passengers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_booking_passenger` (`booking_id`,`passenger_id`),
  ADD KEY `fk_booking_passengers_passenger` (`passenger_id`);

--
-- Indexes for table `booking_seats`
--
ALTER TABLE `booking_seats`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_booking_seat_passenger` (`booking_id`,`booking_passenger_id`),
  ADD KEY `idx_booking_seats_conflict` (`bus_seat_id`,`booking_id`),
  ADD KEY `fk_booking_seats_passenger` (`booking_passenger_id`);

--
-- Indexes for table `booking_segments`
--
ALTER TABLE `booking_segments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_booking_segment` (`booking_id`,`route_segment_id`),
  ADD KEY `idx_booking_segments_overlap` (`route_segment_id`,`origin_stop_order`,`destination_stop_order`);

--
-- Indexes for table `buses`
--
ALTER TABLE `buses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_buses_company_number` (`company_id`,`bus_number`),
  ADD UNIQUE KEY `uq_buses_company_plate` (`company_id`,`plate_number`);

--
-- Indexes for table `bus_seats`
--
ALTER TABLE `bus_seats`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_bus_seat_code` (`bus_id`,`seat_code`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_cities_country_name` (`country_id`,`name_ar`);

--
-- Indexes for table `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_companies_country_status` (`country_id`,`status`),
  ADD KEY `fk_companies_currency` (`base_currency_id`),
  ADD KEY `fk_companies_city` (`city_id`);

--
-- Indexes for table `company_financial_settings`
--
ALTER TABLE `company_financial_settings`
  ADD PRIMARY KEY (`company_id`),
  ADD KEY `fk_company_fin_settings_user` (`updated_by_user_id`);

--
-- Indexes for table `company_images`
--
ALTER TABLE `company_images`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_company_image_order` (`company_id`,`image_order`),
  ADD KEY `idx_company_images_status_order` (`company_id`,`status`,`image_order`);

--
-- Indexes for table `company_settlements`
--
ALTER TABLE `company_settlements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_settlements_company` (`company_id`),
  ADD KEY `fk_settlements_agent` (`agent_id`),
  ADD KEY `fk_settlements_currency` (`currency_id`),
  ADD KEY `fk_settlements_user` (`created_by_user_id`);

--
-- Indexes for table `company_users`
--
ALTER TABLE `company_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_company_user` (`company_id`,`user_id`),
  ADD KEY `fk_company_users_user` (`user_id`);

--
-- Indexes for table `contact_channels`
--
ALTER TABLE `contact_channels`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_contact_channels_status_order` (`status`,`sort_order`,`id`),
  ADD KEY `fk_contact_channels_created_by` (`created_by`),
  ADD KEY `fk_contact_channels_updated_by` (`updated_by`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_contact_messages_status_created` (`status`,`created_at`),
  ADD KEY `idx_contact_messages_email` (`email`);

--
-- Indexes for table `countries`
--
ALTER TABLE `countries`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `fk_customers_country` (`country_id`),
  ADD KEY `fk_customers_city` (`city_id`);

--
-- Indexes for table `exchange_rates`
--
ALTER TABLE `exchange_rates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_exchange_pair_date` (`base_currency_id`,`quote_currency_id`,`effective_at`),
  ADD KEY `fk_exchange_quote_currency` (`quote_currency_id`),
  ADD KEY `fk_exchange_created_by` (`created_by`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_expenses_company` (`company_id`),
  ADD KEY `fk_expenses_currency` (`currency_id`),
  ADD KEY `fk_expenses_user` (`recorded_by_user_id`);

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_languages_code` (`code`),
  ADD KEY `idx_languages_active` (`is_active`,`is_default`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_login_attempts_email_ip_date` (`email`,`ip_address`,`attempted_at`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_notifications_user_read` (`user_id`,`read_at`,`created_at`),
  ADD KEY `fk_notifications_company` (`company_id`);

--
-- Indexes for table `otp_challenges`
--
ALTER TABLE `otp_challenges`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_otp_challenge_id` (`challenge_id`),
  ADD KEY `idx_otp_destination_created` (`destination_hash`,`created_at`),
  ADD KEY `idx_otp_ip_created` (`ip_address`,`created_at`),
  ADD KEY `idx_otp_status_expires` (`status`,`expires_at`),
  ADD KEY `idx_otp_user_created` (`user_id`,`created_at`);

--
-- Indexes for table `otp_provider_settings`
--
ALTER TABLE `otp_provider_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_otp_provider_settings_user` (`updated_by_user_id`);

--
-- Indexes for table `otp_registration_payloads`
--
ALTER TABLE `otp_registration_payloads`
  ADD PRIMARY KEY (`challenge_id`),
  ADD KEY `fk_otp_registration_country` (`country_id`),
  ADD KEY `fk_otp_registration_city` (`city_id`);

--
-- Indexes for table `otp_settings`
--
ALTER TABLE `otp_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_otp_settings_user` (`updated_by_user_id`);

--
-- Indexes for table `passengers`
--
ALTER TABLE `passengers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_passengers_passport` (`passport_number`),
  ADD KEY `fk_passengers_customer` (`customer_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_payments_booking` (`booking_id`),
  ADD KEY `fk_payments_currency` (`currency_id`),
  ADD KEY `fk_payments_receiver` (`received_by_user_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `public_page_settings`
--
ALTER TABLE `public_page_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `page_key` (`page_key`);

--
-- Indexes for table `refunds`
--
ALTER TABLE `refunds`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_refunds_payment` (`payment_id`),
  ADD KEY `fk_refunds_currency` (`currency_id`),
  ADD KEY `fk_refunds_approver` (`approved_by_user_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`role_id`,`permission_id`),
  ADD KEY `fk_role_permissions_permission` (`permission_id`);

--
-- Indexes for table `routes`
--
ALTER TABLE `routes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_routes_company_code` (`company_id`,`code`),
  ADD KEY `fk_routes_created_by` (`created_by`);

--
-- Indexes for table `route_segments`
--
ALTER TABLE `route_segments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_route_segment` (`route_id`,`origin_stop_id`,`destination_stop_id`),
  ADD KEY `idx_segment_search` (`route_id`,`origin_order`,`destination_order`),
  ADD KEY `fk_segments_origin` (`origin_stop_id`),
  ADD KEY `fk_segments_destination` (`destination_stop_id`);

--
-- Indexes for table `route_stops`
--
ALTER TABLE `route_stops`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_route_stop_order` (`route_id`,`stop_order`),
  ADD UNIQUE KEY `uq_route_station` (`route_id`,`station_id`),
  ADD KEY `fk_route_stops_station` (`station_id`);

--
-- Indexes for table `route_subroutes`
--
ALTER TABLE `route_subroutes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_subroutes_company_status` (`company_id`,`status`),
  ADD KEY `idx_subroutes_cities` (`origin_city_id`,`destination_city_id`),
  ADD KEY `fk_subroutes_destination_city` (`destination_city_id`),
  ADD KEY `fk_subroutes_currency` (`currency_id`),
  ADD KEY `fk_subroutes_created_by` (`created_by`);

--
-- Indexes for table `route_subroute_links`
--
ALTER TABLE `route_subroute_links`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_route_subroute` (`route_id`,`subroute_id`),
  ADD UNIQUE KEY `uq_route_subroute_order` (`route_id`,`stop_order`),
  ADD KEY `fk_route_subroute_links_subroute` (`subroute_id`),
  ADD KEY `fk_route_subroute_links_segment` (`route_segment_id`);

--
-- Indexes for table `segment_prices`
--
ALTER TABLE `segment_prices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_segment_prices_lookup` (`company_id`,`route_segment_id`,`currency_id`,`starts_at`,`ends_at`),
  ADD KEY `fk_segment_prices_segment` (`route_segment_id`),
  ADD KEY `fk_segment_prices_currency` (`currency_id`),
  ADD KEY `fk_segment_prices_creator` (`created_by`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stations`
--
ALTER TABLE `stations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_stations_city_name` (`city_id`,`name_ar`);

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ticket_number` (`ticket_number`),
  ADD UNIQUE KEY `qr_token` (`qr_token`),
  ADD KEY `fk_tickets_booking` (`booking_id`),
  ADD KEY `fk_tickets_passenger` (`booking_passenger_id`),
  ADD KEY `fk_tickets_seat` (`booking_seat_id`),
  ADD KEY `fk_tickets_currency` (`currency_id`);

--
-- Indexes for table `translations`
--
ALTER TABLE `translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_translations_language_key` (`language_id`,`translation_key_id`),
  ADD KEY `idx_translations_key` (`translation_key_id`),
  ADD KEY `fk_translations_user` (`updated_by`);

--
-- Indexes for table `translation_keys`
--
ALTER TABLE `translation_keys`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_translation_keys_name` (`key_name`);

--
-- Indexes for table `trips`
--
ALTER TABLE `trips`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_trips_company_number_date` (`company_id`,`trip_number`,`departure_at`),
  ADD KEY `idx_trips_search` (`company_id`,`route_id`,`status`,`departure_at`),
  ADD KEY `idx_trips_route_subroute` (`route_subroute_id`),
  ADD KEY `idx_trips_recurrence_group` (`recurrence_group`,`departure_at`),
  ADD KEY `fk_trips_route` (`route_id`),
  ADD KEY `fk_trips_bus` (`bus_id`),
  ADD KEY `fk_trips_creator` (`created_by`);

--
-- Indexes for table `trip_display_settings`
--
ALTER TABLE `trip_display_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `trip_price_change_logs`
--
ALTER TABLE `trip_price_change_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_trip_price_change_trip_segment` (`trip_id`,`route_segment_id`,`created_at`),
  ADD KEY `fk_trip_price_change_segment` (`route_segment_id`),
  ADD KEY `fk_trip_price_change_currency` (`currency_id`),
  ADD KEY `fk_trip_price_change_user` (`changed_by`);

--
-- Indexes for table `trip_reviews`
--
ALTER TABLE `trip_reviews`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_trip_reviews_booking` (`booking_id`),
  ADD KEY `idx_trip_reviews_trip_status` (`trip_id`,`status`),
  ADD KEY `fk_trip_reviews_customer` (`customer_id`);

--
-- Indexes for table `trip_seat_inventory`
--
ALTER TABLE `trip_seat_inventory`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_trip_inventory_seat` (`trip_id`,`bus_seat_id`),
  ADD KEY `fk_trip_inventory_seat` (`bus_seat_id`);

--
-- Indexes for table `trip_segment_prices`
--
ALTER TABLE `trip_segment_prices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_trip_segment_price` (`trip_id`,`route_segment_id`,`currency_id`),
  ADD KEY `fk_trip_segment_prices_segment` (`route_segment_id`),
  ADD KEY `fk_trip_segment_prices_currency` (`currency_id`),
  ADD KEY `fk_trip_segment_prices_source` (`source_price_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- Indexes for table `user_devices`
--
ALTER TABLE `user_devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_device` (`user_id`,`device_identifier`);

--
-- Indexes for table `user_language_preferences`
--
ALTER TABLE `user_language_preferences`
  ADD PRIMARY KEY (`user_id`),
  ADD KEY `fk_user_language_language` (`language_id`);

--
-- Indexes for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_roles_scope` (`user_id`,`role_id`,`company_id`),
  ADD KEY `fk_user_roles_role` (`role_id`),
  ADD KEY `fk_user_roles_company` (`company_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `account_transactions`
--
ALTER TABLE `account_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `agents`
--
ALTER TABLE `agents`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `agent_commissions`
--
ALTER TABLE `agent_commissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `agent_wallets`
--
ALTER TABLE `agent_wallets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `agent_wallet_transactions`
--
ALTER TABLE `agent_wallet_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `api_tokens`
--
ALTER TABLE `api_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `banks`
--
ALTER TABLE `banks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `booking_passengers`
--
ALTER TABLE `booking_passengers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `booking_seats`
--
ALTER TABLE `booking_seats`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `booking_segments`
--
ALTER TABLE `booking_segments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `buses`
--
ALTER TABLE `buses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `bus_seats`
--
ALTER TABLE `bus_seats`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `cities`
--
ALTER TABLE `cities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `companies`
--
ALTER TABLE `companies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `company_images`
--
ALTER TABLE `company_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `company_settlements`
--
ALTER TABLE `company_settlements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `company_users`
--
ALTER TABLE `company_users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contact_channels`
--
ALTER TABLE `contact_channels`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `countries`
--
ALTER TABLE `countries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `exchange_rates`
--
ALTER TABLE `exchange_rates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `otp_challenges`
--
ALTER TABLE `otp_challenges`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `passengers`
--
ALTER TABLE `passengers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48973;

--
-- AUTO_INCREMENT for table `public_page_settings`
--
ALTER TABLE `public_page_settings`
  MODIFY `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=185;

--
-- AUTO_INCREMENT for table `refunds`
--
ALTER TABLE `refunds`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10376;

--
-- AUTO_INCREMENT for table `routes`
--
ALTER TABLE `routes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `route_segments`
--
ALTER TABLE `route_segments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `route_stops`
--
ALTER TABLE `route_stops`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `route_subroutes`
--
ALTER TABLE `route_subroutes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `route_subroute_links`
--
ALTER TABLE `route_subroute_links`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `segment_prices`
--
ALTER TABLE `segment_prices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `stations`
--
ALTER TABLE `stations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `translations`
--
ALTER TABLE `translations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `translation_keys`
--
ALTER TABLE `translation_keys`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `trips`
--
ALTER TABLE `trips`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `trip_price_change_logs`
--
ALTER TABLE `trip_price_change_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `trip_reviews`
--
ALTER TABLE `trip_reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `trip_seat_inventory`
--
ALTER TABLE `trip_seat_inventory`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=333;

--
-- AUTO_INCREMENT for table `trip_segment_prices`
--
ALTER TABLE `trip_segment_prices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `user_devices`
--
ALTER TABLE `user_devices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_roles`
--
ALTER TABLE `user_roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- قيود الجداول المحفوظة
--

--
-- القيود للجدول `accounts`
--
ALTER TABLE `accounts`
  ADD CONSTRAINT `fk_accounts_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_accounts_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`);

--
-- القيود للجدول `account_transactions`
--
ALTER TABLE `account_transactions`
  ADD CONSTRAINT `fk_account_transactions_account` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`),
  ADD CONSTRAINT `fk_account_transactions_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_account_transactions_user` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `agents`
--
ALTER TABLE `agents`
  ADD CONSTRAINT `fk_agents_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_agents_country` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`),
  ADD CONSTRAINT `fk_agents_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `agent_commissions`
--
ALTER TABLE `agent_commissions`
  ADD CONSTRAINT `fk_agent_commissions_agent` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`),
  ADD CONSTRAINT `fk_agent_commissions_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_agent_commissions_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`);

--
-- القيود للجدول `agent_wallets`
--
ALTER TABLE `agent_wallets`
  ADD CONSTRAINT `fk_agent_wallet_agent` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_agent_wallet_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`);

--
-- القيود للجدول `agent_wallet_transactions`
--
ALTER TABLE `agent_wallet_transactions`
  ADD CONSTRAINT `fk_wallet_transactions_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_wallet_transactions_user` FOREIGN KEY (`performed_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_wallet_transactions_wallet` FOREIGN KEY (`agent_wallet_id`) REFERENCES `agent_wallets` (`id`);

--
-- القيود للجدول `api_tokens`
--
ALTER TABLE `api_tokens`
  ADD CONSTRAINT `fk_api_tokens_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `banks`
--
ALTER TABLE `banks`
  ADD CONSTRAINT `fk_banks_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`);

--
-- القيود للجدول `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `fk_bookings_agent` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_bookings_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`),
  ADD CONSTRAINT `fk_bookings_creator` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_bookings_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `fk_bookings_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_bookings_trip` FOREIGN KEY (`trip_id`) REFERENCES `trips` (`id`);

--
-- القيود للجدول `booking_passengers`
--
ALTER TABLE `booking_passengers`
  ADD CONSTRAINT `fk_booking_passengers_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_booking_passengers_passenger` FOREIGN KEY (`passenger_id`) REFERENCES `passengers` (`id`);

--
-- القيود للجدول `booking_seats`
--
ALTER TABLE `booking_seats`
  ADD CONSTRAINT `fk_booking_seats_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_booking_seats_bus_seat` FOREIGN KEY (`bus_seat_id`) REFERENCES `bus_seats` (`id`),
  ADD CONSTRAINT `fk_booking_seats_passenger` FOREIGN KEY (`booking_passenger_id`) REFERENCES `booking_passengers` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `booking_segments`
--
ALTER TABLE `booking_segments`
  ADD CONSTRAINT `fk_booking_segments_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_booking_segments_route_segment` FOREIGN KEY (`route_segment_id`) REFERENCES `route_segments` (`id`);

--
-- القيود للجدول `buses`
--
ALTER TABLE `buses`
  ADD CONSTRAINT `fk_buses_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `bus_seats`
--
ALTER TABLE `bus_seats`
  ADD CONSTRAINT `fk_bus_seats_bus` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `cities`
--
ALTER TABLE `cities`
  ADD CONSTRAINT `fk_cities_country` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `companies`
--
ALTER TABLE `companies`
  ADD CONSTRAINT `fk_companies_city` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_companies_country` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`),
  ADD CONSTRAINT `fk_companies_currency` FOREIGN KEY (`base_currency_id`) REFERENCES `currencies` (`id`);

--
-- القيود للجدول `company_financial_settings`
--
ALTER TABLE `company_financial_settings`
  ADD CONSTRAINT `fk_company_fin_settings_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_company_fin_settings_user` FOREIGN KEY (`updated_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `company_images`
--
ALTER TABLE `company_images`
  ADD CONSTRAINT `fk_company_images_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `company_settlements`
--
ALTER TABLE `company_settlements`
  ADD CONSTRAINT `fk_settlements_agent` FOREIGN KEY (`agent_id`) REFERENCES `agents` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_settlements_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_settlements_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `fk_settlements_user` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `company_users`
--
ALTER TABLE `company_users`
  ADD CONSTRAINT `fk_company_users_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_company_users_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `contact_channels`
--
ALTER TABLE `contact_channels`
  ADD CONSTRAINT `fk_contact_channels_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_contact_channels_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `fk_customers_city` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_customers_country` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`),
  ADD CONSTRAINT `fk_customers_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `exchange_rates`
--
ALTER TABLE `exchange_rates`
  ADD CONSTRAINT `fk_exchange_base_currency` FOREIGN KEY (`base_currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `fk_exchange_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_exchange_quote_currency` FOREIGN KEY (`quote_currency_id`) REFERENCES `currencies` (`id`);

--
-- القيود للجدول `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `fk_expenses_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_expenses_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `fk_expenses_user` FOREIGN KEY (`recorded_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notifications_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `otp_challenges`
--
ALTER TABLE `otp_challenges`
  ADD CONSTRAINT `fk_otp_challenges_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `otp_provider_settings`
--
ALTER TABLE `otp_provider_settings`
  ADD CONSTRAINT `fk_otp_provider_settings_user` FOREIGN KEY (`updated_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `otp_registration_payloads`
--
ALTER TABLE `otp_registration_payloads`
  ADD CONSTRAINT `fk_otp_registration_challenge` FOREIGN KEY (`challenge_id`) REFERENCES `otp_challenges` (`challenge_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_otp_registration_city` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_otp_registration_country` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`);

--
-- القيود للجدول `otp_settings`
--
ALTER TABLE `otp_settings`
  ADD CONSTRAINT `fk_otp_settings_user` FOREIGN KEY (`updated_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `passengers`
--
ALTER TABLE `passengers`
  ADD CONSTRAINT `fk_passengers_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_payments_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_payments_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `fk_payments_receiver` FOREIGN KEY (`received_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `refunds`
--
ALTER TABLE `refunds`
  ADD CONSTRAINT `fk_refunds_approver` FOREIGN KEY (`approved_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_refunds_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `fk_refunds_payment` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `fk_role_permissions_permission` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_role_permissions_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `routes`
--
ALTER TABLE `routes`
  ADD CONSTRAINT `fk_routes_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_routes_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `route_segments`
--
ALTER TABLE `route_segments`
  ADD CONSTRAINT `fk_segments_destination` FOREIGN KEY (`destination_stop_id`) REFERENCES `route_stops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_segments_origin` FOREIGN KEY (`origin_stop_id`) REFERENCES `route_stops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_segments_route` FOREIGN KEY (`route_id`) REFERENCES `routes` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `route_stops`
--
ALTER TABLE `route_stops`
  ADD CONSTRAINT `fk_route_stops_route` FOREIGN KEY (`route_id`) REFERENCES `routes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_route_stops_station` FOREIGN KEY (`station_id`) REFERENCES `stations` (`id`);

--
-- القيود للجدول `route_subroutes`
--
ALTER TABLE `route_subroutes`
  ADD CONSTRAINT `fk_subroutes_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_subroutes_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_subroutes_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `fk_subroutes_destination_city` FOREIGN KEY (`destination_city_id`) REFERENCES `cities` (`id`),
  ADD CONSTRAINT `fk_subroutes_origin_city` FOREIGN KEY (`origin_city_id`) REFERENCES `cities` (`id`);

--
-- القيود للجدول `route_subroute_links`
--
ALTER TABLE `route_subroute_links`
  ADD CONSTRAINT `fk_route_subroute_links_route` FOREIGN KEY (`route_id`) REFERENCES `routes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_route_subroute_links_segment` FOREIGN KEY (`route_segment_id`) REFERENCES `route_segments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_route_subroute_links_subroute` FOREIGN KEY (`subroute_id`) REFERENCES `route_subroutes` (`id`);

--
-- القيود للجدول `segment_prices`
--
ALTER TABLE `segment_prices`
  ADD CONSTRAINT `fk_segment_prices_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_segment_prices_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_segment_prices_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `fk_segment_prices_segment` FOREIGN KEY (`route_segment_id`) REFERENCES `route_segments` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `stations`
--
ALTER TABLE `stations`
  ADD CONSTRAINT `fk_stations_city` FOREIGN KEY (`city_id`) REFERENCES `cities` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `fk_tickets_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_tickets_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `fk_tickets_passenger` FOREIGN KEY (`booking_passenger_id`) REFERENCES `booking_passengers` (`id`),
  ADD CONSTRAINT `fk_tickets_seat` FOREIGN KEY (`booking_seat_id`) REFERENCES `booking_seats` (`id`);

--
-- القيود للجدول `translations`
--
ALTER TABLE `translations`
  ADD CONSTRAINT `fk_translations_key` FOREIGN KEY (`translation_key_id`) REFERENCES `translation_keys` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_translations_language` FOREIGN KEY (`language_id`) REFERENCES `languages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_translations_user` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `trips`
--
ALTER TABLE `trips`
  ADD CONSTRAINT `fk_trips_bus` FOREIGN KEY (`bus_id`) REFERENCES `buses` (`id`),
  ADD CONSTRAINT `fk_trips_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_trips_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_trips_route` FOREIGN KEY (`route_id`) REFERENCES `routes` (`id`),
  ADD CONSTRAINT `fk_trips_subroute` FOREIGN KEY (`route_subroute_id`) REFERENCES `route_subroutes` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `trip_price_change_logs`
--
ALTER TABLE `trip_price_change_logs`
  ADD CONSTRAINT `fk_trip_price_change_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `fk_trip_price_change_segment` FOREIGN KEY (`route_segment_id`) REFERENCES `route_segments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_trip_price_change_trip` FOREIGN KEY (`trip_id`) REFERENCES `trips` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_trip_price_change_user` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- القيود للجدول `trip_reviews`
--
ALTER TABLE `trip_reviews`
  ADD CONSTRAINT `fk_trip_reviews_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_trip_reviews_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_trip_reviews_trip` FOREIGN KEY (`trip_id`) REFERENCES `trips` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `trip_seat_inventory`
--
ALTER TABLE `trip_seat_inventory`
  ADD CONSTRAINT `fk_trip_inventory_seat` FOREIGN KEY (`bus_seat_id`) REFERENCES `bus_seats` (`id`),
  ADD CONSTRAINT `fk_trip_inventory_trip` FOREIGN KEY (`trip_id`) REFERENCES `trips` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `trip_segment_prices`
--
ALTER TABLE `trip_segment_prices`
  ADD CONSTRAINT `fk_trip_segment_prices_currency` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`),
  ADD CONSTRAINT `fk_trip_segment_prices_segment` FOREIGN KEY (`route_segment_id`) REFERENCES `route_segments` (`id`),
  ADD CONSTRAINT `fk_trip_segment_prices_source` FOREIGN KEY (`source_price_id`) REFERENCES `segment_prices` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_trip_segment_prices_trip` FOREIGN KEY (`trip_id`) REFERENCES `trips` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `user_devices`
--
ALTER TABLE `user_devices`
  ADD CONSTRAINT `fk_user_devices_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `user_language_preferences`
--
ALTER TABLE `user_language_preferences`
  ADD CONSTRAINT `fk_user_language_language` FOREIGN KEY (`language_id`) REFERENCES `languages` (`id`),
  ADD CONSTRAINT `fk_user_language_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- القيود للجدول `user_roles`
--
ALTER TABLE `user_roles`
  ADD CONSTRAINT `fk_user_roles_company` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_user_roles_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_user_roles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
