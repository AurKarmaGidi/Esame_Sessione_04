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

-- Dump della struttura di tabella codex_streaming.users_auth
CREATE TABLE IF NOT EXISTS `users_auth` (
  `idUserAuth` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `user` varchar(255) NOT NULL,
  `sfida` varchar(255) DEFAULT NULL,
  `secretJWT` varchar(255) DEFAULT NULL,
  `inizioSfida` int(11) DEFAULT NULL,
  `obbligoCambio` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`idUserAuth`),
  UNIQUE KEY `users_auth_user_unique` (`user`),
  KEY `users_auth_user_id_foreign` (`user_id`),
  CONSTRAINT `users_auth_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dump dei dati della tabella codex_streaming.users_auth: ~2 rows (circa)
INSERT INTO `users_auth` (`idUserAuth`, `user_id`, `user`, `sfida`, `secretJWT`, `inizioSfida`, `obbligoCambio`, `created_at`, `updated_at`) VALUES
	(1, 1, 'admin@codex.com', NULL, NULL, NULL, 0, '2025-11-23 08:42:08', '2025-11-23 08:42:08'),
	(2, 2, 'user@codex.com', NULL, NULL, NULL, 0, '2025-11-23 08:42:08', '2025-11-23 08:42:08');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
