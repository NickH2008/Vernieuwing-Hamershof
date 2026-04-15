SET @OLD_SQL_MODE=@@SQL_MODE;
SET SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

CREATE SCHEMA IF NOT EXISTS `hamershof` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `hamershof`;

CREATE TABLE IF NOT EXISTS `winkel_categories` (
  `category_id` INT NOT NULL AUTO_INCREMENT,
  `category_name` VARCHAR(100) NOT NULL UNIQUE,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `users` (
  `user_id` INT NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(100) NOT NULL,
  `email` VARCHAR(100) NULL,
  `password` VARCHAR(255) NOT NULL,
  `role` VARCHAR(45) NULL,
  `created_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `winkels` (
  `winkel_id` INT NOT NULL AUTO_INCREMENT,
  `winkel_name` VARCHAR(100) NOT NULL,
  `category_id` INT NOT NULL,
  `description` TEXT NULL,
  `logo` VARCHAR(255) NULL,
  `cover_image` VARCHAR(255) NULL,
  `phone` VARCHAR(45) NULL,
  `email` VARCHAR(100) NULL,
  `website` VARCHAR(255) NULL,
  `location` VARCHAR(100) NULL,
  `opening_hours` TEXT NULL,
  `owner_id` INT NULL,
  `created_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`winkel_id`),
  INDEX (`category_id`),
  INDEX (`owner_id`),
  FOREIGN KEY (`category_id`) REFERENCES `winkel_categories` (`category_id`)
      ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (`owner_id`) REFERENCES `users` (`user_id`)
      ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `winkel_images` (
  `image_id` INT NOT NULL AUTO_INCREMENT,
  `winkel_id` INT NOT NULL,
  `image_path` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`image_id`),
  INDEX (`winkel_id`),
  FOREIGN KEY (`winkel_id`) REFERENCES `winkels` (`winkel_id`)
      ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `news` (
  `news_id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `news_title` VARCHAR(255) NULL,
  `content` TEXT NULL,
  `cover_image` VARCHAR(255) NULL,
  `published_at` TIMESTAMP NULL,
  `created_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`news_id`),
  INDEX (`user_id`),
  FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
      ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `news_image` (
  `image_id` INT NOT NULL AUTO_INCREMENT,
  `news_id` INT NOT NULL,
  `image_path` VARCHAR(255) NULL,
  PRIMARY KEY (`image_id`),
  INDEX (`news_id`),
  FOREIGN KEY (`news_id`) REFERENCES `news` (`news_id`)
      ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `winkel_services` (
  `service_id` INT NOT NULL AUTO_INCREMENT,
  `winkel_id` INT NOT NULL,
  `service_title` VARCHAR(255) NOT NULL,
  `description` TEXT NULL,
  `service_link` VARCHAR(255) NULL,
  PRIMARY KEY (`service_id`),
  INDEX (`winkel_id`),
  FOREIGN KEY (`winkel_id`) REFERENCES `winkels` (`winkel_id`)
      ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `map_areas` (
  `map_area_id` INT NOT NULL AUTO_INCREMENT,
  `winkel_id` INT NOT NULL,
  `coordinate` TEXT NULL,
  PRIMARY KEY (`map_area_id`),
  INDEX (`winkel_id`),
  FOREIGN KEY (`winkel_id`) REFERENCES `winkels` (`winkel_id`)
      ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `agenda` (
  `agenda_id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `activity_name` VARCHAR(255) NULL,
  `color` VARCHAR(45) NULL,
  `created_at` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`agenda_id`),
  INDEX (`user_id`),
  FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
      ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS rental_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    contact_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255) NOT NULL,
    contact_phone VARCHAR(20) NOT NULL,
    shop_name VARCHAR(255) NOT NULL,
    shop_category VARCHAR(100) NOT NULL,
    shop_description TEXT,
    preferred_size INT NULL,
    preferred_location VARCHAR(50),
    start_date DATE NULL,
    business_plan_path VARCHAR(500),
    logo_path VARCHAR(500),
    terms_accepted TINYINT(1) NOT NULL DEFAULT 0,
    status ENUM('pending', 'reviewed', 'approved', 'rejected') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_status (status),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB;

-- Create properties table
CREATE TABLE IF NOT EXISTS properties (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    location VARCHAR(255) NOT NULL,
    size VARCHAR(50) NOT NULL,
    availability VARCHAR(100) NOT NULL,
    status_class VARCHAR(50) NOT NULL COMMENT 'beschikbaar or bijna-beschikbaar',
    image VARCHAR(500),
    summary TEXT,
    description LONGTEXT,
    features JSON,
    details JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insert default properties
INSERT INTO properties (title, slug, location, size, availability, status_class, image, summary, description, features, details) VALUES
(
    'Ruime Winkelunit Centrum',
    'ruime-winkelunit-centrum',
    'Locatie A - Begane Grond',
    '125 m²',
    'Beschikbaar',
    'beschikbaar',
    '/public/assets/leegpandhamershof.png',
    'Moderne winkelruimte in het hart van het winkelcentrum met veel daglicht en uitstekende zichtbaarheid.',
    'Deze ruime winkelunit biedt een royale etalage, een hoge plafonds en een flexibele indeling voor conceptstores, mode of lifestyle-formules.',
    '["Ruime gevel met veel zichtbaarheid", "Directe toegang vanaf de begane grond", "Hoge voetgangersstroom en centrale locatie"]',
    '{"Huurprijs": "Op aanvraag", "Oppervlakte": "125 m²", "Verdieping": "Begane grond", "Parkeerplaatsen": "Inclusief parkeermogelijkheden"}'
),
(
    'Hoekpand met Etalage',
    'hoekpand-met-etalage',
    'Locatie B - Hoofdplein',
    '85 m²',
    'Beschikbaar',
    'beschikbaar',
    '/public/assets/leegpandhamershof.png',
    'Strategisch gelegen hoekpand met extra etalageruimte en hoge voetgangersfrequentie.',
    'Een aantrekkelijke hoeklocatie die perfect is voor visuele concepten, horeca of specialistische retail met veel zichtbaarheid.',
    '["Grote hoeketalage", "Hoge passage van bezoekers", "Veel lichtinval en presentatie mogelijkheden"]',
    '{"Huurprijs": "Op aanvraag", "Oppervlakte": "85 m²", "Verdieping": "Begane grond", "Parkeerplaatsen": "Ruime parkeermogelijkheid nabij"}'
),
(
    'Compacte Retail Space',
    'compacte-retail-space',
    'Locatie C - Zijgang',
    '55 m²',
    'Binnenkort Beschikbaar',
    'bijna-beschikbaar',
    '/public/assets/leegpandhamershof.png',
    'Ideale ruimte voor specialty retail of dienstverlening, volledig gerenoveerd.',
    'Een compact pand met moderne afwerking, uitstekend geschikt voor conceptstores, beauty of dienstverlening met een warme uitstraling.',
    '["Gerenoveerde winkelruimte", "Ideaal voor niche-concepten", "Verhoogde exposure in een drukke zijgang"]',
    '{"Huurprijs": "Op aanvraag", "Oppervlakte": "55 m²", "Verdieping": "Begane grond", "Parkeerplaatsen": "450+ parkeerplaatsen in nabijheid"}'
),
(
    'Premium Winkelruimte',
    'premium-winkelruimte',
    'Locatie D - Entree Gebied',
    '180 m²',
    'Beschikbaar',
    'beschikbaar',
    '/public/assets/leegpandhamershof.png',
    'Grote winkelunit met hoge plafonds en flexibele indeling, perfect voor flagship stores.',
    'Deze premium ruimte biedt een representatieve uitstraling en veel flexibiliteit voor formules die ruimte en impact nodig hebben.',
    '["Hoge plafonds en open zichtlijnen", "Ruime winkelvloer", "Achterruimte geschikt voor opslag of kantoor"]',
    '{"Huurprijs": "Op aanvraag", "Oppervlakte": "180 m²", "Verdieping": "Begane grond", "Parkeerplaatsen": "Gemakkelijke toegang tot entree en parkeergelegenheid"}'
);

CREATE TABLE IF NOT EXISTS winkel_openingstijden (
                                                     id INT AUTO_INCREMENT PRIMARY KEY,
                                                     winkel_id INT NOT NULL,
                                                     dag VARCHAR(20) NOT NULL,
    open_tijd TIME,
    sluit_tijd TIME,
    gesloten TINYINT(1) DEFAULT 0,
    FOREIGN KEY (winkel_id) REFERENCES winkels(winkel_id) ON DELETE CASCADE
    );

CREATE TABLE IF NOT EXISTS `winkel_categories` (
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

-- Create events table and insert standard yearly events for Hamershof
-- Deze SQL code kun je uitvoeren in phpMyAdmin of een andere MySQL client
-- Het maakt de events tabel aan en vult deze met standaard jaarlijkse evenementen

-- Create events table
CREATE TABLE IF NOT EXISTS events (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    category VARCHAR(100) NOT NULL,
    image VARCHAR(500) NOT NULL,
    event_date DATE NOT NULL,
    start_time VARCHAR(20) NOT NULL,
    end_time VARCHAR(20) NOT NULL,
    location VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    is_free TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);


-- Insert standard yearly events
INSERT INTO events (title, slug, category, image, event_date, start_time, end_time, location, description, is_free) VALUES
-- Pasen
('Paasbrunch', 'paasbrunch-2024', 'Familie', '/public/assets/leegpandhamershof.png', '2024-04-01', '10:00', '14:00', 'Restaurantgebied', 'Geniet van een heerlijke paasbrunch met speciale paasgerechten en activiteiten voor kinderen.', 0),
('Paaseieren Zoeken', 'paaseieren-zoeken-2024', 'Familie', '/public/assets/leegpandhamershof.png', '2024-04-01', '14:00', '16:00', 'Centrale Plaza', 'Traditioneel paaseieren zoeken voor de kinderen met prijzen voor iedereen.', 1),

-- Meivakantie
('Meivakantie Kinderweek', 'meivakantie-kinderweek-2024', 'Familie', '/public/assets/leegpandhamershof.png', '2024-04-29', '10:00', '17:00', 'Speelplein', 'Speciale activiteiten voor kinderen tijdens de meivakantie met workshops en spelletjes.', 1),
('Meivakantie Familiedag', 'meivakantie-familiedag-2024', 'Familie', '/public/assets/leegpandhamershof.png', '2024-05-04', '11:00', '18:00', 'Hele winkelcentrum', 'Een dag vol familie-activiteiten tijdens de meivakantie.', 1),

-- Hemelvaart
('Hemelvaartsdag Markt', 'hemelvaartsdag-markt-2024', 'Markt', '/public/assets/leegpandhamershof.png', '2024-05-09', '10:00', '17:00', 'Buitenplein', 'Lokale markt met ambachtelijke producten en lekkernijen.', 1),

-- Pinksteren
('Pinksteren Familiefestival', 'pinksteren-familiefestival-2024', 'Familie', '/public/assets/leegpandhamershof.png', '2024-05-19', '12:00', '20:00', 'Centrale Plaza', 'Groot familiefeest met live muziek, workshops en kinderactiviteiten.', 1),

-- Zomervakantie start
('Zomeravond Markt', 'zomeravond-markt-2024', 'Markt', '/public/assets/leegpandhamershof.png', '2024-07-01', '16:00', '21:00', 'Buitenplein', 'Avondmarkt met lokale producten en zomerse sfeer.', 1),

-- Herfstvakantie
('Herfstvakantie Kinderactiviteiten', 'herfstvakantie-kinderactiviteiten-2024', 'Familie', '/public/assets/leegpandhamershof.png', '2024-10-12', '10:00', '16:00', 'Speelplein', 'Herfstactiviteiten voor kinderen met pompoenen snijden en herfstversieringen maken.', 1),

-- Kerst
('Kerstboom Ontbranding', 'kerstboom-ontbranding-2024', 'Familie', '/public/assets/leegpandhamershof.png', '2024-11-30', '17:00', '19:00', 'Centrale Plaza', 'Officiële ontbranding van de grote kerstboom met kerstliederen en warme chocolademelk.', 1),
('Kerstmarkt', 'kerstmarkt-2024', 'Markt', '/public/assets/leegpandhamershof.png', '2024-12-01', '10:00', '20:00', 'Hele winkelcentrum', 'Magische kerstmarkt met handgemaakte cadeaus, lekkernijen en kerstversieringen.', 1),
('Kerstdiner', 'kerstdiner-2024', 'Culinair', '/public/assets/leegpandhamershof.png', '2024-12-25', '18:00', '22:00', 'Restaurantgebied', 'Speciaal kerstmenu met traditionele gerechten en feestelijke ambiance.', 0),
('Oudejaarsavond Feest', 'oudejaarsavond-feest-2024', 'Muziek', '/public/assets/leegpandhamershof.png', '2024-12-31', '20:00', '01:00', 'Centrale Plaza', 'Groot eindejaarsfeest met live muziek, champagne en vuurwerk.', 0),

-- Voorjaarsvakantie 2025
('Voorjaarsvakantie Wintersport', 'voorjaarsvakantie-wintersport-2025', 'Sport', '/public/assets/leegpandhamershof.png', '2025-02-17', '10:00', '17:00', 'Sportplein', 'Wintersport demonstraties en workshops voor jong en oud.', 1),
('Voorjaarsvakantie Carnaval', 'voorjaarsvakantie-carnaval-2025', 'Familie', '/public/assets/leegpandhamershof.png', '2025-02-25', '14:00', '18:00', 'Centrale Plaza', 'Carnavalsoptocht en feestelijke activiteiten voor het hele gezin.', 1),

-- Pasen 2025
('Paasconcerten', 'paasconcerten-2025', 'Muziek', '/public/assets/leegpandhamershof.png', '2025-04-20', '15:00', '17:00', 'Muziekplein', 'Klassieke paasconcerten met lokale muzikanten.', 1),

-- Bevrijdingsdag
('Bevrijdingsdag Picknick', 'bevrijdingsdag-picknick-2025', 'Familie', '/public/assets/leegpandhamershof.png', '2025-05-05', '12:00', '18:00', 'Buitenplein', 'Gezellige picknick met live muziek en activiteiten.', 1),

-- Moederdag
('Moederdag Brunch', 'moederdag-brunch-2025', 'Familie', '/public/assets/leegpandhamershof.png', '2025-05-11', '10:00', '14:00', 'Restaurantgebied', 'Speciale moederdag brunch met bloemen en attenties.', 0),

-- Vaderdag
('Vaderdag BBQ', 'vaderdag-bbq-2025', 'Culinair', '/public/assets/leegpandhamershof.png', '2025-06-15', '12:00', '20:00', 'Buitenplein', 'Gezellige vaderdag BBQ met verschillende soorten vlees en bijgerechten.', 0),

-- Zomer
('Zomeravond Film', 'zomeravond-film-2025', 'Familie', '/public/assets/leegpandhamershof.png', '2025-07-15', '21:00', '23:00', 'Buitenplein', 'Gratis openlucht filmavond met zomerse films voor het hele gezin.', 1),
('Zomer Festival', 'zomer-festival-2025', 'Muziek', '/public/assets/leegpandhamershof.png', '2025-08-10', '14:00', '23:00', 'Centrale Plaza', 'Groot zomerfestival met diverse artiesten en activiteiten.', 0),

-- Prinsjesdag
('Prinsjesdag Oranje Markt', 'prinsjesdag-oranje-markt-2025', 'Markt', '/public/assets/leegpandhamershof.png', '2025-09-15', '10:00', '17:00', 'Buitenplein', 'Oranje gekleurde markt ter ere van Prinsjesdag.', 1);

SET SQL_MODE=@OLD_SQL_MODE;