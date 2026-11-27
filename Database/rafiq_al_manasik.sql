-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 27 نوفمبر 2026 الساعة 14:29
-- إصدار الخادم: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `rafiq_al_manasik`
--

-- --------------------------------------------------------

--
-- بنية الجدول `counter_activity_log`
--

CREATE TABLE `counter_activity_log` (
  `id` int(11) NOT NULL,
  `session_id` int(11) NOT NULL,
  `action_type` enum('increment','decrement','reset') NOT NULL,
  `previous_count` int(11) NOT NULL,
  `new_count` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `counter_definitions`
--

CREATE TABLE `counter_definitions` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `name_ar` varchar(150) NOT NULL,
  `default_target` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `counter_sessions`
--

CREATE TABLE `counter_sessions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `counter_id` int(11) NOT NULL,
  `start_count` int(11) NOT NULL DEFAULT 0,
  `end_count` int(11) NOT NULL DEFAULT 0,
  `started_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `ended_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `counter_translations`
--

CREATE TABLE `counter_translations` (
  `id` int(11) NOT NULL,
  `counter_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `hajj_route_points`
--

CREATE TABLE `hajj_route_points` (
  `id` int(11) NOT NULL,
  `hajj_type_id` int(11) NOT NULL,
  `point_order` int(11) NOT NULL,
  `location_name_ar` varchar(200) NOT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL,
  `description_ar` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `hajj_types`
--

CREATE TABLE `hajj_types` (
  `id` int(11) NOT NULL,
  `code` varchar(30) NOT NULL,
  `name_ar` varchar(100) NOT NULL,
  `name_en` varchar(100) NOT NULL,
  `name_ur` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `hajj_type_steps`
--

CREATE TABLE `hajj_type_steps` (
  `id` int(11) NOT NULL,
  `hajj_type_id` int(11) NOT NULL,
  `step_number` int(11) NOT NULL,
  `title_ar` varchar(200) NOT NULL,
  `description_ar` text DEFAULT NULL,
  `notes_ar` text DEFAULT NULL,
  `image_url` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `ihram_shops`
--

CREATE TABLE `ihram_shops` (
  `id` int(11) NOT NULL,
  `miqat_id` int(11) NOT NULL,
  `name_ar` varchar(200) NOT NULL,
  `name_en` varchar(200) DEFAULT NULL,
  `name_ur` varchar(200) DEFAULT NULL,
  `address_ar` text DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `map_url` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `languages`
--

CREATE TABLE `languages` (
  `id` int(11) NOT NULL,
  `code` varchar(10) NOT NULL,
  `name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `miqats`
--

CREATE TABLE `miqats` (
  `id` int(11) NOT NULL,
  `name_ar` varchar(200) NOT NULL,
  `name_en` varchar(200) DEFAULT NULL,
  `name_ur` varchar(200) DEFAULT NULL,
  `description_ar` text DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `map_url` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `password_reset_codes`
--

CREATE TABLE `password_reset_codes` (
  `user_id` int(11) NOT NULL,
  `code_hash` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `attempts` int(11) NOT NULL DEFAULT 0,
  `last_sent_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `password_reset_requests`
--

CREATE TABLE `password_reset_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ip_hash` varchar(64) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `rituals`
--

CREATE TABLE `rituals` (
  `id` int(11) NOT NULL,
  `code` varchar(30) NOT NULL,
  `name_ar` varchar(100) NOT NULL,
  `name_en` varchar(100) NOT NULL,
  `name_ur` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `sign_translation_requests`
--

CREATE TABLE `sign_translation_requests` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `source_language_id` int(11) DEFAULT NULL,
  `target_language_id` int(11) NOT NULL,
  `image_url` text DEFAULT NULL,
  `original_text` text DEFAULT NULL,
  `translated_text` text DEFAULT NULL,
  `status` enum('pending','completed','failed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `steps`
--

CREATE TABLE `steps` (
  `id` int(11) NOT NULL,
  `ritual_id` int(11) NOT NULL,
  `step_number` int(11) NOT NULL,
  `title_ar` varchar(200) NOT NULL,
  `description_ar` text DEFAULT NULL,
  `image_url` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `step_locations`
--

CREATE TABLE `step_locations` (
  `id` int(11) NOT NULL,
  `step_id` int(11) NOT NULL,
  `location_name_ar` varchar(200) DEFAULT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL,
  `map_url` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `step_translations`
--

CREATE TABLE `step_translations` (
  `id` int(11) NOT NULL,
  `step_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `supplications`
--

CREATE TABLE `supplications` (
  `id` int(11) NOT NULL,
  `ritual_id` int(11) DEFAULT NULL,
  `title_ar` varchar(200) NOT NULL,
  `dua_text_ar` text NOT NULL,
  `source_ar` text DEFAULT NULL,
  `display_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `supplication_media`
--

CREATE TABLE `supplication_media` (
  `id` int(11) NOT NULL,
  `supplication_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `audio_url` text NOT NULL,
  `voice_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `supplication_translations`
--

CREATE TABLE `supplication_translations` (
  `id` int(11) NOT NULL,
  `supplication_id` int(11) NOT NULL,
  `language_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `dua_text` text NOT NULL,
  `source_text` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `phone_verified_at` datetime DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `preferred_language_id` int(11) DEFAULT NULL,
  `email_verified_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `user_counter_settings`
--

CREATE TABLE `user_counter_settings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `counter_id` int(11) NOT NULL,
  `target_count` int(11) DEFAULT 0,
  `sound_enabled` tinyint(1) DEFAULT 1,
  `vibration_enabled` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `user_counter_values`
--

CREATE TABLE `user_counter_values` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `counter_id` int(11) NOT NULL,
  `current_count` int(11) NOT NULL DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `user_progress`
--

CREATE TABLE `user_progress` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `step_id` int(11) NOT NULL,
  `is_completed` tinyint(1) DEFAULT 0,
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `verification_codes`
--

CREATE TABLE `verification_codes` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `code_hash` varchar(255) NOT NULL,
  `delivery_method` enum('email','sms') NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `counter_activity_log`
--
ALTER TABLE `counter_activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `session_id` (`session_id`);

--
-- Indexes for table `counter_definitions`
--
ALTER TABLE `counter_definitions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `counter_sessions`
--
ALTER TABLE `counter_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `counter_id` (`counter_id`);

--
-- Indexes for table `counter_translations`
--
ALTER TABLE `counter_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `counter_id` (`counter_id`,`language_id`),
  ADD KEY `language_id` (`language_id`);

--
-- Indexes for table `hajj_route_points`
--
ALTER TABLE `hajj_route_points`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hajj_type_id` (`hajj_type_id`);

--
-- Indexes for table `hajj_types`
--
ALTER TABLE `hajj_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `hajj_type_steps`
--
ALTER TABLE `hajj_type_steps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hajj_type_id` (`hajj_type_id`);

--
-- Indexes for table `ihram_shops`
--
ALTER TABLE `ihram_shops`
  ADD PRIMARY KEY (`id`),
  ADD KEY `miqat_id` (`miqat_id`);

--
-- Indexes for table `languages`
--
ALTER TABLE `languages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `miqats`
--
ALTER TABLE `miqats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_codes`
--
ALTER TABLE `password_reset_codes`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `password_reset_requests`
--
ALTER TABLE `password_reset_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ip_created` (`ip_hash`,`created_at`);

--
-- Indexes for table `rituals`
--
ALTER TABLE `rituals`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `sign_translation_requests`
--
ALTER TABLE `sign_translation_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `source_language_id` (`source_language_id`),
  ADD KEY `target_language_id` (`target_language_id`);

--
-- Indexes for table `steps`
--
ALTER TABLE `steps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ritual_id` (`ritual_id`);

--
-- Indexes for table `step_locations`
--
ALTER TABLE `step_locations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `step_id` (`step_id`);

--
-- Indexes for table `step_translations`
--
ALTER TABLE `step_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `step_id` (`step_id`,`language_id`),
  ADD KEY `language_id` (`language_id`);

--
-- Indexes for table `supplications`
--
ALTER TABLE `supplications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ritual_id` (`ritual_id`);

--
-- Indexes for table `supplication_media`
--
ALTER TABLE `supplication_media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `supplication_id` (`supplication_id`),
  ADD KEY `language_id` (`language_id`);

--
-- Indexes for table `supplication_translations`
--
ALTER TABLE `supplication_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `supplication_id` (`supplication_id`,`language_id`),
  ADD KEY `language_id` (`language_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `phone` (`phone`),
  ADD KEY `preferred_language_id` (`preferred_language_id`);

--
-- Indexes for table `user_counter_settings`
--
ALTER TABLE `user_counter_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`counter_id`),
  ADD KEY `counter_id` (`counter_id`);

--
-- Indexes for table `user_counter_values`
--
ALTER TABLE `user_counter_values`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`counter_id`),
  ADD KEY `counter_id` (`counter_id`);

--
-- Indexes for table `user_progress`
--
ALTER TABLE `user_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`step_id`),
  ADD KEY `step_id` (`step_id`);

--
-- Indexes for table `verification_codes`
--
ALTER TABLE `verification_codes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `counter_activity_log`
--
ALTER TABLE `counter_activity_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `counter_definitions`
--
ALTER TABLE `counter_definitions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `counter_sessions`
--
ALTER TABLE `counter_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `counter_translations`
--
ALTER TABLE `counter_translations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hajj_route_points`
--
ALTER TABLE `hajj_route_points`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hajj_types`
--
ALTER TABLE `hajj_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hajj_type_steps`
--
ALTER TABLE `hajj_type_steps`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ihram_shops`
--
ALTER TABLE `ihram_shops`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `languages`
--
ALTER TABLE `languages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `miqats`
--
ALTER TABLE `miqats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `password_reset_requests`
--
ALTER TABLE `password_reset_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rituals`
--
ALTER TABLE `rituals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sign_translation_requests`
--
ALTER TABLE `sign_translation_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `steps`
--
ALTER TABLE `steps`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `step_locations`
--
ALTER TABLE `step_locations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `step_translations`
--
ALTER TABLE `step_translations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supplications`
--
ALTER TABLE `supplications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supplication_media`
--
ALTER TABLE `supplication_media`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `supplication_translations`
--
ALTER TABLE `supplication_translations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_counter_settings`
--
ALTER TABLE `user_counter_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_counter_values`
--
ALTER TABLE `user_counter_values`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_progress`
--
ALTER TABLE `user_progress`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `verification_codes`
--
ALTER TABLE `verification_codes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- قيود الجداول المُلقاة.
--

--
-- قيود الجداول `counter_activity_log`
--
ALTER TABLE `counter_activity_log`
  ADD CONSTRAINT `counter_activity_log_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `counter_sessions` (`id`);

--
-- قيود الجداول `counter_sessions`
--
ALTER TABLE `counter_sessions`
  ADD CONSTRAINT `counter_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `counter_sessions_ibfk_2` FOREIGN KEY (`counter_id`) REFERENCES `counter_definitions` (`id`);

--
-- قيود الجداول `counter_translations`
--
ALTER TABLE `counter_translations`
  ADD CONSTRAINT `counter_translations_ibfk_1` FOREIGN KEY (`counter_id`) REFERENCES `counter_definitions` (`id`),
  ADD CONSTRAINT `counter_translations_ibfk_2` FOREIGN KEY (`language_id`) REFERENCES `languages` (`id`);

--
-- قيود الجداول `hajj_route_points`
--
ALTER TABLE `hajj_route_points`
  ADD CONSTRAINT `hajj_route_points_ibfk_1` FOREIGN KEY (`hajj_type_id`) REFERENCES `hajj_types` (`id`);

--
-- قيود الجداول `hajj_type_steps`
--
ALTER TABLE `hajj_type_steps`
  ADD CONSTRAINT `hajj_type_steps_ibfk_1` FOREIGN KEY (`hajj_type_id`) REFERENCES `hajj_types` (`id`);

--
-- قيود الجداول `ihram_shops`
--
ALTER TABLE `ihram_shops`
  ADD CONSTRAINT `ihram_shops_ibfk_1` FOREIGN KEY (`miqat_id`) REFERENCES `miqats` (`id`);

--
-- قيود الجداول `sign_translation_requests`
--
ALTER TABLE `sign_translation_requests`
  ADD CONSTRAINT `sign_translation_requests_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `sign_translation_requests_ibfk_2` FOREIGN KEY (`source_language_id`) REFERENCES `languages` (`id`),
  ADD CONSTRAINT `sign_translation_requests_ibfk_3` FOREIGN KEY (`target_language_id`) REFERENCES `languages` (`id`);

--
-- قيود الجداول `steps`
--
ALTER TABLE `steps`
  ADD CONSTRAINT `steps_ibfk_1` FOREIGN KEY (`ritual_id`) REFERENCES `rituals` (`id`);

--
-- قيود الجداول `step_locations`
--
ALTER TABLE `step_locations`
  ADD CONSTRAINT `step_locations_ibfk_1` FOREIGN KEY (`step_id`) REFERENCES `steps` (`id`);

--
-- قيود الجداول `step_translations`
--
ALTER TABLE `step_translations`
  ADD CONSTRAINT `step_translations_ibfk_1` FOREIGN KEY (`step_id`) REFERENCES `steps` (`id`),
  ADD CONSTRAINT `step_translations_ibfk_2` FOREIGN KEY (`language_id`) REFERENCES `languages` (`id`);

--
-- قيود الجداول `supplications`
--
ALTER TABLE `supplications`
  ADD CONSTRAINT `supplications_ibfk_1` FOREIGN KEY (`ritual_id`) REFERENCES `rituals` (`id`);

--
-- قيود الجداول `supplication_media`
--
ALTER TABLE `supplication_media`
  ADD CONSTRAINT `supplication_media_ibfk_1` FOREIGN KEY (`supplication_id`) REFERENCES `supplications` (`id`),
  ADD CONSTRAINT `supplication_media_ibfk_2` FOREIGN KEY (`language_id`) REFERENCES `languages` (`id`);

--
-- قيود الجداول `supplication_translations`
--
ALTER TABLE `supplication_translations`
  ADD CONSTRAINT `supplication_translations_ibfk_1` FOREIGN KEY (`supplication_id`) REFERENCES `supplications` (`id`),
  ADD CONSTRAINT `supplication_translations_ibfk_2` FOREIGN KEY (`language_id`) REFERENCES `languages` (`id`);

--
-- قيود الجداول `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`preferred_language_id`) REFERENCES `languages` (`id`);

--
-- قيود الجداول `user_counter_settings`
--
ALTER TABLE `user_counter_settings`
  ADD CONSTRAINT `user_counter_settings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `user_counter_settings_ibfk_2` FOREIGN KEY (`counter_id`) REFERENCES `counter_definitions` (`id`);

--
-- قيود الجداول `user_counter_values`
--
ALTER TABLE `user_counter_values`
  ADD CONSTRAINT `user_counter_values_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `user_counter_values_ibfk_2` FOREIGN KEY (`counter_id`) REFERENCES `counter_definitions` (`id`);

--
-- قيود الجداول `user_progress`
--
ALTER TABLE `user_progress`
  ADD CONSTRAINT `user_progress_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `user_progress_ibfk_2` FOREIGN KEY (`step_id`) REFERENCES `steps` (`id`);

--
-- قيود الجداول `verification_codes`
--
ALTER TABLE `verification_codes`
  ADD CONSTRAINT `verification_codes_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
