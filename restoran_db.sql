-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 03, 2026 at 05:09 AM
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
-- Database: `restoran_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `detail_pesanan`
--

CREATE TABLE `detail_pesanan` (
  `id_detail` int NOT NULL,
  `id_pesanan` int DEFAULT NULL,
  `id_menu` int DEFAULT NULL,
  `jumlah` int NOT NULL,
  `subtotal` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `detail_pesanan`
--

INSERT INTO `detail_pesanan` (`id_detail`, `id_pesanan`, `id_menu`, `jumlah`, `subtotal`) VALUES
(1, 1, 1, 2, 36000),
(2, 1, 6, 1, 5000),
(3, 2, 3, 1, 25000),
(4, 3, 5, 1, 35000),
(5, 3, 6, 2, 10000),
(6, 3, 9, 1, 12000),
(7, 4, 10, 1, 30000),
(8, 5, 3, 2, 50000),
(9, 5, 6, 1, 5000),
(10, 6, 4, 1, 22000),
(11, 7, 1, 2, 36000),
(12, 7, 7, 1, 7000),
(13, 8, 5, 1, 35000),
(14, 9, 10, 2, 60000),
(15, 10, 8, 2, 30000);

-- --------------------------------------------------------

--
-- Table structure for table `jabatan`
--

CREATE TABLE `jabatan` (
  `id_jabatan` int NOT NULL,
  `nama_jabatan` varchar(50) NOT NULL,
  `gaji_pokok` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `jabatan`
--

INSERT INTO `jabatan` (`id_jabatan`, `nama_jabatan`, `gaji_pokok`) VALUES
(1, 'Manajer', '7000000.00'),
(2, 'Kasir', '3500000.00'),
(3, 'Pelayan', '3000000.00'),
(4, 'Koki', '4500000.00'),
(5, 'Asisten Koki', '3500000.00'),
(6, 'Cleaning Service', '2500000.00'),
(7, 'Barista', '3200000.00'),
(8, 'Supervisor', '5000000.00'),
(9, 'Security', '2800000.00'),
(10, 'Admin', '3300000.00');

-- --------------------------------------------------------

--
-- Table structure for table `kategori_menu`
--

CREATE TABLE `kategori_menu` (
  `id_kategori` int NOT NULL,
  `nama_kategori` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori_menu`
--

INSERT INTO `kategori_menu` (`id_kategori`, `nama_kategori`) VALUES
(1, 'Makanan'),
(2, 'Minuman'),
(3, 'Dessert'),
(4, 'Snack'),
(5, 'Seafood'),
(6, 'Ayam'),
(7, 'Kopi'),
(8, 'Jus'),
(9, 'Paket Hemat'),
(10, 'Menu Spesial');

-- --------------------------------------------------------

--
-- Table structure for table `meja`
--

CREATE TABLE `meja` (
  `id_meja` int NOT NULL,
  `nomor_meja` varchar(10) NOT NULL,
  `kapasitas` int NOT NULL,
  `status_meja` enum('Kosong','Terisi','Reservasi') NOT NULL DEFAULT 'Kosong'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `meja`
--

INSERT INTO `meja` (`id_meja`, `nomor_meja`, `kapasitas`, `status_meja`) VALUES
(1, 'M01', 2, 'Kosong'),
(2, 'M02', 2, 'Terisi'),
(3, 'M03', 4, 'Kosong'),
(4, 'M04', 4, 'Reservasi'),
(5, 'M05', 6, 'Kosong'),
(6, 'M06', 6, 'Terisi'),
(7, 'M07', 8, 'Kosong'),
(8, 'M08', 8, 'Reservasi'),
(9, 'M09', 10, 'Kosong'),
(10, 'M10', 10, 'Terisi');

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

CREATE TABLE `menu` (
  `id_menu` int NOT NULL,
  `nama_menu` varchar(100) NOT NULL,
  `harga` int NOT NULL,
  `stok` int NOT NULL,
  `id_kategori` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`id_menu`, `nama_menu`, `harga`, `stok`, `id_kategori`) VALUES
(1, 'Nasi Goreng', 18000, 100, 1),
(2, 'Mie Goreng', 17000, 100, 1),
(3, 'Ayam Bakar', 25000, 50, 6),
(4, 'Ayam Geprek', 22000, 50, 6),
(5, 'Udang Saus Padang', 35000, 30, 5),
(6, 'Es Teh', 5000, 200, 2),
(7, 'Es Jeruk', 7000, 200, 2),
(8, 'Cappuccino', 15000, 100, 7),
(9, 'Brownies', 12000, 50, 3),
(10, 'Paket Hemat 1', 30000, 50, 9);

-- --------------------------------------------------------

--
-- Table structure for table `pegawai`
--

CREATE TABLE `pegawai` (
  `id_pegawai` int NOT NULL,
  `nama_pegawai` varchar(100) NOT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `id_jabatan` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pegawai`
--

INSERT INTO `pegawai` (`id_pegawai`, `nama_pegawai`, `no_hp`, `id_jabatan`) VALUES
(1, 'Andi Pratama', '081234567801', 1),
(2, 'Siti Aminah', '081234567802', 2),
(3, 'Budi Santoso', '081234567803', 3),
(4, 'Rina Oktavia', '081234567804', 3),
(5, 'Dedi Kurniawan', '08123456780', 4),
(6, 'Lina Marlina', '081234567806', 5),
(7, 'Agus Saputra', '081234567807', 6),
(8, 'Fajar Hidayat', '081234567808', 7),
(9, 'Nabila Putri', '081234567809', 8),
(10, 'Yoga Prakoso', '081234567810', 9);

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id_pelanggan` int NOT NULL,
  `nama_pelanggan` varchar(100) NOT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `alamat` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`id_pelanggan`, `nama_pelanggan`, `no_hp`, `alamat`) VALUES
(1, 'Andi Saputra', '081234567001', 'Surabaya'),
(2, 'Budi Santoso', '081234567002', 'Sidoarjo'),
(3, 'Citra Lestari', '081234567003', 'Gresik'),
(4, 'Dewi Anggraini', '081234567004', 'Madura'),
(5, 'Eko Prasetyo', '081234567005', 'Surabaya'),
(6, 'Fitri Handayani', '081234567006', 'Lamongan'),
(7, 'Galih Nugroho', '081234567007', 'Mojokerto'),
(8, 'Hana Putri', '081234567008', 'Surabaya'),
(9, 'Indra Wijaya', '081234567009', 'Pasuruan'),
(10, 'Joko Susilo', '081234567010', 'Sidoarjo');

-- --------------------------------------------------------

--
-- Table structure for table `pesanan`
--

CREATE TABLE `pesanan` (
  `id_pesanan` int NOT NULL,
  `tanggal_pesanan` datetime NOT NULL,
  `id_pelanggan` int DEFAULT NULL,
  `id_pegawai` int DEFAULT NULL,
  `id_meja` int DEFAULT NULL,
  `total_harga` bigint NOT NULL,
  `catatan` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pesanan`
--

INSERT INTO `pesanan` (`id_pesanan`, `tanggal_pesanan`, `id_pelanggan`, `id_pegawai`, `id_meja`, `total_harga`, `catatan`) VALUES
(1, '2026-06-01 12:00:00', 1, 3, 2, 41000, 'Tidak pedas'),
(2, '2026-06-01 12:30:00', 2, 4, 3, 25000, ''),
(3, '2026-06-01 13:00:00', 3, 3, 6, 57000, 'Tambah sambal'),
(4, '2026-06-01 13:30:00', 4, 4, 1, 30000, 'jam 07;00 mas es nya dikit aja(semua)'),
(5, '2026-06-01 14:00:00', 5, 3, 5, 54000, 'Es batu dipisah'),
(6, '2026-06-01 15:00:00', 6, 4, 7, 22000, ''),
(7, '2026-06-02 10:00:00', 7, 3, 8, 47000, ''),
(8, '2026-06-02 11:00:00', 8, 4, 4, 35000, 'Jam 20;00 mas'),
(9, '2026-06-02 12:00:00', 9, 3, 10, 60000, ''),
(10, '2026-06-02 13:00:00', 10, 4, 9, 30000, '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `id_pesanan` (`id_pesanan`),
  ADD KEY `id_menu` (`id_menu`);

--
-- Indexes for table `jabatan`
--
ALTER TABLE `jabatan`
  ADD PRIMARY KEY (`id_jabatan`);

--
-- Indexes for table `kategori_menu`
--
ALTER TABLE `kategori_menu`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `meja`
--
ALTER TABLE `meja`
  ADD PRIMARY KEY (`id_meja`);

--
-- Indexes for table `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id_menu`),
  ADD KEY `id_kategori` (`id_kategori`);

--
-- Indexes for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`id_pegawai`),
  ADD KEY `fk_pegawai_jabatan` (`id_jabatan`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id_pelanggan`);

--
-- Indexes for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id_pesanan`),
  ADD KEY `id_pelanggan` (`id_pelanggan`),
  ADD KEY `id_pegawai` (`id_pegawai`),
  ADD KEY `id_meja` (`id_meja`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  MODIFY `id_detail` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `jabatan`
--
ALTER TABLE `jabatan`
  MODIFY `id_jabatan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `kategori_menu`
--
ALTER TABLE `kategori_menu`
  MODIFY `id_kategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `meja`
--
ALTER TABLE `meja`
  MODIFY `id_meja` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `menu`
--
ALTER TABLE `menu`
  MODIFY `id_menu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `pegawai`
--
ALTER TABLE `pegawai`
  MODIFY `id_pegawai` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `id_pelanggan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id_pesanan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_pesanan`
--
ALTER TABLE `detail_pesanan`
  ADD CONSTRAINT `detail_pesanan_ibfk_1` FOREIGN KEY (`id_pesanan`) REFERENCES `pesanan` (`id_pesanan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detail_pesanan_ibfk_2` FOREIGN KEY (`id_menu`) REFERENCES `menu` (`id_menu`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `menu`
--
ALTER TABLE `menu`
  ADD CONSTRAINT `menu_ibfk_1` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_menu` (`id_kategori`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD CONSTRAINT `fk_pegawai_jabatan` FOREIGN KEY (`id_jabatan`) REFERENCES `jabatan` (`id_jabatan`);

--
-- Constraints for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD CONSTRAINT `pesanan_ibfk_1` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pesanan_ibfk_2` FOREIGN KEY (`id_pegawai`) REFERENCES `pegawai` (`id_pegawai`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pesanan_ibfk_3` FOREIGN KEY (`id_meja`) REFERENCES `meja` (`id_meja`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
