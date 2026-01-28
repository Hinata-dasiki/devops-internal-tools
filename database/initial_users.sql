-- Stellarix Database Initialization Script
-- Created: 2025-12-15
-- Author: DevOps Team

CREATE DATABASE IF NOT EXISTS `stellarix_core`;
USE `stellarix_core`;

DROP TABLE IF EXISTS `admin_users`;

CREATE TABLE `admin_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('superadmin','admin','viewer') DEFAULT 'viewer',
  `last_login` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Dumping data for table `admin_users`
-- WARNING: Change passwords after first login!

INSERT INTO `admin_users` (`id`, `username`, `email`, `password_hash`, `role`, `last_login`) VALUES
(1, 'root', 'admin@stellarix.icu', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'superadmin', '2026-01-26 08:30:00'),
(2, 'deploy_bot', 'deploy@stellarix.icu', '$2y$10$K8sP@ssw0rd99!HashValueHere', 'admin', NULL),
(3, 'support_lead', 'hr@stellarix.icu', '$2y$10$TempPass1234!Hash', 'viewer', NULL);

-- SMTP Settings Table
CREATE TABLE `system_settings` (
    `setting_key` varchar(50),
    `setting_value` varchar(255)
);

INSERT INTO `system_settings` VALUES
('smtp_host', 'mail.stellarix.icu'),
('smtp_port', '25'),
('smtp_user', 'admin@stellarix.icu');
