-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versione server:              10.4.32-MariaDB - mariadb.org binary distribution
-- S.O. server:                  Win64
-- HeidiSQL Versione:            12.12.0.7122
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Dump della struttura di tabella codex_streaming.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `surname` varchar(255) NOT NULL,
  `birth_date` date NOT NULL,
  `country_code` varchar(3) NOT NULL,
  `region` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `zip_code` varchar(255) NOT NULL,
  `subscription_plan` varchar(255) NOT NULL DEFAULT 'free',
  `subscription_end_date` date DEFAULT NULL,
  `role` enum('guest','user','admin') NOT NULL DEFAULT 'guest',
  `credits` decimal(8,2) NOT NULL DEFAULT 0.00,
  `stripe_customer_id` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dump dei dati della tabella codex_streaming.users: ~2 rows (circa)
INSERT INTO `users` (`id`, `name`, `surname`, `birth_date`, `country_code`, `region`, `city`, `address`, `zip_code`, `subscription_plan`, `subscription_end_date`, `role`, `credits`, `stripe_customer_id`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Admin', 'User', '1990-01-01', 'IT', 'Lazio', 'Roma', 'Via Admin 1', '00100', 'premium', NULL, 'admin', 100.00, NULL, 'admin@codex.com', NULL, '$2y$12$ElCNhAKTAw5W7ZyfI0jcruRCIbOemm9dWF.eeIdaV2TC5xzziCNGG', NULL, '2025-11-23 08:42:07', '2025-11-23 08:42:07'),
	(2, 'Mario', 'Rossi', '1990-01-01', 'IT', 'Lombardia', 'Milano', 'Via Roma 1', '20100', 'free', NULL, 'user', 1.00, NULL, 'user@codex.com', NULL, '$2y$12$aqLqdUqez6kY37WmfOgpreJKwHIloXF/rYkMLGIVQWibrbzoLNlze', NULL, '2025-11-23 08:42:08', '2025-11-23 08:42:08');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
