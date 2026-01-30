-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 14, 2026 at 02:42 PM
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
-- Database: `lingkungan_uas`
--

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `inventaris_ipal`
--

CREATE TABLE `inventaris_ipal` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_alat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kondisi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lokasi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `inventaris_ipal`
--

INSERT INTO `inventaris_ipal` (`id`, `nama_alat`, `kondisi`, `lokasi`, `foto`, `created_at`, `updated_at`) VALUES
(1, 'Pompa Inffluent', 'Baik', 'Bak Ekualisasi', 'pompa_inf_01.jpg', '2026-01-01 01:00:00', '2026-01-01 01:00:00'),
(2, 'Root Blower A', 'Baik', 'Ruang Mesin', 'blower_a.png', '2026-01-01 01:15:00', '2026-01-10 03:00:00'),
(3, 'Root Blower B', 'Rusak Ringan', 'Ruang Mesin', 'blower_b.png', '2026-01-01 01:20:00', '2026-01-12 07:30:00'),
(4, 'Diffuser Fine Bubble', 'Baik', 'Bak Aerasi 1', 'diffuser_01.jpg', '2026-01-02 02:00:00', '2026-01-02 02:00:00'),
(5, 'Mixer Submersible', 'Perlu Perawatan', 'Bak Anoksik', 'mixer_sub.jpg', '2026-01-02 03:30:00', '2026-01-14 02:00:00'),
(6, 'Dosing Pompa Alum', 'Baik', 'Bak Koagulasi', 'dosing_alum.jpg', '2026-01-03 04:00:00', '2026-01-03 04:00:00'),
(7, 'Scraper Clarifier', 'Baik', 'Bak Sedimentasi', 'scraper_01.png', '2026-01-04 06:00:00', '2026-01-04 06:00:00'),
(8, 'Filter Press', 'Rusak Berat', 'Area Pengolahan Lumpur', 'filter_press.jpg', '2026-01-05 01:45:00', '2026-01-14 04:20:00'),
(9, 'Flow Meter Inffluent', 'Baik', 'Inlet IPAL', 'flow_in.jpg', '2026-01-05 08:30:00', '2026-01-05 08:30:00'),
(10, 'Flow Meter Effluent', 'Baik', 'Outlet IPAL', 'flow_out.jpg', '2026-01-05 08:45:00', '2026-01-05 08:45:00'),
(11, 'Panel Listrik Utama', 'Baik', 'Ruang Kontrol', 'panel_utama.png', '2026-01-06 00:00:00', '2026-01-06 00:00:00'),
(12, 'Sensor pH Online', 'Baik', 'Bak Effluent', 'sensor_ph.jpg', '2026-01-07 02:20:00', '2026-01-13 09:00:00'),
(13, 'Sensor DO (Dissolved Oxygen)', 'Perlu Kalibrasi', 'Bak Aerasi 2', 'sensor_do.jpg', '2026-01-07 03:00:00', '2026-01-14 01:30:00'),
(14, 'Genset Cadangan 50kVA', 'Baik', 'Power House', 'genset_50kva.jpg', '2026-01-08 04:00:00', '2026-01-08 04:00:00'),
(15, 'Clarifier Tank 1', 'Baik', 'Area Sedimentasi', NULL, '2026-01-09 06:15:00', '2026-01-09 06:15:00'),
(16, 'Pompa Sludge Recirculation', 'Baik', 'Bak Aerasi 1', 'pompa_ras.jpg', '2026-01-10 07:00:00', '2026-01-10 07:00:00'),
(17, 'Bar Screen Manual', 'Baik', 'Bak Inlet', NULL, '2026-01-11 01:30:00', '2026-01-11 01:30:00'),
(18, 'Tangki Klorinasi', 'Rusak Ringan', 'Bak Desinfeksi', 'tangki_klorin.jpg', '2026-01-12 03:45:00', '2026-01-14 08:00:00'),
(19, 'Oil and Grease Trap', 'Perlu Pembersihan', 'Pre-treatment', 'trap_grease.png', '2026-01-13 02:10:00', '2026-01-13 02:10:00'),
(20, 'Lampu UV Sterilizer', 'Baik', 'Bak Effluent Akhir', 'uv_lamp.jpg', '2026-01-14 04:00:00', '2026-01-14 04:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_limbah`
--

CREATE TABLE `jadwal_limbah` (
  `id` bigint UNSIGNED NOT NULL,
  `tanggal_angkut` date NOT NULL,
  `jenis_limbah` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `petugas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('terjadwal','diproses','selesai') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'terjadwal',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jadwal_limbah`
--

INSERT INTO `jadwal_limbah` (`id`, `tanggal_angkut`, `jenis_limbah`, `petugas`, `status`, `created_at`, `updated_at`) VALUES
(1, '2026-01-15', 'Limbah Medis B3', 'Budi Santoso', 'selesai', '2026-01-10 01:00:00', '2026-01-15 03:30:00'),
(2, '2026-01-15', 'Limbah Cair Industri', 'Andi Wijaya', 'selesai', '2026-01-10 01:15:00', '2026-01-15 07:00:00'),
(3, '2026-01-16', 'Sampah Organik', 'Slamet Riadi', 'selesai', '2026-01-11 02:00:00', '2026-01-16 02:45:00'),
(4, '2026-01-16', 'Limbah Elektronik', 'Rahmat Hidayat', 'diproses', '2026-01-11 02:30:00', '2026-01-14 09:00:00'),
(5, '2026-01-17', 'Limbah Padat B3', 'Eko Prasetyo', 'diproses', '2026-01-12 03:00:00', '2026-01-14 06:20:00'),
(6, '2026-01-17', 'Sampah Anorganik', 'Dedi Kurniawan', 'terjadwal', '2026-01-12 03:30:00', '2026-01-12 03:30:00'),
(7, '2026-01-18', 'Limbah Kimia', 'Heri Susanto', 'terjadwal', '2026-01-13 01:00:00', '2026-01-13 01:00:00'),
(8, '2026-01-18', 'Limbah Domestik', 'Agus Prayitno', 'terjadwal', '2026-01-13 01:45:00', '2026-01-13 01:45:00'),
(9, '2026-01-19', 'Limbah Tekstil', 'M. Yusuf', 'terjadwal', '2026-01-13 04:20:00', '2026-01-13 04:20:00'),
(10, '2026-01-19', 'Limbah Kertas & Karton', 'Fajar Subakti', 'terjadwal', '2026-01-13 07:10:00', '2026-01-13 07:10:00'),
(11, '2026-01-20', 'Limbah Medis B3', 'Budi Santoso', 'terjadwal', '2026-01-14 02:00:00', '2026-01-14 02:00:00'),
(12, '2026-01-20', 'Limbah Oli Bekas', 'Andi Wijaya', 'terjadwal', '2026-01-14 02:15:00', '2026-01-14 02:15:00'),
(13, '2026-01-21', 'Limbah Plastik Industri', 'Slamet Riadi', 'terjadwal', '2026-01-14 03:00:00', '2026-01-14 03:00:00'),
(14, '2026-01-21', 'Limbah Logam', 'Rahmat Hidayat', 'terjadwal', '2026-01-14 03:30:00', '2026-01-14 03:30:00'),
(15, '2026-01-22', 'Limbah Sisa Makanan', 'Dedi Kurniawan', 'terjadwal', '2026-01-14 04:00:00', '2026-01-14 04:00:00'),
(16, '2026-01-22', 'Limbah Kayu', 'Eko Prasetyo', 'terjadwal', '2026-01-14 06:00:00', '2026-01-14 06:00:00'),
(17, '2026-01-23', 'Limbah Bahan Bakar', 'Heri Susanto', 'terjadwal', '2026-01-14 07:20:00', '2026-01-14 07:20:00'),
(18, '2026-01-23', 'Limbah Konstruksi', 'Agus Prayitno', 'terjadwal', '2026-01-14 08:00:00', '2026-01-14 08:00:00'),
(19, '2026-01-24', 'Limbah Laboratorium', 'M. Yusuf', 'terjadwal', '2026-01-14 08:45:00', '2026-01-14 08:45:00'),
(20, '2026-01-24', 'Limbah Farmasi', 'Fajar Subakti', 'terjadwal', '2026-01-14 09:30:00', '2026-01-14 09:30:00');

-- --------------------------------------------------------

--
-- Table structure for table `lokasi_pemantauan`
--

CREATE TABLE `lokasi_pemantauan` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_lokasi` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lokasi_pemantauan`
--

INSERT INTO `lokasi_pemantauan` (`id`, `nama_lokasi`, `alamat`, `latitude`, `longitude`, `created_at`, `updated_at`) VALUES
(1, 'Bundaran HI', 'Jakarta Pusat', '-6.19250000', '106.82270000', '2026-01-10 01:00:00', '2026-01-10 01:00:00'),
(2, 'Sungai Ciliwung', 'Manggarai', '-6.20870000', '106.84850000', '2026-01-10 01:30:00', '2026-01-10 02:00:00'),
(3, 'Taman Kota', 'Bandung', '-6.91350000', '107.60980000', '2026-01-10 02:15:00', '2026-01-10 02:15:00'),
(4, 'Ind. Jababeka', 'Cikarang', '-6.28550000', '107.15100000', '2026-01-11 03:00:00', '2026-01-11 03:00:00'),
(5, 'Pel. Tj Perak', 'Surabaya', '-7.20320000', '112.73500000', '2026-01-11 03:45:00', '2026-01-11 04:15:00'),
(6, 'Hutan GBK', 'Jakarta', '-6.22200000', '106.80400000', '2026-01-11 06:20:00', '2026-01-11 06:20:00'),
(7, 'Bukit Asam', 'Sumatera', '-3.74410000', '103.78500000', '2026-01-12 01:10:00', '2026-01-12 01:10:00'),
(8, 'Sungai Musi', 'Palembang', '-2.99120000', '104.75650000', '2026-01-12 02:30:00', '2026-01-12 03:00:00'),
(9, 'Pantai Kuta', 'Bali', '-8.71760000', '115.16950000', '2026-01-12 04:20:00', '2026-01-12 04:20:00'),
(10, 'Malioboro', 'Yogyakarta', '-7.79250000', '110.36580000', '2026-01-12 07:00:00', '2026-01-12 07:00:00'),
(11, 'Ind. Kariangau', 'Balikpapan', '-1.16850000', '116.85220000', '2026-01-13 01:45:00', '2026-01-13 02:10:00'),
(12, 'Pel. Makassar', 'Makassar', '-5.12200000', '119.40500000', '2026-01-13 03:05:00', '2026-01-13 03:05:00'),
(13, 'Danau Toba', 'Simalungun', '2.66350000', '98.93220000', '2026-01-13 04:30:00', '2026-01-13 04:30:00'),
(14, 'Lembang', 'Bandung Barat', '-6.81670000', '107.61670000', '2026-01-13 07:50:00', '2026-01-13 08:15:00'),
(15, 'Bandara Bali', 'Badung', '-8.74810000', '115.16740000', '2026-01-13 09:00:00', '2026-01-13 09:00:00'),
(16, 'Pesisir Manado', 'Manado', '1.48550000', '124.83850000', '2026-01-14 01:20:00', '2026-01-14 01:20:00'),
(17, 'Pusat IKN', 'Sepaku', '-0.96150000', '116.71000000', '2026-01-14 02:40:00', '2026-01-14 03:30:00'),
(18, 'Pekanbaru', 'Riau', '0.50710000', '101.44780000', '2026-01-14 04:10:00', '2026-01-14 04:10:00'),
(19, 'Way Kambas', 'Lampung', '-5.13110000', '105.78320000', '2026-01-14 06:45:00', '2026-01-14 06:45:00'),
(20, 'Ind. Medan', 'Medan', '3.68920000', '98.67400000', '2026-01-14 08:20:00', '2026-01-14 08:50:00');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_12_27_110448_create_permission_tables', 1),
(6, '2025_12_27_111322_create_kualitas_lingkungans_table', 2),
(7, '2014_10_12_100000_create_password_resets_table', 3),
(8, '2025_12_27_134707_create_permission_tables', 4),
(9, '2025_12_27_140312_create_uji_kualitas_table', 4),
(10, '2025_12_28_041618_create_lokasi_pemantauan_table', 4),
(11, '2025_12_28_043407_create_jadwal_limbah_table', 4),
(12, '2025_12_28_044458_create_regulasi_table', 4),
(13, '2025_12_28_045403_create_pengaduan_table', 4),
(14, '2025_12_28_050400_create_inventaris_ipal_table', 4),
(15, '2025_12_28_051034_create_mitra_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `mitra`
--

CREATE TABLE `mitra` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_mitra` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_layanan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kontak` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mitra`
--

INSERT INTO `mitra` (`id`, `nama_mitra`, `jenis_layanan`, `kontak`, `alamat`, `created_at`, `updated_at`) VALUES
(1, 'PT. Eco Solusi Indonesia', 'Pengolahan Limbah B3', '021-5556677', 'Kawasan Industri Jababeka, Bekasi', '2026-01-01 01:30:00', '2026-01-01 01:30:00'),
(2, 'Lab Lingkungan Pro', 'Uji Kualitas Air & Udara', '022-7778899', 'Jl. Pasteur No. 45, Bandung', '2026-01-02 02:15:00', '2026-01-02 02:15:00'),
(3, 'CV. Tirta Kencana', 'Maintenance IPAL', '0812-3456-7890', 'Jl. Ahmad Yani, Surabaya', '2026-01-03 03:00:00', '2026-01-05 07:20:00'),
(4, 'PT. Udara Bersih Nusantara', 'Instalasi Dust Collector', '021-8884433', 'Jl. Gatot Subroto, Jakarta', '2026-01-04 04:45:00', '2026-01-04 04:45:00'),
(5, 'PT. Global Waste Management', 'Pengangkutan Limbah Medis', '021-9990011', 'Tangerang Industrial Estate', '2026-01-05 01:00:00', '2026-01-05 01:00:00'),
(6, 'CV. Hijau Lestari', 'Konsultan AMDAL', '0857-1122-3344', 'Jl. Diponegoro, Semarang', '2026-01-06 06:20:00', '2026-01-06 06:20:00'),
(7, 'PT. Teknologi Penjernih Air', 'Pengadaan Filter Air', '021-3344556', 'Kawasan Industri Karawang', '2026-01-07 02:00:00', '2026-01-08 03:00:00'),
(8, 'Lab Tekno Kimia', 'Analisis Limbah Kimia', '0274-556677', 'Jl. Kaliurang, Yogyakarta', '2026-01-08 07:10:00', '2026-01-08 07:10:00'),
(9, 'PT. Energi Hijau', 'Pemasangan Solar Panel', '021-7788990', 'Jakarta Timur', '2026-01-09 03:30:00', '2026-01-09 03:30:00'),
(10, 'CV. Berkah Sampah', 'Pengolahan Kompos Organik', '0813-9988-7766', 'Kec. Lembang, Bandung Barat', '2026-01-10 01:45:00', '2026-01-10 01:45:00'),
(11, 'PT. Sentra B3 Indonesia', 'Insinerasi Limbah', '021-1234567', 'Kawasan Marunda, Jakarta Utara', '2026-01-10 08:00:00', '2026-01-10 08:00:00'),
(12, 'Mitra Sanitasi Jaya', 'Penyedotan Septic Tank', '022-4455667', 'Kota Cimahi', '2026-01-11 02:20:00', '2026-01-11 02:20:00'),
(13, 'PT. Monitoring Alam', 'Sistem Monitoring Online', '021-5544332', 'BSD City, Tangerang Selatan', '2026-01-11 04:00:00', '2026-01-12 09:30:00'),
(14, 'CV. Artha Lingkungan', 'Supplier Bakteri Bakteri IPAL', '0899-7766-5544', 'Sidoarjo, Jawa Timur', '2026-01-12 06:00:00', '2026-01-12 06:00:00'),
(15, 'PT. Aero Sensor', 'Uji Emisi Kendaraan', '021-6677889', 'Kemayoran, Jakarta Pusat', '2026-01-13 01:15:00', '2026-01-13 01:15:00'),
(16, 'Lab Bio-Test', 'Uji Mikrobiologi Air', '031-8877665', 'Surabaya Barat', '2026-01-13 03:40:00', '2026-01-13 03:40:00'),
(17, 'CV. Media Filter Nusantara', 'Pengadaan Karbon Aktif', '0821-2233-4455', 'Medan, Sumatera Utara', '2026-01-13 07:50:00', '2026-01-13 07:50:00'),
(18, 'PT. Waste to Energy', 'Pembangkit Listrik Sampah', '021-4433221', 'Bantar Gebang, Bekasi', '2026-01-14 02:00:00', '2026-01-14 02:00:00'),
(19, 'Mitra Hijau Khatulistiwa', 'Rehabilitasi Lahan Hutan', '0561-776655', 'Pontianak, Kalimantan Barat', '2026-01-14 04:30:00', '2026-01-14 04:30:00'),
(20, 'PT. Ocean Clean', 'Pembersihan Limbah Laut', '0361-998877', 'Denpasar, Bali', '2026-01-14 08:20:00', '2026-01-14 08:20:00');

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 3),
(3, 'App\\Models\\User', 5),
(3, 'App\\Models\\User', 8),
(3, 'App\\Models\\User', 9),
(3, 'App\\Models\\User', 10),
(3, 'App\\Models\\User', 11),
(3, 'App\\Models\\User', 12),
(3, 'App\\Models\\User', 13),
(3, 'App\\Models\\User', 14);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('wina@gmail.com', '$2y$12$yeBOoeW1gSi/MNoPoOII8.77WF9DYa6NcLrI1eqW8jfq..98uTwSq', '2026-01-01 09:22:32');

-- --------------------------------------------------------

--
-- Table structure for table `pengaduan`
--

CREATE TABLE `pengaduan` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isi_pengaduan` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('baru','diproses','selesai') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'baru',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengaduan`
--

INSERT INTO `pengaduan` (`id`, `nama`, `email`, `isi_pengaduan`, `foto`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Rina Wijaya', 'rina.w@mail.com', 'Penumpukan sampah liar di pinggir sungai dekat jembatan Manggarai.', 'sampah_sungai_01.jpg', 'selesai', '2026-01-01 02:00:00', '2026-01-03 07:00:00'),
(2, 'Budi Setiawan', 'budi_s@provider.com', 'Asap hitam pekat keluar dari cerobong pabrik tekstil setiap jam 2 pagi.', 'asap_pabrik.png', 'selesai', '2026-01-02 03:15:00', '2026-01-05 09:30:00'),
(3, 'Agus Pratama', 'agus.pratama@email.id', 'Air sumur warga berubah warna menjadi kecokelatan dan berbau besi.', NULL, 'diproses', '2026-01-04 01:30:00', '2026-01-10 04:00:00'),
(4, 'Siti Aminah', 'sitiaminah88@mail.com', 'Bau busuk menyengat dari tempat pembuangan sampah sementara.', 'tps_bau.jpg', 'diproses', '2026-01-05 06:00:00', '2026-01-07 02:00:00'),
(5, 'Hendra Kurnia', 'hendra_k@kemail.com', 'Penebangan pohon pelindung jalan tanpa izin di area perumahan.', 'pohon_tumbang.jpg', 'baru', '2026-01-06 08:45:00', '2026-01-06 08:45:00'),
(6, 'Dewi Lestari', 'dewi.lestari@mail.com', 'Kebocoran pipa limbah cair langsung ke saluran drainase warga.', 'bocor_limbah.png', 'selesai', '2026-01-07 00:20:00', '2026-01-08 10:00:00'),
(7, 'Joko Susilo', 'jokosusilo@provider.id', 'Kebisingan dari proyek konstruksi yang bekerja hingga larut malam.', NULL, 'baru', '2026-01-08 15:10:00', '2026-01-08 15:10:00'),
(8, 'Lani Marlina', 'lani.m@mail.com', 'Ditemukan bangkai ikan dalam jumlah banyak di hilir sungai.', 'ikan_mati.jpg', 'diproses', '2026-01-09 04:30:00', '2026-01-12 03:00:00'),
(9, 'Feri Irawan', 'ferii@email.com', 'Pembakaran sampah terbuka yang menyebabkan kabut asap di pemukiman.', NULL, 'baru', '2026-01-10 09:20:00', '2026-01-10 09:20:00'),
(10, 'Siska Putri', 'siska.p@mail.id', 'Tumpahan oli di badan jalan raya yang membahayakan pengendara.', 'tumpahan_oli.jpg', 'selesai', '2026-01-11 01:05:00', '2026-01-11 05:00:00'),
(11, 'Andi Rahman', 'andi_rahman@provider.com', 'Drainase tersumbat total mengakibatkan banjir saat hujan ringan.', NULL, 'baru', '2026-01-11 07:40:00', '2026-01-11 07:40:00'),
(12, 'Maya Sari', 'mayasari@mail.com', 'Penggunaan deterjen berlebih oleh laundry yang mencemari kolam warga.', 'busa_deterjen.png', 'baru', '2026-01-12 02:15:00', '2026-01-12 02:15:00'),
(13, 'Rizky Fauzi', 'rizky_f@email.id', 'Pencemaran debu dari aktivitas bongkar muat semen di pelabuhan.', 'debu_semen.jpg', 'diproses', '2026-01-12 06:00:00', '2026-01-14 01:00:00'),
(14, 'Indah Permata', 'indah.p@mail.com', 'Pelepasan air radiator kendaraan besar ke selokan umum.', NULL, 'baru', '2026-01-13 03:25:00', '2026-01-13 03:25:00'),
(15, 'Gani Wijaya', 'gani.w@provider.id', 'Bau menyengat dari peternakan ayam di tengah pemukiman padat.', 'kandang_ayam.jpg', 'baru', '2026-01-13 08:50:00', '2026-01-13 08:50:00'),
(16, 'Nina Kartika', 'nina.k@mail.com', 'Limbah plastik medis ditemukan tercampur di tempat sampah umum.', 'medis_liar.jpg', 'baru', '2026-01-14 00:30:00', '2026-01-14 00:30:00'),
(17, 'Taufik Hidayat', 'taufikh@email.com', 'Warga membuang puing bangunan ke area resapan air kota.', 'puing_bangunan.png', 'baru', '2026-01-14 04:20:00', '2026-01-14 04:20:00'),
(18, 'Ani Maryani', 'ani.maryani@mail.id', 'Penangkapan ikan menggunakan bahan peledak di area pesisir.', NULL, 'baru', '2026-01-14 06:45:00', '2026-01-14 06:45:00'),
(19, 'Deni Sobari', 'denis@provider.com', 'Asap pembakaran ban bekas untuk peleburan logam ilegal.', 'asap_hitam.jpg', 'baru', '2026-01-14 09:10:00', '2026-01-14 09:10:00'),
(20, 'Eka Wahyuni', 'eka.wahyuni@mail.com', 'Saluran air tersumbat sampah plastik kiriman dari hulu.', 'sampah_plastik.jpg', 'baru', '2026-01-14 13:00:00', '2026-01-14 13:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'akses-uji-kualitas', 'web', '2025-12-30 22:57:52', '2025-12-30 22:57:52'),
(2, 'akses-lokasi', 'web', '2025-12-30 22:57:52', '2025-12-30 22:57:52'),
(3, 'akses-jadwal-limbah', 'web', '2025-12-30 22:57:52', '2025-12-30 22:57:52'),
(4, 'akses-regulasi', 'web', '2025-12-30 22:57:52', '2025-12-30 22:57:52'),
(5, 'akses-pengaduan', 'web', '2025-12-30 22:57:52', '2025-12-30 22:57:52'),
(6, 'akses-ipal', 'web', '2025-12-30 22:57:52', '2025-12-30 22:57:52'),
(7, 'akses-mitra', 'web', '2025-12-30 22:57:52', '2025-12-30 22:57:52'),
(8, 'manajemen-user', 'web', '2025-12-30 22:57:52', '2025-12-30 22:57:52');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `regulasi`
--

CREATE TABLE `regulasi` (
  `id` bigint UNSIGNED NOT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nomor_regulasi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `regulasi`
--

INSERT INTO `regulasi` (`id`, `judul`, `nomor_regulasi`, `file`, `created_at`, `updated_at`) VALUES
(1, 'Baku Mutu Air Nasional', 'PP No. 22 Tahun 2021', 'air_2021.pdf', '2026-01-14 01:00:00', '2026-01-14 01:00:00'),
(2, 'Pengendalian Udara', 'PP No. 41 Tahun 1999', 'udara_99.pdf', '2026-01-14 01:15:00', '2026-01-14 02:00:00'),
(3, 'Kualitas Air Minum', 'Permenkes 492/2010', 'minum.pdf', '2026-01-14 01:30:00', '2026-01-14 01:30:00'),
(4, 'Emisi Gas Buang', 'Permen LH 05/2006', 'emisi.pdf', '2026-01-14 01:45:00', '2026-01-14 01:45:00'),
(5, 'Limbah B3', 'PP No. 101 Tahun 2014', 'b3.pdf', '2026-01-14 02:05:00', '2026-01-14 03:00:00'),
(6, 'Sistem Lingkungan', 'ISO 14001:2015', 'iso.pdf', '2026-01-14 02:20:00', '2026-01-14 02:20:00'),
(7, 'Izin Lingkungan', 'Permen LHK P.22/2018', 'izin.pdf', '2026-01-14 02:40:00', '2026-01-14 02:40:00'),
(8, 'Indeks ISPU', 'Permen LHK 14/2020', 'ispu.pdf', '2026-01-14 03:10:00', '2026-01-14 03:10:00'),
(9, 'Air Limbah Industri', 'Permen LH 5/2014', 'limbah.pdf', '2026-01-14 03:30:00', '2026-01-14 04:00:00'),
(10, 'Perlindungan Air', 'UU No. 17 Tahun 2019', 'uu_air.pdf', '2026-01-14 03:50:00', '2026-01-14 03:50:00'),
(11, 'Lab Lingkungan', 'Permen LHK P.23/2020', 'lab.pdf', '2026-01-14 04:15:00', '2026-01-14 04:15:00'),
(12, 'Metode Uji Air', 'SNI 6989.57:2008', 'sni.pdf', '2026-01-14 04:40:00', '2026-01-14 04:40:00'),
(13, 'Kerusakan Tanah', 'PP No. 150 Tahun 2000', 'tanah.pdf', '2026-01-14 06:00:00', '2026-01-14 06:00:00'),
(14, 'UU Sampah', 'UU No. 18 Tahun 2008', 'sampah.pdf', '2026-01-14 06:25:00', '2026-01-14 06:25:00'),
(15, 'AMDAL Terbaru', 'Permen LHK 4/2021', 'amdal.pdf', '2026-01-14 06:50:00', '2026-01-14 07:10:00'),
(16, 'Kebisingan', 'Kepmen LH 48/1996', 'bising.pdf', '2026-01-14 07:15:00', '2026-01-14 07:15:00'),
(17, 'PROPER', 'Permen LHK 1/2021', 'proper.pdf', '2026-01-14 07:40:00', '2026-01-14 07:40:00'),
(18, 'Rehabilitasi Lahan', 'PP No. 26 Tahun 2020', 'lahan.pdf', '2026-01-14 08:05:00', '2026-01-14 08:30:00'),
(19, 'Rumah Kaca', 'Perpres 71/2011', 'grk.pdf', '2026-01-14 08:35:00', '2026-01-14 08:35:00'),
(20, 'Karbon', 'Perpres 98/2021', 'karbon.pdf', '2026-01-14 09:00:00', '2026-01-14 09:20:00');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'super-admin', 'web', '2025-12-30 22:57:52', '2025-12-30 22:57:52'),
(2, 'admin', 'web', '2025-12-30 22:57:53', '2025-12-30 22:57:53'),
(3, 'public', 'web', '2026-01-01 07:44:14', '2026-01-01 07:44:14');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(1, 2),
(2, 2),
(3, 2),
(4, 2),
(5, 2),
(6, 2),
(7, 2);

-- --------------------------------------------------------

--
-- Table structure for table `uji_kualitas`
--

CREATE TABLE `uji_kualitas` (
  `id` bigint UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `jenis` enum('air','udara') COLLATE utf8mb4_unicode_ci NOT NULL,
  `ph` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tds` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pm25` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `uji_kualitas`
--

INSERT INTO `uji_kualitas` (`id`, `tanggal`, `jenis`, `ph`, `tds`, `pm25`, `keterangan`, `created_at`, `updated_at`) VALUES
(1, '2026-01-01', 'air', '7.2', '120', NULL, 'Sumber air bersih', '2026-01-01 01:00:00', '2026-01-01 01:30:00'),
(2, '2026-01-01', 'udara', NULL, NULL, '15.5', 'Kualitas udara baik', '2026-01-01 02:15:00', '2026-01-01 02:15:00'),
(3, '2026-01-02', 'air', '6.5', '450', NULL, 'Pasca hujan', '2026-01-02 03:00:00', '2026-01-02 04:20:00'),
(4, '2026-01-02', 'udara', NULL, NULL, '45.2', 'Udara sedang', '2026-01-02 06:45:00', '2026-01-02 06:45:00'),
(5, '2026-01-03', 'air', '8.1', '150', NULL, 'Kondisi stabil', '2026-01-03 00:30:00', '2026-01-03 00:30:00'),
(6, '2026-01-03', 'udara', NULL, NULL, '12.0', 'Sangat bersih', '2026-01-03 07:20:00', '2026-01-03 08:00:00'),
(7, '2026-01-04', 'air', '7.0', '95', NULL, 'Layak konsumsi', '2026-01-04 02:00:00', '2026-01-04 02:00:00'),
(8, '2026-01-04', 'udara', NULL, NULL, '60.8', 'Sensitif', '2026-01-04 09:10:00', '2026-01-04 09:30:00'),
(9, '2026-01-05', 'air', '6.8', '310', NULL, 'Normal', '2026-01-05 01:45:00', '2026-01-05 01:45:00'),
(10, '2026-01-05', 'udara', NULL, NULL, '25.4', 'Normal', '2026-01-05 04:00:00', '2026-01-05 04:30:00'),
(11, '2026-01-06', 'air', '7.4', '115', NULL, 'Rutin mingguan', '2026-01-06 00:15:00', '2026-01-06 00:15:00'),
(12, '2026-01-06', 'udara', NULL, NULL, '18.2', 'Area hijau', '2026-01-06 06:05:00', '2026-01-06 06:20:00'),
(13, '2026-01-07', 'air', '5.5', '600', NULL, 'Peringatan asam', '2026-01-07 03:50:00', '2026-01-07 05:00:00'),
(14, '2026-01-07', 'udara', NULL, NULL, '110.5', 'Bahaya polusi', '2026-01-07 08:40:00', '2026-01-07 09:00:00'),
(15, '2026-01-08', 'air', '7.1', '140', NULL, 'Pasca treatment', '2026-01-08 02:25:00', '2026-01-08 02:25:00'),
(16, '2026-01-08', 'udara', NULL, NULL, '35.0', 'Stabil', '2026-01-08 04:15:00', '2026-01-08 04:45:00'),
(17, '2026-01-09', 'air', '7.2', '125', NULL, 'Sampel sumur', '2026-01-09 01:10:00', '2026-01-09 01:10:00'),
(18, '2026-01-09', 'udara', NULL, NULL, '14.5', 'Prima', '2026-01-09 07:00:00', '2026-01-09 07:30:00'),
(19, '2026-01-10', 'air', '7.0', '110', NULL, 'Rutin', '2026-01-10 00:55:00', '2026-01-10 00:55:00'),
(20, '2026-01-10', 'udara', NULL, NULL, '22.1', 'Normal', '2026-01-10 03:20:00', '2026-01-10 03:45:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'superadmin@gmail.com', NULL, '$2y$12$b437sTCxKVrdtTx8msx3We7YUzDdeXymv/Zxy18RT2BXJ8VdEoNb6', 'IPBsiUURQp4PV88ghYKTbk3p1izICjz4vxrPH6WR36rHdPLLMKU8LZEgxSsn', '2025-12-28 19:55:59', '2025-12-31 06:26:27'),
(2, 'Admin', 'admin@gmail.com', NULL, '$2y$12$lAjHCWbJZ16ysN3JyOnR2.r.8mzsHkn0ynTVm64UhYfWShMKuQxNC', 'QeoOVKkHcVRaZfTQtoP0XId6hthWoeSCvz182iea7cbVA0Njtr6OZupfDZ3G', '2025-12-28 19:56:00', '2025-12-31 06:26:51'),
(3, 'ilyas', 'ilyas@gmail.com', NULL, '$2y$12$x0dKDH7vwMaE9aP9SzwvgepX7QdaQeYbCGKi13H5hXdr/DQOcJ/MW', NULL, '2025-12-29 03:15:41', '2025-12-29 03:15:41');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `inventaris_ipal`
--
ALTER TABLE `inventaris_ipal`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jadwal_limbah`
--
ALTER TABLE `jadwal_limbah`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lokasi_pemantauan`
--
ALTER TABLE `lokasi_pemantauan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mitra`
--
ALTER TABLE `mitra`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `pengaduan`
--
ALTER TABLE `pengaduan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `regulasi`
--
ALTER TABLE `regulasi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `uji_kualitas`
--
ALTER TABLE `uji_kualitas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `inventaris_ipal`
--
ALTER TABLE `inventaris_ipal`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `jadwal_limbah`
--
ALTER TABLE `jadwal_limbah`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `lokasi_pemantauan`
--
ALTER TABLE `lokasi_pemantauan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `mitra`
--
ALTER TABLE `mitra`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `pengaduan`
--
ALTER TABLE `pengaduan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `regulasi`
--
ALTER TABLE `regulasi`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `uji_kualitas`
--
ALTER TABLE `uji_kualitas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
