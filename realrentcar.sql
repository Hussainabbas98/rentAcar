-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 06, 2026 at 11:56 AM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `realrentcar`
--

-- --------------------------------------------------------

--
-- Table structure for table `cars`
--

CREATE TABLE `cars` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `brand` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `engine` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price_per_day` decimal(8,2) NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'available',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `reservation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `insu_id` bigint(20) UNSIGNED DEFAULT NULL,
  `reduce` int(11) NOT NULL,
  `stars` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cars`
--

INSERT INTO `cars` (`id`, `brand`, `model`, `engine`, `price_per_day`, `image`, `quantity`, `status`, `created_at`, `updated_at`, `reservation_id`, `insu_id`, `reduce`, `stars`) VALUES
(1, 'Toyota', 'Camry', '2.5L', '50.00', '/images/cars/Toyota_Camry.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 30, 5),
(2, 'Honda', 'Civic', '1.8L', '45.00', '/images/cars/Honda_Civic.jpg', '1', 'Reserved', NULL, '2025-06-26 07:55:58', NULL, NULL, 10, 5),
(3, 'Ford', 'Mustang', '5.0L V8', '70.00', '/images/cars/Ford_Mustang.jpg', '1', 'Available', NULL, '2025-08-20 07:22:41', NULL, NULL, 0, 5),
(4, 'BMW', 'X5', '3.0L', '80.00', '/images/cars/BMW_X5.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 20, 5),
(5, 'Mercedes-Benz', 'E-Class', '2.0L', '65.00', '/images/cars/Mercedes-Benz_E-Class.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 10, 5),
(6, 'Chevrolet', 'Malibu', '1.5L', '55.00', '/images/cars/Chevrolet_Malibu.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 50, 5),
(7, 'Audi', 'A4', '2.0L', '70.00', '/images/cars/Audi_A4.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 40, 5),
(8, 'Nissan', 'Altima', '2.5L', '50.00', '/images/cars/Nissan_Altima.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 60, 5),
(9, 'Hyundai', 'Sonata', '2.5L', '45.00', '/images/cars/Hyundai_Sonata.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 30, 5),
(10, 'Kia', 'Optima', '2.0L', '45.00', '/images/cars/Kia_Optima.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 20, 5),
(11, 'Volkswagen', 'Golf', '1.4L', '60.00', '/images/cars/Volkswagen_Golf.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 40, 5),
(12, 'Subaru', 'Impreza', '2.0L', '60.00', '/images/cars/Subaru_Impreza.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 20, 5),
(13, 'Ford', 'Focus', '1.6L', '50.00', '/images/cars/Ford_Focus.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 30, 5),
(14, 'Tesla', 'Model 3', 'Electric', '90.00', '/images/cars/Tesla_Model_3.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 20, 5),
(15, 'Chevrolet', 'Camaro', '6.2L V8', '100.00', '/images/cars/Chevrolet_Camaro.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 20, 5),
(16, 'Jaguar', ' F-Type', '3.0L V6', '120.00', '/images/cars/Jaguar_F-Type.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 35, 5),
(17, 'Lexus', 'RX 350', '3.5L V6', '80.00', '/images/cars/Lexus_RX_350.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 40, 5),
(18, 'Volvo', 'XC60', '2.0L', '70.00', '/images/cars/Volvo_XC60.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 20, 5),
(19, 'Porsche', '911 Carrera', '3.0L Flat-6', '150.00', '/images/cars/Porsche_911_Carrera.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 40, 5),
(20, 'Mitsubishi', 'Outlander', '2.4L', '60.00', '/images/cars/Mitsubishi_Outlander.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 30, 5),
(21, 'Land Rover', 'Range Rover Sport', '3.0L V6', '120.00', '/images/cars/Land_Rover_Range_Rover_Sport.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 20, 5),
(22, 'GMC', 'Sierra_1500', '5.3L V8', '120.00', '/images/cars/GMC_Sierra_1500.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 35, 4),
(23, 'Fiat', '500', '1.4L', '40.00', '/images/cars/Fiat_500.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 40, 5),
(24, 'Mini', 'Cooper', '1.5L', '55.00', '/images/cars/Mini_Cooper.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 30, 5),
(25, 'Audi', 'Q5', '2.0L', '80.00', '/images/cars/Audi_Q5.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 40, 5),
(26, 'Chevrolet', 'Tahoe', '5.3L V8', '110.00', '/images/cars/Chevrolet_Tahoe.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 20, 5),
(27, 'Ford', 'Explorer', '3.5L V6', '95.00', '/images/cars/Ford_Explorer.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 30, 5),
(28, 'Jeep', 'Wrangler', '3.6L V6', '100.00', '/images/cars/Jeep_Wrangler.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 20, 5),
(29, 'Mazda', 'CX-5', ' 2.5L', '65.00', '/images/cars/Mazda_CX-5.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 15, 5),
(30, 'Hyundai', 'Tucson', ' 2.0L', '50.00', '/images/cars/Hyundai_Tucson.jpg', '1', 'Available', NULL, NULL, NULL, NULL, 40, 5),
(31, 'deada', 'safds', 'dsfs', '200.00', '/images/cars/deada-safds-dsfs-d6g2waQftc.jpg', '10', 'Available', '2024-12-13 09:58:28', '2025-06-04 04:05:27', NULL, NULL, 9, 5),
(32, 'Mehran', 'Suzuki', '1220', '50.00', '/images/cars/Mehran-Suzuki-1220-Vu1vMBgA3p.jpg', '1', 'Reserved', '2025-08-20 07:25:00', '2025-08-20 07:27:05', NULL, NULL, 2, 4);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `insurances`
--

CREATE TABLE `insurances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `car_id` bigint(20) UNSIGNED NOT NULL,
  `company` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2014_10_12_100000_create_password_resets_table', 1),
(4, '2019_08_19_000000_create_failed_jobs_table', 1),
(5, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2023_06_07_123713_create_cars_table', 1),
(7, '2023_06_07_123802_create_reservations_table', 1),
(8, '2023_06_07_123825_create_insurances_table', 1),
(9, '2023_06_07_125313_add_role_and_reservation_id_to_users_table', 1),
(10, '2023_06_07_125347_add_reservation_id_to_cars_table', 1),
(11, '2023_06_10_130003_add_some_cols_to_cars_table', 1),
(12, '2023_06_11_213859_add_avatar_to_users_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reservations`
--

CREATE TABLE `reservations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `car_id` bigint(20) UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `days` int(11) NOT NULL,
  `price_per_day` decimal(10,2) NOT NULL,
  `total_price` decimal(8,2) NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reservations`
--

INSERT INTO `reservations` (`id`, `user_id`, `car_id`, `start_date`, `end_date`, `days`, `price_per_day`, `total_price`, `status`, `payment_method`, `payment_status`, `created_at`, `updated_at`) VALUES
(1, 2, 2, '2024-09-19', '2024-09-20', 1, '45.00', '45.00', 'Canceled', 'At store', 'Canceled', '2024-09-18 03:13:39', '2024-09-18 03:14:33'),
(2, 2, 31, '2024-12-13', '2024-12-15', 2, '200.00', '400.00', 'Ended', 'At store', 'Paid', '2024-12-13 10:02:07', '2025-06-04 04:05:46'),
(3, 2, 2, '2025-06-26', '2025-06-28', 2, '45.00', '90.00', 'Active', 'At store', 'Paid', '2025-06-26 07:55:58', '2025-06-26 07:57:58'),
(4, 2, 3, '2025-08-20', '2025-08-21', 1, '70.00', '70.00', 'Canceled', 'At store', 'Canceled', '2025-08-20 07:20:17', '2025-08-20 07:22:51'),
(5, 2, 32, '2025-08-21', '2025-08-29', 8, '50.00', '400.00', 'Pending', 'At store', 'Pending', '2025-08-20 07:27:04', '2025-08-20 07:27:04');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'client',
  `reservation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `reservation_id`, `avatar`) VALUES
(1, 'Test Admin', 'test_admin@email.com', NULL, '$2y$10$pmlbxL31b2aeUtdUXAYrsOCH6NkJOF7MFbqdLSPJi7FMpi72IB7im', NULL, '2024-09-18 03:08:17', '2024-09-18 03:08:17', 'admin', NULL, '/images/avatars/avatar_2.jpg'),
(2, 'Test User', 'test_user@email.com', NULL, '$2y$10$0o2AMpTnCqn5blojNZiFiO2vhFLn26sPz/6wGpLZ0D.6QeOKIaWke', NULL, '2024-09-18 03:08:17', '2024-09-18 03:08:17', 'client', NULL, '/images/avatars/avatar_6.jpg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cars_reservation_id_foreign` (`reservation_id`),
  ADD KEY `cars_insu_id_foreign` (`insu_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `insurances`
--
ALTER TABLE `insurances`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `insurances_car_id_unique` (`car_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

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
-- Indexes for table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reservations_user_id_foreign` (`user_id`),
  ADD KEY `reservations_car_id_foreign` (`car_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_reservation_id_foreign` (`reservation_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cars`
--
ALTER TABLE `cars`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `insurances`
--
ALTER TABLE `insurances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reservations`
--
ALTER TABLE `reservations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cars`
--
ALTER TABLE `cars`
  ADD CONSTRAINT `cars_insu_id_foreign` FOREIGN KEY (`insu_id`) REFERENCES `insurances` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `cars_reservation_id_foreign` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`);

--
-- Constraints for table `insurances`
--
ALTER TABLE `insurances`
  ADD CONSTRAINT `insurances_car_id_foreign` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`);

--
-- Constraints for table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `reservations_car_id_foreign` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`),
  ADD CONSTRAINT `reservations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_reservation_id_foreign` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
