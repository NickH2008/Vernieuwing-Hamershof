-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Gegenereerd op: 15 apr 2026 om 12:33
-- Serverversie: 8.0.45
-- PHP-versie: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hamershof`
--

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `agenda`
--

CREATE TABLE `agenda` (
                          `agenda_id` int NOT NULL,
                          `user_id` int NOT NULL,
                          `activity_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
                          `color` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
                          `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `map_areas`
--

CREATE TABLE `map_areas` (
                             `map_area_id` int NOT NULL,
                             `winkel_id` int NOT NULL,
                             `coordinate` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `news`
--

CREATE TABLE `news` (
                        `news_id` int NOT NULL,
                        `user_id` int NOT NULL,
                        `news_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
                        `content` text COLLATE utf8mb4_unicode_ci,
                        `cover_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
                        `published_at` timestamp NULL DEFAULT NULL,
                        `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
                        `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `news_image`
--

CREATE TABLE `news_image` (
                              `image_id` int NOT NULL,
                              `news_id` int NOT NULL,
                              `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `properties`
--

CREATE TABLE `properties` (
                              `id` int NOT NULL,
                              `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
                              `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
                              `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
                              `size` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
                              `availability` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
                              `status_class` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'beschikbaar or bijna-beschikbaar',
                              `image` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
                              `summary` text COLLATE utf8mb4_unicode_ci,
                              `description` longtext COLLATE utf8mb4_unicode_ci,
                              `features` json DEFAULT NULL,
                              `details` json DEFAULT NULL,
                              `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
                              `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `properties`
--

INSERT INTO `properties` (`id`, `title`, `slug`, `location`, `size`, `availability`, `status_class`, `image`, `summary`, `description`, `features`, `details`, `created_at`, `updated_at`) VALUES
                                                                                                                                                                                               (1, 'Ruime Winkelunit Centrum', 'ruime-winkelunit-centrum', 'Locatie A - Begane Grond', '125 m²', 'Beschikbaar', 'beschikbaar', '/public/assets/leegpandhamershof.png', 'Moderne winkelruimte in het hart van het winkelcentrum met veel daglicht en uitstekende zichtbaarheid.', 'Deze ruime winkelunit biedt een royale etalage, een hoge plafonds en een flexibele indeling voor conceptstores, mode of lifestyle-formules.', '[\"Ruime gevel met veel zichtbaarheid\", \"Directe toegang vanaf de begane grond\", \"Hoge voetgangersstroom en centrale locatie\"]', '{\"Huurprijs\": \"Op aanvraag\", \"Verdieping\": \"Begane grond\", \"Oppervlakte\": \"125 m²\", \"Parkeerplaatsen\": \"Inclusief parkeermogelijkheden\"}', '2026-04-08 13:04:32', '2026-04-08 13:04:32'),
                                                                                                                                                                                               (2, 'Hoekpand met Etalage', 'hoekpand-met-etalage', 'Locatie B - Hoofdplein', '85 m²', 'Beschikbaar', 'beschikbaar', '/public/assets/leegpandhamershof.png', 'Strategisch gelegen hoekpand met extra etalageruimte en hoge voetgangersfrequentie.', 'Een aantrekkelijke hoeklocatie die perfect is voor visuele concepten, horeca of specialistische retail met veel zichtbaarheid.', '[\"Grote hoeketalage\", \"Hoge passage van bezoekers\", \"Veel lichtinval en presentatie mogelijkheden\"]', '{\"Huurprijs\": \"Op aanvraag\", \"Verdieping\": \"Begane grond\", \"Oppervlakte\": \"85 m²\", \"Parkeerplaatsen\": \"Ruime parkeermogelijkheid nabij\"}', '2026-04-08 13:04:32', '2026-04-08 13:04:32'),
                                                                                                                                                                                               (3, 'Compacte Retail Space', 'compacte-retail-space', 'Locatie C - Zijgang', '55 m²', 'Binnenkort Beschikbaar', 'bijna-beschikbaar', '/public/assets/leegpandhamershof.png', 'Ideale ruimte voor specialty retail of dienstverlening, volledig gerenoveerd.', 'Een compact pand met moderne afwerking, uitstekend geschikt voor conceptstores, beauty of dienstverlening met een warme uitstraling.', '[\"Gerenoveerde winkelruimte\", \"Ideaal voor niche-concepten\", \"Verhoogde exposure in een drukke zijgang\"]', '{\"Huurprijs\": \"Op aanvraag\", \"Verdieping\": \"Begane grond\", \"Oppervlakte\": \"55 m²\", \"Parkeerplaatsen\": \"450+ parkeerplaatsen in nabijheid\"}', '2026-04-08 13:04:32', '2026-04-08 13:04:32'),
                                                                                                                                                                                               (4, 'Premium Winkelruimte', 'premium-winkelruimte', 'Locatie D - Entree Gebied', '180 m²', 'Beschikbaar', 'beschikbaar', '/public/assets/leegpandhamershof.png', 'Grote winkelunit met hoge plafonds en flexibele indeling, perfect voor flagship stores.', 'Deze premium ruimte biedt een representatieve uitstraling en veel flexibiliteit voor formules die ruimte en impact nodig hebben.', '[\"Hoge plafonds en open zichtlijnen\", \"Ruime winkelvloer\", \"Achterruimte geschikt voor opslag of kantoor\"]', '{\"Huurprijs\": \"Op aanvraag\", \"Verdieping\": \"Begane grond\", \"Oppervlakte\": \"180 m²\", \"Parkeerplaatsen\": \"Gemakkelijke toegang tot entree en parkeergelegenheid\"}', '2026-04-08 13:04:32', '2026-04-08 13:04:32');

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `users`
--

CREATE TABLE `users` (
                         `user_id` int NOT NULL,
                         `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
                         `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
                         `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
                         `role` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
                         `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `winkels`
--

CREATE TABLE `winkels` (
                           `winkel_id` int NOT NULL,
                           `winkel_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
                           `category_id` int NOT NULL,
                           `description` text COLLATE utf8mb4_unicode_ci,
                           `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
                           `cover_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
                           `phone` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
                           `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
                           `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
                           `location` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
                           `opening_hours` text COLLATE utf8mb4_unicode_ci,
                           `owner_id` int DEFAULT NULL,
                           `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
                           `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `winkels`
--

INSERT INTO `winkels` (`winkel_id`, `winkel_name`, `category_id`, `description`, `logo`, `cover_image`, `phone`, `email`, `website`, `location`, `opening_hours`, `owner_id`, `created_at`, `updated_at`) VALUES
                                                                                                                                                                                                              (15, 'Jumbo-test', 1, '', 'uploads/Jumbo_logo.jpg', 'uploads/Jumbo-foto.jpg', '', '', '', '', NULL, NULL, '2026-04-08 09:54:49', '2026-04-08 10:19:20'),
                                                                                                                                                                                                              (19, 'Jumbo-test', 3, '', 'uploads/Jumbo_logo.jpg', 'uploads/Jumbo-foto.jpg', '', '', '', '', NULL, NULL, '2026-04-08 10:09:12', '2026-04-08 10:19:20'),
                                                                                                                                                                                                              (22, 'hoi', 3, '', 'uploads/IMG_5655.jpeg', 'uploads/IMG_5656.jpeg', '', '', '', '', NULL, NULL, '2026-04-08 11:13:14', '2026-04-08 11:26:19'),
                                                                                                                                                                                                              (23, 't', 3, '', 'uploads/Jumbo_logo.jpg', 'uploads/board.gif', '', '', '', '', NULL, NULL, '2026-04-08 11:17:14', '2026-04-08 11:26:19'),
                                                                                                                                                                                                              (27, 'test', 3, 'please', 'uploads/Screenshot 2026-02-11 145821.png', 'uploads/Screenshot 2026-02-11 145821.png', '', '', '', '', NULL, NULL, '2026-04-08 12:50:59', '2026-04-08 12:50:59'),
                                                                                                                                                                                                              (28, 'Jumbo-test', 6, 'hoi hoi', 'uploads/Jumbo_logo.jpg', 'uploads/Jumbo-foto.jpg', '', '', '', '', NULL, NULL, '2026-04-15 06:47:27', '2026-04-15 06:47:27'),
                                                                                                                                                                                                              (30, 'albert-heijn', 6, 'dit is de hamershof albert heijn', 'uploads/appie-logo.png', 'uploads/appie-photo.png', '06123456789', 'info@appie.nl', 'www.appie.nl', 'amersfoort', NULL, NULL, '2026-04-15 09:16:22', '2026-04-15 09:16:22'),
                                                                                                                                                                                                              (31, 'test-been', 5, 'hoi hoi', 'uploads/appie-logo.png', 'uploads/appie-photo.png', '06123456789', 'test@test.nl', 'www.winkel.nl', 'amersfoort', NULL, NULL, '2026-04-15 09:52:50', '2026-04-15 09:52:50'),
                                                                                                                                                                                                              (32, 'Jumbo-test', 4, 'dit is de hamershof albert heijn', 'uploads/Jumbo_logo.jpg', 'uploads/Jumbo-foto.jpg', '06123456789', '', 'test', 'amersfoort', NULL, NULL, '2026-04-15 10:06:09', '2026-04-15 10:06:09');

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `winkel_categories`
--

CREATE TABLE `winkel_categories` (
                                     `category_id` int NOT NULL,
                                     `category_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `winkel_categories`
--

INSERT INTO `winkel_categories` (`category_id`, `category_name`) VALUES
                                                                     (3, 'Electronica'),
                                                                     (2, 'Eten & Drinken'),
                                                                     (4, 'Mode & Accesoires'),
                                                                     (6, 'Restaurant'),
                                                                     (1, 'supermarkt'),
                                                                     (5, 'Wonen & Livestyle');

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `winkel_images`
--

CREATE TABLE `winkel_images` (
                                 `image_id` int NOT NULL,
                                 `winkel_id` int NOT NULL,
                                 `image_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `winkel_images`
--

INSERT INTO `winkel_images` (`image_id`, `winkel_id`, `image_path`) VALUES
                                                                        (5, 19, 'uploads/Jumbo-foto.jpg'),
                                                                        (8, 22, 'uploads/IMG_5656.jpeg'),
                                                                        (9, 23, 'uploads/board.gif'),
                                                                        (13, 27, 'uploads/Screenshot 2026-02-11 145821.png'),
                                                                        (14, 28, 'uploads/Jumbo-foto.jpg'),
                                                                        (16, 30, 'uploads/appie-photo.png'),
                                                                        (17, 31, 'uploads/appie-photo.png'),
                                                                        (18, 32, 'uploads/Jumbo-foto.jpg');

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `winkel_openingstijden`
--

CREATE TABLE `winkel_openingstijden` (
                                         `id` int NOT NULL,
                                         `winkel_id` int NOT NULL,
                                         `dag` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
                                         `open_tijd` time DEFAULT NULL,
                                         `sluit_tijd` time DEFAULT NULL,
                                         `gesloten` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Gegevens worden geëxporteerd voor tabel `winkel_openingstijden`
--

INSERT INTO `winkel_openingstijden` (`id`, `winkel_id`, `dag`, `open_tijd`, `sluit_tijd`, `gesloten`) VALUES
                                                                                                          (1, 30, 'Maandag', '09:00:00', '18:00:00', 0),
                                                                                                          (2, 30, 'Dinsdag', '09:00:00', '18:00:00', 0),
                                                                                                          (3, 30, 'Woensdag', '09:00:00', '18:00:00', 0),
                                                                                                          (4, 30, 'Donderdag', '09:00:00', '18:00:00', 0),
                                                                                                          (5, 30, 'Vrijdag', '09:00:00', '18:00:00', 0),
                                                                                                          (6, 30, 'Zaterdag', '09:00:00', '18:00:00', 0),
                                                                                                          (7, 30, 'Zondag', '09:00:00', '18:00:00', 0),
                                                                                                          (8, 31, 'Maandag', '09:00:00', '19:00:00', 0),
                                                                                                          (9, 31, 'Dinsdag', '10:00:00', '18:00:00', 0),
                                                                                                          (10, 31, 'Woensdag', '09:00:00', '18:00:00', 0),
                                                                                                          (11, 31, 'Donderdag', '09:00:00', '18:00:00', 0),
                                                                                                          (12, 31, 'Vrijdag', '09:00:00', '18:00:00', 0),
                                                                                                          (13, 31, 'Zaterdag', NULL, NULL, 1),
                                                                                                          (14, 31, 'Zondag', NULL, NULL, 1),
                                                                                                          (15, 15, 'Maandag', '09:00:00', '18:00:00', 0),
                                                                                                          (16, 15, 'Dinsdag', '09:00:00', '18:00:00', 0),
                                                                                                          (17, 15, 'Woensdag', '09:00:00', '18:00:00', 0),
                                                                                                          (18, 15, 'Donderdag', '09:00:00', '18:00:00', 0),
                                                                                                          (19, 15, 'Vrijdag', '09:00:00', '18:00:00', 0),
                                                                                                          (20, 15, 'Zaterdag', '09:00:00', '18:00:00', 0),
                                                                                                          (21, 15, 'Zondag', NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Tabelstructuur voor tabel `winkel_services`
--

CREATE TABLE `winkel_services` (
                                   `service_id` int NOT NULL,
                                   `winkel_id` int NOT NULL,
                                   `service_title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
                                   `description` text COLLATE utf8mb4_unicode_ci,
                                   `service_link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexen voor geëxporteerde tabellen
--

--
-- Indexen voor tabel `agenda`
--
ALTER TABLE `agenda`
    ADD PRIMARY KEY (`agenda_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexen voor tabel `map_areas`
--
ALTER TABLE `map_areas`
    ADD PRIMARY KEY (`map_area_id`),
  ADD KEY `winkel_id` (`winkel_id`);

--
-- Indexen voor tabel `news`
--
ALTER TABLE `news`
    ADD PRIMARY KEY (`news_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexen voor tabel `news_image`
--
ALTER TABLE `news_image`
    ADD PRIMARY KEY (`image_id`),
  ADD KEY `news_id` (`news_id`);

--
-- Indexen voor tabel `properties`
--
ALTER TABLE `properties`
    ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexen voor tabel `users`
--
ALTER TABLE `users`
    ADD PRIMARY KEY (`user_id`);

--
-- Indexen voor tabel `winkels`
--
ALTER TABLE `winkels`
    ADD PRIMARY KEY (`winkel_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `owner_id` (`owner_id`);

--
-- Indexen voor tabel `winkel_categories`
--
ALTER TABLE `winkel_categories`
    ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `category_name` (`category_name`);

--
-- Indexen voor tabel `winkel_images`
--
ALTER TABLE `winkel_images`
    ADD PRIMARY KEY (`image_id`),
  ADD KEY `winkel_id` (`winkel_id`);

--
-- Indexen voor tabel `winkel_openingstijden`
--
ALTER TABLE `winkel_openingstijden`
    ADD PRIMARY KEY (`id`),
  ADD KEY `winkel_id` (`winkel_id`);

--
-- Indexen voor tabel `winkel_services`
--
ALTER TABLE `winkel_services`
    ADD PRIMARY KEY (`service_id`),
  ADD KEY `winkel_id` (`winkel_id`);

--
-- AUTO_INCREMENT voor geëxporteerde tabellen
--

--
-- AUTO_INCREMENT voor een tabel `agenda`
--
ALTER TABLE `agenda`
    MODIFY `agenda_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT voor een tabel `map_areas`
--
ALTER TABLE `map_areas`
    MODIFY `map_area_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT voor een tabel `news`
--
ALTER TABLE `news`
    MODIFY `news_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT voor een tabel `news_image`
--
ALTER TABLE `news_image`
    MODIFY `image_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT voor een tabel `properties`
--
ALTER TABLE `properties`
    MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT voor een tabel `users`
--
ALTER TABLE `users`
    MODIFY `user_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT voor een tabel `winkels`
--
ALTER TABLE `winkels`
    MODIFY `winkel_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT voor een tabel `winkel_categories`
--
ALTER TABLE `winkel_categories`
    MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT voor een tabel `winkel_images`
--
ALTER TABLE `winkel_images`
    MODIFY `image_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT voor een tabel `winkel_openingstijden`
--
ALTER TABLE `winkel_openingstijden`
    MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT voor een tabel `winkel_services`
--
ALTER TABLE `winkel_services`
    MODIFY `service_id` int NOT NULL AUTO_INCREMENT;

--
-- Beperkingen voor geëxporteerde tabellen
--

--
-- Beperkingen voor tabel `agenda`
--
ALTER TABLE `agenda`
    ADD CONSTRAINT `agenda_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Beperkingen voor tabel `map_areas`
--
ALTER TABLE `map_areas`
    ADD CONSTRAINT `map_areas_ibfk_1` FOREIGN KEY (`winkel_id`) REFERENCES `winkels` (`winkel_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Beperkingen voor tabel `news`
--
ALTER TABLE `news`
    ADD CONSTRAINT `news_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Beperkingen voor tabel `news_image`
--
ALTER TABLE `news_image`
    ADD CONSTRAINT `news_image_ibfk_1` FOREIGN KEY (`news_id`) REFERENCES `news` (`news_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Beperkingen voor tabel `winkels`
--
ALTER TABLE `winkels`
    ADD CONSTRAINT `winkels_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `winkel_categories` (`category_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `winkels_ibfk_2` FOREIGN KEY (`owner_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Beperkingen voor tabel `winkel_images`
--
ALTER TABLE `winkel_images`
    ADD CONSTRAINT `winkel_images_ibfk_1` FOREIGN KEY (`winkel_id`) REFERENCES `winkels` (`winkel_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Beperkingen voor tabel `winkel_openingstijden`
--
ALTER TABLE `winkel_openingstijden`
    ADD CONSTRAINT `winkel_openingstijden_ibfk_1` FOREIGN KEY (`winkel_id`) REFERENCES `winkels` (`winkel_id`) ON DELETE CASCADE;

--
-- Beperkingen voor tabel `winkel_services`
--
ALTER TABLE `winkel_services`
    ADD CONSTRAINT `winkel_services_ibfk_1` FOREIGN KEY (`winkel_id`) REFERENCES `winkels` (`winkel_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
