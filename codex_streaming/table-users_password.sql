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

-- Dump della struttura di tabella codex_streaming.users_password
CREATE TABLE IF NOT EXISTS `users_password` (
  `idUserPassword` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `psw` varchar(255) NOT NULL,
  `sale` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`idUserPassword`),
  KEY `users_password_user_id_foreign` (`user_id`),
  CONSTRAINT `users_password_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dump dei dati della tabella codex_streaming.users_password: ~2 rows (circa)
INSERT INTO `users_password` (`idUserPassword`, `user_id`, `psw`, `sale`, `deleted_at`, `created_at`, `updated_at`) VALUES
	(1, 1, '4460803b0955390ef6b8dfd1bd848f2a55d24e7e3ca734f3a294cef19ef637212036c0a73290f101a4c7156372dd31d5125bceb41f4a1ae8b6387812eda47064', '886f01211eabf770960098752b0593dce5c0deb72d9b05e8fc41d0d98f138ae8c885c490f3fd00a1984fc60e6b6dc9690ec2ceae51d1ab8f7e6f3a0789c9a98d', NULL, '2025-11-23 08:42:08', '2025-11-23 08:42:08'),
	(2, 2, '3214720756f1ebe951673c81a983a2fda82f120663dc5fcf35f8ec08374f5520bfb221154588df73005ea148b02250bd3eee808a9b6beda9a103c3246ec624b5', 'be77a5705284c73e4d41d427ea045d65241ff3f229f2fa83791cd358f6249c09c11473cca808c6bf410447748d18b45809af5eee8c5dd44628879510db92ef2d', NULL, '2025-11-23 08:42:08', '2025-11-23 08:42:08');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
