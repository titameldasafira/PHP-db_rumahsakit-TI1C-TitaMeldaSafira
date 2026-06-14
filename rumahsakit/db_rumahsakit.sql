-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 08, 2026 at 08:01 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_rumahsakit`
--

-- --------------------------------------------------------

--
-- Table structure for table `dokter`
--

CREATE TABLE `dokter` (
  `id_dokter` int NOT NULL,
  `nama` varchar(100) NOT NULL,
  `spesialisasi` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `dokter`
--

INSERT INTO `dokter` (`id_dokter`, `nama`, `spesialisasi`) VALUES
(1, 'dr. Ahmad Subarkah, Sp.A', 'Anak'),
(2, 'dr. Siti Rahmawati, Sp.OG', 'Kandungan & Kebidanan'),
(3, 'dr. Budi Setiawan, Sp.PD', 'Penyakit Dalam'),
(4, 'dr. Dian Pratama, Sp.B', 'Bedah Umum'),
(5, 'dr. Erika Putri, Sp.M', 'Mata'),
(6, 'dr. Faisal Anwar, Sp.THT-KL', 'THT'),
(7, 'dr. Gita Larasati, Sp.Kj', 'Kejiwaan / Psikiatri'),
(8, 'dr. Hendra Wijaya, Sp.JP', 'Jantung & Pembuluh Darah'),
(9, 'dr. Indah Permatasari, Sp.KK', 'Kulit & Kelamin'),
(10, 'dr. Kevin Sanjaya, Sp.OT', 'Orthopedi (Tulang)');

-- --------------------------------------------------------

--
-- Table structure for table `pasien`
--

CREATE TABLE `pasien` (
  `no_rm` varchar(15) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `alamat` text,
  `no_hp` varchar(15) DEFAULT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `jenis_layanan` varchar(50) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pasien`
--

INSERT INTO `pasien` (`no_rm`, `nama`, `alamat`, `no_hp`, `jenis_kelamin`, `jenis_layanan`, `tgl_lahir`) VALUES
('0000165090', 'Eko Prasetyo', 'Jl. Diponegoro 45', NULL, 'L', 'Umum', '1974-05-12'),
('0000172629', 'Ahmad Fauzi', 'Jl. Merdeka No. 12', NULL, 'L', 'BPJS', '2001-04-15'),
('0000187634', 'Lukman Hakim', 'Jl. Pemuda No. 11', NULL, 'L', 'Asuransi', '1989-06-29'),
('0000228790', 'Joko Widodo', 'Jl. Pahlawan 88', NULL, 'L', 'Umum', '1986-02-14'),
('0000343049', 'Iwan Setiawan', 'Jl. Garuda No. 17', NULL, 'L', 'BPJS', '1966-07-19'),
('0000501669', 'Siti Aminah', 'Jl. Mawar Gg. 3', NULL, 'P', 'Umum', '1992-08-22'),
('0000522571', 'Gilang Ramadhan', 'Jl. Elang No. 8', NULL, 'L', 'Umum', '2014-12-25'),
('0000548377', 'Olvia Putri', 'Perum Permai Blok F2', NULL, 'P', 'BPJS', '2011-08-08'),
('0000583568', 'Fitriani', 'Desa Sukamaju RT 02', NULL, 'P', 'BPJS', '1998-09-18'),
('0000605935', 'Nugroho', 'Jl. Veteran No. 9', NULL, 'L', 'BPJS', '1978-04-21'),
('0000647294', 'Dewi Lestari', 'Jl. Melati No. 5', NULL, 'P', 'BPJS', '2007-01-30'),
('0000762153', 'Hany Nuraini', 'Perum Gading Blok C', NULL, 'P', 'Asuransi', '1995-03-07'),
('0000793767', 'Mega Utami', 'Jl. Dahlia Gg. Kelinci', NULL, 'P', 'Umum', '2000-11-11'),
('0000914800', 'Kartika Sari', 'Jl. Anggrek No. 3', NULL, 'P', 'BPJS', '2003-10-05'),
('0000990460', 'Budi Santoso', 'Jl. Sudirman Kav. 21', NULL, 'L', 'Asuransi', '1981-11-03');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dokter`
--
ALTER TABLE `dokter`
  ADD PRIMARY KEY (`id_dokter`);

--
-- Indexes for table `pasien`
--
ALTER TABLE `pasien`
  ADD PRIMARY KEY (`no_rm`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `dokter`
--
ALTER TABLE `dokter`
  MODIFY `id_dokter` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
