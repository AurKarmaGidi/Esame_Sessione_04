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

-- Dump della struttura di tabella codex_streaming.movies
CREATE TABLE IF NOT EXISTS `movies` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `movie_genre` varchar(45) NOT NULL,
  `description` text DEFAULT NULL,
  `director` varchar(45) NOT NULL,
  `release_year` int(11) NOT NULL,
  `duration` int(11) NOT NULL,
  `poster` varchar(255) NOT NULL,
  `youtube_link` varchar(255) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dump dei dati della tabella codex_streaming.movies: ~19 rows (circa)
INSERT INTO `movies` (`id`, `title`, `movie_genre`, `description`, `director`, `release_year`, `duration`, `poster`, `youtube_link`, `deleted_at`, `created_at`, `updated_at`) VALUES
	(1, 'Forrest Gump', 'Dramma/Commedia', 'La vita di Forrest Gump, un uomo con un basso quoziente intellettivo che si ritrova coinvolto in eventi storici', 'Robert Zemeckis', 1994, 142, 'https://m.media-amazon.com/images/M/MV5BNWIwODRlZTUtY2U3ZS00Yzg1LWJhNzYtMmZiYmEyNmU1NjMzXkEyXkFqcGdeQXVyMTQxNzMzNDI@._V1_.jpg', 'https://www.youtube.com/watch?v=bLvqoHBptjg', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(2, 'Pulp Fiction', 'Thriller/Crimine', 'Le storie intrecciate di due sicari, un pugile e una coppia di rapinatori a Los Angeles', 'Quentin Tarantino', 1994, 154, 'https://m.media-amazon.com/images/M/MV5BNGNhMDIzZTUtNTBlZi00MTRlLWFjM2ItYzJjNDymmYzgyZGYXkEyXkFqcGdeQXVyNzkwMjQ5NzM@._V1_.jpg', 'https://www.youtube.com/watch?v=s7EdQ4FqbhY', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(3, 'Il Signore degli Anelli: La Compagnia dell\'Anello', 'Fantasy/Avventura', 'Un giovane hobbit deve distruggere un anello malvagio per salvare la Terra di Mezzo', 'Peter Jackson', 2001, 178, 'https://m.media-amazon.com/images/M/MV5BN2EyZjM3NzUtNWUzMi00MTgxLWI0NTctMzY4M2VlOTdjZWRiXkEyXkFqcGdeQXVyNDUzOTQ5MjY@._V1_.jpg', 'https://www.youtube.com/watch?v=V75dMMIW2B4', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(4, 'Matrix', 'Azione/Sci-Fi', 'Un hacker scopre la terribile verità sulla realtà in cui vive', 'Lana Wachowski - Lilly Wachowski', 1999, 136, 'https://m.media-amazon.com/images/M/MV5BNzQzOTk3OTAtNDQ0Zi00ZTVkLWI0MTEtMDllZjNkYzNjNTc4L2ltYWdlXkEyXkFqcGdeQXVyNjU0OTQ0OTY@._V1_.jpg', 'https://www.youtube.com/watch?v=vKQi3bBA1y8', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(5, 'Il Cavaliere Oscuro', 'Azione/Thriller', 'Batman affronta il Joker, un criminale psicopatico che vuole gettare Gotham nel caos', 'Christopher Nolan', 2008, 152, 'https://m.media-amazon.com/images/M/MV5BMTMxNTMwODM0NF5BMl5BanBnXkFtZTcwODAyMTk2Mw@@._V1_.jpg', 'https://www.youtube.com/watch?v=EXeTwQWrcwY', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(6, 'Inception', 'Thriller/Sci-Fi', 'Un ladro specializzato nell\'appropriarsi dei sogni altrui riceve un incarico apparentemente impossibile', 'Christopher Nolan', 2010, 148, 'https://m.media-amazon.com/images/M/MV5BMjAxMzY3NjcxNF5BMl5BanBnXkFtZTcwNTI5OTM0Mw@@._V1_.jpg', 'https://www.youtube.com/watch?v=YoHD9XEInc0', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(7, 'Fight Club', 'Dramma/Thriller', 'Un uomo insoddisfatto della sua vita forma un club segreto di lotta con un misterioso venditore di saponi', 'David Fincher', 1999, 139, 'https://m.media-amazon.com/images/M/MV5BMmEzNTkxYjQtZTc0MC00YTVjLTg5ZTEtZWMwOWVlYzY0NWIwXkEyXkFqcGdeQXVyNzkwMjQ5NzM@._V1_.jpg', 'https://www.youtube.com/watch?v=SUXWAEX2jlg', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(8, 'Shawshank Redemption', 'Dramma', 'La storia di un banchiere condannato ingiustamente per omicidio e della sua vita in prigione', 'Frank Darabont', 1994, 142, 'https://m.media-amazon.com/images/M/MV5BNDE3ODcxYzMtY2YzZC00NmNlLWJiNDMtZDViZWM2MzIxZDYwXkEyXkFqcGdeQXVyNjAwNDUxODI@._V1_.jpg', 'https://www.youtube.com/watch?v=6hB3S9bIaco', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(9, 'Il Silenzio degli Innocenti', 'Thriller/Horror', 'Una giovane agente dell\'FBI consulta un pericoloso serial killer per catturare un altro assassino', 'Jonathan Demme', 1991, 118, 'https://m.media-amazon.com/images/M/MV5BNjNhZTk0ZmEtNjJhMi00YzFlLWE1MmEtYzM1M2ZmMGMwMTU4XkEyXkFqcGdeQXVyNjU0OTQ0OTY@._V1_.jpg', 'https://www.youtube.com/watch?v=W6Mm8Sbe__o', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(10, 'Il Favoloso Mondo di Amélie', 'Commedia/Romantico', 'Una giovane cameriera parigina decide di cambiare la vita delle persone che la circondano', 'Jean-Pierre Jeunet', 2001, 122, 'https://m.media-amazon.com/images/M/MV5BNDg4NjM1YjMtYmNhZC00MjM0LWFiZmYtNGY1YjA3MzZmODc5XkEyXkFqcGdeQXVyNDk3NzU2MTQ@._V1_.jpg', 'https://www.youtube.com/watch?v=HUECWi5pX7o', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(11, 'Il Labirinto del Fauno', 'Fantasy/Dramma', 'Nella Spagna del 1944, una bambina scopre un misterioso labirinto abitato da creature magiche', 'Guillermo del Toro', 2006, 118, 'https://m.media-amazon.com/images/M/MV5BMTU3ODg2NjQ5NF5BMl5BanBnXkFtZTcwMDEwODgzMQ@@._V1_.jpg', 'https://www.youtube.com/watch?v=4Evmr2ZCjWc', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(12, 'Drive', 'Thriller/Azione', 'Un stuntman che fa anche l\'autista per rapine si innamora della vicina di casa il cui marito è in prigione', 'Nicolas Winding Refn', 2011, 100, 'https://m.media-amazon.com/images/M/MV5BZjY5ZjQyMjMtMmEwOC00Nzc2LTllYTItMmU2MzJjNTg1NjY0XkEyXkFqcGdeQXVyNjQ1MTMzMDQ@._V1_.jpg', 'https://www.youtube.com/watch?v=KBiOF3y1W0Y', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(13, 'La La Land', 'Musical/Romantico', 'Un pianista jazz e un\'aspirante attrice si innamorano mentre cercano di realizzare i loro sogni a Los Angeles', 'Damien Chazelle', 2016, 128, 'https://m.media-amazon.com/images/M/MV5BMzUzNDM2NzM2MV5BMl5BanBnXkFtZTgwNTM3NTg4OTE@._V1_.jpg', 'https://www.youtube.com/watch?v=0pdqf4P9MB8', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(14, 'Parasite', 'Thriller/Dramma', 'I membri di una famiglia povera escogitano un piano per lavorare per una famiglia ricca', 'Bong Joon-ho', 2019, 132, 'https://m.media-amazon.com/images/M/MV5BYWZjMjk3ZTItODQ2ZC00NTY5LWE0ZDYtZTI3MjcwN2Q5NTVkXkEyXkFqcGdeQXVyODk4OTc3MTY@._V1_.jpg', 'https://www.youtube.com/watch?v=5xH0HfJHsaY', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(15, 'Interstellar', 'Fantascienza/Dramma', 'Un gruppo di esploratori viaggia attraverso un wormhole per trovare un nuovo pianeta abitabile', 'Christopher Nolan', 2014, 169, 'https://m.media-amazon.com/images/M/MV5BZjdkOTU3MDktN2IxOS00OGEyLWFmMjktY2FiMmZkNWIyODZiXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_.jpg', 'https://www.youtube.com/watch?v=zSWdZVtXT7E', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(16, 'Il Grande Lebowski', 'Commedia/Noir', 'Un uomo chiamato \'Il Dude\' viene coinvolto in un caso di identità errata che coinvolge un milionario', 'Joel Coen - Ethan Coen', 1998, 117, 'https://m.media-amazon.com/images/M/MV5BMTQ0NjUzMDMyOF5BMl5BanBnXkFtZTgwODA1OTU0MDE@._V1_.jpg', 'https://www.youtube.com/watch?v=cd-go0oBF4Y', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(17, 'Whiplash', 'Dramma/Musical', 'Un giovane batterista jazz si scontra con un insegnante tirannico al conservatorio di musica', 'Damien Chazelle', 2014, 106, 'https://m.media-amazon.com/images/M/MV5BOTA5NDZlZGUtMjAxOS00YTRkLTkwYmMtYWQ0NWEwZDZiNjEzXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_.jpg', 'https://www.youtube.com/watch?v=7d_jQycdQGo', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(18, 'Mad Max: Fury Road', 'Azione/Fantascienza', 'In un mondo post-apocalittico, Max si unisce a una ribelle per fuggire da un tiranno', 'George Miller', 2015, 120, 'https://m.media-amazon.com/images/M/MV5BN2EwM2I5OWMtMGQyMi00Zjg1LWJkNTctZTdjYTA4OGUwZjMyXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_.jpg', 'https://www.youtube.com/watch?v=hEJnMQG9ev8', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(19, 'Get Out', 'Thriller/Horror', 'Un giovane afroamericano visita la famiglia della sua ragazza bianca e scopre uno spaventoso segreto', 'Jordan Peele', 2017, 104, 'https://m.media-amazon.com/images/M/MV5BMjUxMDQwNjcyNl5BMl5BanBnXkFtZTgwNzcwMzc0MTI@._V1_.jpg', 'https://www.youtube.com/watch?v=DzfpyUB60YY', NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
