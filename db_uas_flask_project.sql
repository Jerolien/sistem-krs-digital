-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 05 Jul 2026 pada 20.45
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_uas_flask_project`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `krs`
--

CREATE TABLE `krs` (
  `thn_ajar` int(11) NOT NULL,
  `semester` varchar(4) NOT NULL,
  `nim` bigint(20) NOT NULL,
  `kodemk` varchar(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `krs`
--

INSERT INTO `krs` (`thn_ajar`, `semester`, `nim`, `kodemk`) VALUES
(2025, '1', 2512510013, 'MK06'),
(2025, '1', 2512510013, 'MK10'),
(2025, '1', 2512510013, 'MK19'),
(2025, '1', 2512510013, 'MK25'),
(2025, '1', 2512510014, 'MK03'),
(2025, '1', 2512510014, 'MK04'),
(2025, '1', 2512510014, 'MK08'),
(2025, '1', 2512510014, 'MK18'),
(2025, '1', 2512510015, 'MK08'),
(2025, '1', 2512510015, 'MK15'),
(2025, '1', 2512510015, 'MK21'),
(2025, '1', 2512510015, 'MK25'),
(2025, '1', 2512510016, 'MK04'),
(2025, '1', 2512510016, 'MK05'),
(2025, '1', 2512510016, 'MK13'),
(2025, '1', 2512510016, 'MK19'),
(2025, '1', 2512510017, 'MK02'),
(2025, '1', 2512510017, 'MK10'),
(2025, '1', 2512510017, 'MK20'),
(2025, '1', 2512510017, 'MK21'),
(2025, '1', 2512510017, 'MK22'),
(2025, '1', 2512510018, 'MK04'),
(2025, '1', 2512510018, 'MK10'),
(2025, '1', 2512510018, 'MK19'),
(2025, '1', 2512510018, 'MK20'),
(2025, '1', 2512510018, 'MK24'),
(2025, '1', 2512510019, 'MK01'),
(2025, '1', 2512510019, 'MK02'),
(2025, '1', 2512510019, 'MK07'),
(2025, '1', 2512510019, 'MK09'),
(2025, '1', 2512510019, 'MK23'),
(2025, '1', 2512510020, 'MK01'),
(2025, '1', 2512510020, 'MK03'),
(2025, '1', 2512510020, 'MK06'),
(2025, '1', 2512510020, 'MK08'),
(2025, '1', 2512510020, 'MK17'),
(2025, '1', 2512510021, 'MK14'),
(2025, '1', 2512510021, 'MK22'),
(2025, '1', 2512510021, 'MK24'),
(2025, '1', 2512510022, 'MK11'),
(2025, '1', 2512510022, 'MK14'),
(2025, '1', 2512510022, 'MK16'),
(2025, '1', 2512510022, 'MK21'),
(2025, '1', 2512510023, 'MK19'),
(2025, '1', 2512510023, 'MK22'),
(2025, '1', 2512510023, 'MK23'),
(2025, '1', 2512510024, 'MK03'),
(2025, '1', 2512510024, 'MK16'),
(2025, '1', 2512510024, 'MK17'),
(2025, '1', 2512510024, 'MK19'),
(2025, '1', 2512510024, 'MK25'),
(2025, '1', 2512510025, 'MK11'),
(2025, '1', 2512510025, 'MK14'),
(2025, '1', 2512510025, 'MK16'),
(2025, '1', 2512510025, 'MK18'),
(2025, '1', 2512510025, 'MK19'),
(2025, '1', 2512510026, 'MK12'),
(2025, '1', 2512510026, 'MK16'),
(2025, '1', 2512510026, 'MK19'),
(2025, '1', 2512510026, 'MK22'),
(2025, '1', 2512510027, 'MK18'),
(2025, '1', 2512510027, 'MK23'),
(2025, '1', 2512510027, 'MK24'),
(2025, '1', 2512510028, 'MK02'),
(2025, '1', 2512510028, 'MK05'),
(2025, '1', 2512510028, 'MK06'),
(2025, '1', 2512510028, 'MK25'),
(2025, '1', 2512510029, 'MK09'),
(2025, '1', 2512510029, 'MK15'),
(2025, '1', 2512510029, 'MK25'),
(2025, '1', 2512510030, 'MK09'),
(2025, '1', 2512510030, 'MK10'),
(2025, '1', 2512510030, 'MK15'),
(2025, '1', 2512510031, 'MK12'),
(2025, '1', 2512510031, 'MK15'),
(2025, '1', 2512510031, 'MK18'),
(2025, '1', 2512510031, 'MK19'),
(2025, '1', 2512510032, 'MK04'),
(2025, '1', 2512510032, 'MK06'),
(2025, '1', 2512510032, 'MK08'),
(2025, '1', 2512510032, 'MK09'),
(2025, '1', 2512510032, 'MK20'),
(2025, '1', 2512510033, 'MK03'),
(2025, '1', 2512510033, 'MK12'),
(2025, '1', 2512510033, 'MK15'),
(2025, '1', 2512510033, 'MK21'),
(2025, '1', 2512510034, 'MK10'),
(2025, '1', 2512510034, 'MK17'),
(2025, '1', 2512510034, 'MK20'),
(2025, '1', 2512510035, 'MK14'),
(2025, '1', 2512510035, 'MK15'),
(2025, '1', 2512510035, 'MK16'),
(2025, '1', 2512510035, 'MK23'),
(2025, '1', 2512510036, 'MK03'),
(2025, '1', 2512510036, 'MK08'),
(2025, '1', 2512510036, 'MK14'),
(2025, '1', 2512510036, 'MK17'),
(2025, '1', 2512510037, 'MK02'),
(2025, '1', 2512510037, 'MK18'),
(2025, '1', 2512510037, 'MK20'),
(2025, '1', 2512510037, 'MK21'),
(2025, '1', 2512510038, 'MK06'),
(2025, '1', 2512510038, 'MK08'),
(2025, '1', 2512510038, 'MK16'),
(2025, '1', 2512510038, 'MK21'),
(2025, '1', 2512510038, 'MK25'),
(2025, '1', 2512510039, 'MK01'),
(2025, '1', 2512510039, 'MK10'),
(2025, '1', 2512510039, 'MK14'),
(2025, '1', 2512510039, 'MK24'),
(2025, '1', 2512510040, 'MK03'),
(2025, '1', 2512510040, 'MK04'),
(2025, '1', 2512510040, 'MK11'),
(2025, '1', 2512510040, 'MK13'),
(2025, '1', 2512510040, 'MK14'),
(2025, '1', 2512510041, 'MK09'),
(2025, '1', 2512510041, 'MK20'),
(2025, '1', 2512510041, 'MK22'),
(2025, '1', 2512510042, 'MK03'),
(2025, '1', 2512510042, 'MK09'),
(2025, '1', 2512510042, 'MK21'),
(2025, '1', 2512510043, 'MK04'),
(2025, '1', 2512510043, 'MK14'),
(2025, '1', 2512510043, 'MK23'),
(2025, '1', 2512510044, 'MK02'),
(2025, '1', 2512510044, 'MK04'),
(2025, '1', 2512510044, 'MK20'),
(2025, '1', 2512510044, 'MK25'),
(2025, '1', 2512510045, 'MK13'),
(2025, '1', 2512510045, 'MK21'),
(2025, '1', 2512510045, 'MK22'),
(2025, '1', 2512510046, 'MK05'),
(2025, '1', 2512510046, 'MK17'),
(2025, '1', 2512510046, 'MK18'),
(2025, '1', 2512510046, 'MK24'),
(2025, '1', 2512510047, 'MK09'),
(2025, '1', 2512510047, 'MK17'),
(2025, '1', 2512510047, 'MK18'),
(2025, '1', 2512510048, 'MK04'),
(2025, '1', 2512510048, 'MK05'),
(2025, '1', 2512510048, 'MK18'),
(2025, '1', 2512510049, 'MK06'),
(2025, '1', 2512510049, 'MK14'),
(2025, '1', 2512510049, 'MK16'),
(2025, '1', 2512510049, 'MK19'),
(2025, '1', 2512510049, 'MK23'),
(2025, '1', 2512510050, 'MK03'),
(2025, '1', 2512510050, 'MK06'),
(2025, '1', 2512510050, 'MK22'),
(2025, '1', 2512510051, 'MK03'),
(2025, '1', 2512510051, 'MK09'),
(2025, '1', 2512510051, 'MK18'),
(2025, '1', 2512510051, 'MK19'),
(2025, '1', 2512510052, 'MK08'),
(2025, '1', 2512510052, 'MK11'),
(2025, '1', 2512510052, 'MK14'),
(2025, '1', 2512510052, 'MK19'),
(2025, '1', 2512510052, 'MK23'),
(2025, '1', 2512510053, 'MK03'),
(2025, '1', 2512510053, 'MK08'),
(2025, '1', 2512510053, 'MK15'),
(2025, '1', 2512510053, 'MK17'),
(2025, '1', 2512510053, 'MK19'),
(2025, '1', 2512510054, 'MK05'),
(2025, '1', 2512510054, 'MK09'),
(2025, '1', 2512510054, 'MK18'),
(2025, '1', 2512510054, 'MK21'),
(2025, '1', 2512510055, 'MK02'),
(2025, '1', 2512510055, 'MK09'),
(2025, '1', 2512510055, 'MK19'),
(2025, '1', 2512510056, 'MK07'),
(2025, '1', 2512510056, 'MK09'),
(2025, '1', 2512510056, 'MK12'),
(2025, '1', 2512510056, 'MK19'),
(2025, '1', 2512510056, 'MK23'),
(2025, '1', 2512510057, 'MK05'),
(2025, '1', 2512510057, 'MK07'),
(2025, '1', 2512510057, 'MK14'),
(2025, '1', 2512510058, 'MK03'),
(2025, '1', 2512510058, 'MK04'),
(2025, '1', 2512510058, 'MK05'),
(2025, '1', 2512510058, 'MK15'),
(2025, '1', 2512510059, 'MK11'),
(2025, '1', 2512510059, 'MK19'),
(2025, '1', 2512510059, 'MK24'),
(2025, '1', 2512510060, 'MK02'),
(2025, '1', 2512510060, 'MK07'),
(2025, '1', 2512510060, 'MK15'),
(2025, '1', 2512510060, 'MK24'),
(2025, '1', 2512510060, 'MK25'),
(2025, '1', 2512510061, 'MK03'),
(2025, '1', 2512510061, 'MK05'),
(2025, '1', 2512510061, 'MK06'),
(2025, '1', 2512510061, 'MK13'),
(2025, '1', 2512510061, 'MK14'),
(2025, '1', 2512510062, 'MK17'),
(2025, '1', 2512510062, 'MK18'),
(2025, '1', 2512510062, 'MK25');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `nim` bigint(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jurusan` varchar(50) NOT NULL,
  `fakultas` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mahasiswa`
--

INSERT INTO `mahasiswa` (`nim`, `nama`, `jurusan`, `fakultas`) VALUES
(2512510013, 'Matthew Henshel Hiroshi', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510014, 'Andi Saputra', 'Informatika', 'Teknologi Informasi'),
(2512510015, 'Siti Aminah', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510016, 'Budi Santoso', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510017, 'Rangga Pratama', 'Informatika', 'Teknologi Informasi'),
(2512510018, 'Dewi Lestari', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510019, 'Fajar Nugroho', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510020, 'Rian Maulana', 'Informatika', 'Teknologi Informasi'),
(2512510021, 'Sinta Wulandari', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510022, 'Yoga Pradana', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510023, 'Nadia Ramadhani', 'Informatika', 'Teknologi Informasi'),
(2512510024, 'Bagus Setiawan', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510025, 'Putri Amelia', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510026, 'Ilham Firmansyah', 'Informatika', 'Teknologi Informasi'),
(2512510027, 'Kevin Alamsyah', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510028, 'Salsabila Putri', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510029, 'Reza Aditya', 'Informatika', 'Teknologi Informasi'),
(2512510030, 'Melati Anggraini', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510031, 'Dimas Prasetyo', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510032, 'Aulia Rahma', 'Informatika', 'Teknologi Informasi'),
(2512510033, 'Fikri Ramadhan', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510034, 'Intan Permata', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510035, 'Hafiz Ardiansyah', 'Informatika', 'Teknologi Informasi'),
(2512510036, 'Clara Angelina', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510037, 'Wahyu Hidayat', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510038, 'Zahra Kirana', 'Informatika', 'Teknologi Informasi'),
(2512510039, 'Adit Nugraha', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510040, 'Cindy Oktaviani', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510041, 'Gilang Ramadhan', 'Informatika', 'Teknologi Informasi'),
(2512510042, 'Vina Marlina', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510043, 'Rizky Febrian', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510044, 'Tasya Amanda', 'Informatika', 'Teknologi Informasi'),
(2512510045, 'Farhan Maulidan', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510046, 'Anisa Rahmawati', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510047, 'Bayu Kurniawan', 'Informatika', 'Teknologi Informasi'),
(2512510048, 'Devi Safitri', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510049, 'Eka Putra', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510050, 'Gita Savitri', 'Informatika', 'Teknologi Informasi'),
(2512510051, 'Hendra Gunawan', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510052, 'Indah Permatasari', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510053, 'Joko Susilo', 'Informatika', 'Teknologi Informasi'),
(2512510054, 'Karin Novita', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510055, 'Lutfi Hakim', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510056, 'Mega Silvia', 'Informatika', 'Teknologi Informasi'),
(2512510057, 'Nanda Pratiwi', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510058, 'Oscar Winata', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510059, 'Prita Handayani', 'Informatika', 'Teknologi Informasi'),
(2512510060, 'Qori Fadillah', 'Teknik Komputer', 'Teknologi Informasi'),
(2512510061, 'Sandi Wijaya', 'Sistem Informasi', 'Teknologi Informasi'),
(2512510062, 'Tania Puspita', 'Informatika', 'Teknologi Informasi');

-- --------------------------------------------------------

--
-- Struktur dari tabel `matakuliah`
--

CREATE TABLE `matakuliah` (
  `kodemk` varchar(4) NOT NULL,
  `namamk` varchar(100) NOT NULL,
  `sks` int(11) NOT NULL,
  `biaya` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `matakuliah`
--

INSERT INTO `matakuliah` (`kodemk`, `namamk`, `sks`, `biaya`) VALUES
('MK01', 'Algoritma dan Pemrograman', 3, 450000.00),
('MK02', 'Basis Data', 3, 450000.00),
('MK03', 'Pemrograman Web', 3, 500000.00),
('MK04', 'Analisis dan Perancangan Sistem', 3, 450000.00),
('MK05', 'Struktur Data', 3, 450000.00),
('MK06', 'Jaringan Komputer', 2, 400000.00),
('MK07', 'Sistem Operasi', 3, 450000.00),
('MK08', 'Pemrograman Berorientasi Objek', 3, 500000.00),
('MK09', 'Rekayasa Perangkat Lunak', 3, 500000.00),
('MK10', 'Statistika', 2, 400000.00),
('MK11', 'Matematika Diskrit', 3, 450000.00),
('MK12', 'Interaksi Manusia dan Komputer', 2, 400000.00),
('MK13', 'Kecerdasan Buatan', 3, 500000.00),
('MK14', 'Data Mining', 3, 500000.00),
('MK15', 'Keamanan Sistem Informasi', 3, 450000.00),
('MK16', 'Manajemen Proyek Sistem Informasi', 2, 400000.00),
('MK17', 'Sistem Informasi Manajemen', 3, 450000.00),
('MK18', 'Pemrograman Mobile', 3, 500000.00),
('MK19', 'Cloud Computing', 2, 450000.00),
('MK20', 'Etika Profesi TI', 2, 350000.00),
('MK21', 'Bahasa Inggris Teknik', 2, 350000.00),
('MK22', 'Kewirausahaan', 2, 350000.00),
('MK23', 'Metodologi Penelitian', 2, 400000.00),
('MK24', 'Praktikum Basis Data', 1, 300000.00),
('MK25', 'Kerja Praktik', 3, 500000.00);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `krs`
--
ALTER TABLE `krs`
  ADD PRIMARY KEY (`thn_ajar`,`semester`,`nim`,`kodemk`),
  ADD KEY `nim` (`nim`),
  ADD KEY `kodemk` (`kodemk`);

--
-- Indeks untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`nim`);

--
-- Indeks untuk tabel `matakuliah`
--
ALTER TABLE `matakuliah`
  ADD PRIMARY KEY (`kodemk`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `nim` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2512510063;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `krs`
--
ALTER TABLE `krs`
  ADD CONSTRAINT `krs_ibfk_1` FOREIGN KEY (`nim`) REFERENCES `mahasiswa` (`nim`) ON DELETE CASCADE,
  ADD CONSTRAINT `krs_ibfk_2` FOREIGN KEY (`kodemk`) REFERENCES `matakuliah` (`kodemk`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
