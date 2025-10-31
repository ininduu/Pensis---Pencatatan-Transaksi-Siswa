-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 26, 2025 at 12:53 PM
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
-- Database: `pensisdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2024_12_01_095044_siswa', 2),
(6, '2024_12_01_095102_voucher', 2),
(7, '2024_12_01_095109_transaksi', 2),
(8, '2024_12_15_034605_create_permission_tables', 3),
(9, '2025_06_07_060136_add_deleted_at_to_siswa_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('wulandariwidya2005@gmail.com', '$2y$12$u6u60lDCvZGNtBQ3cmsmbu2XODcTxisy7FCF1zfAXXcXBVGTU2L.y', '2024-12-08 23:38:25');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `siswa`
--

CREATE TABLE `siswa` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_siswa` varchar(255) NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `kelas` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `siswa`
--

INSERT INTO `siswa` (`id`, `nama_siswa`, `foto`, `kelas`, `deleted_at`, `created_at`, `updated_at`) VALUES
(2, 'widya', 'foto_siswa/Anzzgr47bcr0wkEEjVUKHBvFCa0Ak5xLAX1XvvSD.png', '10A', '2025-09-11 20:15:30', NULL, '2025-09-11 20:15:30'),
(5, 'rizki', 'foto_siswa/oprPuSd1ylXrsmdbX66PXFHQKbiktNvAtSDp8DRR.png', '10B', NULL, '2024-12-04 04:56:03', '2024-12-13 21:56:45'),
(40, 'Tanner Morar', 'foto_siswa/RTArFO4m5PLr2skyAd9SUXcvSNaaWj5oBH9WDhHA.png', '10B', NULL, '2024-12-12 05:22:27', '2024-12-13 21:57:19'),
(43, 'Sylvia Rogahn', 'foto_siswa/23fCMKFcIUaJjLBkqNDLEhzT82KsLjuJ6Y4SiNFH.png', '12B', NULL, '2024-12-12 05:22:27', '2024-12-13 21:58:02'),
(44, 'Travis Effertz Jr.', 'foto_siswa/RjODDxWhdeLaCpvSdYLU5QxUiixLHvRGpTDUELRv.png', '12B', NULL, '2024-12-12 05:22:27', '2024-12-13 21:58:29'),
(45, 'Jackie Labadie PhD', 'foto_siswa/ZGg84ZySg46MIwq3L2Zx9hjC9tQulJvvBXeu3UXL.png', '10A', NULL, '2024-12-12 05:22:27', '2024-12-13 21:58:49'),
(46, 'Marge Koss', 'foto_siswa/9X0HMR7qiOnTVeOjB1Cr4efane7GjtbHqEwBsuu3.png', '12B', NULL, '2024-12-12 05:22:27', '2024-12-13 21:59:14'),
(47, 'Loren Marquardt MD', 'foto_siswa/8WhXtbGLSCOtl0tUx3SxKOQJQd3ODR92QzlMPpAv.png', '11A', NULL, '2024-12-12 05:22:27', '2024-12-13 22:00:56'),
(48, 'Coleman Wilkinson DDS', 'foto_siswa/qaAG6WQ5qwDXe3DozR039JajiS6YQqdrIzPAUsfp.png', '12A', NULL, '2024-12-12 05:22:27', '2024-12-13 22:01:12'),
(50, 'Kyler Wiza', 'foto_siswa/sm22yWW0XHDaywtAFXULxeLo8SJOsdfV0k2I5aHL.png', '12A', NULL, '2024-12-12 05:22:27', '2024-12-13 22:01:31'),
(51, 'Orlo Lehner Jr.', 'foto_siswa/XwCMpiaqfQyEvoGjxB9Z3DMQ8EqBYnQrX37ygcCW.png', '10A', NULL, '2024-12-12 05:22:27', '2024-12-13 22:02:23'),
(52, 'Breana Kuhic III', 'foto_siswa/fSDmOmpkGSGYuaan6UB6JpwfDP9yrgSYrKshNag3.png', '12A', NULL, '2024-12-12 05:22:27', '2024-12-13 22:02:39'),
(53, 'Queenie Kautzer', 'foto_siswa/ybqWubTNCUOwtOgjzBIMD3afxy8ZqyyyWn0ivebE.png', '10B', NULL, '2024-12-12 05:22:27', '2024-12-13 22:02:05'),
(56, 'Haylee Daniel', 'foto_siswa/n3jyA8ZN5L5jIiERJ3N1Kw4uWVo85j6QoOzAM3sk.png', '11B', NULL, '2024-12-13 21:46:39', '2024-12-13 22:01:46'),
(57, 'Twila Wolf PhD', 'foto_siswa/hfrwjXcV9MVx77rBl8SCDKiaRQEvEyNnUqyjss3v.png', '11A', NULL, '2024-12-13 21:46:39', '2024-12-13 22:00:40'),
(58, 'Camille Hill', 'foto_siswa/ASJWH6ugXgJjdzlBczWgPWo0E9iBE4GftfZ46knR.png', '10B', '2025-09-11 19:56:48', '2024-12-13 21:46:39', '2025-09-11 19:56:48'),
(59, 'Adrienne Jacobs', 'foto_siswa/XP7iS1nyi4HqkDpUlyl8gNFd5AOeD6YN6RKcncEa.png', '12B', '2024-12-14 08:29:35', '2024-12-13 21:46:39', '2024-12-14 08:29:35'),
(61, 'wulannnnn', 'foto_siswa/NoinhC3XRpTPDR38wLBtyc6enl5tlshVoInaFKFc.png', '10B', '2024-12-14 09:56:23', '2024-12-14 09:11:03', '2024-12-14 09:56:23'),
(62, 'messi', NULL, 'A1', '2025-09-11 20:22:57', '2025-09-11 20:22:37', '2025-09-11 20:22:57');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `voucher_id` bigint(20) UNSIGNED NOT NULL,
  `jumlah_pengurangan` decimal(10,2) NOT NULL,
  `sisa_saldo` decimal(10,2) NOT NULL,
  `tanggal_transaksi` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','toko') NOT NULL DEFAULT 'toko',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `pin` char(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`, `pin`) VALUES
(23, '7JBcD', 'adminpensis@smk.ac.id', NULL, 'xJBcD4gG', 'admin', NULL, '2025-10-26 04:36:10', '2025-10-26 04:36:10', '4Dm1n1'),
(24, '1P5dU', 'pensistoko1@smk.ac.id', NULL, 'rP5dlL1V', 'toko', NULL, '2025-10-26 04:38:03', '2025-10-26 04:38:03', '70kosa');

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `siswa_id` bigint(20) UNSIGNED NOT NULL,
  `saldo` decimal(10,2) NOT NULL DEFAULT 15000.00,
  `sisa_saldo` decimal(10,2) NOT NULL DEFAULT 15000.00,
  `tanggal_berlaku` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vouchers`
--

INSERT INTO `vouchers` (`id`, `siswa_id`, `saldo`, `sisa_saldo`, `tanggal_berlaku`, `created_at`, `updated_at`) VALUES
(5, 2, 15000.00, 15000.00, '2025-10-25', '2024-12-06 21:28:21', '2025-10-25 02:24:51'),
(6, 5, 15000.00, 15000.00, '2025-10-25', '2024-12-06 22:17:59', '2025-10-25 02:24:51'),
(7, 40, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:03:02', '2025-10-25 02:24:51'),
(8, 43, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:03:12', '2025-10-25 02:24:51'),
(9, 44, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:03:22', '2025-10-25 02:24:51'),
(10, 45, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:03:55', '2025-10-25 02:24:51'),
(11, 46, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:04:02', '2025-10-25 02:24:51'),
(12, 47, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:04:09', '2025-10-25 02:24:51'),
(13, 48, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:04:16', '2025-10-25 02:24:51'),
(14, 50, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:04:24', '2025-10-25 02:24:51'),
(15, 51, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:04:31', '2025-10-25 02:24:51'),
(16, 52, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:04:40', '2025-10-25 02:24:51'),
(17, 53, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:04:49', '2025-10-25 02:24:51'),
(18, 56, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:04:59', '2025-10-25 02:24:51'),
(19, 57, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:05:10', '2025-10-25 02:24:51'),
(20, 58, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:05:19', '2025-10-25 02:24:51'),
(21, 59, 15000.00, 15000.00, '2025-10-25', '2024-12-13 22:05:33', '2025-10-25 02:24:51');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaksi_voucher_id_foreign` (`voucher_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `voucher_siswa_id_foreign` (`siswa_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `siswa`
--
ALTER TABLE `siswa`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_voucher_id_foreign` FOREIGN KEY (`voucher_id`) REFERENCES `vouchers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD CONSTRAINT `voucher_siswa_id_foreign` FOREIGN KEY (`siswa_id`) REFERENCES `siswa` (`id`) ON DELETE CASCADE;

DELIMITER $$
--
-- Events
--
CREATE DEFINER=`root`@`localhost` EVENT `reset_voucher_saldo` ON SCHEDULE EVERY 1 DAY STARTS '2024-12-14 00:00:00' ON COMPLETION NOT PRESERVE ENABLE DO BEGIN
    UPDATE vouchers
    SET saldo = 15000, 
        sisa_saldo = 15000;
END$$

DELIMITER ;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
