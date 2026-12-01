-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: db_blog_berita
-- ------------------------------------------------------
-- Server version	8.4.3

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Nasional','nasional','Kumpulan berita seputar nasional.','2026-12-01 11:56:15','2026-12-01 11:56:15'),(2,'Teknologi','teknologi','Kumpulan berita seputar teknologi.','2026-12-01 11:56:15','2026-12-01 11:56:15'),(3,'Ekonomi','ekonomi','Kumpulan berita seputar ekonomi.','2026-12-01 11:56:15','2026-12-01 11:56:15'),(4,'Olahraga','olahraga','Kumpulan berita seputar olahraga.','2026-12-01 11:56:15','2026-12-01 11:56:15'),(5,'Hiburan','hiburan','Kumpulan berita seputar hiburan.','2026-12-01 11:56:15','2026-12-01 11:56:15');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_12_01_122948_add_two_factor_columns_to_users_table',1),(5,'2026_12_01_122949_create_passkeys_table',1),(6,'2026_12_01_193353_create_permission_tables',1),(7,'2026_12_01_194624_create_categories_table',2),(8,'2026_12_01_194626_create_posts_table',2);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_permissions`
--

DROP TABLE IF EXISTS `model_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `model_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_permissions`
--

LOCK TABLES `model_has_permissions` WRITE;
/*!40000 ALTER TABLE `model_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `model_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_roles`
--

DROP TABLE IF EXISTS `model_has_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `model_has_roles` (
  `role_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_roles`
--

LOCK TABLES `model_has_roles` WRITE;
/*!40000 ALTER TABLE `model_has_roles` DISABLE KEYS */;
INSERT INTO `model_has_roles` VALUES (1,'App\\Models\\User',1);
/*!40000 ALTER TABLE `model_has_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `passkeys`
--

DROP TABLE IF EXISTS `passkeys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `passkeys` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credential_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credential` json NOT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `passkeys_credential_id_unique` (`credential_id`),
  KEY `passkeys_user_id_index` (`user_id`),
  CONSTRAINT `passkeys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passkeys`
--

LOCK TABLES `passkeys` WRITE;
/*!40000 ALTER TABLE `passkeys` DISABLE KEYS */;
/*!40000 ALTER TABLE `passkeys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `excerpt` text COLLATE utf8mb4_unicode_ci,
  `body` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `posts_slug_unique` (`slug`),
  KEY `posts_category_id_foreign` (`category_id`),
  KEY `posts_user_id_foreign` (`user_id`),
  CONSTRAINT `posts_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
INSERT INTO `posts` VALUES (1,4,1,'Atlet Pelajar Raih Medali Emas Kejuaraan Renang','atlet-pelajar-raih-medali-emas-kejuaraan-renang','Atlet Pelajar Raih Medali Emas Kejuaraan Renang. Baca selengkapnya.','Atlet pelajar asal daerah berhasil mempersembahkan medali emas pada Kejuaraan Renang Nasional tingkat pelajar yang digelar di Jakarta.\n\nDalam nomor gaya bebas 100 meter putra, catatan waktu terbaik berhasil dipecahkan sejak babak penyisihan hingga partai final.\n\nPelatih tim menyampaikan bahwa pencapaian ini merupakan hasil latihan disiplin selama enam bulan terakhir dan dukungan penuh dari sekolah serta orang tua.','posts/atlet-pelajar-raih-medali-emas-kejuaraan-renang.png',0,1,'2026-12-01 12:45:09','2026-12-01 12:55:09','2026-12-01 12:55:09'),(2,2,1,'Startup Pertanian Perkenalkan Sensor Tanah Berbasis IoT','startup-pertanian-perkenalkan-sensor-tanah-berbasis-iot','Inovasi sensor tanah berbasis Internet of Things membantu petani memantau kelembapan dan nutrisi lahan secara real-time.','Sebuah perusahaan rintisan di bidang agritech resmi memperkenalkan perangkat sensor tanah berbasis Internet of Things (IoT) untuk membantu petani meningkatkan produktivitas panen.\n\nPerangkat ini mampu mengukur kadar air, tingkat keasaman (pH), dan suhu tanah secara otomatis lalu mengirimkannya ke aplikasi ponsel.\n\nDengan data yang akurat, penggunaan pupuk dan irigasi dapat dihemat hingga 30 persen dibandingkan metode konvensional.','posts/startup-pertanian-perkenalkan-sensor-tanah-berbasis-iot.png',1,1,'2026-12-01 12:35:10','2026-12-01 12:55:10','2026-12-01 12:55:10'),(3,3,1,'Harga Kebutuhan Pokok Stabil Menjelang Akhir Tahun','harga-kebutuhan-pokok-stabil-menjelang-akhir-tahun','Pasokan pangan nasional terpantau aman sehingga harga sejumlah komoditas utama di pasar tradisional tetap terjaga.','Kementerian terkait melaporkan bahwa harga bahan kebutuhan pokok di berbagai pasar tradisional terpantau stabil menjelang libur akhir tahun.\n\nKetersediaan stok beras, minyak goreng, gula pasir, dan telur ayam ras dipastikan mencukupi kebutuhan masyarakat hingga awal tahun mendatang.\n\nPemerintah daerah juga terus menggelar operasi pasar murah untuk menjaga daya beli masyarakat tetap kuat.','posts/harga-kebutuhan-pokok-stabil-menjelang-akhir-tahun.png',1,1,'2026-12-01 12:25:10','2026-12-01 12:55:10','2026-12-01 12:55:10'),(4,4,1,'Tim Muda Daerah Juarai Turnamen Sepak Bola Antarprovinsi','tim-muda-daerah-juarai-turnamen-sepak-bola-antarprovinsi','Tim Muda Daerah Juarai Turnamen Sepak Bola Antarprovinsi. Simak informasi selengkapnya di sini.','Skuad sepak bola usia muda berhasil keluar sebagai juara pertama pada Turnamen Sepak Bola Antarprovinsi setelah menang tipis 2-1 di laga final.\n\nPertandingan berlangsung ketat sejak menit awal dengan jual beli serangan dari kedua kesebelasan.\n\nGol penentu kemenangan tercipta pada menit ke-82 lewat skema serangan balik cepat yang disambut sepakan keras ke pojok gawang.','posts/tim-muda-daerah-juarai-turnamen-sepak-bola-antarprovinsi.png',1,1,'2026-12-01 12:10:10','2026-12-01 12:55:10','2026-12-01 12:55:10'),(5,3,1,'UMKM Digital Tumbuh Pesat, Transaksi Daring Naik Dua Kali Lipat','umkm-digital-tumbuh-pesat-transaksi-daring-naik-dua-kali-lipat','Pelaku usaha mikro, kecil, dan menengah semakin aktif memanfaatkan platform digital untuk menjangkau pasar yang lebih luas.','Perkembangan ekosistem digital mendorong pertumbuhan signifikan bagi pelaku UMKM di berbagai daerah sepanjang tahun ini.\n\nData terbaru mencatat peningkatan transaksi daring hingga dua kali lipat dibandingkan periode yang sama tahun sebelumnya.\n\nPelatihan pemasaran digital dan kemudahan pembayaran QRIS menjadi faktor pendorong utama transformasi UMKM lokal.','posts/umkm-digital-tumbuh-pesat-transaksi-daring-naik-dua-kali-lipat.png',0,1,'2026-12-01 11:55:10','2026-12-01 12:55:10','2026-12-01 12:55:10'),(6,5,1,'Konser Musik Amal Galang Dana untuk Pendidikan Anak','konser-musik-amal-galang-dana-untuk-pendidikan-anak','Ribuan penonton memadati gedung pertunjukan dalam konser musik amal bertajuk Nada untuk Masa Depan.','Sejumlah musisi tanah air tampil bersama dalam konser musik amal guna menggalang dana bagi program beasiswa pendidikan anak di wilayah terpencil.\n\nAcara yang berlangsung meriah ini berhasil mengumpulkan donasi lebih dari lima ratus juta rupiah dari penjualan tiket dan sumbangan penonton.\n\nSeluruh dana yang terkumpul akan disalurkan untuk pembangunan perpustakaan mini dan pengadaan perlengkapan sekolah.','posts/konser-musik-amal-galang-dana-untuk-pendidikan-anak.png',0,1,'2026-12-01 11:25:10','2026-12-01 12:55:10','2026-12-01 12:55:10'),(7,1,1,'Festival Budaya Nusantara Ramaikan Akhir Pekan di Ibu Kota','festival-budaya-nusantara-ramaikan-akhir-pekan-di-ibu-kota','Festival Budaya Nusantara Ramaikan Akhir Pekan di Ibu Kota. Simak informasi selengkapnya di sini.','Ragam kesenian tradisional dari berbagai provinsi tampil memukau dalam gelaran Festival Budaya Nusantara yang berlangsung selama tiga hari di pusat kota.\n\nPengunjung dapat menyaksikan parade busana adat, pertunjukan tari daerah, hingga pameran kuliner khas Nusantara.\n\nPenyelenggara berharap kegiatan tahunan ini mampu menumbuhkan kecintaan generasi muda terhadap warisan budaya bangsa.','posts/festival-budaya-nusantara-ramaikan-akhir-pekan-di-ibu-kota.png',1,1,'2026-12-01 10:55:10','2026-12-01 12:55:10','2026-12-01 12:55:10'),(8,1,1,'Wisata Pegunungan Jadi Pilihan Favorit Libur Panjang Akhir Tahun','wisata-pegunungan-jadi-pilihan-favorit-libur-panjang-akhir-tahun','Wisata Pegunungan Jadi Pilihan Favorit Libur Panjang Akhir Tahun dengan udara sejuk dan pemandangan alam asri.','Destinasi wisata kawasan pegunungan mencatat lonjakan kunjungan wisatawan sejak awal pekan menjelang masa libur panjang akhir tahun.\n\nUdara yang sejuk serta panorama alam yang hijau menjadi daya tarik utama bagi wisatawan keluarga maupun komunitas pendaki.\n\nPengelola kawasan wisata mengimbau pengunjung untuk selalu menjaga kebersihan lingkungan dan mematuhi rambu keselamatan.','posts/wisata-pegunungan-jadi-pilihan-favorit-libur-panjang-akhir-tahun.png',0,1,'2026-12-01 10:25:10','2026-12-01 12:55:10','2026-12-01 12:55:10'),(9,2,1,'Kampus Terapkan Sistem Pembelajaran Digital Terintegrasi','kampus-terapkan-sistem-pembelajaran-digital-terintegrasi','Sistem manajemen pembelajaran baru memudahkan mahasiswa mengakses materi kuliah, tugas, dan forum diskusi secara daring.','Perguruan tinggi mulai mengadopsi sistem pembelajaran digital terintegrasi guna mendukung metode belajar hybrid di lingkungan akademik.\n\nMelalui satu portal terpadu, dosen dan mahasiswa dapat berbagi materi ajar, melakukan evaluasi kuis, serta memantau progres studi secara real-time.\n\nLangkah ini diharapkan meningkatkan efisiensi proses perkuliahan sekaligus menyiapkan lulusan yang adaptif terhadap teknologi.','posts/kampus-terapkan-sistem-pembelajaran-digital-terintegrasi.png',0,1,'2026-12-01 09:55:10','2026-12-01 12:55:10','2026-12-01 12:55:10'),(10,5,1,'Film Dokumenter Karya Sineas Muda Raih Penghargaan Internasional','film-dokumenter-karya-sineas-muda-raih-penghargaan-internasional','Film dokumenter tentang pelestarian laut karya sineas muda Indonesia sukses mencuri perhatian juri festival film Asia.','Sebuah film dokumenter pendek garapan komunitas sineas muda berhasil meraih penghargaan Film Dokumenter Terbaik dalam ajang festival film tingkat Asia.\n\nKarya tersebut mengangkat kisah keseharian masyarakat pesisir yang berjuang menjaga kelestarian terumbu karang di daerahnya.\n\nSutradara berharap prestasi ini memotivasi pembuat film muda lainnya untuk terus berkarya dengan mengangkat isu-isu lokal yang inspiratif.','posts/film-dokumenter-karya-sineas-muda-raih-penghargaan-internasional.png',0,1,'2026-12-01 09:25:10','2026-12-01 12:55:10','2026-12-01 12:55:10');
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_has_permissions`
--

DROP TABLE IF EXISTS `role_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_has_permissions`
--

LOCK TABLES `role_has_permissions` WRITE;
/*!40000 ALTER TABLE `role_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin','web','2026-12-01 11:39:18','2026-12-01 11:39:18');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('btPMp0QDTEZiV5KG1Ba2ZErLv7pv4WLNtcnLkArz',NULL,'127.0.0.1','Symfony','YTozOntzOjY6Il90b2tlbiI7czo0MDoic1ZPdWFDbEhQdFhDODNSZ2VvYnRTN0lhSFhzdFlaS1NGVndNb1ZsWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTY6Imh0dHA6Ly9sb2NhbGhvc3QiO3M6NToicm91dGUiO3M6NDoiaG9tZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1796133361),('TyDZHE8wBfmVN8nGoGUGqswoKQIhckrz2FEdyW9p',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiU09xUktQZ2xoSGpWNWg1WktETVNXWVpGQ3B1SFFhSVFMOWpnSGJIbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Nzk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9iZXJpdGEvaGFyZ2Eta2VidXR1aGFuLXBva29rLXN0YWJpbC1tZW5qZWxhbmctYWtoaXItdGFodW4iO3M6NToicm91dGUiO3M6OToibmV3cy5zaG93Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1796133429);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `two_factor_secret` text COLLATE utf8mb4_unicode_ci,
  `two_factor_recovery_codes` text COLLATE utf8mb4_unicode_ci,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Administrator','admin@blog.test',NULL,'$2y$12$nhSTaIBjwnJeF95x1NQLnOAHy5eiLl9t3ebH0fteCGYKVTQr1R.CK',NULL,NULL,NULL,NULL,'2026-12-01 11:39:19','2026-12-01 11:39:19'),(2,'User Biasa','user@blog.test',NULL,'$2y$12$2q3LQcMhX1uh/DbLE0LXb.VdOunyohbsLyGwsU0oSMPTmm32Begiu',NULL,NULL,NULL,NULL,'2026-12-01 11:39:19','2026-12-01 11:39:19');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 22:16:41
