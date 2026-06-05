-- Create the database
CREATE DATABASE IF NOT EXISTS `lunu_ambula_db`;
USE `lunu_ambula_db`;

-- Table for Menu Categories (Filter buttons)
CREATE TABLE IF NOT EXISTS `menu_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `slug` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `menu_categories` (`id`, `slug`, `name`) VALUES
(1, 'all', 'All Items'),
(2, 'rice', 'Rice & Mains'),
(3, 'noodles', 'Noodles & Chopsuey'),
(4, 'kottu', 'Kottu Specialties'),
(5, 'pasta', 'Pasta & Spaghetti'),
(6, 'starters', 'Starters & Bites'),
(7, 'drinks', 'Drinks & Desserts');

-- Table for Menu Groups (Section headers like 'Chinese Noodles')
CREATE TABLE IF NOT EXISTS `menu_groups` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category_slug` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `note` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `menu_groups` (`id`, `category_slug`, `name`, `note`) VALUES
(1, 'noodles', 'Chinese Noodles', NULL),
(2, 'noodles', 'Cheese Noodles', '* Serving: One Portion'),
(3, 'noodles', 'Chopsuey', NULL);

-- Table for Menu Items
CREATE TABLE IF NOT EXISTS `menu_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price_half` decimal(10,2) DEFAULT NULL,
  `price_full` decimal(10,2) DEFAULT NULL,
  `price_single` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `group_id` (`group_id`),
  CONSTRAINT `fk_menu_group` FOREIGN KEY (`group_id`) REFERENCES `menu_groups` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `menu_items` (`group_id`, `name`, `description`, `price_half`, `price_full`, `price_single`) VALUES
(1, 'Vegetable Noodles', NULL, 400.00, 650.00, NULL),
(1, 'Egg Noodles', NULL, 500.00, 750.00, NULL),
(1, 'Chicken Noodles', NULL, 600.00, 900.00, NULL),
(1, 'Prawns Noodles', NULL, 850.00, 1100.00, NULL),
(1, 'Cuttle Fish Noodles', NULL, 850.00, 1100.00, NULL),
(1, 'Seafood Noodles', 'Prawns, Cuttle fish, Fish', 1250.00, 1650.00, NULL),
(1, 'Mix Noodles', 'Prawns, Chicken, Fish, Sausages', 1250.00, 1650.00, NULL),

(2, 'Egg', NULL, NULL, NULL, 1000.00),
(2, 'Chicken', NULL, NULL, NULL, 1250.00),
(2, 'Prawns', NULL, NULL, NULL, 1350.00),
(2, 'Cuttle Fish', NULL, NULL, NULL, 1350.00),
(2, 'Seafood', 'Prawns, Cuttle Fish, Fish', NULL, NULL, 1450.00),
(2, 'Mix', 'Chicken, Prawns, Fish, Sausages', NULL, NULL, 1550.00),

(3, 'Vegetable Chopsuey', NULL, NULL, NULL, 700.00),
(3, 'Chicken Chopsuey', NULL, NULL, NULL, 900.00),
(3, 'Prawns Chopsuey', NULL, NULL, NULL, 1100.00),
(3, 'Cuttle Fish Chopsuey', NULL, NULL, NULL, 1100.00),
(3, 'Seafood Chopsuey', 'Prawns, Cuttle Fish, Fish', NULL, NULL, 1250.00),
(3, 'Mix Chopsuey', 'Chicken, Prawns, Fish, Sausages', NULL, NULL, 1350.00);

-- Table for Gallery Images
CREATE TABLE IF NOT EXISTS `gallery_images` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `image_path` varchar(255) NOT NULL,
  `alt_text` varchar(100) NOT NULL,
  `delay` int(11) DEFAULT 100,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `gallery_images` (`image_path`, `alt_text`, `delay`) VALUES
('images/restaurant_interior.png', 'Restaurant Interior', 100),
('images/flaming_wok.png', 'Chef Cooking', 200),
('images/gourmet_dish.png', 'Family Dining', 300),
('images/seafood_fried_rice.png', 'Food Preparation', 400);
