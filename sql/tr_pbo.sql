-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 29, 2025 at 11:47 AM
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
-- Database: `tr_pbo`
--

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `nidn` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `gelar` varchar(50) DEFAULT NULL,
  `id_prodi` int(11) NOT NULL,
  `status` varchar(30) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`nidn`, `nama`, `gelar`, `id_prodi`, `status`, `password`) VALUES
('02808', 'Ester Endang Suparti', '', 2, 'aktif', 'dosen123'),
('55905', 'Ariya Dwika Cahyono', '', 2, 'aktif', 'dosen123'),
('68909', 'Asisten 9', '', 2, 'aktif', 'dosen123'),
('68910', 'Asisten 10', '', 2, 'aktif', 'dosen123'),
('D001', 'Dr. Budi', 'M.Sc', 1, 'aktif', 'password123'),
('D100', 'Dosen A', '', 2, 'aktif', 'd100'),
('D101', 'Dosen B', '', 2, 'aktif', 'd101'),
('D102', 'Dosen C', '', 2, 'aktif', 'd102'),
('dosen', 'Dosen', '', 1, 'aktif', 'dosen123');

-- --------------------------------------------------------

--
-- Table structure for table `fakultas`
--

CREATE TABLE `fakultas` (
  `id_fakultas` int(11) NOT NULL,
  `kode_fakultas` varchar(20) NOT NULL,
  `nama_fakultas` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fakultas`
--

INSERT INTO `fakultas` (`id_fakultas`, `kode_fakultas`, `nama_fakultas`) VALUES
(1, 'F01', 'Fakultas Teknik'),
(2, 'F01', 'Fakultas Teknik'),
(3, 'F01', 'Fakultas Teknik');

-- --------------------------------------------------------

--
-- Table structure for table `jadwal`
--

CREATE TABLE `jadwal` (
  `id_jadwal` int(11) NOT NULL,
  `id_kelas` int(11) NOT NULL,
  `hari` varchar(15) DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `ruangan` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jadwal`
--

INSERT INTO `jadwal` (`id_jadwal`, `id_kelas`, `hari`, `jam_mulai`, `jam_selesai`, `ruangan`) VALUES
(1, 1, 'Kamis', '10:00:00', '13:00:00', 'CXY201'),
(2, 2, 'Selasa', '16:00:00', '18:00:00', 'FTI455'),
(3, 3, 'Senin', '16:00:00', '18:00:00', 'FTI451'),
(4, 4, 'Jumat', '08:00:00', '10:00:00', 'FTI451'),
(5, 5, 'Rabu', '07:00:00', '10:00:00', 'FTI455'),
(6, 6, 'Senin', '08:00:00', '10:00:00', 'R101'),
(7, 7, 'Selasa', '10:00:00', '12:00:00', 'R102'),
(8, 8, 'Rabu', '08:00:00', '10:00:00', 'R103'),
(9, 9, 'Kamis', '10:00:00', '12:00:00', 'R104'),
(10, 10, 'Jumat', '08:00:00', '10:00:00', 'R105'),
(11, 11, 'Senin', '13:00:00', '15:00:00', 'R106'),
(12, 12, 'Selasa', '13:00:00', '15:00:00', 'R107');

-- --------------------------------------------------------

--
-- Table structure for table `kelas`
--

CREATE TABLE `kelas` (
  `id_kelas` int(11) NOT NULL,
  `kode_kelas` varchar(20) NOT NULL,
  `id_matkul` int(11) NOT NULL,
  `nidn_dosen` varchar(20) NOT NULL,
  `semester` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kelas`
--

INSERT INTO `kelas` (`id_kelas`, `kode_kelas`, `id_matkul`, `nidn_dosen`, `semester`) VALUES
(1, 'KLS_MU118W', 1, '02808', 1),
(2, 'KLS_TC005H', 2, '68909', 1),
(3, 'KLS_TC008G', 3, '68910', 1),
(4, 'KLS_TC009F', 4, '68910', 1),
(5, 'KLS_TC221B', 5, '55905', 1),
(6, 'KLS_A', 6, 'D100', 1),
(7, 'KLS_B', 7, 'D100', 1),
(8, 'KLS_C', 8, 'D101', 1),
(9, 'KLS_D', 9, 'D101', 1),
(10, 'KLS_E', 10, 'D102', 1),
(11, 'KLS_F', 11, 'D102', 1),
(12, 'KLS_G', 12, 'D100', 1);

-- --------------------------------------------------------

--
-- Table structure for table `krs`
--

CREATE TABLE `krs` (
  `id_krs` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `id_kelas` int(11) NOT NULL,
  `tanggal_daftar` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `krs`
--

INSERT INTO `krs` (`id_krs`, `nim`, `id_kelas`, `tanggal_daftar`) VALUES
(1, '2023001', 1, '2025-11-26'),
(2, '2023001', 2, '2025-11-26'),
(3, '2023001', 3, '2025-11-26'),
(4, '2023001', 4, '2025-11-26'),
(5, '2023001', 5, '2025-11-26'),
(6, '672024077', 6, '2025-11-26'),
(7, '672024077', 7, '2025-11-26'),
(8, '672024077', 8, '2025-11-26'),
(9, '672024077', 9, '2025-11-26'),
(10, '672024100', 7, '2025-11-26'),
(11, '672024100', 8, '2025-11-26'),
(12, '672024100', 10, '2025-11-26'),
(13, '672024100', 11, '2025-11-26'),
(14, '672024059', 6, '2025-11-26'),
(15, '672024059', 8, '2025-11-26'),
(16, '672024059', 11, '2025-11-26'),
(17, '672024059', 12, '2025-11-26'),
(18, '672024247', 7, '2025-11-26'),
(19, '672024247', 8, '2025-11-26'),
(20, '672024247', 9, '2025-11-26'),
(21, '672024247', 12, '2025-11-26');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `nim` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jenis_kelamin` enum('L','P') DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `id_prodi` int(11) NOT NULL,
  `password` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`nim`, `nama`, `jenis_kelamin`, `email`, `id_prodi`, `password`) VALUES
('2023001', 'Rendy Putra', 'L', 'rendy@uksw.edu', 1, 'rendy123'),
('672024059', 'Abram Ary Setia Budi', 'L', '672024059@student.uksw.edu', 1, '672024059'),
('672024077', 'Robertus Expa Abdhi Guna', 'L', '672024077@student.uksw.edu', 1, '672024077'),
('672024100', 'Silverius Abhindra Sanjaya', 'L', '672024100@student.uksw.edu', 1, '672024100'),
('672024247', 'Eko Prasetyo', 'L', '672024247@student.uksw.edu', 1, '672024247');

-- --------------------------------------------------------

--
-- Table structure for table `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `id_matkul` int(11) NOT NULL,
  `kode_matkul` varchar(20) NOT NULL,
  `nama_matkul` varchar(100) NOT NULL,
  `sks` int(11) NOT NULL,
  `id_prodi` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mata_kuliah`
--

INSERT INTO `mata_kuliah` (`id_matkul`, `kode_matkul`, `nama_matkul`, `sks`, `id_prodi`) VALUES
(1, 'MU118W', 'PENGEMBANGAN KEPRIBADIAN ENTREPRENEURIAL W', 2, 2),
(2, 'TC005H', 'AST PEMROGRAMAN BERORIENTASI OBJEK H', 3, 2),
(3, 'TC008G', 'AST PEMROGRAMAN WEB G', 3, 2),
(4, 'TC009F', 'AST KECERDASAN BUATAN F', 3, 2),
(5, 'TC221B', 'PEMROGRAMAN BERORIENTASI OBJEK H', 3, 2),
(6, 'MK_A', 'Mata Kuliah A', 3, 2),
(7, 'MK_B', 'Mata Kuliah B', 3, 2),
(8, 'MK_C', 'Mata Kuliah C', 3, 2),
(9, 'MK_D', 'Mata Kuliah D', 3, 2),
(10, 'MK_E', 'Mata Kuliah E', 3, 2),
(11, 'MK_F', 'Mata Kuliah F', 3, 2),
(12, 'MK_G', 'Mata Kuliah G', 3, 2);

-- --------------------------------------------------------

--
-- Table structure for table `nilai`
--

CREATE TABLE `nilai` (
  `id_nilai` int(11) NOT NULL,
  `id_krs` int(11) NOT NULL,
  `nilai_angka` double DEFAULT NULL,
  `nilai_huruf` varchar(5) DEFAULT NULL,
  `bobot` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nilai`
--

INSERT INTO `nilai` (`id_nilai`, `id_krs`, `nilai_angka`, `nilai_huruf`, `bobot`) VALUES
(1, 1, 88, 'A', 4),
(2, 2, 82, 'AB', 3.5),
(3, 3, 78, 'B', 3),
(4, 4, 75, 'B', 3),
(5, 5, 80, 'AB', 3.5),
(6, 6, 90, 'A', 4),
(7, 7, 85, 'A', 4),
(8, 8, 80, 'AB', 3.5),
(9, 9, 78, 'B', 3),
(10, 10, 88, 'A', 4),
(11, 11, 82, 'AB', 3.5),
(12, 12, 76, 'B', 3),
(13, 13, 79, 'B', 3),
(14, 14, 87, 'A', 4),
(15, 15, 80, 'AB', 3.5),
(16, 16, 75, 'B', 3),
(17, 17, 70, 'B', 3),
(18, 18, 83, 'AB', 3.5),
(19, 19, 78, 'B', 3),
(20, 20, 88, 'A', 4),
(21, 21, 72, 'B', 3);

-- --------------------------------------------------------

--
-- Table structure for table `prodi`
--

CREATE TABLE `prodi` (
  `id_prodi` int(11) NOT NULL,
  `kode_prodi` varchar(20) NOT NULL,
  `nama_prodi` varchar(100) NOT NULL,
  `id_fakultas` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prodi`
--

INSERT INTO `prodi` (`id_prodi`, `kode_prodi`, `nama_prodi`, `id_fakultas`) VALUES
(1, 'P01', 'Teknik Informatika', 1),
(2, 'TI01', 'Teknik Informatika', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`nidn`),
  ADD KEY `id_prodi` (`id_prodi`);

--
-- Indexes for table `fakultas`
--
ALTER TABLE `fakultas`
  ADD PRIMARY KEY (`id_fakultas`);

--
-- Indexes for table `jadwal`
--
ALTER TABLE `jadwal`
  ADD PRIMARY KEY (`id_jadwal`),
  ADD KEY `id_kelas` (`id_kelas`);

--
-- Indexes for table `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id_kelas`),
  ADD KEY `id_matkul` (`id_matkul`),
  ADD KEY `nidn_dosen` (`nidn_dosen`);

--
-- Indexes for table `krs`
--
ALTER TABLE `krs`
  ADD PRIMARY KEY (`id_krs`),
  ADD KEY `nim` (`nim`),
  ADD KEY `id_kelas` (`id_kelas`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`nim`),
  ADD KEY `id_prodi` (`id_prodi`);

--
-- Indexes for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD PRIMARY KEY (`id_matkul`),
  ADD KEY `id_prodi` (`id_prodi`);

--
-- Indexes for table `nilai`
--
ALTER TABLE `nilai`
  ADD PRIMARY KEY (`id_nilai`),
  ADD KEY `id_krs` (`id_krs`);

--
-- Indexes for table `prodi`
--
ALTER TABLE `prodi`
  ADD PRIMARY KEY (`id_prodi`),
  ADD KEY `id_fakultas` (`id_fakultas`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `fakultas`
--
ALTER TABLE `fakultas`
  MODIFY `id_fakultas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `jadwal`
--
ALTER TABLE `jadwal`
  MODIFY `id_jadwal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id_kelas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `krs`
--
ALTER TABLE `krs`
  MODIFY `id_krs` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  MODIFY `id_matkul` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `nilai`
--
ALTER TABLE `nilai`
  MODIFY `id_nilai` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `prodi`
--
ALTER TABLE `prodi`
  MODIFY `id_prodi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `dosen`
--
ALTER TABLE `dosen`
  ADD CONSTRAINT `dosen_ibfk_1` FOREIGN KEY (`id_prodi`) REFERENCES `prodi` (`id_prodi`);

--
-- Constraints for table `jadwal`
--
ALTER TABLE `jadwal`
  ADD CONSTRAINT `jadwal_ibfk_1` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`);

--
-- Constraints for table `kelas`
--
ALTER TABLE `kelas`
  ADD CONSTRAINT `kelas_ibfk_1` FOREIGN KEY (`id_matkul`) REFERENCES `mata_kuliah` (`id_matkul`),
  ADD CONSTRAINT `kelas_ibfk_2` FOREIGN KEY (`nidn_dosen`) REFERENCES `dosen` (`nidn`);

--
-- Constraints for table `krs`
--
ALTER TABLE `krs`
  ADD CONSTRAINT `krs_ibfk_1` FOREIGN KEY (`nim`) REFERENCES `mahasiswa` (`nim`),
  ADD CONSTRAINT `krs_ibfk_2` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`);

--
-- Constraints for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD CONSTRAINT `mahasiswa_ibfk_1` FOREIGN KEY (`id_prodi`) REFERENCES `prodi` (`id_prodi`);

--
-- Constraints for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD CONSTRAINT `mata_kuliah_ibfk_1` FOREIGN KEY (`id_prodi`) REFERENCES `prodi` (`id_prodi`);

--
-- Constraints for table `nilai`
--
ALTER TABLE `nilai`
  ADD CONSTRAINT `nilai_ibfk_1` FOREIGN KEY (`id_krs`) REFERENCES `krs` (`id_krs`);

--
-- Constraints for table `prodi`
--
ALTER TABLE `prodi`
  ADD CONSTRAINT `prodi_ibfk_1` FOREIGN KEY (`id_fakultas`) REFERENCES `fakultas` (`id_fakultas`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
