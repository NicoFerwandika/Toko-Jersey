-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3307
-- Generation Time: Jan 11, 2026 at 05:59 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `jersey-store`
--

-- --------------------------------------------------------

--
-- Table structure for table `jerseys`
--

CREATE TABLE `jerseys` (
  `id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `team` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('home','away','third','special') COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int NOT NULL,
  `sizes` json DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jerseys`
--

INSERT INTO `jerseys` (`id`, `category_id`, `name`, `slug`, `team`, `type`, `description`, `image_path`, `price`, `stock`, `sizes`, `image`, `is_featured`, `created_at`, `updated_at`) VALUES
(1, 1, 'Home Kit 2023/2024', 'manchester-united-home-2023-2024', 'Manchester United', 'home', 'Jersey kandang Manchester United musim 2023/2024 dengan sponsor TeamViewer. Material premium dengan teknologi adidas.', 'jerseys/1767380967_Barcelona.webp', 899000.00, 45, '[\"S\", \"M\", \"L\", \"XL\"]', 'manutd_home.jpg', 1, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(2, 1, 'Away Kit 2023/2024', 'manchester-united-away-2023-2024', 'Manchester United', 'away', 'Jersey tandang Manchester United dengan desain klasik berwarna putih. Nyaman digunakan untuk pertandingan.', NULL, 850000.00, 30, '[\"M\", \"L\", \"XL\"]', 'manutd_away.jpg', 0, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(3, 2, 'Home Jersey 2023/2024', 'real-madrid-home-2023-2024', 'Real Madrid', 'home', 'Jersey kandang Real Madrid musim 2023/2024. Desain klasik putih dengan strip biru. Sponsor Emirates.', NULL, 950000.00, 25, '[\"S\", \"M\", \"L\", \"XL\", \"XXL\"]', 'realmadrid_home.jpg', 1, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(4, 2, 'Third Kit 2023/2024', 'real-madrid-third-2023-2024', 'Real Madrid', 'third', 'Jersey ketiga Real Madrid dengan desain modern dan warna ungu. Terbatas!', NULL, 975000.00, 15, '[\"M\", \"L\"]', 'realmadrid_third.jpg', 1, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(5, 3, 'Home Kit 2023/2024', 'ac-milan-home-2023-2024', 'AC Milan', 'home', 'Jersey kandang AC Milan dengan strip merah-hitam yang iconic. Sponsor Emirates.', NULL, 825000.00, 40, '[\"S\", \"M\", \"L\", \"XL\"]', 'acmilan_home.jpg', 0, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(6, 4, 'Home Jersey 2023/2024', 'bayern-munich-home-2023-2024', 'Bayern Munich', 'home', 'Jersey kandang Bayern Munich warna merah dengan stripe putih. Sponsor Deutsche Telekom.', NULL, 920000.00, 35, '[\"M\", \"L\", \"XL\"]', 'bayern_home.jpg', 1, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(7, 6, 'Home Jersey 2023', 'indonesia-home-2023', 'Indonesia', 'home', 'Jersey kandang Timnas Indonesia berwarna merah dengan lambang Garuda. Support timnas!', NULL, 650000.00, 100, '[\"S\", \"M\", \"L\", \"XL\", \"XXL\"]', 'indonesia_home.jpg', 0, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(8, 6, 'Away Jersey 2023', 'indonesia-away-2023', 'Indonesia', 'away', 'Jersey tandang Timnas Indonesia berwarna putih dengan aksen merah. Resmi PSSI.', NULL, 650000.00, 80, '[\"S\", \"M\", \"L\"]', 'indonesia_away.jpg', 0, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(9, 1, 'Home Kit 2023/2024', 'liverpool-home-2023-2024', 'Liverpool', 'home', 'Jersey kandang Liverpool berwarna merah dengan sponsor Standard Chartered. You\'ll Never Walk Alone!', NULL, 875000.00, 28, '[\"S\", \"M\", \"L\", \"XL\"]', 'liverpool_home.jpg', 1, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(10, 1, 'Special Edition', 'arsenal-special-2023', 'Arsenal', 'special', 'Jersey edisi spesial Arsenal dengan desain retro untuk merayakan sejarah klub.', NULL, 1100000.00, 20, '[\"M\", \"L\"]', 'arsenal_special.jpg', 1, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(11, 5, 'Home Kit 2023/2024', 'psg-home-2023-2024', 'Paris Saint-Germain', 'home', 'Jersey kandang PSG dengan sponsor Qatar Airways. Warna biru dan merah khas PSG.', NULL, 890000.00, 32, '[\"S\", \"M\", \"L\", \"XL\"]', 'psg_home.jpg', 0, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(12, 9, 'Retro 1999', 'manchester-united-retro-1999', 'Manchester United', 'special', 'Jersey retro Manchester United musim 1999 saat menang treble. Edisi kolektor!', NULL, 1200000.00, 10, '[\"M\", \"L\"]', 'manutd_retro.jpg', 1, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(13, 7, 'Home Jersey 2023', 'inter-miami-home-2023', 'Inter Miami', 'home', 'Jersey kandang Inter Miami dengan desain pink dan hitam. Club milik David Beckham.', NULL, 850000.00, 50, '[\"S\", \"M\", \"L\", \"XL\", \"XXL\"]', 'intermiami_home.jpg', 0, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(14, 8, 'Home Kit 2023/2024', 'ajax-home-2023-2024', 'Ajax Amsterdam', 'home', 'Jersey kandang Ajax dengan strip merah-putih yang iconic. Sponsor Ziggo.', NULL, 780000.00, 40, '[\"S\", \"M\", \"L\"]', 'ajax_home.jpg', 0, '2026-01-02 11:15:46', '2026-01-02 11:15:46'),
(15, 10, 'Home Jersey 2023', 'persija-home-2023', 'Persija Jakarta', 'home', 'Jersey kandang Persija Jakarta musim 2023. Warna oranye khas Macan Kemayoran.', NULL, 450000.00, 75, '[\"S\", \"M\", \"L\", \"XL\", \"XXL\"]', 'persija_home.jpg', 0, '2026-01-02 11:15:46', '2026-01-02 11:15:46');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jerseys`
--
ALTER TABLE `jerseys`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD UNIQUE KEY `jerseys_slug_unique` (`slug`),
  ADD KEY `jerseys_category_id_foreign` (`category_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jerseys`
--
ALTER TABLE `jerseys`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `jerseys`
--
ALTER TABLE `jerseys`
  ADD CONSTRAINT `jerseys_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
