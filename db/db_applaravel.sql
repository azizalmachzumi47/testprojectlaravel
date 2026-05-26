-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: May 26, 2026 at 08:10 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_applaravel`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `departemen`
--

CREATE TABLE `departemen` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_departemen` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departemen`
--

INSERT INTO `departemen` (`id`, `nama_departemen`, `created_at`, `updated_at`) VALUES
(1, 'Engineering', '2025-03-17 08:17:37', '2025-03-17 08:17:37'),
(3, 'Sales', '2025-03-17 08:59:26', '2025-03-17 08:59:26'),
(4, 'RnD', '2025-03-17 08:59:38', '2025-03-17 08:59:38'),
(5, 'Ppic', '2025-03-17 08:59:51', '2025-03-17 08:59:51'),
(6, 'Akunting', '2025-03-17 09:00:10', '2025-03-17 09:00:10'),
(7, 'Qa', '2025-03-17 09:00:24', '2025-03-17 09:00:24'),
(8, 'Qc', '2025-03-17 09:00:32', '2025-03-17 09:00:32'),
(9, 'Produksi', '2025-03-17 09:00:42', '2025-03-17 09:00:42'),
(10, 'Hrga', '2025-03-17 09:00:56', '2025-03-17 09:00:56'),
(11, 'Purchase', '2025-03-17 09:01:11', '2025-03-26 04:41:07'),
(12, 'Legal', '2025-03-17 09:01:30', '2025-03-17 09:01:30'),
(13, 'Dashboard', '2025-03-17 09:36:54', '2025-03-17 09:36:54'),
(14, 'Dirlucas', '2025-03-26 04:38:39', '2025-03-26 04:38:39'),
(15, 'Dirmarin', '2025-03-26 04:38:55', '2025-03-26 04:38:55');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `loguser`
--

CREATE TABLE `loguser` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_id` int NOT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `method` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `datavalues` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activity` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `loguser`
--

INSERT INTO `loguser` (`id`, `name`, `email`, `role_id`, `user_agent`, `url`, `method`, `datavalues`, `activity`, `action`, `ip`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Login\"}', 'Login', 'LOGIN', '127.0.0.1', '2026-05-23 06:42:25', '2026-05-23 06:42:25'),
(2, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Menu Login\"}', 'Menu Login', 'Login', '127.0.0.1', '2026-05-23 06:42:26', '2026-05-23 06:42:26'),
(3, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 06:42:26', '2026-05-23 06:42:26'),
(4, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/logout', 'POST', '{\"akses\":\"Logout\"}', 'Logout', 'LOGOUT', '127.0.0.1', '2026-05-23 06:43:28', '2026-05-23 06:43:28'),
(5, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Login\"}', 'Login', 'LOGIN', '127.0.0.1', '2026-05-23 06:53:30', '2026-05-23 06:53:30'),
(6, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Menu Login\"}', 'Menu Login', 'Login', '127.0.0.1', '2026-05-23 06:53:31', '2026-05-23 06:53:31'),
(7, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 06:53:32', '2026-05-23 06:53:32'),
(8, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 06:53:46', '2026-05-23 06:53:46'),
(9, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/addmenu', 'POST', '{\"menu\":\"Data Master\",\"icon_menu\":\"fa fa-fw fa-database\"}', 'Add Menu', 'CREATE', '127.0.0.1', '2026-05-23 06:58:03', '2026-05-23 06:58:03'),
(10, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/addmenu', 'POST', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 06:58:03', '2026-05-23 06:58:03'),
(11, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 06:58:03', '2026-05-23 06:58:03'),
(12, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 06:58:13', '2026-05-23 06:58:13'),
(13, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/role', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 06:58:18', '2026-05-23 06:58:18'),
(14, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/roleaccess/1', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 06:58:26', '2026-05-23 06:58:26'),
(15, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/roleaccess/1', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 06:58:35', '2026-05-23 06:58:35'),
(16, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/changeAccess', 'POST', '\"Role_akses\"', '1', 'update', '127.0.0.1', '2026-05-23 06:58:42', '2026-05-23 06:58:42'),
(17, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/roleaccess/1', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 06:58:46', '2026-05-23 06:58:46'),
(18, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 06:58:57', '2026-05-23 06:58:57'),
(19, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 06:59:17', '2026-05-23 06:59:17'),
(20, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 06:59:25', '2026-05-23 06:59:25'),
(21, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/role', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 06:59:37', '2026-05-23 06:59:37'),
(22, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/role', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 07:02:32', '2026-05-23 07:02:32'),
(23, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/role', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 07:02:50', '2026-05-23 07:02:50'),
(24, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/role', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 07:05:53', '2026-05-23 07:05:53'),
(25, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/role', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 07:06:08', '2026-05-23 07:06:08'),
(26, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 07:06:36', '2026-05-23 07:06:36'),
(27, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'POST', '{\"title\":\"Master Kategori COA\",\"menu_id\":\"7\",\"url\":\"data_master\",\"is_active\":\"1\"}', 'Add SubMenu', 'CREATE', '127.0.0.1', '2026-05-23 07:07:43', '2026-05-23 07:07:43'),
(28, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'POST', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 07:07:43', '2026-05-23 07:07:43'),
(29, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 07:07:43', '2026-05-23 07:07:43'),
(30, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'POST', '{\"title\":\"Master Chart of Account\",\"menu_id\":\"7\",\"url\":\"data_master\\/master_chart_ofaccount\",\"is_active\":\"1\"}', 'Add SubMenu', 'CREATE', '127.0.0.1', '2026-05-23 07:08:34', '2026-05-23 07:08:34'),
(31, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'POST', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 07:08:34', '2026-05-23 07:08:34'),
(32, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 07:08:34', '2026-05-23 07:08:34'),
(33, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 07:46:28', '2026-05-23 07:46:28'),
(34, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 07:46:38', '2026-05-23 07:46:38'),
(35, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 07:55:46', '2026-05-23 07:55:46'),
(36, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 07:58:04', '2026-05-23 07:58:04'),
(37, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 07:58:38', '2026-05-23 07:58:38'),
(38, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:02:31', '2026-05-23 08:02:31'),
(39, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:04:37', '2026-05-23 08:04:37'),
(40, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:05:09', '2026-05-23 08:05:09'),
(41, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:05:36', '2026-05-23 08:05:36'),
(42, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:13:59', '2026-05-23 08:13:59'),
(43, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:14:37', '2026-05-23 08:14:37'),
(44, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:14:54', '2026-05-23 08:14:54'),
(45, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:15:21', '2026-05-23 08:15:21'),
(46, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:16:57', '2026-05-23 08:16:57'),
(47, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:18:08', '2026-05-23 08:18:08'),
(48, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:18:25', '2026-05-23 08:18:25'),
(49, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/logout', 'POST', '{\"akses\":\"Logout\"}', 'Logout', 'LOGOUT', '127.0.0.1', '2026-05-23 08:22:37', '2026-05-23 08:22:37'),
(50, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Login\"}', 'Login', 'LOGIN', '127.0.0.1', '2026-05-23 08:26:00', '2026-05-23 08:26:00'),
(51, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Menu Login\"}', 'Menu Login', 'Login', '127.0.0.1', '2026-05-23 08:26:00', '2026-05-23 08:26:00'),
(52, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 08:26:00', '2026-05-23 08:26:00'),
(53, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 08:27:49', '2026-05-23 08:27:49'),
(54, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 08:28:16', '2026-05-23 08:28:16'),
(55, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 08:29:06', '2026-05-23 08:29:06'),
(56, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 08:30:03', '2026-05-23 08:30:03'),
(57, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:30:44', '2026-05-23 08:30:44'),
(58, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:31:22', '2026-05-23 08:31:22'),
(59, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:35:21', '2026-05-23 08:35:21'),
(60, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"nama\":\"Salary\"}', 'Add Master Kategori COA', 'CREATE', '127.0.0.1', '2026-05-23 08:35:39', '2026-05-23 08:35:39'),
(61, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:35:39', '2026-05-23 08:35:39'),
(62, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:35:39', '2026-05-23 08:35:39'),
(63, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:38:07', '2026-05-23 08:38:07'),
(64, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/editkategoricoa_action/1', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:38:24', '2026-05-23 08:38:24'),
(65, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:40:35', '2026-05-23 08:40:35'),
(66, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/editkategoricoa_action/1', 'POST', '{\"id_master_kategori_coa\":\"1\",\"nama\":\"Salary X\"}', 'Edit Master Kategori COA berhasil', 'UPDATE', '127.0.0.1', '2026-05-23 08:40:43', '2026-05-23 08:40:43'),
(67, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/editkategoricoa_action/1', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:40:43', '2026-05-23 08:40:43'),
(68, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:40:43', '2026-05-23 08:40:43'),
(69, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:42:48', '2026-05-23 08:42:48'),
(70, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/delete_kategori_coa/1', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:42:57', '2026-05-23 08:42:57'),
(71, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:45:21', '2026-05-23 08:45:21'),
(72, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/delete_kategori_coa/1', 'GET', '{\"id_master_kategori_coa\":\"1\",\"nama\":\"Salary X\"}', 'Delete Master Kategori COA', 'DELETE', '127.0.0.1', '2026-05-23 08:45:32', '2026-05-23 08:45:32'),
(73, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/delete_kategori_coa/1', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:45:32', '2026-05-23 08:45:32'),
(74, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:45:32', '2026-05-23 08:45:32'),
(75, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:46:20', '2026-05-23 08:46:20'),
(76, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"nama\":\"Salary\"}', 'Add Master Kategori COA', 'CREATE', '127.0.0.1', '2026-05-23 08:46:32', '2026-05-23 08:46:32'),
(77, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:46:32', '2026-05-23 08:46:32'),
(78, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:46:32', '2026-05-23 08:46:32'),
(79, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"nama\":\"Other Income\"}', 'Add Master Kategori COA', 'CREATE', '127.0.0.1', '2026-05-23 08:46:45', '2026-05-23 08:46:45'),
(80, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:46:45', '2026-05-23 08:46:45'),
(81, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:46:45', '2026-05-23 08:46:45'),
(82, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"nama\":\"Family Expense\"}', 'Add Master Kategori COA', 'CREATE', '127.0.0.1', '2026-05-23 08:46:58', '2026-05-23 08:46:58'),
(83, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:46:58', '2026-05-23 08:46:58'),
(84, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:46:58', '2026-05-23 08:46:58'),
(85, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"nama\":\"Transport Expense\"}', 'Add Master Kategori COA', 'CREATE', '127.0.0.1', '2026-05-23 08:47:14', '2026-05-23 08:47:14'),
(86, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:47:14', '2026-05-23 08:47:14'),
(87, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:47:15', '2026-05-23 08:47:15'),
(88, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"nama\":\"Meal Expense\"}', 'Add Master Kategori COA', 'CREATE', '127.0.0.1', '2026-05-23 08:47:30', '2026-05-23 08:47:30'),
(89, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:47:30', '2026-05-23 08:47:30'),
(90, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:47:30', '2026-05-23 08:47:30'),
(91, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 08:48:22', '2026-05-23 08:48:22'),
(92, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 08:52:04', '2026-05-23 08:52:04'),
(93, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:52:20', '2026-05-23 08:52:20'),
(94, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:59:15', '2026-05-23 08:59:15'),
(95, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 08:59:58', '2026-05-23 08:59:58'),
(96, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:05:09', '2026-05-23 09:05:09'),
(97, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:07:30', '2026-05-23 09:07:30'),
(98, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:08:59', '2026-05-23 09:08:59'),
(99, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:09:20', '2026-05-23 09:09:20'),
(100, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:10:07', '2026-05-23 09:10:07'),
(101, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:12:19', '2026-05-23 09:12:19'),
(102, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:12:29', '2026-05-23 09:12:29'),
(103, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:13:57', '2026-05-23 09:13:57'),
(104, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:17:23', '2026-05-23 09:17:23'),
(105, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:19:18', '2026-05-23 09:19:18'),
(106, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:20:03', '2026-05-23 09:20:03'),
(107, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:22:20', '2026-05-23 09:22:20'),
(108, 'Admin', 'admin@gmail.com', 1, 'Chrome - AndroidOS', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:23:02', '2026-05-23 09:23:02'),
(109, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:30:07', '2026-05-23 09:30:07'),
(110, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"id_master_kategori_coa\":\"1\",\"kode\":\"401\",\"nama\":\"Gaji Karyawan\",\"kategori\":\"Salary\"}', 'Add Master Chart of Account', 'CREATE', '127.0.0.1', '2026-05-23 09:30:37', '2026-05-23 09:30:37'),
(111, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:30:37', '2026-05-23 09:30:37'),
(112, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:30:37', '2026-05-23 09:30:37'),
(113, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:32:30', '2026-05-23 09:32:30'),
(114, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:34:35', '2026-05-23 09:34:35'),
(115, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/editchart_ofaccount_action/1', 'POST', '{\"id_mchart_ofaccount\":\"1\",\"id_master_kategori_coa\":\"2\",\"kode\":\"401\",\"nama\":\"Gaji Karyawan\",\"kategori\":\"Other Income\"}', 'Edit Master Chart of Account', 'UPDATE', '127.0.0.1', '2026-05-23 09:34:46', '2026-05-23 09:34:46'),
(116, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/editchart_ofaccount_action/1', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:34:46', '2026-05-23 09:34:46'),
(117, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:34:46', '2026-05-23 09:34:46'),
(118, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:35:38', '2026-05-23 09:35:38'),
(119, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/delete_chart_ofaccount/1', 'GET', '{\"id_master_kategori_coa\":\"1\",\"nama\":\"Salary\"}', 'Delete Master Chart of Account', 'DELETE', '127.0.0.1', '2026-05-23 09:35:47', '2026-05-23 09:35:47'),
(120, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/delete_chart_ofaccount/1', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:35:47', '2026-05-23 09:35:47'),
(121, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:35:47', '2026-05-23 09:35:47'),
(122, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:35:56', '2026-05-23 09:35:56'),
(123, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:36:50', '2026-05-23 09:36:50'),
(124, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/delete_chart_ofaccount/1', 'GET', '{\"id_master_kategori_coa\":\"1\",\"nama\":\"Gaji Karyawan\"}', 'Delete Master Chart of Account', 'DELETE', '127.0.0.1', '2026-05-23 09:37:07', '2026-05-23 09:37:07'),
(125, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/delete_chart_ofaccount/1', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:37:07', '2026-05-23 09:37:07'),
(126, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:37:07', '2026-05-23 09:37:07'),
(127, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:37:56', '2026-05-23 09:37:56'),
(128, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"nama\":\"Salary\"}', 'Add Master Kategori COA', 'CREATE', '127.0.0.1', '2026-05-23 09:38:25', '2026-05-23 09:38:25'),
(129, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:38:25', '2026-05-23 09:38:25'),
(130, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:38:26', '2026-05-23 09:38:26'),
(131, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"nama\":\"Other Income\"}', 'Add Master Kategori COA', 'CREATE', '127.0.0.1', '2026-05-23 09:38:40', '2026-05-23 09:38:40'),
(132, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:38:40', '2026-05-23 09:38:40'),
(133, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:38:40', '2026-05-23 09:38:40'),
(134, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"nama\":\"Family Expense\"}', 'Add Master Kategori COA', 'CREATE', '127.0.0.1', '2026-05-23 09:38:53', '2026-05-23 09:38:53'),
(135, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:38:53', '2026-05-23 09:38:53'),
(136, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:38:53', '2026-05-23 09:38:53'),
(137, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"nama\":\"Transport Expense\"}', 'Add Master Kategori COA', 'CREATE', '127.0.0.1', '2026-05-23 09:39:08', '2026-05-23 09:39:08'),
(138, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:39:08', '2026-05-23 09:39:08'),
(139, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:39:09', '2026-05-23 09:39:09'),
(140, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"nama\":\"Meal Expense\"}', 'Add Master Kategori COA', 'CREATE', '127.0.0.1', '2026-05-23 09:39:23', '2026-05-23 09:39:23'),
(141, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addkategori_coa', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:39:23', '2026-05-23 09:39:23'),
(142, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:39:23', '2026-05-23 09:39:23'),
(143, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:39:31', '2026-05-23 09:39:31'),
(144, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"id_master_kategori_coa\":\"1\",\"kode\":\"401\",\"nama\":\"Gaji Karyawan\",\"kategori\":\"Salary\"}', 'Add Master Chart of Account', 'CREATE', '127.0.0.1', '2026-05-23 09:39:55', '2026-05-23 09:39:55'),
(145, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:39:55', '2026-05-23 09:39:55'),
(146, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:39:55', '2026-05-23 09:39:55'),
(147, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/editchart_ofaccount_action/1', 'POST', '{\"id_mchart_ofaccount\":\"1\",\"id_master_kategori_coa\":\"2\",\"kode\":\"401\",\"nama\":\"Gaji Karyawan\",\"kategori\":\"Other Income\"}', 'Edit Master Chart of Account', 'UPDATE', '127.0.0.1', '2026-05-23 09:40:07', '2026-05-23 09:40:07'),
(148, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/editchart_ofaccount_action/1', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:40:07', '2026-05-23 09:40:07'),
(149, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:40:07', '2026-05-23 09:40:07'),
(150, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/delete_chart_ofaccount/1', 'GET', '{\"id_master_kategori_coa\":\"1\",\"nama\":\"Gaji Karyawan\"}', 'Delete Master Chart of Account', 'DELETE', '127.0.0.1', '2026-05-23 09:40:23', '2026-05-23 09:40:23'),
(151, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/delete_chart_ofaccount/1', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:40:23', '2026-05-23 09:40:23'),
(152, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:40:23', '2026-05-23 09:40:23'),
(153, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:40:53', '2026-05-23 09:40:53'),
(154, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"id_master_kategori_coa\":\"1\",\"kode\":\"401\",\"nama\":\"Gaji Karyawan\",\"kategori\":\"Salary\"}', 'Add Master Chart of Account', 'CREATE', '127.0.0.1', '2026-05-23 09:41:14', '2026-05-23 09:41:14'),
(155, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:41:14', '2026-05-23 09:41:14'),
(156, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:41:14', '2026-05-23 09:41:14'),
(157, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"id_master_kategori_coa\":\"1\",\"kode\":\"402\",\"nama\":\"Gaji Ketua MPR\",\"kategori\":\"Salary\"}', 'Add Master Chart of Account', 'CREATE', '127.0.0.1', '2026-05-23 09:41:39', '2026-05-23 09:41:39'),
(158, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:41:39', '2026-05-23 09:41:39'),
(159, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:41:40', '2026-05-23 09:41:40'),
(160, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"id_master_kategori_coa\":\"2\",\"kode\":\"403\",\"nama\":\"Profit Trading\",\"kategori\":\"Other Income\"}', 'Add Master Chart of Account', 'CREATE', '127.0.0.1', '2026-05-23 09:42:10', '2026-05-23 09:42:10'),
(161, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:42:10', '2026-05-23 09:42:10'),
(162, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:42:10', '2026-05-23 09:42:10'),
(163, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"id_master_kategori_coa\":\"3\",\"kode\":\"601\",\"nama\":\"Biaya Sekolah\",\"kategori\":\"Family Expense\"}', 'Add Master Chart of Account', 'CREATE', '127.0.0.1', '2026-05-23 09:42:32', '2026-05-23 09:42:32'),
(164, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:42:32', '2026-05-23 09:42:32'),
(165, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:42:32', '2026-05-23 09:42:32'),
(166, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"id_master_kategori_coa\":\"3\",\"kode\":\"602\",\"nama\":\"Bensin\",\"kategori\":\"Family Expense\"}', 'Add Master Chart of Account', 'CREATE', '127.0.0.1', '2026-05-23 09:42:51', '2026-05-23 09:42:51'),
(167, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:42:51', '2026-05-23 09:42:51'),
(168, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:42:51', '2026-05-23 09:42:51'),
(169, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/editchart_ofaccount_action/5', 'POST', '{\"id_mchart_ofaccount\":\"5\",\"id_master_kategori_coa\":\"4\",\"kode\":\"602\",\"nama\":\"Bensin\",\"kategori\":\"Transport Expense\"}', 'Edit Master Chart of Account', 'UPDATE', '127.0.0.1', '2026-05-23 09:43:03', '2026-05-23 09:43:03'),
(170, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/editchart_ofaccount_action/5', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:43:03', '2026-05-23 09:43:03'),
(171, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:43:04', '2026-05-23 09:43:04'),
(172, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"id_master_kategori_coa\":\"4\",\"kode\":\"603\",\"nama\":\"Parkir\",\"kategori\":\"Transport Expense\"}', 'Add Master Chart of Account', 'CREATE', '127.0.0.1', '2026-05-23 09:43:21', '2026-05-23 09:43:21'),
(173, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:43:21', '2026-05-23 09:43:21'),
(174, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:43:21', '2026-05-23 09:43:21'),
(175, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"id_master_kategori_coa\":\"5\",\"kode\":\"604\",\"nama\":\"Makan Siang\",\"kategori\":\"Meal Expense\"}', 'Add Master Chart of Account', 'CREATE', '127.0.0.1', '2026-05-23 09:43:40', '2026-05-23 09:43:40'),
(176, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:43:40', '2026-05-23 09:43:40'),
(177, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:43:40', '2026-05-23 09:43:40'),
(178, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"id_master_kategori_coa\":\"5\",\"kode\":\"605\",\"nama\":\"Makanan Pokok Bulanan\",\"kategori\":\"Meal Expense\"}', 'Add Master Chart of Account', 'CREATE', '127.0.0.1', '2026-05-23 09:44:07', '2026-05-23 09:44:07'),
(179, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/addchart_ofaccount', 'POST', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:44:07', '2026-05-23 09:44:07'),
(180, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 09:44:07', '2026-05-23 09:44:07'),
(181, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 09:44:29', '2026-05-23 09:44:29'),
(182, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/addmenu', 'POST', '{\"menu\":\"Transaksi\",\"icon_menu\":\"fa fa-fw  fa-file-text\"}', 'Add Menu', 'CREATE', '127.0.0.1', '2026-05-23 09:48:31', '2026-05-23 09:48:31'),
(183, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/addmenu', 'POST', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 09:48:31', '2026-05-23 09:48:31'),
(184, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 09:48:31', '2026-05-23 09:48:31'),
(185, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 09:48:50', '2026-05-23 09:48:50'),
(186, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/role', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 09:49:02', '2026-05-23 09:49:02'),
(187, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/roleaccess/1', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 09:49:11', '2026-05-23 09:49:11'),
(188, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/roleaccess/1', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 09:49:56', '2026-05-23 09:49:56'),
(189, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/roleaccess/1', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 09:52:13', '2026-05-23 09:52:13'),
(190, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/changeAccess', 'POST', '\"Role_akses\"', '1', 'update', '127.0.0.1', '2026-05-23 09:52:20', '2026-05-23 09:52:20'),
(191, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/admin/roleaccess/1', 'GET', '{\"akses\":\"Menu Admin\"}', 'Menu Admin', 'Admin', '127.0.0.1', '2026-05-23 09:52:23', '2026-05-23 09:52:23'),
(192, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 09:52:31', '2026-05-23 09:52:31'),
(193, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 09:52:43', '2026-05-23 09:52:43'),
(194, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'POST', '{\"title\":\"Transaksi\",\"menu_id\":\"8\",\"url\":\"transaksi\",\"is_active\":\"1\"}', 'Add SubMenu', 'CREATE', '127.0.0.1', '2026-05-23 09:53:06', '2026-05-23 09:53:06'),
(195, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'POST', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 09:53:06', '2026-05-23 09:53:06'),
(196, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 09:53:06', '2026-05-23 09:53:06'),
(197, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:00:21', '2026-05-23 10:00:21'),
(198, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:00:39', '2026-05-23 10:00:39'),
(199, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:05:04', '2026-05-23 10:05:04'),
(200, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:08:08', '2026-05-23 10:08:08'),
(201, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:12:20', '2026-05-23 10:12:20'),
(202, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/addtransaksi', 'POST', '{\"id_mchart_ofaccount\":1,\"tanggal\":\"2026-05-24\",\"coa_kode\":401,\"coa_nama\":\"Gaji Karyawan\",\"desc\":\"Gaji Di Persuhaan A\",\"debit\":\"0\",\"credit\":\"5000000\"}', 'Add Transaksi', 'CREATE', '127.0.0.1', '2026-05-23 10:12:58', '2026-05-23 10:12:58'),
(203, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/addtransaksi', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:12:58', '2026-05-23 10:12:58'),
(204, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:12:59', '2026-05-23 10:12:59'),
(205, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:18:04', '2026-05-23 10:18:04');
INSERT INTO `loguser` (`id`, `name`, `email`, `role_id`, `user_agent`, `url`, `method`, `datavalues`, `activity`, `action`, `ip`, `created_at`, `updated_at`) VALUES
(206, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:21:54', '2026-05-23 10:21:54'),
(207, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:23:37', '2026-05-23 10:23:37'),
(208, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/1', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:23:57', '2026-05-23 10:23:57'),
(209, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:24:03', '2026-05-23 10:24:03'),
(210, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:24:59', '2026-05-23 10:24:59'),
(211, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/1', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:25:07', '2026-05-23 10:25:07'),
(212, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:27:33', '2026-05-23 10:27:33'),
(213, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/1', 'POST', '{\"id_transaksi\":1,\"id_mchart_ofaccount\":\"1\",\"coa_kode\":401,\"coa_nama\":\"Gaji Karyawan\",\"tanggal\":\"2026-05-24\",\"desc\":\"Gaji Di Persuhaan A\",\"debit\":\"10000\",\"credit\":\"5000000\"}', 'Edit Transaksi', 'UPDATE', '127.0.0.1', '2026-05-23 10:27:47', '2026-05-23 10:27:47'),
(214, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/1', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:27:47', '2026-05-23 10:27:47'),
(215, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:27:47', '2026-05-23 10:27:47'),
(216, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/1', 'POST', '{\"id_transaksi\":1,\"id_mchart_ofaccount\":\"4\",\"coa_kode\":601,\"coa_nama\":\"Biaya Sekolah\",\"tanggal\":\"2026-05-24\",\"desc\":\"Gaji Di Persuhaan A\",\"debit\":\"10000\",\"credit\":\"1000000\"}', 'Edit Transaksi', 'UPDATE', '127.0.0.1', '2026-05-23 10:28:05', '2026-05-23 10:28:05'),
(217, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/1', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:28:05', '2026-05-23 10:28:05'),
(218, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:28:05', '2026-05-23 10:28:05'),
(219, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:32:52', '2026-05-23 10:32:52'),
(220, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:33:50', '2026-05-23 10:33:50'),
(221, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/delete_transaksi/1', 'GET', '{\"id_transaksi\":\"1\",\"coa_kode\":601}', 'Delete Transaksi', 'DELETE', '127.0.0.1', '2026-05-23 10:33:59', '2026-05-23 10:33:59'),
(222, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/delete_transaksi/1', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:33:59', '2026-05-23 10:33:59'),
(223, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:33:59', '2026-05-23 10:33:59'),
(224, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:34:27', '2026-05-23 10:34:27'),
(225, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/addtransaksi', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:35:17', '2026-05-23 10:35:17'),
(226, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:35:17', '2026-05-23 10:35:17'),
(227, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:35:32', '2026-05-23 10:35:32'),
(228, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:37:29', '2026-05-23 10:37:29'),
(229, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/addtransaksi', 'POST', '{\"id_mchart_ofaccount\":1,\"tanggal\":\"2022-01-01\",\"coa_kode\":401,\"coa_nama\":\"Gaji Karyawan\",\"desc\":\"Gaji Di Persuhaan A\",\"debit\":\"0\",\"credit\":\"5000000\"}', 'Add Transaksi', 'CREATE', '127.0.0.1', '2026-05-23 10:38:02', '2026-05-23 10:38:02'),
(230, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/addtransaksi', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:38:02', '2026-05-23 10:38:02'),
(231, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:38:02', '2026-05-23 10:38:02'),
(232, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:38:15', '2026-05-23 10:38:15'),
(233, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/1', 'POST', '{\"id_transaksi\":1,\"id_mchart_ofaccount\":\"3\",\"coa_kode\":403,\"coa_nama\":\"Profit Trading\",\"tanggal\":\"2022-01-01\",\"desc\":\"Gaji Di Persuhaan A\",\"debit\":\"0\",\"credit\":\"5000000\"}', 'Edit Transaksi', 'UPDATE', '127.0.0.1', '2026-05-23 10:38:26', '2026-05-23 10:38:26'),
(234, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/1', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:38:26', '2026-05-23 10:38:26'),
(235, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:38:26', '2026-05-23 10:38:26'),
(236, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/1', 'POST', '{\"id_transaksi\":1,\"id_mchart_ofaccount\":\"4\",\"coa_kode\":601,\"coa_nama\":\"Biaya Sekolah\",\"tanggal\":\"2022-01-01\",\"desc\":\"Gaji Di Persuhaan A\",\"debit\":\"100000\",\"credit\":\"6000000\"}', 'Edit Transaksi', 'UPDATE', '127.0.0.1', '2026-05-23 10:38:53', '2026-05-23 10:38:53'),
(237, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/1', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:38:53', '2026-05-23 10:38:53'),
(238, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:38:53', '2026-05-23 10:38:53'),
(239, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/1', 'POST', '{\"id_transaksi\":1,\"id_mchart_ofaccount\":\"1\",\"coa_kode\":401,\"coa_nama\":\"Gaji Karyawan\",\"tanggal\":\"2022-01-01\",\"desc\":\"Gaji Di Persuhaan A\",\"debit\":\"0\",\"credit\":\"5000000\"}', 'Edit Transaksi', 'UPDATE', '127.0.0.1', '2026-05-23 10:39:20', '2026-05-23 10:39:20'),
(240, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/1', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:39:20', '2026-05-23 10:39:20'),
(241, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:39:20', '2026-05-23 10:39:20'),
(242, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/addtransaksi', 'POST', '{\"id_mchart_ofaccount\":2,\"tanggal\":\"2022-01-02\",\"coa_kode\":402,\"coa_nama\":\"Gaji Ketua MPR\",\"desc\":\"Gaji Ketum\",\"debit\":\"0\",\"credit\":\"7000000\"}', 'Add Transaksi', 'CREATE', '127.0.0.1', '2026-05-23 10:39:55', '2026-05-23 10:39:55'),
(243, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/addtransaksi', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:39:55', '2026-05-23 10:39:55'),
(244, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:39:55', '2026-05-23 10:39:55'),
(245, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:41:34', '2026-05-23 10:41:34'),
(246, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/addtransaksi', 'POST', '{\"id_mchart_ofaccount\":5,\"tanggal\":\"2022-10-01\",\"coa_kode\":602,\"coa_nama\":\"Bensin\",\"desc\":\"Bensin Anak\",\"debit\":\"25000\",\"credit\":null}', 'Add Transaksi', 'CREATE', '127.0.0.1', '2026-05-23 10:42:36', '2026-05-23 10:42:36'),
(247, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/addtransaksi', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:42:36', '2026-05-23 10:42:36'),
(248, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:42:36', '2026-05-23 10:42:36'),
(249, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:43:20', '2026-05-23 10:43:20'),
(250, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/2', 'POST', '{\"id_transaksi\":2,\"id_mchart_ofaccount\":\"2\",\"coa_kode\":402,\"coa_nama\":\"Gaji Ketua MPR\",\"tanggal\":\"2022-01-02\",\"desc\":\"Gaji Ketum\",\"debit\":\"0\",\"credit\":null}', 'Edit Transaksi', 'UPDATE', '127.0.0.1', '2026-05-23 10:43:31', '2026-05-23 10:43:31'),
(251, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/2', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:43:31', '2026-05-23 10:43:31'),
(252, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:43:31', '2026-05-23 10:43:31'),
(253, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/2', 'POST', '{\"id_transaksi\":2,\"id_mchart_ofaccount\":\"2\",\"coa_kode\":402,\"coa_nama\":\"Gaji Ketua MPR\",\"tanggal\":\"2022-01-02\",\"desc\":\"Gaji Ketum\",\"debit\":\"0\",\"credit\":\"7000000\"}', 'Edit Transaksi', 'UPDATE', '127.0.0.1', '2026-05-23 10:43:43', '2026-05-23 10:43:43'),
(254, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/edittransaksi_action/2', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:43:43', '2026-05-23 10:43:43'),
(255, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 10:43:43', '2026-05-23 10:43:43'),
(256, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 10:43:58', '2026-05-23 10:43:58'),
(257, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 10:44:05', '2026-05-23 10:44:05'),
(258, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/logout', 'POST', '{\"akses\":\"Logout\"}', 'Logout', 'LOGOUT', '127.0.0.1', '2026-05-23 10:44:15', '2026-05-23 10:44:15'),
(259, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Login\"}', 'Login', 'LOGIN', '127.0.0.1', '2026-05-23 19:32:12', '2026-05-23 19:32:12'),
(260, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Menu Login\"}', 'Menu Login', 'Login', '127.0.0.1', '2026-05-23 19:32:13', '2026-05-23 19:32:13'),
(261, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 19:32:13', '2026-05-23 19:32:13'),
(262, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 19:49:36', '2026-05-23 19:49:36'),
(263, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 19:50:05', '2026-05-23 19:50:05'),
(264, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'POST', '{\"title\":\"Laporan Profit\\/Loss\",\"menu_id\":\"8\",\"url\":\"transaksi\\/laporan\",\"is_active\":\"1\"}', 'Add SubMenu', 'CREATE', '127.0.0.1', '2026-05-23 19:51:19', '2026-05-23 19:51:19'),
(265, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'POST', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 19:51:19', '2026-05-23 19:51:19'),
(266, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/menu/submenu', 'GET', '{\"akses\":\"Menu Menu\"}', 'Menu Menu', 'Menu', '127.0.0.1', '2026-05-23 19:51:19', '2026-05-23 19:51:19'),
(267, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/logout', 'POST', '{\"akses\":\"Logout\"}', 'Logout', 'LOGOUT', '127.0.0.1', '2026-05-23 19:56:15', '2026-05-23 19:56:15'),
(268, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Login\"}', 'Login', 'LOGIN', '127.0.0.1', '2026-05-23 21:04:56', '2026-05-23 21:04:56'),
(269, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Menu Login\"}', 'Menu Login', 'Login', '127.0.0.1', '2026-05-23 21:04:56', '2026-05-23 21:04:56'),
(270, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 21:04:57', '2026-05-23 21:04:57'),
(271, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 21:07:44', '2026-05-23 21:07:44'),
(272, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:07:52', '2026-05-23 21:07:52'),
(273, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/logout', 'POST', '{\"akses\":\"Logout\"}', 'Logout', 'LOGOUT', '127.0.0.1', '2026-05-23 21:09:28', '2026-05-23 21:09:28'),
(274, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Login\"}', 'Login', 'LOGIN', '127.0.0.1', '2026-05-23 21:18:39', '2026-05-23 21:18:39'),
(275, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Menu Login\"}', 'Menu Login', 'Login', '127.0.0.1', '2026-05-23 21:18:39', '2026-05-23 21:18:39'),
(276, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 21:18:39', '2026-05-23 21:18:39'),
(277, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:18:52', '2026-05-23 21:18:52'),
(278, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:29:43', '2026-05-23 21:29:43'),
(279, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:29:52', '2026-05-23 21:29:52'),
(280, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:30:02', '2026-05-23 21:30:02'),
(281, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:30:16', '2026-05-23 21:30:16'),
(282, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 21:30:16', '2026-05-23 21:30:16'),
(283, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:30:17', '2026-05-23 21:30:17'),
(284, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:30:17', '2026-05-23 21:30:17'),
(285, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 21:30:17', '2026-05-23 21:30:17'),
(286, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:30:30', '2026-05-23 21:30:30'),
(287, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:30:30', '2026-05-23 21:30:30'),
(288, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 21:30:31', '2026-05-23 21:30:31'),
(289, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:32:19', '2026-05-23 21:32:19'),
(290, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:32:19', '2026-05-23 21:32:19'),
(291, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 21:32:20', '2026-05-23 21:32:20'),
(292, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:35:58', '2026-05-23 21:35:58'),
(293, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:35:58', '2026-05-23 21:35:58'),
(294, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:38:33', '2026-05-23 21:38:33'),
(295, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:38:42', '2026-05-23 21:38:42'),
(296, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:38:43', '2026-05-23 21:38:43'),
(297, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 21:41:41', '2026-05-23 21:41:41'),
(298, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 21:42:06', '2026-05-23 21:42:06'),
(299, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:42:34', '2026-05-23 21:42:34'),
(300, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:43:28', '2026-05-23 21:43:28'),
(301, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:43:28', '2026-05-23 21:43:28'),
(302, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:45:21', '2026-05-23 21:45:21'),
(303, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:45:21', '2026-05-23 21:45:21'),
(304, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:45:34', '2026-05-23 21:45:34'),
(305, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:45:40', '2026-05-23 21:45:40'),
(306, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:45:49', '2026-05-23 21:45:49'),
(307, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:45:50', '2026-05-23 21:45:50'),
(308, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:47:00', '2026-05-23 21:47:00'),
(309, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:47:00', '2026-05-23 21:47:00'),
(310, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:48:20', '2026-05-23 21:48:20'),
(311, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:48:20', '2026-05-23 21:48:20'),
(312, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:48:38', '2026-05-23 21:48:38'),
(313, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:48:38', '2026-05-23 21:48:38'),
(314, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:48:47', '2026-05-23 21:48:47'),
(315, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:51:59', '2026-05-23 21:51:59'),
(316, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:53:26', '2026-05-23 21:53:26'),
(317, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 21:53:55', '2026-05-23 21:53:55'),
(318, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/data_master/master_chart_ofaccount', 'GET', '{\"akses\":\"Menu Data_master\"}', 'Menu Data_master', 'Data_master', '127.0.0.1', '2026-05-23 21:54:15', '2026-05-23 21:54:15'),
(319, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:55:15', '2026-05-23 21:55:15'),
(320, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:56:29', '2026-05-23 21:56:29'),
(321, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:56:30', '2026-05-23 21:56:30'),
(322, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:56:50', '2026-05-23 21:56:50'),
(323, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/addtransaksi', 'POST', '{\"id_mchart_ofaccount\":3,\"tanggal\":\"2023-01-24\",\"coa_kode\":403,\"coa_nama\":\"Profit Trading\",\"desc\":\"Trading Perusahaan A\",\"debit\":\"0\",\"credit\":\"8000000\"}', 'Add Transaksi', 'CREATE', '127.0.0.1', '2026-05-23 21:58:02', '2026-05-23 21:58:02'),
(324, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/addtransaksi', 'POST', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:58:02', '2026-05-23 21:58:02'),
(325, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:58:02', '2026-05-23 21:58:02'),
(326, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 21:58:11', '2026-05-23 21:58:11'),
(327, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:58:11', '2026-05-23 21:58:11'),
(328, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 21:59:59', '2026-05-23 21:59:59'),
(329, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:01:29', '2026-05-23 22:01:29'),
(330, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:01:29', '2026-05-23 22:01:29'),
(331, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:01:33', '2026-05-23 22:01:33'),
(332, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:01:33', '2026-05-23 22:01:33'),
(333, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:01:42', '2026-05-23 22:01:42'),
(334, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:01:43', '2026-05-23 22:01:43'),
(335, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:04:03', '2026-05-23 22:04:03'),
(336, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:04:12', '2026-05-23 22:04:12'),
(337, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:04:22', '2026-05-23 22:04:22'),
(338, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:04:23', '2026-05-23 22:04:23'),
(339, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:04:25', '2026-05-23 22:04:25'),
(340, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:04:26', '2026-05-23 22:04:26'),
(341, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:04:35', '2026-05-23 22:04:35'),
(342, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:04:35', '2026-05-23 22:04:35'),
(343, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:18:35', '2026-05-23 22:18:35'),
(344, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:18:35', '2026-05-23 22:18:35'),
(345, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:18:36', '2026-05-23 22:18:36'),
(346, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:20:40', '2026-05-23 22:20:40'),
(347, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:25:54', '2026-05-23 22:25:54'),
(348, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:25:54', '2026-05-23 22:25:54'),
(349, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:25:55', '2026-05-23 22:25:55'),
(350, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:26:28', '2026-05-23 22:26:28'),
(351, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:27:11', '2026-05-23 22:27:11'),
(352, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:27:13', '2026-05-23 22:27:13'),
(353, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:27:13', '2026-05-23 22:27:13'),
(354, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:28:22', '2026-05-23 22:28:22'),
(355, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:28:25', '2026-05-23 22:28:25'),
(356, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:28:25', '2026-05-23 22:28:25'),
(357, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:29:34', '2026-05-23 22:29:34'),
(358, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:29:48', '2026-05-23 22:29:48'),
(359, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:33:13', '2026-05-23 22:33:13'),
(360, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:33:14', '2026-05-23 22:33:14'),
(361, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:33:15', '2026-05-23 22:33:15'),
(362, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:33:21', '2026-05-23 22:33:21'),
(363, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:34:15', '2026-05-23 22:34:15'),
(364, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:34:17', '2026-05-23 22:34:17'),
(365, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:34:17', '2026-05-23 22:34:17'),
(366, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:35:32', '2026-05-23 22:35:32'),
(367, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:35:38', '2026-05-23 22:35:38'),
(368, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:35:38', '2026-05-23 22:35:38'),
(369, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:37:24', '2026-05-23 22:37:24'),
(370, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000', 'GET', '{\"akses\":\"Menu \"}', 'Menu ', '', '127.0.0.1', '2026-05-23 22:38:04', '2026-05-23 22:38:04'),
(371, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:38:09', '2026-05-23 22:38:09'),
(372, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:38:09', '2026-05-23 22:38:09'),
(373, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:38:12', '2026-05-23 22:38:12'),
(374, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:38:21', '2026-05-23 22:38:21'),
(375, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:38:21', '2026-05-23 22:38:21'),
(376, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:40:30', '2026-05-23 22:40:30'),
(377, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/logout', 'POST', '{\"akses\":\"Logout\"}', 'Logout', 'LOGOUT', '127.0.0.1', '2026-05-23 22:40:58', '2026-05-23 22:40:58'),
(378, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Login\"}', 'Login', 'LOGIN', '127.0.0.1', '2026-05-23 22:41:07', '2026-05-23 22:41:07'),
(379, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/login', 'POST', '{\"akses\":\"Menu Login\"}', 'Menu Login', 'Login', '127.0.0.1', '2026-05-23 22:41:07', '2026-05-23 22:41:07'),
(380, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 22:41:07', '2026-05-23 22:41:07'),
(381, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/dashboard', 'GET', '{\"akses\":\"Menu Dashboard\"}', 'Menu Dashboard', 'Dashboard', '127.0.0.1', '2026-05-23 22:41:37', '2026-05-23 22:41:37'),
(382, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi/laporan', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:42:01', '2026-05-23 22:42:01'),
(383, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/laporan-profitloss', 'GET', '{\"akses\":\"Menu Laporan-profitloss\"}', 'Menu Laporan-profitloss', 'Laporan-profitloss', '127.0.0.1', '2026-05-23 22:42:02', '2026-05-23 22:42:02'),
(384, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/transaksi', 'GET', '{\"akses\":\"Menu Transaksi\"}', 'Menu Transaksi', 'Transaksi', '127.0.0.1', '2026-05-23 22:42:08', '2026-05-23 22:42:08'),
(385, 'Admin', 'admin@gmail.com', 1, 'Chrome - Windows', 'http://localhost:8000/logout', 'POST', '{\"akses\":\"Logout\"}', 'Logout', 'LOGOUT', '127.0.0.1', '2026-05-23 22:42:24', '2026-05-23 22:42:24');

-- --------------------------------------------------------

--
-- Table structure for table `master_chart_ofaccount`
--

CREATE TABLE `master_chart_ofaccount` (
  `id_mchart_ofaccount` bigint UNSIGNED NOT NULL,
  `id_master_kategori_coa` int NOT NULL,
  `kode` int NOT NULL,
  `nama` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `master_chart_ofaccount`
--

INSERT INTO `master_chart_ofaccount` (`id_mchart_ofaccount`, `id_master_kategori_coa`, `kode`, `nama`, `kategori`, `created_at`, `updated_at`) VALUES
(1, 1, 401, 'Gaji Karyawan', 'Salary', '2026-05-23 09:41:14', '2026-05-23 09:41:14'),
(2, 1, 402, 'Gaji Ketua MPR', 'Salary', '2026-05-23 09:41:39', '2026-05-23 09:41:39'),
(3, 2, 403, 'Profit Trading', 'Other Income', '2026-05-23 09:42:10', '2026-05-23 09:42:10'),
(4, 3, 601, 'Biaya Sekolah', 'Family Expense', '2026-05-23 09:42:32', '2026-05-23 09:42:32'),
(5, 4, 602, 'Bensin', 'Transport Expense', '2026-05-23 09:42:51', '2026-05-23 09:43:03'),
(6, 4, 603, 'Parkir', 'Transport Expense', '2026-05-23 09:43:21', '2026-05-23 09:43:21'),
(7, 5, 604, 'Makan Siang', 'Meal Expense', '2026-05-23 09:43:40', '2026-05-23 09:43:40'),
(8, 5, 605, 'Makanan Pokok Bulanan', 'Meal Expense', '2026-05-23 09:44:07', '2026-05-23 09:44:07');

-- --------------------------------------------------------

--
-- Table structure for table `master_kategori_coa`
--

CREATE TABLE `master_kategori_coa` (
  `id_master_kategori_coa` bigint UNSIGNED NOT NULL,
  `nama` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `master_kategori_coa`
--

INSERT INTO `master_kategori_coa` (`id_master_kategori_coa`, `nama`, `created_at`, `updated_at`) VALUES
(1, 'Salary', '2026-05-23 09:38:25', '2026-05-23 09:38:25'),
(2, 'Other Income', '2026-05-23 09:38:40', '2026-05-23 09:38:40'),
(3, 'Family Expense', '2026-05-23 09:38:53', '2026-05-23 09:38:53'),
(4, 'Transport Expense', '2026-05-23 09:39:08', '2026-05-23 09:39:08'),
(5, 'Meal Expense', '2026-05-23 09:39:23', '2026-05-23 09:39:23');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_02_17_032912_create_table_users_role', 1),
(5, '2025_02_17_033358_create_table_users_menu', 1),
(6, '2025_02_17_033644_create_table_users_sub_menu', 1),
(7, '2025_02_17_034020_create_table_users_access_menu', 1),
(8, '2025_02_21_022410_create_personal_access_tokens_table', 2),
(9, '2026_02_13_065514_create_production_table', 3),
(10, '2026_02_13_070201_create_product_table', 4),
(11, '2026_02_13_070652_create_qrcode_sekunder_table', 5),
(12, '2026_02_13_071103_create_qrcode_primer_table', 6),
(13, '2026_05_23_141021_create_master_kategori_coa_table', 7),
(14, '2026_05_23_141652_create_master_chart_ofaccount_table', 8),
(15, '2026_05_23_142230_create_master_kategori_coa_table', 9),
(16, '2026_05_23_142430_create_transaksi_table', 10);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('j42D19R2hJz1c4tl89t8flno0rnMKUA4IvXZCg4V', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiOWtpbVVwVlZJNVd6c3RrdnQ1UXFHem52ZGptT05sV2x1OE5GNDFXbCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0MDoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2xhcG9yYW4tcHJvZml0bG9zcyI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQwOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvbGFwb3Jhbi1wcm9maXRsb3NzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1779598117),
('PplDzCNL8qh1OCJVenF8KCVXEWh5AibtYoqGSZfv', NULL, '127.0.0.1', 'PostmanRuntime/7.54.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiN0w5Rnc2VVJJcmdMSjVYZ0xqektNNTlWdVdOTnJGUllGMzlJU1FvMSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0MDoiaHR0cDovL2xvY2FsaG9zdDo4MDAwL2xhcG9yYW4tcHJvZml0bG9zcyI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQwOiJodHRwOi8vbG9jYWxob3N0OjgwMDAvbGFwb3Jhbi1wcm9maXRsb3NzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1779598143),
('RKDtrSvhOpj1eguSDtiGgYcu94M5y5JVQlQV9SP6', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic25OVkd0WU9zSFdNcWdYYlJqZmJqUEZlMHdpZ0h3VFM4TzBvQ2Y2OCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9fQ==', 1779601344);

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` bigint UNSIGNED NOT NULL,
  `id_mchart_ofaccount` int NOT NULL,
  `tanggal` date NOT NULL,
  `coa_kode` int NOT NULL,
  `coa_nama` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `desc` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `debit` int NOT NULL,
  `credit` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `id_mchart_ofaccount`, `tanggal`, `coa_kode`, `coa_nama`, `desc`, `debit`, `credit`, `created_at`, `updated_at`) VALUES
(1, 1, '2022-01-01', 401, 'Gaji Karyawan', 'Gaji Di Persuhaan A', 0, 5000000, '2026-05-23 10:38:02', '2026-05-23 10:39:20'),
(2, 2, '2022-01-02', 402, 'Gaji Ketua MPR', 'Gaji Ketum', 0, 7000000, '2026-05-23 10:39:55', '2026-05-23 10:43:43'),
(3, 5, '2022-10-01', 602, 'Bensin', 'Bensin Anak', 25000, NULL, '2026-05-23 10:42:36', '2026-05-23 10:42:36'),
(4, 3, '2023-01-24', 403, 'Profit Trading', 'Trading Perusahaan A', 0, 8000000, '2026-05-23 21:58:02', '2026-05-23 21:58:02');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_id` int NOT NULL DEFAULT '2',
  `entitas` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(512) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `google_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role_id`, `entitas`, `image`, `remember_token`, `google_id`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@gmail.com', '2026-02-12 09:09:00', '$2y$12$R96B.1mxU71LU2JIaAVExu7ATl3Vk0.9fEAPFsKEjcr7dF/9J9v7.', 1, 'LG', '1772509328_logo_circlepstechno.png', NULL, '', '2025-02-20 01:17:20', '2026-05-24 05:41:07'),
(2, 'Users', 'users@gmail.com', '2026-02-12 09:04:56', '$2y$12$QLo8jAWz2ox25c06MuZVlel99f3ovKS/wWlLFJHPf.cFlB5HsFA3C', 2, 'LC', '1770887096_User-PNG-Photos.png', 'KlrmYuVA43mMIPgIGKGUo5TvnZ5adHAfAY2D9luqbwVcv39xLdm15oaaOoUt', '', '2025-02-20 01:17:20', '2026-02-13 07:55:09');

-- --------------------------------------------------------

--
-- Table structure for table `users_access_menu`
--

CREATE TABLE `users_access_menu` (
  `id` bigint UNSIGNED NOT NULL,
  `role_id` int NOT NULL,
  `menu_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users_access_menu`
--

INSERT INTO `users_access_menu` (`id`, `role_id`, `menu_id`, `created_at`, `updated_at`) VALUES
(1, 1, 2, '2025-02-20 08:22:00', NULL),
(2, 2, 1, '2025-02-20 08:22:00', NULL),
(3, 1, 3, '2025-02-20 08:22:35', NULL),
(8, 2, 3, NULL, NULL),
(9, 4, 1, NULL, NULL),
(10, 1, 1, NULL, NULL),
(12, 32, 1, NULL, NULL),
(14, 30, 1, NULL, NULL),
(15, 30, 4, NULL, NULL),
(16, 1, 5, NULL, NULL),
(18, 1, 7, NULL, NULL),
(19, 1, 8, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users_menu`
--

CREATE TABLE `users_menu` (
  `id` bigint UNSIGNED NOT NULL,
  `menu` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon_menu` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users_menu`
--

INSERT INTO `users_menu` (`id`, `menu`, `icon_menu`, `created_at`, `updated_at`) VALUES
(1, 'Dashboard', 'fa fa-fw fa-home', '2025-02-20 08:18:33', NULL),
(2, 'Admin', 'fa fa-fw fa-users', '2025-02-20 08:18:33', '2026-02-13 00:42:20'),
(3, 'Menu', 'fa fa-fw fa-book', '2025-02-20 08:19:37', NULL),
(5, 'Monitoring', 'fa fa-fw  fa-support', '2026-02-18 20:01:35', '2026-02-18 20:01:35'),
(7, 'Data Master', 'fa fa-fw fa-database', '2026-05-23 06:58:03', '2026-05-23 06:58:03'),
(8, 'Transaksi', 'fa fa-fw  fa-file-text', '2026-05-23 09:48:31', '2026-05-23 09:48:31');

-- --------------------------------------------------------

--
-- Table structure for table `users_role`
--

CREATE TABLE `users_role` (
  `id` bigint UNSIGNED NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users_role`
--

INSERT INTO `users_role` (`id`, `role`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', '2025-02-22 06:18:05', '0000-00-00 00:00:00'),
(2, 'User', '2025-02-22 06:18:05', '0000-00-00 00:00:00'),
(3, 'Mn_finance', '2025-03-12 21:49:55', '2025-03-12 21:49:55'),
(4, 'Mn_engineering', '2025-03-12 21:50:40', '2025-03-12 21:50:40'),
(5, 'Mn_sales', '2025-03-12 21:50:53', '2025-03-12 21:50:53'),
(6, 'Mn_acc', '2025-03-12 21:51:42', '2025-03-12 21:51:42'),
(7, 'Mn_rnd', '2025-03-12 21:51:58', '2025-03-12 21:51:58'),
(8, 'Mn_produksi', '2025-03-12 21:52:13', '2025-03-12 21:52:13'),
(9, 'Mn_ppic', '2025-03-12 21:52:25', '2025-03-12 21:52:25'),
(10, 'Mn_hrga', '2025-03-12 21:52:35', '2025-03-12 21:52:35'),
(11, 'Mn_qc', '2025-03-12 21:52:53', '2025-03-12 21:52:53'),
(12, 'Mn_qa', '2025-03-12 21:53:35', '2025-03-12 21:53:35'),
(13, 'Direksi_lucas', '2025-03-12 21:53:56', '2025-03-12 21:53:56'),
(14, 'Direksi_marin', '2025-03-12 21:54:08', '2025-03-12 21:54:08'),
(15, 'Sm_finance', '2025-03-12 21:54:29', '2025-03-26 04:33:55'),
(16, 'Sm_operasional', '2025-03-12 21:54:54', '2025-03-12 21:54:54'),
(17, 'Sm_qaqc', '2025-03-12 21:55:46', '2025-03-12 21:55:46'),
(18, 'Staf_finance', '2025-03-12 21:56:22', '2025-03-12 21:56:22'),
(19, 'Staf_ppic', '2025-03-26 03:25:03', '2025-03-26 03:25:03'),
(20, 'Staf_rnd', '2025-03-26 03:25:24', '2025-03-26 03:25:24'),
(21, 'Staf_sales', '2025-03-26 03:25:38', '2025-03-26 03:25:38'),
(22, 'Staf_engineering', '2025-03-26 03:27:32', '2025-03-26 03:27:32'),
(23, 'Staf_qa', '2025-03-26 03:48:58', '2025-03-26 03:48:58'),
(24, 'Staf_qc', '2025-03-26 03:49:09', '2025-03-26 03:49:09'),
(25, 'Staf_acc', '2025-03-26 03:49:26', '2025-03-26 03:49:26'),
(26, 'Staf_hrga', '2025-03-26 03:49:53', '2025-03-26 03:49:53'),
(27, 'Staf_legal', '2025-03-26 03:50:05', '2025-03-26 03:50:05'),
(28, 'Mn_purchase', '2025-03-26 03:50:31', '2025-03-26 03:51:11'),
(29, 'Staf_purchase', '2025-03-26 03:50:59', '2025-03-26 03:50:59'),
(30, 'Staf_produksi', '2025-03-26 04:16:00', '2025-03-26 04:16:00'),
(31, 'Spv_engineering', '2025-03-26 07:29:17', '2025-03-26 07:29:17'),
(32, 'Spv_produksi', '2025-03-26 07:29:54', '2025-03-26 07:29:54'),
(33, 'Spv_ppic', '2025-03-26 07:30:31', '2025-03-26 07:30:31'),
(34, 'Spv_rnd', '2025-03-26 07:31:09', '2025-03-26 07:31:09'),
(35, 'Spv_hrga', '2025-03-26 07:31:42', '2025-03-26 07:31:42'),
(36, 'Spv_qa', '2025-03-26 07:32:14', '2025-03-26 07:32:14'),
(37, 'Spv_qc', '2025-03-26 07:32:37', '2025-03-26 07:32:37'),
(38, 'Spv_purchase', '2025-03-26 07:33:10', '2025-03-26 07:33:10'),
(39, 'Spv_finance', '2025-03-26 07:33:47', '2025-03-26 07:33:47'),
(40, 'Spv_acc', '2025-03-26 07:34:18', '2025-03-26 07:34:18'),
(41, 'Spv_sales', '2025-03-26 07:34:43', '2025-03-26 07:34:43');

-- --------------------------------------------------------

--
-- Table structure for table `users_sub_menu`
--

CREATE TABLE `users_sub_menu` (
  `id` bigint UNSIGNED NOT NULL,
  `menu_id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users_sub_menu`
--

INSERT INTO `users_sub_menu` (`id`, `menu_id`, `title`, `url`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Dashboard', 'dashboard', 1, '2025-02-20 08:19:57', NULL),
(2, 2, 'Administartor', 'admin', 1, '2025-02-20 08:19:57', NULL),
(3, 2, 'Role', 'admin/role', 1, '2025-02-20 08:20:53', NULL),
(4, 3, 'Menu Management', 'menu', 1, '2025-02-20 08:20:53', NULL),
(5, 3, 'Submenu Management', 'menu/submenu', 1, '2025-02-20 08:21:34', NULL),
(8, 5, 'Log', 'monitoring', 1, NULL, NULL),
(12, 7, 'Master Kategori COA', 'data_master', 1, NULL, NULL),
(13, 7, 'Master Chart of Account', 'data_master/master_chart_ofaccount', 1, NULL, NULL),
(14, 8, 'Transaksi', 'transaksi', 1, NULL, NULL),
(15, 8, 'Laporan Profit/Loss', 'transaksi/laporan', 1, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `departemen`
--
ALTER TABLE `departemen`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `loguser`
--
ALTER TABLE `loguser`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `master_chart_ofaccount`
--
ALTER TABLE `master_chart_ofaccount`
  ADD PRIMARY KEY (`id_mchart_ofaccount`);

--
-- Indexes for table `master_kategori_coa`
--
ALTER TABLE `master_kategori_coa`
  ADD PRIMARY KEY (`id_master_kategori_coa`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `users_access_menu`
--
ALTER TABLE `users_access_menu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users_menu`
--
ALTER TABLE `users_menu`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users_role`
--
ALTER TABLE `users_role`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users_sub_menu`
--
ALTER TABLE `users_sub_menu`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `departemen`
--
ALTER TABLE `departemen`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loguser`
--
ALTER TABLE `loguser`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=386;

--
-- AUTO_INCREMENT for table `master_chart_ofaccount`
--
ALTER TABLE `master_chart_ofaccount`
  MODIFY `id_mchart_ofaccount` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `master_kategori_coa`
--
ALTER TABLE `master_kategori_coa`
  MODIFY `id_master_kategori_coa` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `users_access_menu`
--
ALTER TABLE `users_access_menu`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users_menu`
--
ALTER TABLE `users_menu`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users_role`
--
ALTER TABLE `users_role`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `users_sub_menu`
--
ALTER TABLE `users_sub_menu`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
