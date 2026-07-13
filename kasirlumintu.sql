-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 13, 2026 at 07:48 AM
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
-- Database: `kasir`
--

-- --------------------------------------------------------

--
-- Table structure for table `detail_penjualan`
--

CREATE TABLE `detail_penjualan` (
  `id_detail_penjualan` bigint(20) NOT NULL,
  `id_penjualan` bigint(20) NOT NULL,
  `id_produk` bigint(20) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_jual` decimal(15,2) NOT NULL,
  `harga_beli` decimal(15,2) NOT NULL,
  `subtotal` decimal(15,2) NOT NULL,
  `laba` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_penjualan`
--

INSERT INTO `detail_penjualan` (`id_detail_penjualan`, `id_penjualan`, `id_produk`, `jumlah`, `harga_jual`, `harga_beli`, `subtotal`, `laba`) VALUES
(1, 1, 24, 12, 3500.00, 2000.00, 42000.00, 18000.00),
(2, 1, 28, 6, 3500.00, 2000.00, 21000.00, 9000.00),
(3, 2, 40, 12, 10000.00, 6000.00, 120000.00, 48000.00),
(4, 2, 39, 3, 6000.00, 3500.00, 18000.00, 7500.00),
(5, 3, 32, 10, 8500.00, 5500.00, 85000.00, 30000.00),
(6, 3, 42, 1, 12000.00, 8000.00, 12000.00, 4000.00),
(7, 4, 43, 2, 34000.00, 31500.00, 68000.00, 5000.00),
(8, 4, 25, 3, 5000.00, 3000.00, 15000.00, 6000.00),
(9, 5, 36, 1, 5000.00, 3000.00, 5000.00, 2000.00),
(10, 5, 31, 2, 9000.00, 6000.00, 18000.00, 6000.00),
(11, 5, 38, 2, 6000.00, 3500.00, 12000.00, 5000.00);

-- --------------------------------------------------------

--
-- Table structure for table `detail_produk_masuk`
--

CREATE TABLE `detail_produk_masuk` (
  `id_detail_produk_masuk` bigint(20) NOT NULL,
  `id_produk_masuk` bigint(20) NOT NULL,
  `id_produk` bigint(20) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_beli` decimal(15,2) NOT NULL,
  `subtotal` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_produk_masuk`
--

INSERT INTO `detail_produk_masuk` (`id_detail_produk_masuk`, `id_produk_masuk`, `id_produk`, `jumlah`, `harga_beli`, `subtotal`) VALUES
(1, 1, 43, 8, 31.50, 252.00);

-- --------------------------------------------------------

--
-- Table structure for table `ecommerce_ongkir_manual`
--

CREATE TABLE `ecommerce_ongkir_manual` (
  `id_ongkir` int(11) NOT NULL,
  `nama_area` varchar(150) NOT NULL,
  `kota_tujuan` varchar(150) DEFAULT NULL,
  `kecamatan_tujuan` varchar(150) DEFAULT NULL,
  `kurir` varchar(50) DEFAULT 'Manual',
  `layanan` varchar(100) DEFAULT 'Reguler',
  `ongkir` decimal(15,2) NOT NULL DEFAULT 0.00,
  `perlu_konfirmasi` tinyint(1) DEFAULT 0,
  `estimasi` varchar(100) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `status_aktif` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ecommerce_ongkir_manual`
--

INSERT INTO `ecommerce_ongkir_manual` (`id_ongkir`, `nama_area`, `kota_tujuan`, `kecamatan_tujuan`, `kurir`, `layanan`, `ongkir`, `perlu_konfirmasi`, `estimasi`, `keterangan`, `status_aktif`, `created_at`, `updated_at`) VALUES
(1, 'Ambil di Toko', NULL, NULL, 'Pickup', 'Ambil di Toko', 0.00, 0, 'Sesuai jadwal toko', NULL, 1, NULL, NULL),
(2, 'Area Dekat Toko', 'Kota Pekalongan', 'Kecamatan Pekalongan Utara', 'Kurir Toko', 'Reguler', 5000.00, 0, 'Hari yang sama', NULL, 1, NULL, NULL),
(3, 'Dalam Kota', 'Kota Pekalongan', NULL, 'Kurir Toko', 'Reguler', 10000.00, 0, 'Hari yang sama', NULL, 1, NULL, NULL),
(4, 'Luar Kota Terdekat', 'Kabupaten Pemalang', NULL, 'Kurir Toko', 'Reguler', 15000.00, 0, '1 hari', NULL, 1, NULL, NULL),
(5, 'Luar Kota Terdekat', 'Kabupaten Batang', NULL, 'Kurir Toko', 'Reguler', 15000.00, 0, '1 hari', NULL, 1, NULL, NULL),
(6, 'Luar Kota Terdekat', 'Kabupaten Pekalongan', NULL, 'Kurir Toko', 'Reguler', 15000.00, 0, '1 hari', NULL, 1, NULL, NULL),
(7, 'Ekspedisi Luar Kota / Pulau Jawa', NULL, NULL, 'Ekspedisi', 'JNE / J&T / SiCepat', 0.00, 1, 'Menyesuaikan ekspedisi', 'Ongkir dikonfirmasi admin via WhatsApp.', 1, '2026-05-19 11:51:21', '2026-05-19 11:51:21');

-- --------------------------------------------------------

--
-- Table structure for table `ecommerce_order`
--

CREATE TABLE `ecommerce_order` (
  `id_order` int(11) NOT NULL,
  `kode_order` varchar(50) NOT NULL,
  `id_pelanggan` int(11) DEFAULT NULL,
  `nama_penerima` varchar(150) NOT NULL,
  `no_whatsapp` varchar(30) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `alamat_lengkap` text NOT NULL,
  `provinsi_id` varchar(50) DEFAULT NULL,
  `provinsi_nama` varchar(150) DEFAULT NULL,
  `kota_id` varchar(50) DEFAULT NULL,
  `kota_nama` varchar(150) DEFAULT NULL,
  `kecamatan_id` varchar(50) DEFAULT NULL,
  `kecamatan_nama` varchar(150) DEFAULT NULL,
  `kode_pos` varchar(20) DEFAULT NULL,
  `kurir` varchar(50) DEFAULT NULL,
  `layanan_kurir` varchar(100) DEFAULT NULL,
  `estimasi_sampai` varchar(100) DEFAULT NULL,
  `berat_total` int(11) DEFAULT 0,
  `subtotal` decimal(15,2) DEFAULT 0.00,
  `ongkir` decimal(15,2) DEFAULT 0.00,
  `total` decimal(15,2) DEFAULT 0.00,
  `status_order` enum('pending','menunggu_pembayaran','diproses','dikirim','selesai','dibatalkan') DEFAULT 'pending',
  `status_pembayaran` enum('belum_bayar','menunggu_konfirmasi','sudah_bayar','dibatalkan') DEFAULT 'belum_bayar',
  `metode_checkout` varchar(50) DEFAULT 'whatsapp',
  `catatan` text DEFAULT NULL,
  `id_penjualan` int(11) DEFAULT NULL,
  `token_konfirmasi` varchar(64) DEFAULT NULL,
  `tanggal_konfirmasi_bayar` datetime DEFAULT NULL,
  `tanggal_selesai` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ecommerce_order_item`
--

CREATE TABLE `ecommerce_order_item` (
  `id_order_item` int(11) NOT NULL,
  `id_order` int(11) NOT NULL,
  `id_produk` int(11) NOT NULL,
  `kode_produk` varchar(100) DEFAULT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `harga` decimal(15,2) NOT NULL,
  `qty` int(11) NOT NULL,
  `berat_gram` int(11) DEFAULT 0,
  `subtotal` decimal(15,2) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `karyawan`
--

CREATE TABLE `karyawan` (
  `id_karyawan` bigint(20) NOT NULL,
  `id_pengguna` bigint(20) NOT NULL,
  `nama_karyawan` varchar(150) NOT NULL,
  `nomor_handphone` varchar(20) DEFAULT NULL,
  `jabatan` varchar(100) NOT NULL,
  `status_aktif` tinyint(1) NOT NULL,
  `alamat` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `karyawan`
--

INSERT INTO `karyawan` (`id_karyawan`, `id_pengguna`, `nama_karyawan`, `nomor_handphone`, `jabatan`, `status_aktif`, `alamat`) VALUES
(1, 2, 'Karina', '085719778386', 'Kasir Utama', 1, 'Pekalongan');

-- --------------------------------------------------------

--
-- Table structure for table `kas_harian`
--

CREATE TABLE `kas_harian` (
  `id_kas_harian` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `anggaran_kembalian` decimal(15,2) NOT NULL DEFAULT 0.00,
  `catatan` varchar(255) DEFAULT NULL,
  `id_pengguna` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kas_harian`
--

INSERT INTO `kas_harian` (`id_kas_harian`, `tanggal`, `anggaran_kembalian`, `catatan`, `id_pengguna`, `created_at`, `updated_at`) VALUES
(1, '2026-07-07', 150000.00, 'uang ditata dengan rapih yaa', 1, '2026-07-07 08:05:20', '2026-07-07 08:05:20'),
(2, '2026-07-10', 200000.00, '', 1, '2026-07-10 09:37:11', '2026-07-10 09:37:11'),
(3, '2026-07-11', 0.00, '', 1, '2026-07-11 11:32:41', '2026-07-11 11:32:41');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` bigint(20) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`, `deskripsi`) VALUES
(1, 'Alat Tulis', 'Berisi alat tulis seperti pulpen, pensil, penghapus, penggaris, spidol, dan correction pen.'),
(2, 'Buku Tulis', 'Berisi buku tulis, buku catatan, binder, dan buku pelajaran pendukung.'),
(3, 'Buku Gambar & Mewarnai', 'Berisi buku gambar, buku mewarnai, dan media kreatif untuk anak sekolah.'),
(4, 'Kertas', 'Berisi berbagai jenis kertas seperti HVS, kertas warna, origami, karton, dan buffalo.'),
(5, 'Map & Arsip', 'Berisi map, folder, ordner, amplop dokumen, dan perlengkapan penyimpanan berkas.'),
(6, 'Perlengkapan Ujian', 'Berisi pensil 2B, papan ujian, kartu ujian, dan kebutuhan ujian sekolah.'),
(7, 'Perlengkapan Menggambar', 'Berisi pensil warna, crayon, cat air, kuas, palet, dan alat gambar lainnya.'),
(8, 'Perlengkapan Sekolah', 'Berisi penggaris, jangka, busur, tempat pensil, name tag, dan perlengkapan belajar umum.'),
(9, 'Tas & Bekal', 'Berisi tas sekolah, tas bekal, botol minum, dan kotak makan anak sekolah.'),
(10, 'Aksesori Anak', 'Berisi aksesori pelengkap seperti stiker, gantungan kunci, dan pernak-pernik anak sekolah.'),
(11, 'Kerajinan Tangan', 'Berisi lem, gunting, glitter, pita, stik es krim, dan bahan prakarya sekolah.'),
(12, 'Seragam & Atribut', 'Berisi dasi, topi, ikat pinggang, badge, dan atribut sekolah lainnya.'),
(13, 'Elektronik Sekolah', 'Berisi kalkulator, lampu belajar, dan perangkat elektronik pendukung kegiatan sekolah.'),
(14, 'Mainan Edukasi', 'Berisi puzzle, flash card, dan mainan edukatif untuk anak usia sekolah.'),
(15, 'Lain-lain', 'Berisi produk lain yang belum masuk ke kategori utama.');

-- --------------------------------------------------------

--
-- Table structure for table `merek`
--

CREATE TABLE `merek` (
  `id_merek` bigint(20) NOT NULL,
  `nama_merek` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `merek`
--

INSERT INTO `merek` (`id_merek`, `nama_merek`) VALUES
(1, 'Faber-Castell'),
(2, 'Joyko'),
(3, 'Snowman'),
(4, 'Standard'),
(5, 'Kenko'),
(6, 'Deli'),
(7, 'Greebel'),
(8, 'Bantex'),
(9, 'Sidu'),
(10, 'Paperline'),
(11, 'Kiky'),
(12, 'Butterfly'),
(13, 'Yoyoyo'),
(14, 'Etona'),
(15, 'Big Boss');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id_pelanggan` int(11) NOT NULL,
  `nama_pelanggan` varchar(150) NOT NULL,
  `nomor_handphone` varchar(30) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengguna`
--

CREATE TABLE `pengguna` (
  `id_pengguna` bigint(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `nama_pengguna` varchar(50) NOT NULL,
  `kata_sandi` varchar(255) NOT NULL,
  `peran` enum('admin','kasir') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengguna`
--

INSERT INTO `pengguna` (`id_pengguna`, `email`, `nama_pengguna`, `kata_sandi`, `peran`) VALUES
(1, 'admin@tokolumintu.my.id', 'Admin Kasir', '$2y$10$b9Qkt9rreTnKj9kW7Z8Gs.QrEK4VUKIvrSFtSaBB62GVXefTtaN.u', 'admin'),
(2, 'kasir@tokolumintu.my.id', 'Kasir Utama', '$2y$10$4ozCZZlX2NJak9pNQ5VPWeaCTcaa7WxsCkjICFhjy.Ni22RtmVEvO', 'kasir');

-- --------------------------------------------------------

--
-- Table structure for table `penjualan`
--

CREATE TABLE `penjualan` (
  `id_penjualan` bigint(20) NOT NULL,
  `nomor_nota` varchar(50) NOT NULL,
  `tanggal_penjualan` datetime NOT NULL,
  `nama_pelanggan` varchar(150) NOT NULL,
  `subtotal` decimal(15,2) NOT NULL,
  `diskon` decimal(15,2) NOT NULL,
  `total_bayar` decimal(15,2) NOT NULL,
  `uang_dibayar` decimal(15,2) NOT NULL,
  `kembalian` decimal(15,2) NOT NULL,
  `metode_pembayaran` enum('tunai','qris','debit','transfer') NOT NULL,
  `id_pengguna` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penjualan`
--

INSERT INTO `penjualan` (`id_penjualan`, `nomor_nota`, `tanggal_penjualan`, `nama_pelanggan`, `subtotal`, `diskon`, `total_bayar`, `uang_dibayar`, `kembalian`, `metode_pembayaran`, `id_pengguna`) VALUES
(1, 'INV-20260707-093604', '2026-07-07 09:39:36', 'gerlyn', 0.00, 0.00, 63000.00, 100000.00, 37000.00, 'tunai', 2),
(2, 'INV-20260707-094049', '2026-07-07 09:42:04', 'maya', 0.00, 0.00, 138000.00, 138000.00, 0.00, 'transfer', 2),
(3, 'INV-20260707-094304', '2026-07-07 09:45:55', '', 0.00, 0.00, 97000.00, 100000.00, 3000.00, 'tunai', 2),
(4, 'INV-20260710-094458', '2026-07-10 09:44:00', 'Dina', 0.00, 0.00, 83000.00, 100000.00, 17000.00, 'tunai', 1),
(5, 'INV-20260710-094620', '2026-07-10 09:46:00', 'Finda', 0.00, 0.00, 35000.00, 40000.00, 5000.00, 'tunai', 1);

-- --------------------------------------------------------

--
-- Table structure for table `pergerakan_stok`
--

CREATE TABLE `pergerakan_stok` (
  `id_pergerakan_stok` bigint(20) NOT NULL,
  `id_produk` bigint(20) NOT NULL,
  `jenis` enum('masuk','keluar','penyesuaian') NOT NULL,
  `jumlah` int(11) NOT NULL,
  `stok_sebelum` int(11) NOT NULL,
  `stok_sesudah` int(11) NOT NULL,
  `jenis_referensi` enum('produk_masuk','penjualan','manual') NOT NULL,
  `id_referensi` bigint(20) NOT NULL,
  `catatan` text NOT NULL,
  `id_pengguna` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pergerakan_stok`
--

INSERT INTO `pergerakan_stok` (`id_pergerakan_stok`, `id_produk`, `jenis`, `jumlah`, `stok_sebelum`, `stok_sesudah`, `jenis_referensi`, `id_referensi`, `catatan`, `id_pengguna`) VALUES
(1, 32, 'masuk', 24, 0, 24, '', 32, 'Penyesuaian stok produk: Spidol Snowman Whiteboard Biru', 1),
(2, 31, 'masuk', 30, 0, 30, '', 31, 'Penyesuaian stok produk: Spidol Snowman Permanent Hitam', 1),
(3, 23, 'masuk', 24, 0, 24, '', 23, 'Penyesuaian stok produk: Pulpen Snowman V5 Hitam', 1),
(4, 33, 'masuk', 12, 0, 12, '', 33, 'Penyesuaian stok produk: Stabilo Joyko Kuning', 1),
(5, 34, 'masuk', 24, 0, 24, '', 34, 'Penyesuaian stok produk: Correction Pen Kenko', 1),
(6, 35, 'masuk', 12, 0, 12, '', 35, 'Penyesuaian stok produk: Tipe-X Joyko Correction Tape', 1),
(7, 36, 'masuk', 10, 0, 10, '', 36, 'Penyesuaian stok produk: Penggaris Deli 30 cm', 1),
(8, 37, 'masuk', 20, 0, 20, '', 37, 'Penyesuaian stok produk: Penggaris Joyko 15 cm', 1),
(9, 38, 'masuk', 12, 0, 12, '', 38, 'Penyesuaian stok produk: Lem Kertas Kenko Stick Glue', 1),
(10, 39, 'masuk', 24, 0, 24, '', 39, 'Penyesuaian stok produk: Lem Cair Joyko 50 ml', 1),
(11, 40, 'masuk', 15, 0, 15, '', 40, 'Penyesuaian stok produk: Gunting Deli Kecil', 1),
(12, 41, 'masuk', 8, 0, 8, '', 41, 'Penyesuaian stok produk: Isi Cutter Kenko Kecil', 1),
(13, 42, 'masuk', 12, 0, 12, '', 42, 'Penyesuaian stok produk: Binder Clip Joyko 19 mm', 1),
(14, 23, 'keluar', 14, 24, 10, '', 23, 'Penyesuaian stok produk: Pulpen Snowman V5 Hitam', 1),
(15, 29, 'masuk', 24, 0, 24, '', 29, 'Penyesuaian stok produk: Penghapus Joyko ER-20', 1),
(16, 28, 'masuk', 36, 0, 36, '', 28, 'Penyesuaian stok produk: Penghapus Faber-Castell Putih', 1),
(17, 30, 'masuk', 12, 0, 12, '', 30, 'Penyesuaian stok produk: Rautan Pensil Deli', 1),
(18, 24, 'masuk', 36, 0, 36, '', 24, 'Penyesuaian stok produk: Pulpen Standard AE7 Biru', 1),
(19, 25, 'masuk', 24, 0, 24, '', 25, 'Penyesuaian stok produk: Pulpen Joyko Gel Pen GP-265', 1),
(20, 24, 'keluar', 12, 36, 24, 'penjualan', 1, 'POS Kasir: INV-20260707-093604', 2),
(21, 28, 'keluar', 6, 36, 30, 'penjualan', 1, 'POS Kasir: INV-20260707-093604', 2),
(22, 40, 'keluar', 12, 15, 3, 'penjualan', 2, 'POS Kasir: INV-20260707-094049', 2),
(23, 39, 'keluar', 3, 24, 21, 'penjualan', 2, 'POS Kasir: INV-20260707-094049', 2),
(24, 32, 'keluar', 10, 24, 14, 'penjualan', 3, 'POS Kasir: INV-20260707-094304', 2),
(25, 42, 'keluar', 1, 12, 11, 'penjualan', 3, 'POS Kasir: INV-20260707-094304', 2),
(26, 43, 'masuk', 8, 0, 8, 'produk_masuk', 1, 'Stok awal produk baru melalui PM-20260709-0001', 1),
(27, 27, 'masuk', 24, 0, 24, '', 27, 'Penyesuaian stok produk: Pensil Joyko HB', 1),
(28, 43, 'keluar', 2, 8, 6, 'penjualan', 4, 'Penjualan: INV-20260710-094458', 1),
(29, 25, 'keluar', 3, 24, 21, 'penjualan', 4, 'Penjualan: INV-20260710-094458', 1),
(30, 36, 'keluar', 1, 10, 9, 'penjualan', 5, 'Penjualan: INV-20260710-094620', 1),
(31, 31, 'keluar', 2, 30, 28, 'penjualan', 5, 'Penjualan: INV-20260710-094620', 1),
(32, 38, 'keluar', 2, 12, 10, 'penjualan', 5, 'Penjualan: INV-20260710-094620', 1);

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `id_produk` bigint(20) NOT NULL,
  `kode_produk` varchar(50) NOT NULL,
  `nama_produk` varchar(150) NOT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `id_merek` bigint(20) NOT NULL,
  `id_kategori` bigint(20) NOT NULL,
  `id_satuan` bigint(20) NOT NULL,
  `harga_beli` decimal(15,2) NOT NULL,
  `harga_jual` decimal(15,2) NOT NULL,
  `harga_promo` decimal(15,2) DEFAULT NULL,
  `stok` int(11) NOT NULL,
  `stok_minimum` int(11) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `gambar_utama` varchar(255) DEFAULT NULL,
  `berat_gram` int(11) DEFAULT 0,
  `panjang_cm` int(11) DEFAULT 0,
  `lebar_cm` int(11) DEFAULT 0,
  `tinggi_cm` int(11) DEFAULT 0,
  `status_aktif` tinyint(1) NOT NULL,
  `tampil_di_ecommerce` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id_produk`, `kode_produk`, `nama_produk`, `slug`, `id_merek`, `id_kategori`, `id_satuan`, `harga_beli`, `harga_jual`, `harga_promo`, `stok`, `stok_minimum`, `deskripsi`, `gambar_utama`, `berat_gram`, `panjang_cm`, `lebar_cm`, `tinggi_cm`, `status_aktif`, `tampil_di_ecommerce`) VALUES
(23, 'ATK001', 'Pulpen Snowman V5 Hitam', 'pulpen-snowman-v5-hitam', 3, 1, 2, 37500.00, 47000.00, 39999.00, 10, 3, 'PROMO BACK TO SCHOOL\r\nPulpen Snowman V5 warna hitam untuk kebutuhan sekolah, kantor, dan menulis sehari-hari.', '1782574671_4f0e7938fc2504d5e026.jpg', 20, 15, 1, 1, 1, 1),
(24, 'ATK002', 'Pulpen Standard AE7 Biru', 'pulpen-standard-ae7-biru', 4, 1, 1, 2000.00, 3500.00, NULL, 24, 10, 'Pulpen Standard warna biru dengan tinta lancar dan nyaman digunakan.', '1782574552_32daf5124e63b2daadb8.jpg', 20, 15, 1, 1, 1, 1),
(25, 'ATK003', 'Pulpen Joyko Gel Pen GP-265', 'pulpen-joyko-gel-pen-gp-265', 2, 1, 1, 3000.00, 5000.00, NULL, 21, 10, 'Pulpen gel Joyko dengan hasil tulisan halus dan rapi.', '1782574806_fc6b7ffb5757a33f3475.jpg', 25, 15, 1, 1, 1, 1),
(26, 'ATK004', 'Pensil Faber-Castell 2B', 'pensil-faber-castell-2b', 1, 1, 1, 2500.00, 4000.00, NULL, 0, 15, 'Pensil 2B Faber-Castell cocok untuk menulis, menggambar, dan ujian.', '1782572791_7120f8a42196fac9354c.jpg', 15, 18, 1, 1, 1, 1),
(27, 'ATK005', 'Pensil Joyko HB', 'pensil-joyko-hb', 2, 1, 1, 1500.00, 2500.00, NULL, 24, 10, 'Pensil Joyko HB untuk kebutuhan menulis dan menggambar ringan.', '1782573211_fcb737a4d566a1391662.jpg', 15, 18, 1, 1, 1, 1),
(28, 'ATK006', 'Penghapus Faber-Castell Putih', 'penghapus-faber-castell-putih', 1, 1, 1, 2000.00, 3500.00, NULL, 30, 10, 'Penghapus putih Faber-Castell lembut dan tidak mudah merusak kertas.', '1782574397_7093c3a2da48fc1a1ae2.jpg', 20, 5, 2, 1, 1, 1),
(29, 'ATK007', 'Penghapus Joyko ER-20', 'penghapus-joyko-er-20', 2, 1, 1, 1000.00, 2000.00, NULL, 24, 10, 'Penghapus Joyko untuk kebutuhan sekolah dan kantor.', '1782574317_63303f3fa3ed0f20fe02.jpg', 15, 4, 2, 1, 1, 1),
(30, 'ATK008', 'Rautan Pensil Deli', 'rautan-pensil-deli', 6, 1, 1, 2500.00, 4500.00, NULL, 12, 8, 'Rautan pensil Deli praktis dan mudah digunakan.', '1782569685_bb72b664c630fd49d4c2.jpg', 25, 4, 3, 3, 1, 1),
(31, 'ATK009', 'Spidol Snowman Permanent Hitam', 'spidol-snowman-permanent-hitam', 3, 1, 1, 6000.00, 9000.00, NULL, 28, 8, 'Spidol permanen Snowman warna hitam untuk menulis di berbagai permukaan.', '1782574721_64d2e9137c3a500ba8db.jpg', 35, 14, 2, 2, 1, 1),
(32, 'ATK010', 'Spidol Snowman Whiteboard Biru', 'spidol-snowman-whiteboard-biru', 3, 1, 1, 5500.00, 8500.00, NULL, 14, 8, 'Spidol whiteboard Snowman warna biru, mudah dihapus dan cocok untuk papan tulis.', '1782574763_048b4786787a6d92d78b.jpg', 35, 14, 2, 2, 1, 1),
(33, 'ATK011', 'Stabilo Joyko Kuning', 'stabilo-joyko-kuning', 2, 1, 1, 4000.00, 6500.00, 5000.00, 12, 6, 'PROMO SPESIAL AKHIR BULAN.\r\nStabilo Joyko warna kuning untuk menandai teks penting.', '1779372364_23ffa84de5ded9eec1b1.jpg', 30, 13, 2, 2, 1, 1),
(34, 'ATK012', 'Correction Pen Kenko', 'correction-pen-kenko', 5, 1, 1, 4500.00, 7000.00, NULL, 24, 5, 'Correction pen Kenko untuk memperbaiki tulisan dengan praktis.', '1779372327_48cc59690549c040a06d.jpg', 25, 12, 2, 2, 1, 1),
(35, 'ATK013', 'Tipe-X Joyko Correction Tape', 'tipe-x-joyko-correction-tape', 2, 1, 1, 6000.00, 9500.00, NULL, 12, 5, 'Correction tape Joyko mudah digunakan untuk memperbaiki tulisan tanpa menunggu kering.', '1779372300_e539930d8ea2e14904e0.jpg', 30, 8, 4, 2, 1, 1),
(36, 'ATK014', 'Penggaris Deli 30 cm', 'penggaris-deli-30-cm', 6, 1, 1, 3000.00, 5000.00, NULL, 9, 4, 'Penggaris plastik Deli ukuran 30 cm untuk sekolah dan kantor.', '1779372271_a22cc988377ee5d49fbe.jpg', 40, 31, 4, 1, 1, 1),
(37, 'ATK015', 'Penggaris Joyko 15 cm', 'penggaris-joyko-15-cm', 2, 1, 1, 1500.00, 3000.00, NULL, 20, 5, 'Penggaris Joyko ukuran 15 cm, praktis untuk tempat pensil.', '1779372237_f03c874c6fdf0bd19011.jpg', 25, 16, 3, 1, 1, 1),
(38, 'ATK016', 'Lem Kertas Kenko Stick Glue', 'lem-kertas-kenko-stick-glue', 5, 1, 1, 3500.00, 6000.00, NULL, 10, 8, 'Lem kertas Kenko berbentuk stick, cocok untuk tugas sekolah dan kerajinan.', '1779372189_52eb74ab00903d814334.jpg', 35, 10, 3, 3, 1, 1),
(39, 'ATK017', 'Lem Cair Joyko 50 ml', 'lem-cair-joyko-50-ml', 2, 1, 10, 3500.00, 6000.00, NULL, 21, 8, 'Lem cair Joyko 50 ml untuk kertas dan kerajinan tangan.', '1779372155_017dce0e115da3397cda.jpg', 70, 12, 4, 4, 1, 1),
(40, 'ATK018', 'Gunting Deli Kecil', 'gunting-deli-kecil', 6, 1, 1, 6000.00, 10000.00, NULL, 3, 5, 'Gunting kecil Deli untuk kebutuhan sekolah dan kerajinan.', '1779372120_0993dd778d336ab895d1.jpg', 50, 13, 6, 1, 1, 1),
(41, 'ATK019', 'Isi Cutter Kenko Kecil', 'isi-cutter-kenko-kecil', 5, 1, 2, 4000.00, 7000.00, NULL, 8, 5, 'Isi cutter Kenko ukuran kecil, cocok untuk cutter standar kecil.', '1779372082_946edb51950a655e4e5d.jpg', 35, 9, 2, 1, 1, 1),
(42, 'ATK020', 'Binder Clip Joyko 19 mm', 'binder-clip-joyko-19-mm', 2, 1, 3, 8000.00, 12000.00, NULL, 11, 5, 'Binder clip Joyko ukuran 19 mm untuk menjepit dokumen dan kertas.', '1779372042_546363d7f96e46c0fc8b.jpg', 100, 8, 5, 5, 1, 1),
(43, 'BT001', 'Buku Tulis Sidu', 'buku-tulis-sidu', 9, 2, 2, 31500.00, 38000.00, 34000.00, 6, 3, 'PROMO BACK TO SCHOOL\r\nBuku tulis SIDU isi 38 lembar, 1 pack isi 10 buku.', '1783610407_5a238894c634e8441dc9.jpg', 1000, 21, 16, 1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `produk_masuk`
--

CREATE TABLE `produk_masuk` (
  `id_produk_masuk` bigint(20) NOT NULL,
  `nomor_produk_masuk` varchar(50) NOT NULL,
  `tanggal_masuk` datetime NOT NULL,
  `total_nilai` decimal(15,2) NOT NULL,
  `catatan` text NOT NULL,
  `id_pengguna` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `produk_masuk`
--

INSERT INTO `produk_masuk` (`id_produk_masuk`, `nomor_produk_masuk`, `tanggal_masuk`, `total_nilai`, `catatan`, `id_pengguna`) VALUES
(1, 'PM-20260709-0001', '2026-07-09 22:20:07', 252.00, 'Stok awal produk baru: Buku tulis sidu', 1);

-- --------------------------------------------------------

--
-- Table structure for table `rekening_toko`
--

CREATE TABLE `rekening_toko` (
  `id_rekening` int(11) NOT NULL,
  `id_setting` int(11) NOT NULL,
  `nama_bank` varchar(100) NOT NULL,
  `nomor_rekening` varchar(50) NOT NULL,
  `atas_nama` varchar(150) NOT NULL,
  `logo_bank` varchar(255) DEFAULT NULL,
  `qris` varchar(255) DEFAULT NULL,
  `urutan` int(11) DEFAULT 1,
  `status_aktif` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rekening_toko`
--

INSERT INTO `rekening_toko` (`id_rekening`, `id_setting`, `nama_bank`, `nomor_rekening`, `atas_nama`, `logo_bank`, `qris`, `urutan`, `status_aktif`, `created_at`, `updated_at`) VALUES
(6, 1, 'BNI', '1799964571', 'Riza Adha Imami', NULL, NULL, 1, 1, NULL, NULL),
(7, 1, 'Mandiri', '1390028333155', 'Riza Adha Imami', NULL, NULL, 1, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `satuan`
--

CREATE TABLE `satuan` (
  `id_satuan` bigint(20) NOT NULL,
  `nama_satuan` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `satuan`
--

INSERT INTO `satuan` (`id_satuan`, `nama_satuan`) VALUES
(1, 'Pcs'),
(2, 'Pack'),
(3, 'Box'),
(4, 'Lusin'),
(5, 'Set'),
(6, 'Buah'),
(7, 'Roll'),
(8, 'Lembar'),
(9, 'Buku'),
(10, 'Botol'),
(11, 'Rim');

-- --------------------------------------------------------

--
-- Table structure for table `setting_toko`
--

CREATE TABLE `setting_toko` (
  `id_setting_toko` int(11) NOT NULL,
  `nama_toko` varchar(150) NOT NULL,
  `slogan_toko` varchar(255) DEFAULT NULL,
  `no_whatsapp_admin` varchar(30) NOT NULL,
  `alamat_toko` text DEFAULT NULL,
  `deskripsi_footer` text DEFAULT NULL,
  `provinsi_id` varchar(50) DEFAULT NULL,
  `provinsi_nama` varchar(150) DEFAULT NULL,
  `kota_id` varchar(50) DEFAULT NULL,
  `kota_nama` varchar(150) DEFAULT NULL,
  `kecamatan_id` varchar(50) DEFAULT NULL,
  `kecamatan_nama` varchar(150) DEFAULT NULL,
  `kode_pos` varchar(20) DEFAULT NULL,
  `jam_operasional` varchar(100) DEFAULT NULL,
  `url_map_lokasi` text DEFAULT NULL,
  `map_embed_url` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `setting_toko`
--

INSERT INTO `setting_toko` (`id_setting_toko`, `nama_toko`, `slogan_toko`, `no_whatsapp_admin`, `alamat_toko`, `deskripsi_footer`, `provinsi_id`, `provinsi_nama`, `kota_id`, `kota_nama`, `kecamatan_id`, `kecamatan_nama`, `kode_pos`, `jam_operasional`, `url_map_lokasi`, `map_embed_url`, `created_at`, `updated_at`) VALUES
(1, 'LUMINTU STORE', 'Belanja mudah via WhatsApp', '62895421985284', 'Jl. Werdi No.234, RT.07/RW.04,', 'Belanja alat tulis, perlengkapan sekolah, dan kebutuhan harian dengan mudah. Pilih produk, checkout, lalu konfirmasi melalui WhatsApp admin.', NULL, 'Jawa Tengah', NULL, 'Kecamatan Pekalongan', NULL, 'Wonokerto', '51153', '07.00 - 22.00 WIB', 'https://maps.app.goo.gl/FZgj1u4jEu6C4dCfA', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3961.0871268643214!2d109.60465117585827!3d-6.8801651931187084!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x2e7027517b7b0687%3A0x8cb356e4d1b1fc08!2sToko%20Lumintu%20Foto%20Copy%20Benang%20Jahit%20%26%20Perlengkapan%20ATK!5e0!3m2!1sid!2sid!4v1779335650490!5m2!1sid!2sid', '2026-05-19 10:29:56', '2026-06-27 22:56:53');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  ADD PRIMARY KEY (`id_detail_penjualan`),
  ADD KEY `id_produk` (`id_produk`),
  ADD KEY `id_penjualan` (`id_penjualan`);

--
-- Indexes for table `detail_produk_masuk`
--
ALTER TABLE `detail_produk_masuk`
  ADD PRIMARY KEY (`id_detail_produk_masuk`),
  ADD KEY `fk_detail_produk_masuk_header` (`id_produk_masuk`),
  ADD KEY `fk_detail_produk_masuk_produk` (`id_produk`);

--
-- Indexes for table `ecommerce_ongkir_manual`
--
ALTER TABLE `ecommerce_ongkir_manual`
  ADD PRIMARY KEY (`id_ongkir`);

--
-- Indexes for table `ecommerce_order`
--
ALTER TABLE `ecommerce_order`
  ADD PRIMARY KEY (`id_order`),
  ADD UNIQUE KEY `ecommerce_order_token_konfirmasi_unique` (`token_konfirmasi`);

--
-- Indexes for table `ecommerce_order_item`
--
ALTER TABLE `ecommerce_order_item`
  ADD PRIMARY KEY (`id_order_item`);

--
-- Indexes for table `karyawan`
--
ALTER TABLE `karyawan`
  ADD PRIMARY KEY (`id_karyawan`),
  ADD KEY `id_pengguna` (`id_pengguna`);

--
-- Indexes for table `kas_harian`
--
ALTER TABLE `kas_harian`
  ADD PRIMARY KEY (`id_kas_harian`),
  ADD UNIQUE KEY `tanggal` (`tanggal`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `merek`
--
ALTER TABLE `merek`
  ADD PRIMARY KEY (`id_merek`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id_pelanggan`);

--
-- Indexes for table `pengguna`
--
ALTER TABLE `pengguna`
  ADD PRIMARY KEY (`id_pengguna`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `penjualan`
--
ALTER TABLE `penjualan`
  ADD PRIMARY KEY (`id_penjualan`),
  ADD KEY `id_pengguna` (`id_pengguna`);

--
-- Indexes for table `pergerakan_stok`
--
ALTER TABLE `pergerakan_stok`
  ADD PRIMARY KEY (`id_pergerakan_stok`),
  ADD KEY `id_produk` (`id_produk`),
  ADD KEY `id_pengguna` (`id_pengguna`);

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id_produk`),
  ADD KEY `produk_ibfk_merek` (`id_merek`),
  ADD KEY `produk_ibfk_kategori` (`id_kategori`),
  ADD KEY `produk_ibfk_satuan` (`id_satuan`);

--
-- Indexes for table `produk_masuk`
--
ALTER TABLE `produk_masuk`
  ADD PRIMARY KEY (`id_produk_masuk`),
  ADD UNIQUE KEY `nomor_produk_masuk` (`nomor_produk_masuk`),
  ADD KEY `id_pengguna` (`id_pengguna`);

--
-- Indexes for table `rekening_toko`
--
ALTER TABLE `rekening_toko`
  ADD PRIMARY KEY (`id_rekening`),
  ADD KEY `id_setting` (`id_setting`);

--
-- Indexes for table `satuan`
--
ALTER TABLE `satuan`
  ADD PRIMARY KEY (`id_satuan`);

--
-- Indexes for table `setting_toko`
--
ALTER TABLE `setting_toko`
  ADD PRIMARY KEY (`id_setting_toko`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  MODIFY `id_detail_penjualan` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `detail_produk_masuk`
--
ALTER TABLE `detail_produk_masuk`
  MODIFY `id_detail_produk_masuk` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ecommerce_ongkir_manual`
--
ALTER TABLE `ecommerce_ongkir_manual`
  MODIFY `id_ongkir` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `ecommerce_order`
--
ALTER TABLE `ecommerce_order`
  MODIFY `id_order` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ecommerce_order_item`
--
ALTER TABLE `ecommerce_order_item`
  MODIFY `id_order_item` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `karyawan`
--
ALTER TABLE `karyawan`
  MODIFY `id_karyawan` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `kas_harian`
--
ALTER TABLE `kas_harian`
  MODIFY `id_kas_harian` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id_kategori` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `merek`
--
ALTER TABLE `merek`
  MODIFY `id_merek` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `id_pelanggan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pengguna`
--
ALTER TABLE `pengguna`
  MODIFY `id_pengguna` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `penjualan`
--
ALTER TABLE `penjualan`
  MODIFY `id_penjualan` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pergerakan_stok`
--
ALTER TABLE `pergerakan_stok`
  MODIFY `id_pergerakan_stok` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `id_produk` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `produk_masuk`
--
ALTER TABLE `produk_masuk`
  MODIFY `id_produk_masuk` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `rekening_toko`
--
ALTER TABLE `rekening_toko`
  MODIFY `id_rekening` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `satuan`
--
ALTER TABLE `satuan`
  MODIFY `id_satuan` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `setting_toko`
--
ALTER TABLE `setting_toko`
  MODIFY `id_setting_toko` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  ADD CONSTRAINT `detail_penjualan_ibfk_1` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `detail_penjualan_ibfk_2` FOREIGN KEY (`id_penjualan`) REFERENCES `penjualan` (`id_penjualan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `detail_produk_masuk`
--
ALTER TABLE `detail_produk_masuk`
  ADD CONSTRAINT `detail_produk_masuk_ibfk_2` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_produk_masuk_header` FOREIGN KEY (`id_produk_masuk`) REFERENCES `produk_masuk` (`id_produk_masuk`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_produk_masuk_produk` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `karyawan`
--
ALTER TABLE `karyawan`
  ADD CONSTRAINT `karyawan_ibfk_1` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `penjualan`
--
ALTER TABLE `penjualan`
  ADD CONSTRAINT `penjualan_ibfk_1` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pergerakan_stok`
--
ALTER TABLE `pergerakan_stok`
  ADD CONSTRAINT `pergerakan_stok_ibfk_1` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pergerakan_stok_ibfk_2` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `produk`
--
ALTER TABLE `produk`
  ADD CONSTRAINT `produk_ibfk_1` FOREIGN KEY (`id_satuan`) REFERENCES `satuan` (`id_satuan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `produk_ibfk_3` FOREIGN KEY (`id_merek`) REFERENCES `merek` (`id_merek`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `produk_ibfk_4` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `produk_ibfk_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori` (`id_kategori`) ON UPDATE CASCADE,
  ADD CONSTRAINT `produk_ibfk_merek` FOREIGN KEY (`id_merek`) REFERENCES `merek` (`id_merek`) ON UPDATE CASCADE,
  ADD CONSTRAINT `produk_ibfk_satuan` FOREIGN KEY (`id_satuan`) REFERENCES `satuan` (`id_satuan`) ON UPDATE CASCADE;

--
-- Constraints for table `produk_masuk`
--
ALTER TABLE `produk_masuk`
  ADD CONSTRAINT `produk_masuk_ibfk_1` FOREIGN KEY (`id_pengguna`) REFERENCES `pengguna` (`id_pengguna`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `rekening_toko`
--
ALTER TABLE `rekening_toko`
  ADD CONSTRAINT `rekening_toko_ibfk_1` FOREIGN KEY (`id_setting`) REFERENCES `setting_toko` (`id_setting_toko`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
