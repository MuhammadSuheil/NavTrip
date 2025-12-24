-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 16, 2024 at 02:43 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `navtrip`
--

-- --------------------------------------------------------

--
-- Table structure for table `destinations`
--

CREATE TABLE `destinations` (
  `id` int(11) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `tips` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `destinations`
--

INSERT INTO `destinations` (`id`, `nama`, `alamat`, `deskripsi`, `tips`) VALUES
(1, 'Candi Borobudur', 'Magelang, Jawa Tengah', 'Candi Borobudur adalah candi Buddha terbesar di dunia dan salah satu situs Warisan Dunia UNESCO.', 'Kunjungi saat pagi hari untuk menikmati matahari terbit dan hindari musim liburan untuk suasana yang lebih tenang.'),
(2, 'Danau Toba', 'Sumatera Utara', 'Danau vulkanik terbesar di dunia, terkenal dengan Pulau Samosir di tengahnya.', 'Jangan lupa mencoba kuliner khas Batak dan menjelajahi desa tradisional di Pulau Samosir.'),
(3, 'Gunung Bromo', 'Probolinggo, Jawa Timur', 'Gunung berapi aktif yang menawarkan pemandangan matahari terbit yang spektakuler.', 'Gunakan pakaian hangat karena suhu di area Bromo sangat dingin, terutama saat pagi hari.'),
(4, 'Raja Ampat', 'Papua Barat', 'Surga bawah laut yang terkenal dengan keanekaragaman hayati laut dan pemandangan pulau-pulau kecil yang indah.', 'Bawa peralatan snorkeling atau diving untuk pengalaman terbaik. Hindari musim hujan untuk visibilitas air yang lebih baik.'),
(5, 'Tanah Lot', 'Tabanan, Bali', 'Pura yang berdiri di atas batu karang di tepi laut, salah satu ikon pariwisata Bali.', 'Kunjungi saat sore untuk menikmati matahari terbenam yang memukau.'),
(6, 'Taman Nasional Komodo', 'Nusa Tenggara Timur', 'Rumah bagi komodo, kadal terbesar di dunia, dan terumbu karang yang mempesona.', 'Bawa sepatu nyaman untuk trekking dan selalu ikuti panduan ranger.'),
(7, 'Pantai Kuta', 'Bali', 'Pantai populer di Bali dengan pasir putih dan ombak yang cocok untuk berselancar.', 'Datang pagi hari untuk menikmati suasana pantai yang lebih sepi.'),
(8, 'Pulau Belitung', 'Kepulauan Bangka Belitung', 'Pulau yang terkenal dengan pantai berbatu granit dan perairan yang jernih.', 'Jelajahi pantai-pantai seperti Tanjung Tinggi dan Tanjung Kelayang.'),
(9, 'Taman Mini Indonesia Indah', 'Jakarta', 'Taman edukasi budaya yang menampilkan rumah adat dari berbagai provinsi di Indonesia.', 'Rencanakan kunjungan untuk menjelajahi semua paviliun, dan hindari akhir pekan jika ingin suasana lebih tenang.'),
(10, 'Kawah Ijen', 'Banyuwangi, Jawa Timur', 'Gunung berapi dengan kawah sulfur dan fenomena api biru yang terkenal.', 'Gunakan masker gas saat mendekati kawah dan kunjungi pada malam hari untuk melihat api biru.');

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `destination_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `favorites`
--

INSERT INTO `favorites` (`id`, `user_id`, `destination_id`) VALUES
(84, 1, NULL),
(85, 1, NULL),
(86, 1, NULL),
(87, 1, NULL),
(88, 1, NULL),
(89, 1, NULL),
(90, 1, NULL),
(91, 1, NULL),
(92, 1, NULL),
(93, 1, NULL),
(94, 1, NULL),
(95, 1, NULL),
(96, 1, NULL),
(97, 1, NULL),
(98, 1, NULL),
(99, 1, NULL),
(100, 1, NULL),
(101, 1, NULL),
(102, 1, NULL),
(103, 1, NULL),
(104, 1, NULL),
(105, 1, NULL),
(106, 1, NULL),
(107, 1, NULL),
(108, 1, NULL),
(109, 1, NULL),
(110, 1, NULL),
(111, 1, NULL),
(132, 1, NULL),
(133, 1, NULL),
(147, 1, 11);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
);

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `name`, `email`, `password`, `reset_token`, `reset_expires`) VALUES
(1, 'Faiz', 'faiz@gmail.com', '$2b$10$9GtB6HiWb.WQjd.1VypHR.lEcI/U9ggq0A70AOGqb41KxnMj0RDr.', NULL, NULL),
(2, 'alif', 'alif01@gmail.com', '$2b$10$Qo9A34pJcBacI6p5O4g5YOU0vepITzLErfTbv7TPDf1QpmWWNI9US', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `destinations`
--
ALTER TABLE `destinations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `destination_id` (`destination_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `destinations`
--
ALTER TABLE `destinations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `favorites`
--
ALTER TABLE `favorites`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=151;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id_user`),
  ADD CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`destination_id`) REFERENCES `destinations` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
