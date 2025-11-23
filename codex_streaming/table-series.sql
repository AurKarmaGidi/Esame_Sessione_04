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

-- Dump della struttura di tabella codex_streaming.series
CREATE TABLE IF NOT EXISTS `series` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `series_genre` varchar(45) NOT NULL,
  `description` text DEFAULT NULL,
  `director` varchar(45) NOT NULL,
  `release_year` int(11) NOT NULL,
  `duration` int(11) NOT NULL,
  `poster` varchar(255) NOT NULL,
  `youtube_link` varchar(255) NOT NULL,
  `seasons` int(11) NOT NULL,
  `episodes` int(11) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dump dei dati della tabella codex_streaming.series: ~19 rows (circa)
INSERT INTO `series` (`id`, `title`, `series_genre`, `description`, `director`, `release_year`, `duration`, `poster`, `youtube_link`, `seasons`, `episodes`, `deleted_at`, `created_at`, `updated_at`) VALUES
	(1, 'Breaking Bad', 'Dramma/Thriller', 'Un insegnante di chimica si trasforma in spietato produttore di metanfetamine dopo una diagnosi di cancro', 'Vince Gilligan', 2008, 49, 'https://m.media-amazon.com/images/M/MV5BYmQ4YWMxYjUtNjZmYi00MDQ1LWFjMjMtNjA5ZDdiYjdiODU5XkEyXkFqcGdeQXVyMTMzNDExODE5._V1_.jpg', 'https://www.youtube.com/watch?v=HhesaQXLuRY', 5, 62, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(2, 'The Crown', 'Dramma Storico', 'La vita della regina Elisabetta II dal suo matrimonio nel 1947 ai tempi moderni', 'Peter Morgan', 2016, 58, 'https://m.media-amazon.com/images/M/MV5BZTEyNjBjYmYtYWYxYi00MmQyLThlYmItY2I4NzM1Mjg1MWYxXkEyXkFqcGdeQXVyMTU3ODI3MTk2._V1_.jpg', 'https://www.youtube.com/watch?v=JWtnJjn6ng0', 6, 60, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(3, 'La Casa de Papel', 'Thriller/Azione', 'Un misterioso uomo chiamato Il Professore organizza un ambizioso colpo alla Zecca di Stato spagnola', 'Álex Pina', 2017, 50, 'https://m.media-amazon.com/images/M/MV5BODI0ZTljYTMtODQ1NC00NmI0LTk1YWUtN2FlNDM1MDExMDlhXkEyXkFqcGdeQXVyMTM0NTUzNDIy._V1_.jpg', 'https://www.youtube.com/watch?v=_InqQJRqGW4', 5, 41, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(4, 'The Mandalorian', 'Fantasy/Sci-Fi', 'Le avventure di un cacciatore di taglie solitario nella galassia di Guerre Stellari', 'Jon Favreau', 2019, 38, 'https://m.media-amazon.com/images/M/MV5BZDhlMzY0ZGItZTcyNS00ZTAxLWIyMmYtZGQ2ODg5OWZiYmJkXkEyXkFqcGdeQXVyMzU0MTE3NzU@._V1_.jpg', 'https://www.youtube.com/watch?v=aOC8E8z_ifw', 3, 24, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(5, 'The Witcher', 'Fantasy/Avventura', 'Geralt di Rivia, un cacciatore di mostri mutante, lotta per trovare il suo posto in un mondo pieno di corruzione', 'Lauren Schmidt Hissrich', 2019, 60, 'https://m.media-amazon.com/images/M/MV5BN2NlYzFhY2YtYzAzOS00NmQ5LTk1ZGMtOGExYjVlN2Q5NzM0XkEyXkFqcGdeQXVyMDM2NDM2MQ@@._V1_.jpg', 'https://www.youtube.com/watch?v=ndl1W4ltcmg', 4, 32, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(6, 'Squid Game', 'Thriller/Dramma', 'Centinaia di partecipanti in difficoltà finanziarie accettano di competere in giochi per bambini per un premio in denaro', 'Hwang Dong-hyuk', 2021, 55, 'https://m.media-amazon.com/images/M/MV5BYWE3MDVkN2EtNjQ5MS00ZDQ4LTliNzYtMjc2YWMzMDEwMTA3XkEyXkFqcGdeQXVyMTEzMTI1Mjk3._V1_.jpg', 'https://www.youtube.com/watch?v=oqxAJKy0ii4', 2, 17, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(7, 'Chernobyl', 'Dramma/Storico', 'La ricostruzione del disastro nucleare di Chernobyl del 1986 e le eroiche azioni per mitigarne gli effetti', 'Johan Renck', 2019, 60, 'https://m.media-amazon.com/images/M/MV5BZGQ2ZDM0MmEtZDBjYy00OGRkLWI3OWItZDhjZjk0MzlmMjE5XkEyXkFqcGdeQXVyNTA4NzY1MzY@._V1_.jpg', 'https://www.youtube.com/watch?v=s9APLXM9Ei8', 1, 5, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(8, 'The Office', 'Commedia', 'La vita quotidiana dei dipendenti di un\'azienda di carta e le bizzarre azioni del loro capo', 'Greg Daniels', 2005, 22, 'https://m.media-amazon.com/images/M/MV5BMDNkOTE4NDQtMTNmYi00MWE0LWE4ZTktYTc0NzhhNWIzNzJiXkEyXkFqcGdeQXVyMzQ2MDI5NjU@._V1_.jpg', 'https://www.youtube.com/watch?v=LHOtME2DL4g', 9, 201, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(9, 'Game of Thrones', 'Fantasy/Dramma', 'Nove famiglie nobili lottano per il controllo delle terre di Westeros, mentre un antico nemico ritorna dopo millenni', 'David Benioff - D.B. Weiss', 2011, 57, 'https://m.media-amazon.com/images/M/MV5BYTRiNDQwYzAtMzVlZS00NTI5LWJjYjUtMzkwNTUzMWMxZTllXkEyXkFqcGdeQXVyNDIzMzcwNjc@._V1_.jpg', 'https://www.youtube.com/watch?v=KPLWWIOCOOQ', 8, 73, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(10, 'The Boys', 'Action/Satira', 'Un gruppo di vigilanti combatte contro supereroi corrotti che abusano dei loro poteri invece di proteggere la gente', 'Eric Kripke', 2019, 60, 'https://m.media-amazon.com/images/M/MV5BOTEyNDJhMDAtY2U5ZS00OTMzLTkwODktMjU3MjFkZWVlMGYyXkEyXkFqcGdeQXVyMjkwOTAyMDU@._V1_.jpg', 'https://www.youtube.com/watch?v=tcrNsIaQkb4', 4, 34, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(11, 'Dark', 'Thriller/Sci-Fi', 'La scomparsa di un bambino mette in luce le doppie vite e le relazioni turbate di quattro famiglie in una città tedesca', 'Baran bo Odar - Jantje Friese', 2017, 60, 'https://m.media-amazon.com/images/M/MV5BOTk2NzUyOTctZDdlMS00MDJlLTgzNTEtNzQzYjFhNjA0YjBjXkEyXkFqcGdeQXVyMjg1NDcxNDE@._V1_.jpg', 'https://www.youtube.com/watch?v=rrwycJ08PSA', 3, 26, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(12, 'The Queen\'s Gambit', 'Dramma', 'Una giovane orfana scopre di avere un talento straordinario per gli scacchi durante la sua ascesa nel mondo competitivo', 'Scott Frank', 2020, 52, 'https://m.media-amazon.com/images/M/MV5BM2EwMmRhMmUtMzBmMS00ZDQ3LTg4OGEtNjlkODk3ZTMxMmJlXkEyXkFqcGdeQXVyMjM5ODk1NDU@._V1_.jpg', 'https://www.youtube.com/watch?v=oZn3qSgmLqI', 1, 7, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(13, 'Lupin', 'Thriller/Mistero', 'Ispirato dalle avventure di Arsène Lupin, il gentiluomo ladro Assane Diop si impegna a vendicare suo padre', 'George Kay', 2021, 45, 'https://m.media-amazon.com/images/M/MV5BZjAyMGM1YmItODBkYy00Y2U0LThiMDYtNzFmODBiZGI0ODc3XkEyXkFqcGdeQXVyMTkxNjUyNQ@@._V1_.jpg', 'https://www.youtube.com/watch?v=ga0iTWXCGaQ', 3, 17, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(14, 'The Last of Us', 'Dramma/Post-apocalittico', 'Un uomo rude deve scortare una ragazza di 14 anni attraverso un\'America post-apocalittica devastata da un\'infezione', 'Craig Mazin', 2023, 55, 'https://m.media-amazon.com/images/M/MV5BZGUzYTI3M2EtZmM0Yy00NGUyLWI4ODEtN2Q3ZGJlYzhhZjU3XkEyXkFqcGdeQXVyNTM0OTY1OQ@@._V1_.jpg', 'https://www.youtube.com/watch?v=uLtkt8BonwM', 2, 9, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(15, 'Bridgerton', 'Dramma/Romantico', 'Le vite e gli amori della famiglia Bridgerton nell\'alta società londinese durante la stagione dei balli', 'Chris Van Dusen', 2020, 60, 'https://m.media-amazon.com/images/M/MV5BZTI2M2NjZTktMDU5OS00Y2I1LWE0YjMtODc3YzFkYjQ2YzFiXkEyXkFqcGdeQXVyNjY1MTg4Mzc@._V1_.jpg', 'https://www.youtube.com/watch?v=gpv7ayf_tyA', 3, 24, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(16, 'The Umbrella Academy', 'Fantasy/Azione', 'Una famiglia di supereroi disfunzionali si riunisce per risolvere il mistero della morte del loro padre e affrontare una minaccia globale', 'Steve Blackman', 2019, 50, 'https://m.media-amazon.com/images/M/MV5BOTk3ZjhiMmItOTQ0Yy00OGQ2LTkzNzAtZmNiMDlmODJlZGVkXkEyXkFqcGdeQXVyMTkxNjUyNQ@@._V1_.jpg', 'https://www.youtube.com/watch?v=0DAmWHxeoKw', 4, 30, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(17, 'Wednesday', 'Commedia/Thriller', 'Mercoledì Addams frequenta la scuola Nevermore e cerca di padroneggiare le sue abilità psichiche emergenti', 'Alfred Gough - Miles Millar', 2022, 50, 'https://m.media-amazon.com/images/M/MV5BNDJiZDliZDAtMjc5Yy00MzVhLThkY2MtNDYwNTQ2ZTM5MDcxXkEyXkFqcGdeQXVyMDA4NzMyOA@@._V1_.jpg', 'https://www.youtube.com/watch?v=Q73UhUTs6y0', 1, 8, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(18, 'The Sandman', 'Fantasy/Dramma', 'Morpheus, il Re dei Sogni, viene catturato e imprigionato per un secolo. Dopo la fuga, si impegna a ripristinare il suo regno in declino', 'Neil Gaiman', 2022, 45, 'https://m.media-amazon.com/images/M/MV5BMTJmNGM2NyEtZDk5ZS00OWM0LWE5OTYtNjc5ZTg0YzE4MTk1XkEyXkFqcGdeQXVyMTM1MTE1NDMx._V1_.jpg', 'https://www.youtube.com/watch?v=83ClbRPRDXU', 2, 21, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21'),
	(19, 'Arcane', 'Animazione/Azione', 'La storia delle origini di diversi personaggi di League of Legends e del conflitto tra le città gemelle di Piltover e Zaun', 'Christian Linke - Alex Yee', 2021, 41, 'https://m.media-amazon.com/images/M/MV5BYzU4ZGU2NzItYzBlYy00N2JkLWJmZmMtODVmMjBiYWQzNTk0XkEyXkFqcGdeQXVyMTA1OTcyNDQ4._V1_.jpg', 'https://www.youtube.com/watch?v=fXmAurh012s', 2, 18, NULL, '2025-11-23 08:42:21', '2025-11-23 08:42:21');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
