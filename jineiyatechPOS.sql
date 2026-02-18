-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost:3306
-- Généré le : mer. 18 fév. 2026 à 21:04
-- Version du serveur : 8.0.45-0ubuntu0.24.04.1
-- Version de PHP : 8.2.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `jineiyatechPOS`
--

-- --------------------------------------------------------

--
-- Structure de la table `abonements`
--

CREATE TABLE `abonements` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `duration` int NOT NULL COMMENT 'Duration in months',
  `price` decimal(10,2) NOT NULL COMMENT 'Price of the abonement',
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active' COMMENT 'Status of the abonement',
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Description of the abonement',
  `start_date` timestamp NULL DEFAULT NULL COMMENT 'Start date of the abonement',
  `end_date` timestamp NULL DEFAULT NULL COMMENT 'End date of the abonement',
  `is_active` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'Indicates if the abonement is currently active',
  `paiement_method` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Payment method used for the abonement',
  `transaction_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Transaction ID for the payment',
  `receipt` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Receipt of the payment',
  `paiement_status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending' COMMENT 'Payment status of the abonement',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `abonements`
--

INSERT INTO `abonements` (`id`, `tenant_id`, `duration`, `price`, `status`, `description`, `start_date`, `end_date`, `is_active`, `paiement_method`, `transaction_id`, `receipt`, `paiement_status`, `created_at`, `updated_at`) VALUES
(1, 1, 12, 1500.00, 'active', 'Premier abonement de MAMOU HIGHER INSTITUTE OF TECHNOLOGY', '2025-07-19 00:00:00', '2026-07-19 00:00:00', 1, NULL, NULL, NULL, 'pending', '2025-07-19 13:16:19', '2025-07-19 13:16:19'),
(2, 2, 12, 1500.00, 'active', 'Premier abonement de DIINA TRADING', '2025-07-19 00:00:00', '2026-07-19 00:00:00', 1, NULL, NULL, NULL, 'pending', '2025-07-19 14:22:06', '2025-07-19 14:22:06'),
(3, 3, 3, 420.00, 'active', 'Premier abonement de Konah Yiwu Trading Co,. Ltd', '2025-07-20 00:00:00', '2025-10-20 00:00:00', 1, NULL, NULL, NULL, 'pending', '2025-07-20 14:24:58', '2025-07-20 14:24:58'),
(4, 4, 12, 1500.00, 'active', 'Premier abonement de YIWU YIBEI TRADING CO., LTD', '2025-07-26 00:00:00', '2026-07-26 00:00:00', 1, NULL, NULL, NULL, 'pending', '2025-07-26 08:08:34', '2025-07-26 08:08:34'),
(5, 5, 12, 1500.00, 'active', 'Premier abonement de PTC GROUP', '2025-08-18 00:00:00', '2026-08-18 00:00:00', 1, NULL, NULL, NULL, 'pending', '2025-08-18 13:34:09', '2025-08-18 13:34:09'),
(6, 6, 1, 150.00, 'active', 'Premier abonement de ALL TOUR COMPANY', '2025-08-21 00:00:00', '2025-09-21 00:00:00', 1, NULL, NULL, NULL, 'pending', '2025-08-21 06:22:08', '2025-08-21 06:22:08'),
(7, 7, 1, 150.00, 'active', 'Premier abonement de Nankina Sourcing Agent', '2025-09-09 00:00:00', '2025-10-09 00:00:00', 1, NULL, NULL, NULL, 'pending', '2025-09-09 12:30:49', '2025-09-09 12:30:49'),
(8, 8, 1, 150.00, 'active', 'Premier abonement de ALBISS GROUP', '2025-11-06 00:00:00', '2025-12-06 00:00:00', 1, NULL, NULL, NULL, 'pending', '2025-11-06 06:26:57', '2025-11-06 06:26:57'),
(9, 9, 1, 150.00, 'active', 'Premier abonement de IBRA MARIAM SHOP', '2025-11-15 00:00:00', '2025-12-15 00:00:00', 1, NULL, NULL, NULL, 'pending', '2025-11-15 15:55:33', '2025-11-15 15:55:33'),
(10, 10, 12, 1500.00, 'active', 'Premier abonement de MMJ SHOP', '2025-12-17 00:00:00', '2026-12-17 00:00:00', 1, NULL, NULL, NULL, 'pending', '2025-12-17 05:50:32', '2025-12-17 05:50:32');

-- --------------------------------------------------------

--
-- Structure de la table `achats`
--

CREATE TABLE `achats` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `identifier` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `total_ctns` int NOT NULL DEFAULT '0',
  `total_pcs` int NOT NULL DEFAULT '0',
  `total_amount` decimal(20,2) NOT NULL DEFAULT '0.00',
  `shippment` decimal(20,2) NOT NULL DEFAULT '0.00',
  `grand_total` decimal(20,2) NOT NULL DEFAULT '0.00',
  `date_achat` date NOT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'commanded',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `total_cbm` double NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `achats`
--

INSERT INTO `achats` (`id`, `tenant_id`, `identifier`, `store_id`, `total_ctns`, `total_pcs`, `total_amount`, `shippment`, `grand_total`, `date_achat`, `status`, `created_at`, `updated_at`, `total_cbm`) VALUES
(4, 3, 'ACHAT2025070001', 1, 2, 8, 1806888.00, 0.00, 1806888.00, '2025-07-26', 'commanded', '2025-07-26 11:37:04', '2025-07-26 11:37:04', 0),
(5, 5, 'ACHAT2025080001', 3, 10, 120, 200000.00, 0.00, 200000.00, '2025-08-18', 'commanded', '2025-08-18 13:54:37', '2025-08-18 14:34:27', 0),
(33, 2, 'ACHAT2025100001', 9, 20, 5760, 10070.00, 2800000.00, 2810070.00, '2025-06-06', 'commanded', '2025-10-05 13:42:01', '2025-10-05 13:42:53', 1),
(36, 5, 'ACHAT2025100002', 3, 5, 26, 413600.00, 0.00, 413600.00, '2025-10-10', 'commanded', '2025-10-10 10:50:32', '2025-10-10 10:50:32', 1),
(37, 5, 'ACHAT2025100003', 3, 10, 40, 2859840.00, 190000000.00, 192859840.00, '2025-10-10', 'commanded', '2025-10-10 11:13:48', '2025-10-10 11:13:48', 1.35),
(38, 5, 'ACHAT2025100004', 3, 15, 60, 4289760.00, 190000000.00, 194289760.00, '2025-10-10', 'commanded', '2025-10-10 11:22:43', '2025-10-10 11:22:43', 78),
(39, 4, 'ACHAT2025100001', 2, 30, 4500, 337500000.00, 20000000.00, 357500000.00, '2025-10-18', 'commanded', '2025-10-18 13:42:24', '2025-10-18 13:42:24', 20),
(41, 4, 'ACHAT2025100002', 2, 20, 2000, 200000000.00, 50000000.00, 250000000.00, '2025-10-18', 'commanded', '2025-10-18 14:11:36', '2025-10-27 15:24:56', 20),
(42, 4, 'ACHAT2025100003', 2, 5, 500, 50000000.00, 50000000.00, 100000000.00, '2025-10-18', 'commanded', '2025-10-18 14:31:25', '2025-10-27 15:25:20', 2),
(43, 4, 'ACHAT2025100004', 2, 50, 5000, 232500000.00, 20000000.00, 252500000.00, '2025-10-19', 'commanded', '2025-10-18 18:06:03', '2025-10-18 18:06:03', 15),
(44, 4, 'ACHAT2025100005', 2, 50, 5000, 232500000.00, 20000000.00, 252500000.00, '2025-10-19', 'commanded', '2025-10-18 18:08:20', '2025-10-18 18:08:20', 15),
(45, 4, 'ACHAT2025100006', 2, 50, 5000, 232500000.00, 20000000.00, 252500000.00, '2025-10-19', 'commanded', '2025-10-18 18:10:20', '2025-10-18 18:10:20', 15),
(46, 4, 'ACHAT2025100007', 2, 5, 500, 31500000.00, 0.00, 31500000.00, '2025-10-24', 'commanded', '2025-10-23 17:20:46', '2025-10-23 17:20:46', 0.01),
(48, 4, 'ACHAT2025110008', 2, 50, 5000, 232500000.00, 1500000.00, 234000000.00, '2025-11-01', 'commanded', '2025-11-01 08:01:09', '2025-11-01 08:01:09', 30),
(52, 4, 'ACHAT2025110009', 2, 30, 2240, 127400000.00, 25000000.00, 152400000.00, '2025-11-05', 'commanded', '2025-11-05 15:14:51', '2025-11-05 15:14:51', 9),
(53, 4, 'ACHAT2025110010', 2, 30, 2240, 127400000.00, 25000000.00, 152400000.00, '2025-11-05', 'commanded', '2025-11-05 15:15:08', '2025-11-05 15:15:08', 9),
(54, 4, 'ACHAT2025110011', 2, 30, 2240, 127400000.00, 25000000.00, 152400000.00, '2025-11-05', 'commanded', '2025-11-05 15:15:21', '2025-11-05 15:15:21', 9),
(55, 4, 'ACHAT2025110012', 2, 30, 2240, 127400000.00, 25000000.00, 152400000.00, '2025-11-05', 'commanded', '2025-11-05 15:15:51', '2025-11-05 15:15:51', 9),
(56, 4, 'ACHAT2025110013', 2, 30, 2240, 127400000.00, 25000000.00, 152400000.00, '2025-11-05', 'commanded', '2025-11-05 15:16:04', '2025-11-05 15:16:04', 9),
(57, 6, 'ACHAT2025110001', 8, 7, 2499, 48980400.00, 4500000.00, 53480400.00, '2025-10-13', 'commanded', '2025-11-13 06:48:17', '2025-11-13 06:48:17', 1.518),
(58, 6, 'ACHAT2025110002', 8, 8, 2752, 50086400.00, 4500000.00, 54586400.00, '2025-10-13', 'commanded', '2025-11-13 07:05:47', '2025-11-13 07:05:47', 1.518),
(61, 4, 'ACHAT2025110014', 2, 5, 500, 24675.00, 0.00, 24675.00, '2025-11-13', 'commanded', '2025-11-13 11:20:40', '2025-11-13 11:20:40', 0.001),
(62, 6, 'ACHAT2025110003', 8, 1, 340, 23324000.00, 2000000.00, 25324000.00, '2025-10-20', 'commanded', '2025-11-13 13:27:24', '2025-11-13 13:27:24', 0.65),
(63, 6, 'ACHAT2025110004', 8, 1, 570, 26334000.00, 2300000.00, 28634000.00, '2025-10-20', 'commanded', '2025-11-13 13:29:38', '2025-11-13 13:29:38', 0.65),
(64, 6, 'ACHAT2025110005', 8, 1, 2000, 35000000.00, 4200000.00, 39200000.00, '2025-10-25', 'commanded', '2025-11-13 15:15:07', '2025-11-13 15:15:07', 1.3),
(65, 4, 'ACHAT2025110015', 2, 100, 50000, 2325000000.00, 1500000.00, 2326500000.00, '2025-11-15', 'commanded', '2025-11-14 16:58:23', '2025-11-14 16:58:23', 20),
(66, 4, 'ACHAT2025110016', 2, 100, 50000, 2325000000.00, 1500000.00, 2326500000.00, '2025-11-15', 'commanded', '2025-11-14 16:58:36', '2025-11-14 16:58:36', 20),
(67, 4, 'ACHAT2025110017', 2, 100, 50000, 2325000000.00, 1500000.00, 2326500000.00, '2025-11-15', 'commanded', '2025-11-14 16:58:51', '2025-11-14 16:58:51', 20),
(68, 4, 'ACHAT2025110018', 2, 100, 50000, 2325000000.00, 1500000.00, 2326500000.00, '2025-11-15', 'commanded', '2025-11-14 16:59:17', '2025-11-14 16:59:17', 20),
(69, 4, 'ACHAT2025110019', 2, 100, 50000, 2325000000.00, 1500000.00, 2326500000.00, '2025-11-15', 'commanded', '2025-11-14 16:59:34', '2025-11-14 16:59:34', 20),
(70, 4, 'ACHAT2025110020', 2, 100, 50000, 2325000000.00, 1500000.00, 2326500000.00, '2025-11-15', 'commanded', '2025-11-14 17:00:37', '2025-11-14 17:00:37', 20),
(71, 4, 'ACHAT2025110071', 2, 100, 50000, 2500000000.00, 20000000.00, 2520000000.00, '2025-11-15', 'commanded', '2025-11-14 17:02:21', '2025-11-14 17:02:21', 12),
(72, 4, 'ACHAT2025110072', 2, 5, 5, 35.00, 0.00, 35.00, '2025-11-15', 'commanded', '2025-11-15 13:21:19', '2025-11-15 13:21:19', 0.001),
(73, 4, 'ACHAT2025110073', 10, 24, 2400, 280800000.00, 2000000.00, 282800000.00, '2025-11-15', 'commanded', '2025-11-15 13:26:10', '2025-11-15 13:26:10', 1),
(74, 4, 'ACHAT2025110074', 10, 10, 2000, 139500000.00, 2000000.00, 141500000.00, '2025-11-17', 'commanded', '2025-11-17 13:47:54', '2025-11-17 13:47:54', 2),
(75, 4, 'ACHAT2025110075', 10, 5, 100, 2300000.00, 0.00, 2300000.00, '2025-11-17', 'commanded', '2025-11-17 13:48:47', '2025-11-17 13:48:47', 0.001),
(76, 4, 'ACHAT2025110076', 2, 10, 1000, 25000000.00, 200000.00, 25200000.00, '2025-11-18', 'commanded', '2025-11-17 18:20:53', '2025-11-17 18:20:53', 1),
(78, 10, 'ACHAT2025120001', 12, 260, 260, 291200000.00, 200000000.00, 491200000.00, '2025-12-17', 'commanded', '2025-12-17 06:09:37', '2025-12-17 06:09:37', 68),
(79, 6, 'ACHAT2026020078', 8, 1, 300, 8400000.00, 700000.00, 9100000.00, '2025-10-16', 'commanded', '2026-02-16 07:16:33', '2026-02-16 07:16:33', 0.2),
(80, 6, 'ACHAT2026020080', 8, 1, 680, 24752000.00, 2550000.00, 27302000.00, '2025-11-01', 'commanded', '2026-02-16 08:13:51', '2026-02-16 08:13:51', 0.75),
(81, 6, 'ACHAT2026020081', 8, 1, 200, 5320000.00, 450000.00, 5770000.00, '2025-10-16', 'commanded', '2026-02-16 08:30:31', '2026-02-16 08:30:31', 0.195);

-- --------------------------------------------------------

--
-- Structure de la table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `categories`
--

INSERT INTO `categories` (`id`, `tenant_id`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 3, 'B36-SS', 'SYSTÈME SOLAIRE', '2025-07-20 14:43:05', '2025-07-22 13:22:15'),
(2, 3, 'B36-E', 'ÉQUIPEMENT ÉLECTRICITÉ', '2025-07-22 13:22:59', '2025-07-22 13:22:59'),
(3, 3, 'B36-EM', 'ÉLECTROMÉNAGER', '2025-07-22 13:24:16', '2025-07-22 13:24:16'),
(4, 4, 'Ecouteur', 'Ecouteur pour telephone', '2025-07-26 08:15:03', '2025-07-26 08:15:03'),
(5, 4, 'Chargeur', 'Chargeur telephone', '2025-07-26 08:15:22', '2025-07-26 08:15:22'),
(6, 4, 'Glass21D', 'Glass pour telephone', '2025-07-27 22:43:39', '2025-07-27 22:43:39'),
(7, 4, 'Glass 18D', 'Glass pour telephone', '2025-07-27 22:44:33', '2025-07-27 22:44:33'),
(8, 4, 'NB speaker 40', 'Radio connecté', '2025-07-27 22:46:41', '2025-07-27 22:46:41'),
(9, 4, 'NB speaker 55', 'Radio connecté', '2025-07-27 22:47:38', '2025-07-27 22:47:38'),
(10, 4, 'NB speaker 60', 'Radio connecté', '2025-07-27 22:48:32', '2025-07-27 22:48:32'),
(11, 4, 'NB speaker 30', 'Radio connecté', '2025-07-27 22:50:27', '2025-07-27 22:50:27'),
(12, 4, 'Casque bluetooth', 'Bluetooth', '2025-07-27 22:51:18', '2025-07-27 22:51:18'),
(13, 4, 'I pode', 'Bluetooth', '2025-07-27 22:52:15', '2025-07-27 22:52:15'),
(14, 4, 'Chargeur 5G', 'Chargeur pour telephone', '2025-07-27 22:53:34', '2025-07-27 22:53:34'),
(15, 4, 'Chargeur SD', 'Chargeur pour telephone', '2025-07-27 22:54:22', '2025-07-27 22:54:22'),
(16, 4, 'T-shirt', 'Accessoires homme', '2025-07-27 22:57:33', '2025-07-27 22:57:33'),
(17, 4, 'Câble original', 'Câble pour charger téléphone', '2025-07-28 18:27:57', '2025-07-28 18:27:57'),
(18, 4, 'Pantalon Dioguine', 'Accessoires homme', '2025-07-28 18:29:02', '2025-07-28 18:29:02'),
(19, 4, 'Débardeur', 'Accessoires pour homme', '2025-07-28 18:29:42', '2025-07-28 18:29:42'),
(20, 4, 'Berlington', 'Accessoire homme', '2025-07-28 18:30:47', '2025-07-28 18:30:47'),
(21, 4, 'Ceinture 7.5', 'Accessoires homme', '2025-07-28 18:31:47', '2025-07-28 18:31:47'),
(22, 4, 'Ceinture 10', 'Accessoires homme', '2025-07-28 18:32:19', '2025-07-28 18:32:19'),
(23, 4, 'Ceinture 15', 'Accessoires homme', '2025-07-28 18:32:42', '2025-07-28 18:32:42'),
(24, 4, 'Fétiche zamaïka', 'Accessoires homme', '2025-07-28 18:33:51', '2025-07-28 18:33:51'),
(25, 4, 'Fétiche carreaux', 'Accessoires homme', '2025-07-28 18:34:13', '2025-07-28 18:34:13'),
(26, 4, 'Fétiche original', 'Accessoires homme', '2025-07-28 18:34:32', '2025-07-28 18:34:32'),
(27, 4, 'Fétiche enfant', 'Accessoires homme', '2025-07-28 18:35:13', '2025-07-28 18:35:13'),
(28, 4, 'Ceinture enfant', 'Accessoires homme', '2025-07-28 18:35:34', '2025-07-28 18:35:34'),
(29, 4, 'Culotte indice', 'Accessoires homme', '2025-07-28 18:36:17', '2025-07-28 18:36:17'),
(30, 4, 'Glass fumée', 'Glass pour telephone', '2025-07-28 18:36:53', '2025-07-28 18:36:53'),
(31, 4, 'Glasse \"S\"', 'Glasse pour telephone', '2025-07-28 18:37:37', '2025-07-28 18:37:37'),
(32, 4, 'Fashion case', 'Pochette pour telephone', '2025-07-28 18:40:14', '2025-07-28 18:40:14'),
(33, 4, 'Chargeur Gerlax', 'Chargeur pour telephone', '2025-07-28 18:58:58', '2025-07-28 18:58:58'),
(34, 5, 'amp1', '7w', '2025-08-18 13:43:39', '2025-08-18 13:43:39'),
(35, 6, 'MAILLOT', 'ORIGINAL', '2025-08-21 06:30:35', '2025-10-22 08:01:08'),
(40, 2, 'RÉCHAUD', 'Réchaud 2 bras', '2025-09-01 12:08:56', '2025-09-01 12:27:52'),
(41, 2, 'VERRE', 'VERRE A BOIRE', '2025-09-01 12:25:49', '2025-09-01 12:25:49'),
(43, 2, 'TASSE', 'TASSE A CAFÉ', '2025-10-05 12:19:04', '2025-10-05 12:19:04'),
(44, 2, 'SURVOLTEUR', 'SURVOLTEUR YAKI', '2025-10-05 12:20:18', '2025-10-05 12:20:18'),
(45, 2, 'CUILLÈRE', 'CUILLÈRE', '2025-10-05 12:20:47', '2025-10-05 12:20:47'),
(46, 2, 'SUCRIÈRE', 'SUCRIÈRE', '2025-10-05 12:21:12', '2025-10-05 12:21:12'),
(47, 2, 'ÉTAGÈRE', 'ÉTAGÈRE', '2025-10-05 12:21:42', '2025-10-05 12:21:42'),
(48, 2, 'OVAL', 'OVAL', '2025-10-05 12:21:56', '2025-10-05 12:21:56'),
(49, 2, 'BARADA', 'BARADA', '2025-10-05 12:22:11', '2025-10-05 12:22:11'),
(50, 2, 'MICRO', 'MICRO', '2025-10-05 12:22:37', '2025-10-05 12:22:37'),
(51, 2, 'GRILLAGE', 'GRILLAGE', '2025-10-05 12:23:03', '2025-10-05 12:23:03'),
(52, 2, 'FER A REPASSER', 'FER A REPASSER', '2025-10-05 12:23:26', '2025-10-05 12:23:26'),
(53, 2, 'CASSEROLE', 'CASSEROLE', '2025-10-05 12:23:40', '2025-10-05 12:23:40'),
(54, 2, 'CAFETIÈRE', 'CAFETIÈRE', '2025-10-05 12:23:58', '2025-10-05 12:23:58'),
(55, 2, 'MACHINE HACHOIR', 'MACHINE HACHOIR', '2025-10-05 12:24:30', '2025-10-05 12:24:30'),
(56, 2, 'RICE COOKER', 'RICE COOKER', '2025-10-05 12:24:46', '2025-10-05 12:24:46'),
(57, 2, 'MARMITE SAUCE', 'MARMITE SAUCE', '2025-10-05 12:25:04', '2025-10-05 12:25:04'),
(58, 5, 'ÉLECTROMÉNAGER', 'Marmite', '2025-10-10 11:03:24', '2025-10-10 11:03:24'),
(60, 6, 'HABIT', 'JEANS', '2025-10-22 08:03:54', '2025-10-22 08:03:54'),
(61, 6, 'HABIT 2', 'SOUS VETEMENT 1', '2025-10-22 09:12:22', '2025-10-22 09:12:22'),
(62, 6, 'HABIT 3', 'SOUS VETMENT 2', '2025-10-22 09:20:19', '2025-10-22 09:20:19'),
(63, 6, 'CASQUETTE 1', 'FERMER', '2025-10-22 09:26:09', '2025-10-22 09:26:09'),
(64, 6, 'HABIT T-SHIRT', 'DESSINS', '2025-10-22 09:39:04', '2025-10-22 09:39:04'),
(65, 6, 'HABIT fermeture', 'FERMETURE EN BAS', '2025-10-22 09:52:33', '2025-10-22 09:52:33'),
(66, 6, 'T SHIRT 1', 'BRILANT', '2025-10-22 09:54:13', '2025-10-22 09:54:13'),
(67, 6, 'T SHIRT 2', 'DE COULEUR', '2025-10-22 09:54:57', '2025-10-22 09:54:57'),
(68, 6, 'T SHIRT 3', 'DECHIRE', '2025-10-22 09:59:27', '2025-10-22 09:59:27'),
(69, 6, 'COMPLET', 'T SHIRT ET CULOTTE', '2025-10-22 10:00:50', '2025-10-22 10:00:50'),
(70, 6, 'T SHIRT 4', 'SIMPLE 1', '2025-10-22 10:01:33', '2025-10-22 10:01:33'),
(71, 6, 'CULOTTE', 'DOGINE', '2025-10-22 10:02:51', '2025-10-22 10:02:51'),
(72, 6, 'PENTALON', 'JEANS', '2025-10-22 10:03:14', '2025-10-22 10:03:14'),
(73, 6, 'THIRST', 'COMME DEBARDEUR', '2025-10-22 10:04:56', '2025-10-22 10:04:56'),
(74, 4, 'matela', 'track the container contents', '2025-10-23 17:17:19', '2025-10-23 17:17:19'),
(75, 6, 'Képi', 'Casquette 1', '2025-11-13 06:33:32', '2025-11-13 06:33:32'),
(76, 6, 'Casquette 2', 'képi', '2025-11-13 07:01:05', '2025-11-13 07:01:05'),
(77, 6, 'Lacost', 'T-Lacoste', '2025-11-13 15:08:37', '2025-11-13 15:08:37'),
(78, 6, 'Habit t-sh', 'T-shirt Jolie', '2025-11-22 08:58:40', '2025-11-22 08:58:40'),
(79, 10, '9000TBU', 'Climatiseur 9000TBU', '2025-12-17 06:01:05', '2025-12-17 06:01:05'),
(80, 10, '12000TBU', 'Climatiseur 12000TBU', '2025-12-17 06:01:24', '2025-12-17 06:01:24');

-- --------------------------------------------------------

--
-- Structure de la table `category_products`
--

CREATE TABLE `category_products` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `category_products`
--

INSERT INTO `category_products` (`id`, `tenant_id`, `product_id`, `category_id`, `created_at`, `updated_at`) VALUES
(1, 3, 1, 1, NULL, NULL),
(2, 3, 2, 1, '2025-07-20 14:52:49', '2025-07-20 14:52:49'),
(3, 3, 3, 1, NULL, NULL),
(4, 3, 7, 2, NULL, NULL),
(5, 3, 8, 2, NULL, NULL),
(6, 3, 9, 2, NULL, NULL),
(7, 3, 10, 2, NULL, NULL),
(8, 3, 11, 2, NULL, NULL),
(9, 3, 12, 2, NULL, NULL),
(10, 3, 13, 2, NULL, NULL),
(11, 3, 14, 2, NULL, NULL),
(12, 3, 15, 2, NULL, NULL),
(13, 3, 16, 2, NULL, NULL),
(14, 3, 17, 2, NULL, NULL),
(15, 3, 18, 2, NULL, NULL),
(16, 3, 19, 2, NULL, NULL),
(17, 3, 20, 2, NULL, NULL),
(18, 3, 21, 2, NULL, NULL),
(19, 3, 22, 2, NULL, NULL),
(20, 3, 23, 2, NULL, NULL),
(21, 3, 24, 2, NULL, NULL),
(22, 3, 25, 2, NULL, NULL),
(23, 3, 26, 2, NULL, NULL),
(24, 3, 27, 2, NULL, NULL),
(25, 3, 30, 3, NULL, NULL),
(26, 3, 31, 2, NULL, NULL),
(27, 3, 32, 2, NULL, NULL),
(28, 3, 33, 2, NULL, NULL),
(29, 3, 34, 2, NULL, NULL),
(30, 3, 35, 2, NULL, NULL),
(31, 3, 36, 2, NULL, NULL),
(32, 3, 37, 2, NULL, NULL),
(33, 3, 38, 2, NULL, NULL),
(35, 3, 40, 2, NULL, NULL),
(36, 3, 41, 3, NULL, NULL),
(37, 3, 42, 2, NULL, NULL),
(38, 3, 43, 3, NULL, NULL),
(39, 3, 44, 2, NULL, NULL),
(40, 3, 45, 3, NULL, NULL),
(41, 3, 46, 2, NULL, NULL),
(42, 3, 47, 2, NULL, NULL),
(43, 3, 50, 3, NULL, NULL),
(44, 3, 53, 2, NULL, NULL),
(45, 3, 54, 2, NULL, NULL),
(46, 3, 55, 2, NULL, NULL),
(47, 3, 56, 2, NULL, NULL),
(48, 3, 57, 3, NULL, NULL),
(49, 3, 58, 2, NULL, NULL),
(50, 3, 59, 2, NULL, NULL),
(51, 3, 60, 3, NULL, NULL),
(52, 3, 61, 2, NULL, NULL),
(53, 3, 62, 3, NULL, NULL),
(54, 3, 63, 2, NULL, NULL),
(55, 3, 64, 2, NULL, NULL),
(56, 3, 65, 2, NULL, NULL),
(57, 3, 66, 3, NULL, NULL),
(58, 3, 67, 2, NULL, NULL),
(59, 3, 68, 2, NULL, NULL),
(60, 3, 69, 3, NULL, NULL),
(61, 3, 70, 2, NULL, NULL),
(62, 3, 71, 3, NULL, NULL),
(63, 3, 72, 2, NULL, NULL),
(64, 3, 73, 3, NULL, NULL),
(65, 3, 74, 2, NULL, NULL),
(66, 3, 75, 2, NULL, NULL),
(67, 3, 76, 3, NULL, NULL),
(68, 3, 77, 2, NULL, NULL),
(69, 3, 78, 3, NULL, NULL),
(70, 3, 79, 3, NULL, NULL),
(71, 3, 80, 3, NULL, NULL),
(72, 3, 81, 3, NULL, NULL),
(73, 3, 82, 2, NULL, NULL),
(74, 3, 83, 2, NULL, NULL),
(75, 3, 84, 3, NULL, NULL),
(76, 3, 85, 3, NULL, NULL),
(77, 3, 88, 2, NULL, NULL),
(78, 3, 89, 3, NULL, NULL),
(79, 3, 90, 3, NULL, NULL),
(80, 3, 91, 2, NULL, NULL),
(81, 3, 92, 2, NULL, NULL),
(82, 3, 93, 3, NULL, NULL),
(83, 3, 94, 3, NULL, NULL),
(84, 3, 95, 2, NULL, NULL),
(85, 3, 96, 3, NULL, NULL),
(86, 3, 97, 2, NULL, NULL),
(87, 3, 98, 2, NULL, NULL),
(88, 3, 99, 3, NULL, NULL),
(89, 3, 100, 3, NULL, NULL),
(90, 3, 101, 2, NULL, NULL),
(91, 3, 102, 2, NULL, NULL),
(92, 3, 103, 2, NULL, NULL),
(93, 3, 104, 3, NULL, NULL),
(94, 3, 105, 2, NULL, NULL),
(95, 3, 106, 2, NULL, NULL),
(96, 3, 107, 2, NULL, NULL),
(97, 3, 108, 3, NULL, NULL),
(98, 3, 109, 2, NULL, NULL),
(99, 3, 110, 3, NULL, NULL),
(100, 3, 111, 3, NULL, NULL),
(101, 3, 113, 3, NULL, NULL),
(102, 3, 114, 2, NULL, NULL),
(103, 3, 115, 3, NULL, NULL),
(104, 3, 116, 2, NULL, NULL),
(105, 3, 117, 3, NULL, NULL),
(106, 3, 118, 2, NULL, NULL),
(107, 3, 119, 3, NULL, NULL),
(108, 3, 120, 3, NULL, NULL),
(109, 3, 121, 2, NULL, NULL),
(110, 3, 122, 3, NULL, NULL),
(111, 3, 123, 3, NULL, NULL),
(112, 3, 125, 2, NULL, NULL),
(113, 3, 128, 2, NULL, NULL),
(114, 3, 129, 2, NULL, NULL),
(115, 3, 130, 2, NULL, NULL),
(116, 3, 131, 2, NULL, NULL),
(117, 3, 132, 2, NULL, NULL),
(118, 3, 133, 2, NULL, NULL),
(119, 3, 134, 3, NULL, NULL),
(120, 3, 135, 2, NULL, NULL),
(121, 3, 136, 2, NULL, NULL),
(122, 3, 137, 2, NULL, NULL),
(123, 3, 138, 2, NULL, NULL),
(124, 3, 139, 2, NULL, NULL),
(125, 3, 140, 3, NULL, NULL),
(126, 3, 141, 2, NULL, NULL),
(127, 3, 142, 2, NULL, NULL),
(128, 3, 143, 2, NULL, NULL),
(129, 3, 144, 2, NULL, NULL),
(130, 3, 145, 2, NULL, NULL),
(131, 3, 146, 2, NULL, NULL),
(132, 3, 147, 2, NULL, NULL),
(133, 3, 148, 2, NULL, NULL),
(134, 3, 149, 3, NULL, NULL),
(135, 3, 150, 3, NULL, NULL),
(136, 3, 151, 3, NULL, NULL),
(137, 3, 152, 3, NULL, NULL),
(138, 3, 153, 3, NULL, NULL),
(139, 3, 154, 3, NULL, NULL),
(140, 3, 155, 3, NULL, NULL),
(141, 3, 156, 3, NULL, NULL),
(142, 3, 157, 3, NULL, NULL),
(143, 3, 158, 3, NULL, NULL),
(144, 3, 159, 3, NULL, NULL),
(145, 3, 160, 3, NULL, NULL),
(146, 3, 161, 3, NULL, NULL),
(147, 3, 162, 3, NULL, NULL),
(148, 3, 163, 3, NULL, NULL),
(149, 3, 164, 3, NULL, NULL),
(150, 3, 165, 3, NULL, NULL),
(151, 3, 166, 3, NULL, NULL),
(152, 3, 167, 3, NULL, NULL),
(154, 3, 169, 1, '2025-07-26 11:37:07', '2025-07-26 11:37:07'),
(155, 5, 170, 34, NULL, NULL),
(156, 5, 171, 34, '2025-08-18 13:54:37', '2025-08-18 13:54:37'),
(162, 2, 180, 40, NULL, NULL),
(163, 2, 181, 41, NULL, NULL),
(170, 4, 188, 12, NULL, NULL),
(172, 2, 190, 41, NULL, NULL),
(173, 2, 191, 41, NULL, NULL),
(174, 2, 192, 41, NULL, NULL),
(175, 2, 193, 41, NULL, NULL),
(176, 2, 194, 41, NULL, NULL),
(177, 2, 196, 41, NULL, NULL),
(178, 2, 197, 41, NULL, NULL),
(179, 2, 198, 44, NULL, NULL),
(180, 2, 199, 45, NULL, NULL),
(181, 2, 200, 45, NULL, NULL),
(182, 2, 201, 43, NULL, NULL),
(183, 2, 202, 46, NULL, NULL),
(184, 2, 203, 46, NULL, NULL),
(185, 2, 204, 46, NULL, NULL),
(186, 2, 205, 43, NULL, NULL),
(187, 2, 206, 43, NULL, NULL),
(188, 2, 207, 43, NULL, NULL),
(189, 2, 208, 47, NULL, NULL),
(190, 2, 209, 47, NULL, NULL),
(191, 2, 210, 47, NULL, NULL),
(192, 2, 210, 48, NULL, NULL),
(193, 5, 211, 58, NULL, NULL),
(194, 4, 213, 4, '2025-10-18 13:45:37', '2025-10-18 13:45:37'),
(195, 4, 214, 4, '2025-10-18 13:45:38', '2025-10-18 13:45:38'),
(196, 4, 215, 4, '2025-10-18 14:31:25', '2025-10-18 14:31:25'),
(197, 4, 216, 15, '2025-10-18 18:10:20', '2025-10-18 18:10:20'),
(199, 6, 218, 60, NULL, NULL),
(200, 6, 219, 35, NULL, NULL),
(202, 6, 224, 61, NULL, NULL),
(203, 6, 226, 62, NULL, NULL),
(204, 6, 227, 63, NULL, NULL),
(205, 6, 228, 65, NULL, NULL),
(207, 6, 230, 66, NULL, NULL),
(208, 6, 231, 67, NULL, NULL),
(209, 6, 232, 73, NULL, NULL),
(210, 6, 233, 68, NULL, NULL),
(211, 6, 234, 72, NULL, NULL),
(212, 4, 235, 20, NULL, NULL),
(213, 4, 236, 20, '2025-10-23 17:20:46', '2025-10-23 17:20:46'),
(214, 6, 237, 76, NULL, NULL),
(215, 6, 238, 77, NULL, NULL),
(216, 4, 239, 28, '2025-11-14 17:02:21', '2025-11-14 17:02:21'),
(217, 4, 240, 12, '2025-11-15 13:26:10', '2025-11-15 13:26:10'),
(218, 4, 241, 24, '2025-11-17 13:47:54', '2025-11-17 13:47:54'),
(219, 4, 242, 23, '2025-11-17 13:47:54', '2025-11-17 13:47:54'),
(220, 4, 243, 21, '2025-11-17 13:48:47', '2025-11-17 13:48:47'),
(221, 4, 244, 19, '2025-11-17 18:20:53', '2025-11-17 18:20:53'),
(222, 4, 245, 16, NULL, NULL),
(223, 10, 246, 79, NULL, NULL),
(224, 10, 247, 80, '2025-12-17 06:09:37', '2025-12-17 06:09:37');

-- --------------------------------------------------------

--
-- Structure de la table `companies`
--

CREATE TABLE `companies` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `about` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `companies`
--

INSERT INTO `companies` (`id`, `tenant_id`, `name`, `address`, `logo`, `about`, `created_at`, `updated_at`) VALUES
(1, 1, 'MAMOU HIGHER INSTITUTE OF TECHNOLOGY', 'kobaya, C/Ratoma Conakry 几内亚 Guinea', NULL, 'Notre company MAMOU HIGHER INSTITUTE OF TECHNOLOGY est la meilleure dans son domaine.', '2025-07-19 13:16:19', '2025-07-19 13:16:19'),
(2, 2, 'MANTA GLOBAL TRADING', 'Kindia quartier nouvelle gare routiere  boutique N: C67', '1752934926.png', 'Notre company DIINA TRADING est la meilleure dans son domaine.', '2025-07-19 14:22:06', '2025-10-05 14:00:41'),
(3, 3, 'Konah Yiwu Trading Co,. Ltd', 'B-39 CENTRE HAFIA MAFANCO, MATAM, CONAKRY, REPUBLIQUE DE GUINEE \r\nTEL: 008615858952336', '1753021498.jpg', 'Notre company Konah Yiwu Trading Co,. Ltd est la meilleure dans son domaine.', '2025-07-20 14:24:58', '2025-07-20 14:24:58'),
(4, 4, 'YIWU YIBEI TRADING CO., LTD', 'kobaya, C/Ratoma Conakry, Guinea', '1753517314.png', 'Notre company YIWU YIBEI TRADING CO., LTD est la meilleure dans son domaine.', '2025-07-26 08:08:34', '2025-07-26 08:08:34'),
(5, 5, 'PTC GROUP', 'GUINEE CONAKRY', '1755524049.jpg', 'Notre company PTC GROUP est la meilleure dans son domaine.', '2025-08-18 13:34:09', '2025-08-18 13:34:09'),
(6, 6, 'ALL TOUR COMPANY', 'Xiasha hangzhou', NULL, 'Notre company ALL TOUR COMPANY est la meilleure dans son domaine.', '2025-08-21 06:22:08', '2025-08-21 06:22:08'),
(7, 7, 'Nankina Sourcing Agent', '蛟川街道月安楼517室', NULL, 'Notre company Nankina Sourcing Agent est la meilleure dans son domaine.', '2025-09-09 12:30:49', '2025-09-09 12:30:49'),
(8, 8, 'ALBISS GROUP', 'CONAKRY MADINA NIGER', '1762410417.jpg', 'Notre company ALBISS GROUP est la meilleure dans son domaine.', '2025-11-06 06:26:57', '2025-11-06 06:26:57'),
(9, 9, 'IBRA MARIAM SHOP', 'sonfonia', '1763222133.png', 'Notre company IBRA MARIAM SHOP est la meilleure dans son domaine.', '2025-11-15 15:55:33', '2025-11-15 15:55:33'),
(10, 10, 'MMJ SHOP', 'Madina, Marcher Niger, Conakry, Guinea', '1765950632.jpg', 'Notre company MMJ SHOP est la meilleure dans son domaine.', '2025-12-17 05:50:32', '2025-12-17 05:50:32');

-- --------------------------------------------------------

--
-- Structure de la table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `phone`, `subject`, `message`, `created_at`, `updated_at`) VALUES
(1, 'DIALO MAMADOU ADAMA', 'yiwuchigui@gmail.com', '00224669909337', 'WORKER\\', 'POWER KONNECT SHOP', '2025-07-28 11:40:14', '2025-07-28 11:40:14'),
(2, 'RaymondMar', 'raymondkify@gmail.com', '87156864374', 'A new system of email circulation.', 'Hi there! jineiyatechpos.com \r\n \r\nHave you heard that it is possible to legally and successfully send official requests straight through website contact forms? \r\nWhen these messages are submitted, no private details are processed, and messages are sent to forms specifically designed to receive messages and appeals. \r\nBecause Contact Forms are designed for legitimate messages, submissions made through them are handled differently than bulk emails. \r\nGet a free sample and discover its potential. \r\nWe offer you the chance to send out up to 50,000 messages for your business expansion. \r\n \r\nThe cost of sending one million messages is $59. \r\n \r\nThis offer is automatically generated. \r\n \r\nContact us. \r\nTelegram - https://t.me/FeedbackFormEU \r\nWhatsApp - +375259112693 \r\nWhatsApp  https://wa.me/+375259112693 \r\nWe only use chat for communication.', '2025-08-13 20:45:58', '2025-08-13 20:45:58'),
(3, 'Mike Jozef Claes', 'mike@monkeydigital.co', '89515695713', 'Increase Your Website Traffic with Geo-Targeted Social Ads – Only $10 for 10K Visits!', 'Hi there, \r\n \r\nI wanted to connect with something that could seriously help your website’s traffic. We work with a trusted ad network that allows us to deliver authentic, country-targeted social ads traffic for just $10 per 10,000 visits. \r\n \r\nThis isn\'t junk clicks—it’s engaged traffic, tailored to your chosen market and niche. \r\n \r\nWhat you get: \r\n \r\n10,000+ real visitors for just $10 \r\nLocalized traffic for any country \r\nHigher volumes available based on your needs \r\nTrusted by SEO experts—we even use this for our SEO clients! \r\n \r\nWant to give it a try? Check out the details here: \r\nhttps://www.monkeydigital.co/product/country-targeted-traffic/ \r\n \r\nOr connect instantly on WhatsApp: \r\nhttps://monkeydigital.co/whatsapp-us/ \r\n \r\nLet\'s get started today! \r\n \r\nBest, \r\nMike Jozef Claes\r\n \r\nPhone/whatsapp: +1 (775) 314-7914', '2025-08-23 12:32:02', '2025-08-23 12:32:02'),
(4, 'Mike Jacob Jacobs', 'mike@monkeydigital.co', '86179782413', 'Collaboration Request', 'Hey, \r\n \r\nThis is Mike from Monkey Digital, \r\nI am contacting you regarding a great business deal. \r\n \r\nHow would you like to show our banners on your website and connect via your custom tracking link towards popular services from our website? \r\n \r\nThis way, you earn a 35% commission, month after month from any transactions that are made from your audience. \r\n \r\nThink about it, most website owners benefit from SEO, so this is a big opportunity. \r\n \r\nWe already have thousands of affiliates and our payouts are paid out monthly. \r\nRecently, we paid out over $27,000 in affiliate earnings to our promoters. \r\n \r\nIf this sounds good, kindly contact us here: \r\nhttps://monkeydigital.co/affiliates-whatsapp/ \r\n \r\nOr register today: \r\nhttps://www.monkeydigital.co/join-our-affiliate-program/ \r\n \r\nBest Regards, \r\nMike Jacob Jacobs\r\n \r\nPhone/whatsapp: +1 (775) 314-7914', '2025-08-23 17:17:14', '2025-08-23 17:17:14'),
(5, 'Mike Joan Larsen', 'info@professionalseocleanup.com', '87781827646', 'Urgent: Toxic Links Found on jineiyatechpos.com', 'Hi, \r\nWhile reviewing jineiyatechpos.com, we spotted toxic backlinks that could put your site at risk of a Google penalty. \r\n \r\nWe can clean up your link profile and protect your rankings — all for just $5. \r\n \r\nFix it now before Google does: \r\nhttps://www.professionalseocleanup.com/ \r\n \r\nNeed help or questions? Chat here: \r\nhttps://www.professionalseocleanup.com/whatsapp/ \r\n \r\nBest, \r\nMike Joan Larsen\r\n \r\n+1 (855) 221-7591 \r\ninfo@professionalseocleanup.com', '2025-08-24 00:01:10', '2025-08-24 00:01:10'),
(6, 'Danielquelt', 'sjogrentomas0@gmail.com', '83729219395', 'Remove false and misleading Google reviews, guaranteed. Only pay if I succeed', 'Hello jineiyatechpos.com, \r\n \r\nAdam here from Erasify (Erasify.eu) \r\n \r\nI\'m wondering if your business has a review on Google that you perceive as misleading, false, or perhaps even written by a competitor? If so, I can help you remove it, and you only pay if I succeed. My teams success rate is over 99%, and it usually takes us less than a week to get it removed. \r\n \r\nInterested? \r\n \r\nYou can reach me at my Whatsapp number +46 72-4473401 (you can also call me at that number too), or you can book a quick videocall at https://calendly.com/aw--u2_r/15min', '2025-08-26 18:26:41', '2025-08-26 18:26:41'),
(7, 'Mike Jens Van de Berg', 'info@digital-x-press.com', '89931676967', 'Add AEO to your SEO strategies today !', 'Hi, \r\nI recognize that most website owners find it challenging grasping that SEO is a gradual process and a carefully organized ongoing investment. \r\n \r\nSadly, very few website owners have the willingness to observe the incremental yet meaningful benefits that can completely boost their digital visibility. \r\n \r\nWith regular search engine updates, a consistent, long-term strategy including Answer Engine Optimization (AEO) is essential for getting a profitable outcome. \r\n \r\nIf you agree this as the best strategy, partner with us! \r\n \r\nExplore Our Monthly SEO Services https://www.digital-x-press.com/unbeatable-seo/ \r\n \r\nTalk to Us on Instant Messaging https://www.digital-x-press.com/whatsapp-us/ \r\n \r\nWe provide exceptional outcomes for your budget, and you will enjoy choosing us as your SEO partner. \r\n \r\nKind regards, \r\nDigital X SEO Experts \r\nPhone/WhatsApp: +1 (844) 754-1148', '2025-08-31 14:01:53', '2025-08-31 14:01:53'),
(8, 'GrantTar', 'nomin.momin+388d3@mail.ru', '84789115644', 'Odkwsdjferheejdfehueyidjaswdhuheufhe fjhwegfweuihdwhfi ifhewidjawsjdgewuifhqw', 'Mfwdjwdhefiejfh fhiwuewuoioruiwes jkcsjhcksdlalsdjfhgh ejdowkkDIEWHRUEOFIW JIEWFOKDWDJEWIHFIEWFJEWFJIkhfjejfie efjfwjdfe jineiyatechpos.com', '2025-08-31 16:19:39', '2025-08-31 16:19:39'),
(9, 'Mike Pedro Michel', 'info@strictlydigital.net', '87655474496', 'Semrush links for jineiyatechpos.com', 'Greetings, \r\n \r\nReceiving some set of links pointing to jineiyatechpos.com may result in 0 value or worse for your website. \r\n \r\nIt really isn’t important how many backlinks you have, what matters is the total of search terms those domains are optimized for. \r\n \r\nThat is the key element. \r\nNot the fake Moz DA or ahrefs DR score. \r\nThese can be faked easily. \r\nBUT the number of ranking keywords the sites that link to you have. \r\nThat’s it. \r\n \r\nHave such links point to your website and your site will see real growth! \r\n \r\nWe are providing this exclusive offer here: \r\nhttps://www.strictlydigital.net/product/semrush-backlinks/ \r\n \r\nHave questions, or want to know more, message us here: \r\nhttps://www.strictlydigital.net/whatsapp-us/ \r\n \r\nKind regards, \r\nMike Pedro Michel\r\n \r\nstrictlydigital.net \r\nPhone/WhatsApp: +1 (877) 566-3738', '2025-09-06 07:08:03', '2025-09-06 07:08:03'),
(10, 'Olivier Gabriel Balzac', 'projectoffice111@gmail.com', '84494938465', 'Need funding to grow your business? We offer flexible financing options to help you achieve your goals', 'Hi, \r\n \r\nI\'m contacting you to inquire if your company welcomes investors, as we currently offer business finance loans to companies and corporate businesses that need funding to execute their projects. \r\n \r\nWe carry out disposals, acquisitions, and financing of companies from USD 10 million up to USD 1 Billion with an APR of 2% per annum. \r\n \r\nIf you have a viable business seeking for quick Loan or Funding Partners, kindly contact me on this email olivier@balzacavocate.com \r\nBest regards, \r\n \r\nDr. Olivier Gabriel Balzac.', '2025-09-08 15:03:34', '2025-09-08 15:03:34'),
(11, 'AlvinHep', 'Wakiya123dawnjermaine@gmail.com', '89214714535', 'Urgently withdraw your earned $3,758,645', 'You registered in our mining affiliate program on January 19, 2021. \r\nYou have accumulated $3,758,645 in your account, but for some reason you have not logged into your personal account since October 17, 2023. \r\nWe closed on August 22, 2025. \r\nIf you want to withdraw your $3,758,645, then pay the withdrawal fee before September 20, 2025, since now all payments to partners are made manually. \r\nYou can pay the commission here: bitcoin:bc1qa5r6cuvqde4kx5m4s3a5mh2j8arkpt0ve5lf69?amount=0.02371&message=Payment%20of%20the%20fee%20for%20the%20payment%20of%20%243%2C758%2C645%2C%20due%20September%2020%2C%202025&time=1757758069&exp=604800 \r\nIn other words, send a withdrawal fee of 0.02371 BTC to a bitcoin wallet: bc1qa5r6cuvqde4kx5m4s3a5mh2j8arkpt0ve5lf69 \r\nAfter payment, $3,758,645 will be credited to your account. \r\nIf you do not pay the commission by September 20, 2025, you will no longer be able to receive your $3,758,645', '2025-09-17 00:57:04', '2025-09-17 00:57:04'),
(12, 'Mike Klaus Eriksson', 'info@professionalseocleanup.com', '81144654991', 'Fix August Google Spam update ranking problems for free', 'Hi, \r\nWhile reviewing jineiyatechpos.com, we spotted toxic backlinks that could put your site at risk of a Google penalty. Especially that this Google SPAM update had a high impact in ranks. This is an easy and quick fix for you. Totally free of charge. No obligations. \r\n \r\nFix it now: \r\nhttps://www.professionalseocleanup.com/ \r\n \r\nNeed help or questions? Chat here: \r\nhttps://www.professionalseocleanup.com/whatsapp/ \r\n \r\nBest, \r\nMike Klaus Eriksson\r\n \r\n+1 (855) 221-7591 \r\ninfo@professionalseocleanup.com', '2025-09-17 10:41:57', '2025-09-17 10:41:57'),
(13, 'Mike Willy Olsson', 'mike@monkeydigital.co', '83492485825', 'Boost Your Website Traffic with Geo-Targeted Social Ads – Only $10 for 10K Visits!', 'Dear Webmaster, \r\n \r\nI wanted to reach out with something that could seriously help your website’s traffic. We work with a trusted ad network that allows us to deliver real, location-based social ads traffic for just $10 per 10,000 visits. \r\n \r\nThis isn\'t bot traffic—it’s real visitors, tailored to your preferred location and niche. \r\n \r\nWhat you get: \r\n \r\n10,000+ genuine visitors for just $10 \r\nCountry-specific traffic for your chosen location \r\nLarger traffic packages available based on your needs \r\nProven to work—we even use this for our SEO clients! \r\n \r\nInterested? Check out the details here: \r\nhttps://www.monkeydigital.co/product/country-targeted-traffic/ \r\n \r\nOr ask any questions on WhatsApp: \r\nhttps://monkeydigital.co/whatsapp-us/ \r\n \r\nLet\'s get started today! \r\n \r\nBest, \r\nMike Willy Olsson\r\n \r\nPhone/whatsapp: +1 (775) 314-7914', '2025-09-19 14:40:04', '2025-09-19 14:40:04'),
(14, 'Isaacacili', 'Alexj2outtathree@gmail.com', '84365543657', 'How would you rate your chances of winning an S24 Ultra?', 'Your parcel with an iPhone 16 Pro will arrive in 60 days. https://telegra.ph/Win-iPhones-Samsung-09-18-539?4w3n0l2p3t5te20 \r\nDREAMING OF AN S24 ULTRA? TRY WINNING IT FOR $2 SHIPPING. https://telegra.ph/Win-iPhones-Samsung-09-18-788?1x1o8j3t4m6suqt \r\nThe S24 Ultra is pocket-sized perfection as a prize. https://telegra.ph/Win-iPhones-Samsung-09-18-2171?1x0j7h4q6u9mdl2 \r\nFeel special. You are a potential iPhone 16 Pro winner. https://telegra.ph/Win-iPhones-Samsung-09-18-2417?4c4o6f4t3w9rfjw \r\nDELIVERY WITHIN 60 DAYS TO THE POST OFFICE NEAREST YOU. https://telegra.ph/Win-iPhones-Samsung-09-18-2550?9s9m8h5y3b9gfg4', '2025-09-20 22:50:54', '2025-09-20 22:50:54'),
(15, 'Isaacacili', 'tthomasturner427@gmail.com', '82397821425', 'FORGET SAVING UP. WIN AN IPHONE 16 PRO RIGHT NOW.', 'Win an S24 Ultra for less than the price of lunch. https://telegra.ph/Win-iPhones-Samsung-09-18-665?7z3n0j2w4y0fg2o \r\nWin the phone everyone is talking about: iPhone 16 Pro. https://telegra.ph/Win-iPhones-Samsung-09-18-1533?1q2p9h1e5t6z242 \r\nTHE IPHONE 16 PRO IS THE EFFICIENT PERFORMER, YOURS TO CLAIM. https://telegra.ph/Win-iPhones-Samsung-09-18-2800?5z1u6f1i4c9mjlq \r\nYour local post office will notify you for S24 Ultra pickup. https://telegra.ph/Win-iPhones-Samsung-09-18-2632?7e6u0d4t3b8zqo0 \r\nSAMSUNG GALAXY S24 ULTRA: THE ANDROID KING AWAITS YOU. https://telegra.ph/Win-iPhones-Samsung-09-18-1871?2w6j8s1e5r0sb54', '2025-09-22 22:13:48', '2025-09-22 22:13:48'),
(16, 'Isaacacili', 'fliaga-by@web.de', '89292491131', 'Verdorbene Madchen wollen Sex nur auf dieser Seite', 'Sehr attraktive Madchen wollen Sex nur auf dieser Dating-Seite http://ficd.ru/click.php?url=https%3A%2F%2Ftelegra.ph%2FOnline-Dating-f%25C3%25BCr-Sex-09-23%3F0981', '2025-09-24 01:23:32', '2025-09-24 01:23:32'),
(17, 'Mike Olof Jacobs', 'info@digital-x-press.com', '88654413631', 'Add AEO to your SEO strategies today !', 'Hi, \r\nI recognize that some companies have difficulties understanding that organic ranking growth is a continuous effort and a well-planned monthly initiative. \r\n \r\nUnfortunately, very few marketers have the dedication to recognize the progressive yet significant improvements that can completely transform their online presence. \r\n \r\nWith Google’s evolving algorithms, a consistent, long-term strategy including Answer Engine Optimization (AEO) is critical for getting a positive ROI. \r\n \r\nIf you agree this as the right strategy, collaborate with us! \r\n \r\nDiscover Our Monthly SEO Services https://www.digital-x-press.com/unbeatable-seo/ \r\n \r\nTalk to Us on Instant Messaging https://www.digital-x-press.com/whatsapp-us/ \r\n \r\nWe offer exceptional results for your resources, and you will appreciate choosing us as your SEO partner. \r\n \r\nBest regards, \r\nDigital X SEO Experts \r\nPhone/WhatsApp: +1 (844) 754-1148', '2025-09-25 07:58:54', '2025-09-25 07:58:54'),
(18, 'Isaacacili', 'kurtvock11@icloud.com', '83955597453', 'Beautiful girls want to meet for sex only on this dating site', 'Attractive women are looking for quick sex only on this site https://ampforwp.appspot.com/?api=https%3A%2F%2Ftelegra.ph%2FOnline-dating-for-sex-09-24%3F2533', '2025-09-25 08:10:00', '2025-09-25 08:10:00'),
(19, 'Isaacacili', 'werner.williamson@gmail.com', '85797764498', 'SEXY WOMEN MEET FOR SEX ONLY ON THIS SITE', 'BEAUTIFUL GIRLS ARE LOOKING FOR SEX FOR ONE TIME ONLY HERE http://www.comfort-house.kiev.ua/?goto=https%3A%2F%2Ftelegra.ph%2FOnline-dating-for-sex-09-24%3F6521', '2025-09-26 19:34:13', '2025-09-26 19:34:13'),
(20, 'Isaacacili', 'Alexj2outtathree@gmail.com', '87549675514', 'Very beautiful women meet for sex only on this site', 'VERY DEPRAVED GIRLS ARE LOOKING FOR SEX FOR ONE TIME ONLY ON THIS DATING SITE http://www.proezdom.com/url/aHR0cHM6Ly90ZWxlZ3JhLnBoL09ubGluZS1kYXRpbmctZm9yLXNleC0wOS0yND8yNDgy', '2025-09-28 06:42:09', '2025-09-28 06:42:09'),
(21, 'Isaacacili', 'hessdesiree215@aol.com', '88499984136', 'Beautiful women want sex only here', 'VERY DEPRAVED GIRLS WANT SEX ONLY ON THIS SITE https://fotmobilenews.page.link/?link=https%3A%2F%2Ftelegra.ph%2FOnline-dating-for-sex-09-24%3F7498', '2025-09-29 20:52:47', '2025-09-29 20:52:47'),
(22, '888starz_bwor', 'pdwdnuhdgor@888starz.tech', '87756221721', '888starz', '888starz provides an intuitive interface that makes navigation seamless. \r\n888starz iphone <a href=http://www.888starz-bet-casino.com/es/descargar-app>https://888starz-bet-casino.com/es/descargar-app/</a>', '2025-10-01 16:14:58', '2025-10-01 16:14:58'),
(23, 'Mike Sem Schulz', 'info@strictlydigital.net', '85562874758', 'Semrush links for jineiyatechpos.com', 'Hi there, \r\n \r\nHaving some bunch of links pointing to jineiyatechpos.com could have zero worth or worse for your business. \r\n \r\nIt really isn’t important the total external links you have, what is crucial is the number of ranking terms those websites are optimized for. \r\n \r\nThat is the most important factor. \r\nNot the meaningless third-party metrics or SEO score. \r\nThat anyone can do these days. \r\nBUT the volume of ranking keywords the websites that point to your site rank for. \r\nThat’s the bottom line. \r\n \r\nMake sure these backlinks point to your website and your rankings will skyrocket! \r\n \r\nWe are providing this special service here: \r\nhttps://www.strictlydigital.net/product/semrush-backlinks/ \r\n \r\nNeed more details, or want to know more, reach out here: \r\nhttps://www.strictlydigital.net/whatsapp-us/ \r\n \r\nBest regards, \r\nMike Sem Schulz\r\n \r\nstrictlydigital.net \r\nPhone/WhatsApp: +1 (877) 566-3738', '2025-10-03 02:09:13', '2025-10-03 02:09:13'),
(24, 'Mike Nils Wagner', 'info@speed-seo.net', '89197253211', 'Find jineiyatechpos.com SEO Issues totally free', 'Hi, \r\nWorried about hidden SEO issues on your website? Let us help — completely free. \r\nRun a 100% free SEO check and discover the exact problems holding your site back from ranking higher on Google. \r\n \r\nRun Your Free SEO Check Now \r\nhttps://www.speed-seo.net/check-site-seo-score/ \r\n \r\nOr chat with us and our agent will run the report for you: https://www.speed-seo.net/whatsapp-with-us/ \r\n \r\nBest regards, \r\n \r\n \r\nMike Nils Wagner\r\n \r\nSpeed SEO Digital \r\nEmail: info@speed-seo.net \r\nPhone/WhatsApp: +1 (833) 454-8622', '2025-10-08 09:59:51', '2025-10-08 09:59:51'),
(25, 'Mike Berndt Johansen', 'info@professionalseocleanup.com', '87251668349', 'Fix August Google Spam update ranking problems for free', 'Hi, \r\nWhile reviewing jineiyatechpos.com, we spotted toxic backlinks that could put your site at risk of a Google penalty. Especially that this Google SPAM update had a high impact in ranks. This is an easy and quick fix for you. Totally free of charge. No obligations. \r\n \r\nFix it now: \r\nhttps://www.professionalseocleanup.com/ \r\n \r\nNeed help or questions? Chat here: \r\nhttps://www.professionalseocleanup.com/whatsapp/ \r\n \r\nBest, \r\nMike Berndt Johansen\r\n \r\n+1 (855) 221-7591 \r\ninfo@professionalseocleanup.com', '2025-10-15 06:38:38', '2025-10-15 06:38:38'),
(26, 'Alseny diallo', 'dialloal353@gmail.com', '+224611235001', 'Commerçant', 'Le business est un secteur d\'épanouissement.', '2025-10-15 14:07:27', '2025-10-15 14:07:27'),
(27, 'Alseny diallo', 'dialloal353@gmail.com', '+224611235001', 'Commerçant', 'Le business est un secteur d\'épanouissement.', '2025-10-15 14:07:29', '2025-10-15 14:07:29'),
(28, 'Mike Pedro Williams', 'mike@monkeydigital.co', '81218344589', 'Boost Your Website Traffic with Targeted Social Ads – Only $10 for 10K Visits!', 'Dear Webmaster, \r\n \r\nI wanted to reach out with something that could seriously boost your website’s traffic. We work with a trusted ad network that allows us to deliver authentic, country-targeted social ads traffic for just $10 per 10,000 visits. \r\n \r\nThis isn\'t junk clicks—it’s real visitors, tailored to your chosen market and niche. \r\n \r\nWhat you get: \r\n \r\n10,000+ high-quality visitors for just $10 \r\nGeo-targeted traffic for your chosen location \r\nLarger traffic packages available based on your needs \r\nProven to work—we even use this for our SEO clients! \r\n \r\nWant to give it a try? Check out the details here: \r\nhttps://www.monkeydigital.co/product/country-targeted-traffic/ \r\n \r\nOr chat with us on WhatsApp: \r\nhttps://monkeydigital.co/whatsapp-us/ \r\n \r\nLooking forward to working with you! \r\n \r\nBest, \r\nMike Pedro Williams\r\n \r\nPhone/whatsapp: +1 (775) 314-7914', '2025-10-16 22:13:48', '2025-10-16 22:13:48'),
(29, 'Mike Bjorn Goossens', 'mike@monkeydigital.co', '85457617689', 'Collaboration Request', 'Hello, \r\n \r\nThis is Mike from Monkey Digital, \r\nI am contacting you about a exciting collaboration. \r\n \r\nHow would you like to show our banners on your site and connect via your unique referral link towards hot-selling products from our business? \r\n \r\nThis way, you earn a 35% residual income, continuously from any sales that are made from your audience. \r\n \r\nThink about it, most website owners require SEO, so this is a big opportunity. \r\n \r\nWe already have 12k+ affiliates and our payments are paid out every month. \r\nRecently, we reached over $27,000 in payouts to our partners. \r\n \r\nIf you want in, kindly message us here: \r\nhttps://monkeydigital.co/affiliates-whatsapp/ \r\n \r\nOr sign up today: \r\nhttps://www.monkeydigital.co/join-our-affiliate-program/ \r\n \r\nCheers, \r\nMike Bjorn Goossens\r\n \r\nPhone/whatsapp: +1 (775) 314-7914', '2025-10-19 01:15:21', '2025-10-19 01:15:21'),
(30, 'Anthonyarcaf', 'maxsteel0120@gmail.com', '88666748726', 'Win a Prize Worth Up to $100,000.77!', 'iPhone 17, gaming laptops, gift cards, crypto & more! \r\nJoin now: https://telegra.ph/Get-a-gift-worth-up-to-10000077-10-23-7287', '2025-10-24 03:53:01', '2025-10-24 03:53:01'),
(31, 'Mike Jules Larsson', 'info@digital-x-press.com', '89576745389', 'Add AEO to your SEO strategies today !', 'Hi, \r\nI understand that most website owners struggle recognizing that Answer Engine Optimization (AEO) is a gradual process and a carefully organized regular commitment. \r\n \r\nUnfortunately, very few businesses have the dedication to wait for the gradual yet meaningful improvements that can completely boost their search performance. \r\n \r\nWith constant algorithm changes, a consistent, ongoing approach including Answer Engine Optimization (AEO) is critical for achieving a positive ROI. \r\n \r\nIf you recognize this as the ideal method, collaborate with us! \r\n \r\nExplore Our Monthly SEO Services https://www.digital-x-press.com/unbeatable-seo/ \r\n \r\nChat With Us on Instant Messaging https://www.digital-x-press.com/whatsapp-us/ \r\n \r\nWe deliver unbeatable outcomes for your investment, and you will value choosing us as your growth partner. \r\n \r\nWarm regards, \r\nDigital X SEO Experts \r\nPhone/WhatsApp: +1 (844) 754-1148', '2025-10-27 06:37:42', '2025-10-27 06:37:42'),
(32, 'Mike Andreas Moore', 'info@strictlydigital.net', '85454226883', 'Semrush links for jineiyatechpos.com', 'Hello, \r\n \r\nHaving some bunch of links linking to jineiyatechpos.com might bring no value or harmful results for your business. \r\n \r\nIt really makes no difference the total backlinks you have, what is crucial is the amount of keywords those platforms are optimized for. \r\n \r\nThat is the key thing. \r\nNot the meaningless Moz DA or SEO score. \r\nThese can be faked easily. \r\nBUT the number of high-traffic search terms the sites that point to your site rank for. \r\nThat’s what really matters. \r\n \r\nHave such links link to your domain and your rankings will skyrocket! \r\n \r\nWe are offering this exclusive offer here: \r\nhttps://www.strictlydigital.net/product/semrush-backlinks/ \r\n \r\nIn doubt, or want to know more, chat with us here: \r\nhttps://www.strictlydigital.net/whatsapp-us/ \r\n \r\nSincerely, \r\nMike Andreas Moore\r\n \r\nstrictlydigital.net \r\nPhone/WhatsApp: +1 (877) 566-3738', '2025-11-01 09:51:23', '2025-11-01 09:51:23'),
(33, 'Olivier Gabriel Balzac', 'projectoffice111@gmail.com', '83572368698', 'Bitte benötige dringend Ihre Antwor', 'Gunten Tag, \r\nMein Name ist Olivier Gabriel Balzac, Ich habe Ihnen zuvor eine Nachricht bezüglich einer Transaktion in Höhe von 13, 5 Millionen US-Dollar gesendet, die mein verstorbener Kunde vor seinem plötzlichen Tod hinterlassen hat. \r\nIch melde mich noch einmal bei Ihnen, da ich nach Durchsicht Ihres Profils fest davon überzeugt bin, dass Sie die Transaktion sehr gut mit mir abwickeln können. \r\nWenn Sie interessiert sind, möchte ich darauf hinweisen, dass nach der Transaktion 10% dieses Geldes unter Wohltätigkeitsorganisationen aufgeteilt werden sollen, während die restlichen 90% zwischen uns aufgeteilt werden, also jeweils 45%. \r\nDiese Transaktion ist zu 100% risikofrei. Bitte antworten Sie mir so schnell wie möglich, um weitere Erläuterungen zur Transaktion zu erhalten, meine E-mail: info@balzacavocate.com \r\nHochachtungsvoll, Ich hoffe von Ihnen so schnell wie möglich zu hören \r\nMit freundlichen Grüssen. \r\nOlivier Gabriel Balzac, \r\nRechtsanwalt. \r\nPhone. +33 756 850 084 \r\nE-mail: info@balzacavocate.com', '2025-11-04 05:36:58', '2025-11-04 05:36:58'),
(34, 'Mike Diego Jacobs', 'info@speed-seo.net', '89548946674', 'Find jineiyatechpos.com SEO Issues totally free', 'Hi, \r\nWorried about hidden SEO issues on your website? Let us help — completely free. \r\nRun a 100% free SEO check and discover the exact problems holding your site back from ranking higher on Google. \r\n \r\nRun Your Free SEO Check Now \r\nhttps://www.speed-seo.net/check-site-seo-score/ \r\n \r\nOr chat with us and our agent will run the report for you: https://www.speed-seo.net/whatsapp-with-us/ \r\n \r\nBest regards, \r\n \r\n \r\nMike Diego Jacobs\r\n \r\nSpeed SEO Digital \r\nEmail: info@speed-seo.net \r\nPhone/WhatsApp: +1 (833) 454-8622', '2025-11-05 14:38:58', '2025-11-05 14:38:58'),
(35, 'Andreworeno', 'no.reply.WernerBonnet@gmail.com', '85535941935', 'Are you on the lookout for a cost-effective and creative advertising option for a cost-effective price?', 'Good morning! jineiyatechpos.com \r\n \r\nDid you know that it is possible to send messages perfectly legitimately? \r\nWhen such messages are sent, no personal data is used, and messages are sent to forms specifically designed to receive and process messages and appeals. You don\'t have to worry about Contact Form messages being sent to spam, since they\'re seen as significant. \r\nThere is now no cost to you to try out our service. \r\nWe shall deliver up to 50,000 messages to you. \r\n \r\nThe cost of sending one million messages is $59. \r\n \r\nThis letter is automatically generated. \r\n \r\nContact us. \r\nTelegram - https://t.me/FeedbackFormEU \r\nWhatsApp - +375259112693 \r\nWhatsApp  https://wa.me/+375259112693 \r\nWe only use chat for communication.', '2025-11-10 21:16:28', '2025-11-10 21:16:28'),
(36, 'Mike Ethan Persson', 'info@professionalseocleanup.com', '83773955553', 'Fix August Google Spam update ranking problems for free', 'Hi, \r\nWhile reviewing jineiyatechpos.com, we spotted toxic backlinks that could put your site at risk of a Google penalty. Especially that this Google SPAM update had a high impact in ranks. This is an easy and quick fix for you. Totally free of charge. No obligations. \r\n \r\nFix it now: \r\nhttps://www.professionalseocleanup.com/ \r\n \r\nNeed help or questions? Chat here: \r\nhttps://www.professionalseocleanup.com/whatsapp/ \r\n \r\nBest, \r\nMike Ethan Persson\r\n \r\n+1 (855) 221-7591 \r\ninfo@professionalseocleanup.com', '2025-11-12 12:26:27', '2025-11-12 12:26:27'),
(37, 'Mike Jens Martinez', 'mike@monkeydigital.co', '81499925229', 'Boost Your Website Traffic with Country-Specific Social Ads – Only $10 for 10K Visits!', 'Hi there, \r\n \r\nI wanted to reach out with something that could seriously boost your website’s visitor count. We work with a trusted ad network that allows us to deliver genuine, geo-targeted social ads traffic for just $10 per 10,000 visits. \r\n \r\nThis isn\'t bot traffic—it’s engaged traffic, tailored to your preferred location and niche. \r\n \r\nWhat you get: \r\n \r\n10,000+ genuine visitors for just $10 \r\nLocalized traffic for multiple regions \r\nHigher volumes available based on your needs \r\nTrusted by SEO experts—we even use this for our SEO clients! \r\n \r\nWant to give it a try? Check out the details here: \r\nhttps://www.monkeydigital.co/product/country-targeted-traffic/ \r\n \r\nOr ask any questions on WhatsApp: \r\nhttps://monkeydigital.co/whatsapp-us/ \r\n \r\nLooking forward to getting you more traffic! \r\n \r\nBest, \r\nMike Jens Martinez\r\n \r\nPhone/whatsapp: +1 (775) 314-7914', '2025-11-14 09:24:16', '2025-11-14 09:24:16'),
(38, 'Mike Hans Van Dijk', 'info@digital-x-press.com', '86766291682', 'Add AEO to your SEO strategies today !', 'Hi, \r\nI understand that some companies struggle recognizing that SEO is a gradual process and a carefully organized monthly initiative. \r\n \r\nThe reality is, very few website owners have the dedication to recognize the incremental yet meaningful results that can completely change their online presence. \r\n \r\nWith constant algorithm changes, a consistent, long-term strategy including Answer Engine Optimization (AEO) is essential for securing a profitable outcome. \r\n \r\nIf you recognize this as the ideal method, partner with us! \r\n \r\nCheck out Our Monthly SEO Services https://www.digital-x-press.com/unbeatable-seo/ \r\n \r\nReach Out on Instant Messaging https://www.digital-x-press.com/whatsapp-us/ \r\n \r\nWe provide unbeatable performance for your resources, and you will appreciate choosing us as your digital marketing ally. \r\n \r\nWarm regards, \r\nDigital X SEO Experts \r\nPhone/WhatsApp: +1 (844) 754-1148', '2025-11-22 00:52:03', '2025-11-22 00:52:03'),
(39, 'Isaacacili', 'e.bonano@icloud.com', '85192395763', 'Enjoy an $80000 Boost This Thanksgiving Holiday', 'Get an $80000 Transfer as Our Thanksgiving Treat https://saasscout.com/bitrix/rk.php?goto=https%3A%2F%2F3398242923849.blogspot.com%3F9021', '2025-11-28 16:43:14', '2025-11-28 16:43:14'),
(40, 'AhmetFut', 'morrismi1@outlook.com', '83869869534', 'Introduce', 'I\'m Ahmet, a bank staff in a Turkish bank. I\'ve been looking for someone who has the same nationality as you. A citizen of your country died in the recent earthquake in Turkey, he had in our bank fixed deposit of $11.5 million. \r\n \r\nIf my bank executive finds out about his death ,They would use the funds for themselves, I would like to prevent that from happening only if I get your cooperation, I knew about it because I was his account manager. Last week my bank held a meeting for the purpose of a bank audit to note abandoned deposit accounts. that\'s why I\'m looking for a solution to deal with this situation because if my bank discovers his death, they will divert the funds to the board of directors.  I don\'t want that to happen. \r\n \r\nI request your cooperation to introduce you as the kin/heir of the account as you are of the same nationality as him.  There is no risk;  the transaction is carried out under a legal agreement that protects you from infringement. I suggest we split the funds, 60/40 and 40 for me. I need this fund for my daughter\'s surgery so keep this info confidential. email me so i can provide you with more info  ahmetartk67@outlook.com .', '2025-11-30 04:20:07', '2025-11-30 04:20:07'),
(41, 'Mike Pierre Johnson', 'info@strictlydigital.net', '82551498636', 'Semrush links for jineiyatechpos.com', 'Hi there, \r\n \r\nReceiving some bunch of links redirecting to jineiyatechpos.com might bring 0 value or negative impact for your business. \r\n \r\nIt really makes no difference the total backlinks you have, what is crucial is the total of search terms those domains appear in search for. \r\n \r\nThat is the key element. \r\nNot the fake Moz DA or Domain Rating. \r\nAnyone can manipulate those. \r\nBUT the amount of ranking keywords the websites that point to your site rank for. \r\nThat’s what really matters. \r\n \r\nHave such links link to your domain and your rankings will skyrocket! \r\n \r\nWe are providing this special SEO package here: \r\nhttps://www.strictlydigital.net/product/semrush-backlinks/ \r\n \r\nIn doubt, or want clarification, chat with us here: \r\nhttps://www.strictlydigital.net/whatsapp-us/ \r\n \r\nSincerely, \r\nMike Pierre Johnson\r\n \r\nstrictlydigital.net \r\nPhone/WhatsApp: +1 (877) 566-3738', '2025-11-30 07:50:40', '2025-11-30 07:50:40'),
(42, 'Isaacacili', 'eeonwilliams@gmail.com', '87268334571', 'TAKE ACTION: COLLECT YOUR $118,345.89 REWARD TODAY', 'CLAIM YOUR $118,345.89 CASH: LIMITED SLOTS LEFT https://www.dogzer.com/tracking.php?tracking_type=out&campagne_id=21026&url=https%3A%2F%2F54334087665.blogspot.com%3F6067', '2025-11-30 18:24:32', '2025-11-30 18:24:32'),
(43, 'HRH Bah Mbi', 'mbimartin2@gmail.com', '89236982241', 'Bulk Supply Inquiry', 'Attention: Director \r\n \r\nWe are planning to purchase a bulk order of your products for a project in Cameroon. We would like to know if your company can supply and ship to Cameroon. If that is the case, please send us a reply with your product catalog and a price list. \r\n \r\nYou can reply to us at the following email address: mbahmbi3@aghem-fondom.com \r\n \r\nThank you! \r\nHRH Bah Mbi', '2025-12-13 17:18:04', '2025-12-13 17:18:04'),
(44, 'Saffet Erdogan', 'ceylanturks41@gmail.com', '83842498751', 'Request for Business Cooperation', 'Greetings, \r\n \r\nI am writing to present a brief biography about myself and to seek your business cooperation. \r\n \r\nI was born on 15 March 1968 in Turkey. I have lived a life defined by vision, resilience, and integrity. I am a devoted husband and a proud father of one son, and I embody the values of family, responsibility, and leadership in both my personal and professional journey. \r\n \r\nAs the Managing Director of a furniture manufacturing company and a towel and textile manufacturing company, I have built a reputation as a dynamic entrepreneur whose work combines creativity with discipline. My leadership style is marked by fairness, dedication, and a deep sense of responsibility toward my employees and business partners. I am admired for my ability to transform challenges into opportunities, guiding my businesses with wisdom and foresight. \r\n \r\nAs a Turkish Christian, I hold a strong belief in freedom of worship and advocate for respect, tolerance, and unity among people of different faiths. My spiritual values inspire me to live with compassion, humility, and a commitment to justice. I am known not only for my professional achievements but also for my moral strength and unwavering principles. \r\n \r\nMy personality reflects qualities that attract admiration: \r\n \r\n* Integrity and honesty in all dealings \r\n* Visionary leadership that inspires growth and innovation \r\n* Compassion and generosity, always mindful of the needs of others \r\n* Resilience and determination, never deterred by obstacles \r\n* Faith and humility, grounding success in values that transcend material wealth \r\n \r\nThrough my journey, I have become more than a successful businessman—a role model of responsibility, a man of faith, and a beacon of perseverance. My life story continues to inspire those around me, proving that true greatness lies not only in achievements but in the character and values that sustain them. \r\n \r\nI am currently experiencing issues with the Turkish government, as the Government of Turkey is planning to confiscate my assets. Therefore, I wish to invest my funds, totaling 85,000,000 euros, with you. \r\n \r\nFor further information, I would appreciate it if you could write to me with a brief biography about yourself as well. Please write to me directly at this email address, as I have this email application on my phone and can read emails quickly and give a prompt reply: *<>esaffet81@gmail.com ]   (mailto: esaffet81@gmail.com)*. \r\n \r\nMy regards, \r\n \r\nMr. Saffet Erdogan', '2025-12-27 18:50:42', '2025-12-27 18:50:42'),
(45, 'Mike Jan-Olof Goossens', 'info@strictlydigital.net', '84298746857', 'Semrush links for jineiyatechpos.com', 'Greetings, \r\n \r\nGetting some collection of links linking to jineiyatechpos.com could have no value or worse for your business. \r\n \r\nIt really makes no difference the total backlinks you have, what is key is the amount of search terms those websites appear in search for. \r\n \r\nThat is the key element. \r\nNot the fake Moz DA or SEO score. \r\nThese can be faked easily. \r\nBUT the number of high-traffic search terms the sites that link to you contain. \r\nThat’s it. \r\n \r\nMake sure these backlinks redirect to your site and your rankings will skyrocket! \r\n \r\nWe are providing this exclusive SEO package here: \r\nhttps://www.strictlydigital.net/product/semrush-backlinks/ \r\n \r\nHave questions, or want clarification, chat with us here: \r\nhttps://www.strictlydigital.net/whatsapp-us/ \r\n \r\nBest regards, \r\nMike Jan-Olof Goossens\r\n \r\nstrictlydigital.net \r\nPhone/WhatsApp: +1 (877) 566-3738', '2025-12-29 03:17:17', '2025-12-29 03:17:17'),
(46, 'Mike Andreas Gustafsson', 'mike@monkeydigital.co', '87572987293', 'Monkey Digital - visibility for AI search & discovery platforms', 'Hi, \r\n \r\nSearch is changing faster than most businesses realize. \r\n \r\nMore buyers are now discovering products and services through AI-driven platforms — not only traditional search results. This is why we created the AI Rankings SEO Plan at Monkey Digital. \r\n \r\nIt’s designed to help websites become clear, trusted, and discoverable by AI systems that increasingly influence how people find and choose businesses. \r\n \r\nYou can view the plan here: \r\nhttps://www.monkeydigital.co/ai-rankings/ \r\n \r\nIf you’d like to see whether this approach makes sense for your site, feel free to reach out directly — even a quick question is fine. Whatsapp: https://wa.link/b87jor \r\n \r\n \r\n \r\nBest regards, \r\nMike Andreas Gustafsson\r\n \r\nMonkey Digital \r\nmike@monkeydigital.co \r\nPhone/Whatsapp: +1 (775) 314-7914', '2026-01-09 02:23:36', '2026-01-09 02:23:36'),
(47, 'Mike Bernd Andersson', 'info@professionalseocleanup.com', '81689713959', 'Fix August Google Spam update ranking problems for free', 'Hi, \r\nWhile reviewing jineiyatechpos.com, we spotted toxic backlinks that could put your site at risk of a Google penalty. Especially that this Google SPAM update had a high impact in ranks. This is an easy and quick fix for you. Totally free of charge. No obligations. \r\n \r\nFix it now: \r\nhttps://www.professionalseocleanup.com/ \r\n \r\nNeed help or questions? Chat here: \r\nhttps://www.professionalseocleanup.com/whatsapp/ \r\n \r\nBest, \r\nMike Bernd Andersson\r\n \r\n+1 (855) 221-7591 \r\ninfo@professionalseocleanup.com', '2026-01-09 12:04:22', '2026-01-09 12:04:22'),
(48, 'Mike Miguel Larsen', 'mike@monkeydigital.co', '87137527595', 'Grow Your Website Traffic with Targeted Social Ads – Only $10 for 10K Visits!', 'Dear Webmaster, \r\n \r\nI wanted to check in with something that could seriously help your website’s traffic. We work with a trusted ad network that allows us to deliver genuine, geo-targeted social ads traffic for just $10 per 10,000 visits. \r\n \r\nThis isn\'t junk clicks—it’s engaged traffic, tailored to your preferred location and niche. \r\n \r\nWhat you get: \r\n \r\n10,000+ high-quality visitors for just $10 \r\nCountry-specific traffic for your chosen location \r\nScalability available based on your needs \r\nTrusted by SEO experts—we even use this for our SEO clients! \r\n \r\nReady to scale? Check out the details here: \r\nhttps://www.monkeydigital.co/product/country-targeted-traffic/ \r\n \r\nOr chat with us on WhatsApp: \r\nhttps://monkeydigital.co/whatsapp-us/ \r\n \r\nLet\'s get started today! \r\n \r\nBest, \r\nMike Miguel Larsen\r\n \r\nPhone/whatsapp: +1 (775) 314-7914', '2026-01-11 10:14:47', '2026-01-11 10:14:47'),
(49, 'Michael Williams', 'michaelswills2022@gmail.com', '84718635497', 'Re: Explore Funding Opportunities', 'Greetings, Mr./Ms., \r\n \r\nI’m Michael Williams from an investment consultancy. We connect clients globally with low interest loans to help achieve your goals. Whether for personal, business or project funding, we collaborate with reputable investors to turn your proposals into reality. Share your business plan and executive summary with us at: michael.williams@lotusfinconsults.com to explore funding options. \r\n \r\nSincerely, Michael Williams \r\nSenior Financial Consultant \r\nhttp://www.lotusfinanceconsults.com/', '2026-01-19 20:11:11', '2026-01-19 20:11:11'),
(50, 'Stephendef', 'jacksrenome@gmx.com', '86312157225', 'Derefhefjwdkifhgijfkwoddjeifj jiwdokdiwfheijfwjdiw jidjwksaodjegfijwokdaijdfe', 'Vertyowdiwjodko kofkosfjwgojfsjf oijwfwsfjowehgewjiofwj jewfkwkfdoeguhrfkadwknfew ijedkaoaswnfeugjfkadcajsfn jineiyatechpos.com', '2026-01-28 18:29:23', '2026-01-28 18:29:23'),
(51, 'Mike Tim Smith', 'info@professionalseocleanup.com', '84149728576', 'Fix August Google Spam update ranking problems for free', 'Hi, \r\nWhile reviewing jineiyatechpos.com, we spotted toxic backlinks that could put your site at risk of a Google penalty. Especially that this Google SPAM update had a high impact in ranks. This is an easy and quick fix for you. Totally free of charge. No obligations. \r\n \r\nFix it now: \r\nhttps://www.professionalseocleanup.com/ \r\n \r\nNeed help or questions? Chat here: \r\nhttps://www.professionalseocleanup.com/whatsapp/ \r\n \r\nBest, \r\nMike Tim Smith\r\n \r\n+1 (855) 221-7591 \r\ninfo@professionalseocleanup.com', '2026-02-04 21:40:25', '2026-02-04 21:40:25'),
(52, 'Mike Leon Wilson', 'mike@monkeydigital.co', '83884931275', 'Monkey Digital - SEO for AI discovery platforms', 'Hi, \r\n \r\nSearch is changing faster than most businesses realize. \r\n \r\nMore buyers are now discovering products and services through AI-driven platforms — not only traditional search results. This is why we created the AI Rankings SEO Plan at Monkey Digital. \r\n \r\nIt’s designed to help websites become clear, trusted, and discoverable by AI systems that increasingly influence how people find and choose businesses. \r\n \r\nYou can view the plan here: \r\nhttps://www.monkeydigital.co/ai-rankings/ \r\n \r\nIf you’d like to see whether this approach makes sense for your site, feel free to reach out directly — even a quick question is fine. Whatsapp: https://wa.link/b87jor \r\n \r\n \r\n \r\nBest regards, \r\nMike Leon Wilson\r\n \r\nMonkey Digital \r\nmike@monkeydigital.co \r\nPhone/Whatsapp: +1 (775) 314-7914', '2026-02-08 13:44:10', '2026-02-08 13:44:10'),
(53, 'Mike Jayden Kristiansen', 'info@professionalseocleanup.com', '81512174878', 'Fix August Google Spam update ranking problems for free', 'Hi, \r\nWhile reviewing jineiyatechpos.com, we spotted toxic backlinks that could put your site at risk of a Google penalty. Especially that this Google SPAM update had a high impact in ranks. This is an easy and quick fix for you. Totally free of charge. No obligations. \r\n \r\nFix it now: \r\nhttps://www.professionalseocleanup.com/ \r\n \r\nNeed help or questions? Chat here: \r\nhttps://www.professionalseocleanup.com/whatsapp/ \r\n \r\nBest, \r\nMike Jayden Kristiansen\r\n \r\n+1 (855) 221-7591 \r\ninfo@professionalseocleanup.com', '2026-02-09 01:54:55', '2026-02-09 01:54:55');

-- --------------------------------------------------------

--
-- Structure de la table `currency_settings`
--

CREATE TABLE `currency_settings` (
  `id` bigint UNSIGNED NOT NULL,
  `currencyName` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currencyCode` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `currencySymbol` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `customers`
--

CREATE TABLE `customers` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `mark` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customerName` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tel` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fidelite` tinyint NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `customers`
--

INSERT INTO `customers` (`id`, `tenant_id`, `mark`, `customerName`, `tel`, `address`, `email`, `fidelite`, `created_at`, `updated_at`) VALUES
(1, 3, 'KONAH', 'BAH ALPHA OUMAR', '15858952336', 'KKKK', NULL, 1, '2025-07-20 14:53:58', '2025-07-20 14:53:58'),
(2, 5, 'PTC', 'ALPHA OUMAR SOW', '0622704535', 'GUINEE CONAKRY', NULL, 1, '2025-08-18 13:55:55', '2025-08-18 13:55:55'),
(6, 4, 'ABD', 'DIALLO ELHADJ MAMADOU', '621534834', 'kobaya, C/Ratoma Conakry 几内亚 Guinea', NULL, 1, '2025-10-01 07:40:12', '2025-10-01 07:40:12'),
(7, 2, 'Omar', 'Oumar', '6637484&', 'Matoto', NULL, 1, '2025-10-05 13:50:52', '2025-10-05 13:50:52'),
(8, 4, 'IBRA86', 'IBRAHIMA BAH', '621534834', 'No. 7,XinShi Street, ShanShan Building, Room 505', NULL, 1, '2025-11-05 15:18:12', '2025-11-05 15:18:12'),
(9, 4, 'om', 'Omar Diallo', '13758230254', 'Xiasha hangzhou', NULL, 1, '2025-11-15 13:33:46', '2025-11-15 13:33:46'),
(10, 10, 'IB', 'Ibrahima Bah', '19837878383', 'Koloma, C/Ratoma', NULL, 1, '2025-12-17 06:14:50', '2025-12-17 06:14:50');

-- --------------------------------------------------------

--
-- Structure de la table `dettes`
--

CREATE TABLE `dettes` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `reference` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `endettement_date` date NOT NULL,
  `montant_total` double(20,2) NOT NULL,
  `montant_paid` double(20,2) NOT NULL,
  `reste` double(20,2) NOT NULL,
  `preuve` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default.png',
  `status` enum('pending','paid','cancel') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `notes` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `reference` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expense_categories_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `amount` double(20,2) NOT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `expenses`
--

INSERT INTO `expenses` (`id`, `tenant_id`, `reference`, `expense_categories_id`, `user_id`, `amount`, `status`, `description`, `created_at`, `updated_at`) VALUES
(2, 4, 'DEP2025110001', 2, 8, 100.00, 'Completed', 'paye electricite', '2025-11-13 11:26:59', '2025-11-13 11:26:59'),
(3, 4, 'DEP2025110002', 2, 8, 100000.00, 'Completed', 'j\'ai paye la facture d\'electricite de ce mois de novembre', '2025-11-15 13:35:58', '2025-11-15 13:35:58'),
(4, 10, 'DEP2025120001', 4, 28, 15000.00, 'Completed', 'dejeuner de 15000', '2025-12-17 06:19:30', '2025-12-17 06:19:30'),
(5, 6, 'DEP2026020001', 1, 31, 1995000.00, 'Selectionner le status', 'Dépenses Journalier\r\n (du 08-01 au 15-02-2026)--->1.520.000fg\r\nCharretiers ------> 70.000 fg\r\nAchat Cadenas ------> 380.000 fg\r\nAchat plastique ------> 25.000 fg\r\n          TOTAL= 1.995.000 fg', '2026-02-17 11:25:51', '2026-02-17 11:25:51');

-- --------------------------------------------------------

--
-- Structure de la table `expense_categories`
--

CREATE TABLE `expense_categories` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `categoryName` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `expense_categories`
--

INSERT INTO `expense_categories` (`id`, `tenant_id`, `slug`, `categoryName`, `created_at`, `updated_at`) VALUES
(1, 6, 'TRANSPORT CONTENAIRE', 'TRANSPORT CONTAINER', '2025-09-28 17:07:47', '2025-09-28 17:07:47'),
(2, 4, 'electricite', 'electricity', '2025-11-13 11:26:38', '2025-11-13 11:26:38'),
(3, 10, 'transport', 'Transport d\'un point a un autre', '2025-12-17 06:18:34', '2025-12-17 06:18:34'),
(4, 10, 'manger', 'Dejeuner des vendeurs', '2025-12-17 06:18:55', '2025-12-17 06:18:55');

-- --------------------------------------------------------

--
-- Structure de la table `factures`
--

CREATE TABLE `factures` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `numero_facture` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `quantity` int DEFAULT NULL,
  `montant_total` decimal(20,2) DEFAULT NULL,
  `avance` decimal(20,2) NOT NULL,
  `reste` decimal(20,2) DEFAULT NULL,
  `statut` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `livraison` enum('non livré','livré') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'non livré',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `factures`
--

INSERT INTO `factures` (`id`, `tenant_id`, `numero_facture`, `customer_id`, `store_id`, `quantity`, `montant_total`, `avance`, `reste`, `statut`, `livraison`, `notes`, `created_at`, `updated_at`) VALUES
(1, 3, '2025070001', 1, 1, 4, 660000.00, 0.00, 160000.00, 'pending', 'non livré', 'AVANCE RIEN', '2025-07-20 14:54:27', '2025-07-20 14:55:29'),
(2, 3, '2025070002', 1, 1, 9, 1350000.00, 500000.00, 850000.00, 'pending', 'non livré', 'Jjjj', '2025-07-20 15:15:10', '2025-07-20 15:15:10'),
(3, 3, '2025070003', 1, 1, 1, 560000.00, 0.00, 560000.00, 'pending', 'non livré', 'NO AVANCE', '2025-07-26 11:41:21', '2025-07-26 11:41:21'),
(4, 5, '2025080001', 2, 3, 3, 6600.00, 2000.00, 0.00, 'payé', 'livré', 'il a paye 2000 il reste a paye', '2025-08-18 13:56:42', '2025-08-18 13:58:55'),
(12, 2, '2025100001', 7, 9, 1, 1250.00, 0.00, 1250.00, 'pending', 'non livré', 'Il n’a rien payé', '2025-10-05 13:51:05', '2025-10-05 13:51:05'),
(13, 2, '2025100002', 7, 9, 2, 2500.00, 2500.00, 0.00, 'payé', 'livré', 'il a tout payé', '2025-10-05 13:54:15', '2025-10-05 13:54:15'),
(15, 5, '2025100002', 2, 3, 2, 60.00, 0.00, 60.00, 'pending', 'non livré', 'Rien paye', '2025-10-10 10:55:08', '2025-10-10 10:55:08'),
(28, 4, '2025110002', 6, 2, 10, 1030000.00, 100000.00, 930000.00, 'partial', 'non livré', 'ffff', '2025-11-01 08:01:47', '2025-11-01 08:01:47'),
(30, 4, '2025110003', 6, 2, 10, 1030000.00, 0.00, 1030000.00, 'pending', 'non livré', 'Paiement initial', '2025-11-01 08:49:48', '2025-11-01 08:49:48'),
(31, 4, '2025110004', 8, 2, 16, 2400000.00, 2000000.00, 400000.00, 'partial', 'non livré', 'Paiement Initial', '2025-11-05 15:18:35', '2025-11-05 15:19:43'),
(32, 4, '2025110005', 8, 2, 1, 104500.00, 50000.00, 54500.00, 'partial', 'non livré', 'rien paye', '2025-11-13 11:24:02', '2025-11-13 11:25:29'),
(33, 4, '2025110006', 6, 2, 2, 108000.00, 108000.00, 0.00, 'payé', 'livré', 'il na rien paye', '2025-11-15 13:29:04', '2025-11-15 13:31:42'),
(34, 4, '2025110007', 9, 10, 8, 301800.00, 50000.00, 251800.00, 'partial', 'non livré', 'il a paye une partie de la facture', '2025-11-15 13:34:06', '2025-11-15 13:34:06'),
(35, 4, '2025110008', 6, 2, 100, 6040000.00, 100000.00, 5940000.00, 'partial', 'non livré', 'Paiement Initial', '2025-11-15 18:27:31', '2025-11-15 20:09:28'),
(36, 4, '2025110009', 9, 10, 9, 568200.00, 568200.00, 0.00, 'payé', 'livré', 'Paiement Initial', '2025-11-17 14:07:04', '2025-11-17 14:08:42'),
(37, 4, '2025110010', 8, 2, 3, 245180.00, 0.00, 245180.00, 'pending', 'non livré', 'Paiement Initial', '2025-11-17 19:35:57', '2025-11-17 19:35:57'),
(38, 4, '2025110011', 9, 2, 100, 6552000.00, 0.00, 6552000.00, 'pending', 'non livré', 'Paiement Initial', '2025-11-18 10:49:11', '2025-11-18 10:49:11'),
(39, 4, '2025110012', 6, 2, 1000, 65520000.00, 65520000.00, 0.00, 'payé', 'livré', 'Paiement Initial', '2025-11-23 08:18:44', '2025-11-23 08:20:11'),
(40, 10, '2025120001', 10, 12, 3, 5850000.00, 0.00, 5850000.00, 'pending', 'non livré', 'Paiement Initial', '2025-12-17 06:16:40', '2025-12-17 06:16:40');

-- --------------------------------------------------------

--
-- Structure de la table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `ligne_commandes`
--

CREATE TABLE `ligne_commandes` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `achat_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `cartons` int NOT NULL DEFAULT '0',
  `quantity` int NOT NULL DEFAULT '0',
  `unit_price_purchase` decimal(20,2) NOT NULL DEFAULT '0.00',
  `total_price_purchase` decimal(20,2) NOT NULL DEFAULT '0.00',
  `unit_price_sale` decimal(20,2) NOT NULL DEFAULT '0.00',
  `montant_sale` decimal(20,2) NOT NULL DEFAULT '0.00',
  `ctn_price_sale` decimal(20,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `ligne_commandes`
--

INSERT INTO `ligne_commandes` (`id`, `tenant_id`, `achat_id`, `product_id`, `cartons`, `quantity`, `unit_price_purchase`, `total_price_purchase`, `unit_price_sale`, `montant_sale`, `ctn_price_sale`, `created_at`, `updated_at`) VALUES
(2, 3, 4, 169, 2, 8, 903444.00, 1806888.00, 550000.00, 4100000.00, 2050000.00, '2025-07-26 11:37:07', '2025-07-26 11:37:07'),
(3, 5, 5, 171, 10, 120, 20000.00, 200000.00, 2000.00, 220000.00, 24000.00, '2025-08-18 13:54:37', '2025-08-18 14:34:27'),
(18, 2, 33, 181, 20, 5760, 503.50, 10070.00, 527.81, 211122.20, 10556.11, '2025-10-05 13:42:01', '2025-10-05 13:42:53'),
(21, 5, 36, 170, 2, 8, 9400.00, 75200.00, 9400.00, 75200.00, 37600.00, '2025-10-10 10:50:32', '2025-10-10 10:50:32'),
(22, 5, 36, 170, 3, 18, 18800.00, 338400.00, 18800.00, 338400.00, 112800.00, '2025-10-10 10:50:32', '2025-10-10 10:50:32'),
(23, 5, 37, 211, 10, 40, 71496.00, 2859840.00, 4821496.00, 192859840.00, 19285984.00, '2025-10-10 11:13:48', '2025-10-10 11:13:48'),
(24, 5, 38, 211, 15, 60, 71496.00, 4289760.00, 153707.54, 9222452.25, 614830.15, '2025-10-10 11:22:43', '2025-10-10 11:22:43'),
(27, 4, 41, 213, 20, 2000, 100000.00, 200000000.00, 107500.00, 215000000.00, 10750000.00, '2025-10-18 14:11:36', '2025-10-18 14:11:36'),
(29, 4, 42, 213, 5, 500, 100000.00, 50000000.00, 175000.00, 87500000.00, 17500000.00, '2025-10-18 14:31:25', '2025-10-18 14:31:25'),
(31, 4, 45, 216, 50, 5000, 46500.00, 232500000.00, 50500.00, 252500000.00, 5050000.00, '2025-10-18 18:10:20', '2025-10-18 18:10:20'),
(32, 4, 46, 236, 5, 500, 63000.00, 31500000.00, 63000.00, 31500000.00, 6300000.00, '2025-10-23 17:20:46', '2025-10-23 17:20:46'),
(34, 4, 48, 213, 50, 5000, 46500.00, 232500000.00, 46650.00, 233250000.00, 4665000.00, '2025-11-01 08:01:09', '2025-11-01 08:01:09'),
(36, 4, 52, 213, 20, 2000, 55900.00, 111800000.00, 64233.33, 128466666.60, 6423333.33, '2025-11-05 15:14:51', '2025-11-05 15:14:51'),
(37, 4, 53, 213, 20, 2000, 55900.00, 111800000.00, 64233.33, 128466666.60, 6423333.33, '2025-11-05 15:15:08', '2025-11-05 15:15:08'),
(38, 4, 54, 213, 20, 2000, 55900.00, 111800000.00, 64233.33, 128466666.60, 6423333.33, '2025-11-05 15:15:21', '2025-11-05 15:15:21'),
(39, 4, 55, 213, 20, 2000, 55900.00, 111800000.00, 64233.33, 128466666.60, 6423333.33, '2025-11-05 15:15:51', '2025-11-05 15:15:51'),
(40, 4, 56, 213, 20, 2000, 55900.00, 111800000.00, 64233.33, 128466666.60, 6423333.33, '2025-11-05 15:16:04', '2025-11-05 15:16:04'),
(41, 4, 56, 214, 10, 240, 65000.00, 15600000.00, 99722.22, 23933333.30, 2393333.33, '2025-11-05 15:16:04', '2025-11-05 15:16:04'),
(42, 6, 57, 227, 7, 2499, 19600.00, 48980400.00, 32205.04, 80480400.00, 11497200.00, '2025-11-13 06:48:17', '2025-11-13 06:48:17'),
(43, 6, 58, 237, 8, 2752, 18200.00, 50086400.00, 31281.40, 86086400.00, 10760800.00, '2025-11-13 07:05:47', '2025-11-13 07:05:47'),
(46, 4, 61, 236, 5, 500, 49.35, 24675.00, 49.35, 24675.00, 4935.00, '2025-11-13 11:20:40', '2025-11-13 11:20:40'),
(47, 6, 62, 234, 1, 340, 68600.00, 23324000.00, 74482.35, 25324000.00, 25324000.00, '2025-11-13 13:27:24', '2025-11-13 13:27:24'),
(48, 6, 63, 218, 1, 570, 46200.00, 26334000.00, 50235.09, 28634000.00, 28634000.00, '2025-11-13 13:29:38', '2025-11-13 13:29:38'),
(49, 6, 64, 238, 1, 2000, 17500.00, 35000000.00, 19600.00, 39200000.00, 39200000.00, '2025-11-13 15:15:07', '2025-11-13 15:15:07'),
(50, 4, 71, 239, 100, 50000, 50000.00, 2500000000.00, 50400.00, 2520000000.00, 25200000.00, '2025-11-14 17:02:21', '2025-11-14 17:02:21'),
(51, 4, 72, 236, 5, 5, 7.00, 35.00, 7.00, 35.00, 7.00, '2025-11-15 13:21:19', '2025-11-15 13:21:19'),
(52, 4, 73, 240, 24, 2400, 117000.00, 280800000.00, 137000.00, 328800000.00, 13700000.00, '2025-11-15 13:26:10', '2025-11-15 13:26:10'),
(53, 4, 74, 241, 5, 500, 63000.00, 31500000.00, 73000.00, 36500000.00, 7300000.00, '2025-11-17 13:47:54', '2025-11-17 13:47:54'),
(54, 4, 74, 242, 5, 1500, 72000.00, 108000000.00, 75333.33, 113000000.00, 22600000.00, '2025-11-17 13:47:54', '2025-11-17 13:47:54'),
(55, 4, 75, 243, 5, 100, 23000.00, 2300000.00, 23000.00, 2300000.00, 460000.00, '2025-11-17 13:48:47', '2025-11-17 13:48:47'),
(56, 4, 76, 244, 10, 1000, 25000.00, 25000000.00, 25200.00, 25200000.00, 2520000.00, '2025-11-17 18:20:53', '2025-11-17 18:20:53'),
(58, 10, 78, 246, 180, 180, 1040000.00, 187200000.00, 1628235.29, 293082352.20, 1628235.29, '2025-12-17 06:09:37', '2025-12-17 06:09:37'),
(59, 10, 78, 247, 80, 80, 1300000.00, 104000000.00, 2476470.59, 198117647.20, 2476470.59, '2025-12-17 06:09:37', '2025-12-17 06:09:37'),
(60, 6, 79, 228, 1, 300, 28000.00, 8400000.00, 30333.33, 9100000.00, 9100000.00, '2026-02-16 07:16:33', '2026-02-16 07:16:33'),
(61, 6, 80, 220, 1, 680, 36400.00, 24752000.00, 40150.00, 27302000.00, 27302000.00, '2026-02-16 08:13:51', '2026-02-16 08:13:51'),
(62, 6, 81, 232, 1, 200, 26600.00, 5320000.00, 28850.00, 5770000.00, 5770000.00, '2026-02-16 08:30:31', '2026-02-16 08:30:31');

-- --------------------------------------------------------

--
-- Structure de la table `logistics`
--

CREATE TABLE `logistics` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `numeroPurchase` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `typeLogistic` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'conteneur',
  `store_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL,
  `depense` double(20,2) NOT NULL,
  `dateEmis` date NOT NULL,
  `dateFournis` date NOT NULL,
  `filePurchase` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_07_16_100548_create_tenants_table', 1),
(2, '2014_10_11_003047_create_roles_table', 1),
(3, '2014_10_12_000000_create_users_table', 1),
(4, '2014_10_12_100000_create_password_resets_table', 1),
(5, '2019_08_19_000000_create_failed_jobs_table', 1),
(6, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(7, '2024_06_26_023634_create_settings_table', 1),
(8, '2024_07_24_062154_create_payment_settings_table', 1),
(9, '2024_07_24_101813_create_currency_settings_table', 1),
(10, '2024_07_25_113846_create_places_table', 1),
(11, '2024_07_28_075653_create_customers_table', 1),
(12, '2024_07_30_115912_create_stores_table', 1),
(13, '2024_07_31_122944_create_expense_categories_table', 1),
(14, '2024_07_31_154910_create_categories_table', 1),
(15, '2024_08_01_101449_create_products_table', 1),
(16, '2024_08_06_153007_create_logistics_table', 1),
(17, '2024_08_06_153412_create_purchases_table', 1),
(18, '2024_08_09_071551_create_factures_table', 1),
(19, '2024_08_09_073416_create_sales_table', 1),
(20, '2024_08_09_184119_create_payments_table', 1),
(21, '2025_01_28_084252_create_temoignages_table', 1),
(22, '2025_01_28_091306_create_category_products_table', 1),
(23, '2025_01_28_144930_create_store_products_table', 1),
(24, '2025_01_28_144931_create_stock_transfers_table', 1),
(25, '2025_03_21_095229_create_companies_table', 1),
(26, '2025_03_21_135033_create_expenses_table', 1),
(27, '2025_06_24_183859_create_dettes_table', 1),
(28, '2025_06_24_185537_create_payment_dettes_table', 1),
(29, '2025_07_16_101031_create_abonements_table', 1),
(30, '2025_07_17_003113_create_achats_table', 1),
(31, '2025_07_17_122430_create_contacts_table', 1),
(32, '2025_07_18_030553_create_ligne_commandes_tablel', 1),
(33, '2025_09_27_100502_add_tenant_unique_indexes', 2),
(34, '2025_10_01_034815_add_column_to_products', 3),
(35, '2025_10_01_034844_add_column_to_achats', 3),
(36, '2025_11_17_180536_add_column_price_sale_on_table', 4);

-- --------------------------------------------------------

--
-- Structure de la table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `payments`
--

CREATE TABLE `payments` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `facture_id` bigint UNSIGNED NOT NULL,
  `versement` decimal(20,2) NOT NULL,
  `total_paye` decimal(20,2) NOT NULL,
  `reste` decimal(20,2) NOT NULL,
  `paid_by` enum('cash','check','orange money') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cash',
  `note` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `payments`
--

INSERT INTO `payments` (`id`, `tenant_id`, `facture_id`, `versement`, `total_paye`, `reste`, `paid_by`, `note`, `created_at`, `updated_at`) VALUES
(1, 3, 1, 0.00, 0.00, 660000.00, 'cash', 'un premier versement de 0 effectué lors de l\'emission de la facture comme avance.', '2025-07-20 14:54:27', '2025-07-20 14:54:27'),
(2, 3, 1, 500000.00, 500000.00, 160000.00, 'cash', 'KKKK', '2025-07-20 14:55:29', '2025-07-20 14:55:29'),
(3, 3, 2, 500000.00, 500000.00, 850000.00, 'cash', 'un premier versement de 500000 effectué lors de l\'emission de la facture comme avance.', '2025-07-20 15:15:10', '2025-07-20 15:15:10'),
(4, 3, 3, 0.00, 0.00, 560000.00, 'cash', 'un premier versement de 0 effectué lors de l\'emission de la facture comme avance.', '2025-07-26 11:41:21', '2025-07-26 11:41:21'),
(5, 5, 4, 2000.00, 2000.00, 4600.00, 'cash', 'un premier versement de 2000 effectué lors de l\'emission de la facture comme avance.', '2025-08-18 13:56:42', '2025-08-18 13:56:42'),
(6, 5, 4, 4600.00, 6600.00, 0.00, 'orange money', 'jjjj', '2025-08-18 13:58:55', '2025-08-18 13:58:55'),
(11, 2, 12, 0.00, 0.00, 1250.00, 'cash', 'un premier versement de 0 effectué lors de l\'emission de la facture comme avance.', '2025-10-05 13:51:05', '2025-10-05 13:51:05'),
(12, 2, 13, 2500.00, 2500.00, 0.00, 'cash', 'un premier versement de 2500 effectué lors de l\'emission de la facture comme avance.', '2025-10-05 13:54:15', '2025-10-05 13:54:15'),
(15, 5, 15, 0.00, 0.00, 60.00, 'cash', 'un premier versement de 0 effectué lors de l\'emission de la facture comme avance.', '2025-10-10 10:55:08', '2025-10-10 10:55:08'),
(22, 4, 28, 100000.00, 100000.00, 930000.00, 'cash', 'un premier versement de 100000 effectué lors de l\'emission de la facture comme avance.', '2025-11-01 08:01:47', '2025-11-01 08:01:47'),
(23, 4, 30, 0.00, 0.00, 1030000.00, 'cash', 'un premier versement de 0 effectué lors de l\'émission de la facture comme avance.', '2025-11-01 08:49:48', '2025-11-01 08:49:48'),
(24, 4, 31, 0.00, 0.00, 2400000.00, 'cash', 'un premier versement de 0 effectué lors de l\'émission de la facture comme avance.', '2025-11-05 15:18:35', '2025-11-05 15:18:35'),
(25, 4, 31, 2000000.00, 2000000.00, 400000.00, 'cash', 'paiement de 2millions cash', '2025-11-05 15:19:43', '2025-11-05 15:19:43'),
(26, 4, 32, 0.00, 0.00, 104500.00, 'cash', 'un premier versement de 0 effectué lors de l\'émission de la facture comme avance.', '2025-11-13 11:24:02', '2025-11-13 11:24:02'),
(27, 4, 32, 50000.00, 50000.00, 54500.00, 'cash', 'partiel paye', '2025-11-13 11:25:29', '2025-11-13 11:25:29'),
(28, 4, 33, 0.00, 0.00, 108000.00, 'cash', 'un premier versement de 0 effectué lors de l\'émission de la facture comme avance.', '2025-11-15 13:29:04', '2025-11-15 13:29:04'),
(29, 4, 33, 50000.00, 50000.00, 58000.00, 'orange money', 'il a paye 500000 fg', '2025-11-15 13:30:42', '2025-11-15 13:30:42'),
(30, 4, 33, 58000.00, 108000.00, 0.00, 'check', 'il a tout paye', '2025-11-15 13:31:42', '2025-11-15 13:31:42'),
(31, 4, 34, 50000.00, 50000.00, 251800.00, 'cash', 'un premier versement de 50000 effectué lors de l\'émission de la facture comme avance.', '2025-11-15 13:34:06', '2025-11-15 13:34:06'),
(32, 4, 35, 0.00, 0.00, 5644000.00, 'cash', 'un premier versement de 0 effectué lors de l\'émission de la facture comme avance.', '2025-11-15 18:27:31', '2025-11-15 19:07:09'),
(33, 4, 35, 100000.00, 100000.00, 5940000.00, 'cash', 'Mise à jour de l\'avance pour la facture N° 2025110008', '2025-11-15 20:09:28', '2025-11-15 20:09:28'),
(34, 4, 36, 500000.00, 500000.00, 68200.00, 'cash', 'un premier versement de 500000 effectué lors de l\'émission de la facture comme avance.', '2025-11-17 14:07:04', '2025-11-17 14:07:04'),
(35, 4, 36, 68200.00, 568200.00, 0.00, 'orange money', 'il a tout paye', '2025-11-17 14:08:42', '2025-11-17 14:08:42'),
(36, 4, 37, 0.00, 0.00, 245180.00, 'cash', 'un premier versement de 0 effectué lors de l\'émission de la facture comme avance.', '2025-11-17 19:35:57', '2025-11-17 19:35:57'),
(37, 4, 38, 0.00, 0.00, 6552000.00, 'cash', 'un premier versement de 0 effectué lors de l\'émission de la facture comme avance.', '2025-11-18 10:49:11', '2025-11-18 10:49:11'),
(38, 4, 39, 0.00, 0.00, 65520000.00, 'cash', 'un premier versement de 0 effectué lors de l\'émission de la facture comme avance.', '2025-11-23 08:18:44', '2025-11-23 08:18:44'),
(39, 4, 39, 65520000.00, 65520000.00, 0.00, 'cash', 'yyy', '2025-11-23 08:19:57', '2025-11-23 08:19:57'),
(40, 10, 40, 0.00, 0.00, 5850000.00, 'cash', 'un premier versement de 0 effectué lors de l\'émission de la facture comme avance.', '2025-12-17 06:16:40', '2025-12-17 06:16:40');

-- --------------------------------------------------------

--
-- Structure de la table `payment_dettes`
--

CREATE TABLE `payment_dettes` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `reference` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dette_id` bigint UNSIGNED NOT NULL,
  `versement` decimal(20,2) NOT NULL,
  `paid_by` enum('cash','check','orange money') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cash',
  `notes` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `payment_settings`
--

CREATE TABLE `payment_settings` (
  `id` bigint UNSIGNED NOT NULL,
  `typeName` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `places`
--

CREATE TABLE `places` (
  `id` bigint UNSIGNED NOT NULL,
  `placeName` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `countryName` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `places`
--

INSERT INTO `places` (`id`, `placeName`, `countryName`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Conakry', 'Guinea', 'Capitale de la Guinee', NULL, NULL),
(2, 'Labe', 'Guinea', 'Ville de la Guinee', NULL, NULL),
(3, 'Monrovia', 'Liberia', 'Capitale du Liberia', NULL, NULL),
(4, 'KINDIA', 'Guinea', 'GARE ROUTIÈRE KINDIA', '2025-10-05 13:18:09', '2025-10-05 13:18:09');

-- --------------------------------------------------------

--
-- Structure de la table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `libelle` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sku` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `qtityCtn` int NOT NULL DEFAULT '0',
  `price` double(20,2) NOT NULL DEFAULT '0.00',
  `price_sale` decimal(15,2) DEFAULT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ib profile.jpg',
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `cbm` double NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `products`
--

INSERT INTO `products` (`id`, `tenant_id`, `libelle`, `sku`, `qtityCtn`, `price`, `price_sale`, `image`, `description`, `created_at`, `updated_at`, `cbm`) VALUES
(1, 3, 'RESTAR SOLAIR', 'B01', 1, 0.00, NULL, '1753022767.jpg', 'PANNEAU SOLAIR 250w', '2025-07-20 14:46:07', '2025-07-20 14:46:07', 0),
(2, 3, 'PANNEAU SOLAIRE', 'PANNEAU SOLAIRE', 1, 0.00, NULL, '1753023169_product_1.jpg', 'PANNEAU SOLAIRE', '2025-07-20 14:52:49', '2025-07-20 14:52:49', 0),
(3, 3, 'Interrupteur', 'K-7811', 200, 0.00, NULL, '1753190360.jpeg', 'POWER KONNECT', '2025-07-22 13:19:20', '2025-07-22 13:19:20', 0),
(7, 3, 'Interrupteur', 'K-7812', 200, 0.00, NULL, '1753257281.jpeg', 'Crannot électrique', '2025-07-23 07:54:41', '2025-07-23 07:54:41', 0),
(8, 3, 'Interrupteur', 'K-7822', 200, 0.00, NULL, '1753257362.jpeg', 'Crannot', '2025-07-23 07:56:02', '2025-07-23 07:56:02', 0),
(9, 3, 'PRISE ÉLECTRIQUE', 'K-7820', 200, 0.00, NULL, '1753257460.jpeg', 'Crannot', '2025-07-23 07:57:40', '2025-07-23 08:53:20', 0),
(10, 3, 'PRISE ELECTRIUQUE', 'K-7830', 200, 0.00, NULL, '1753257579.jpeg', 'Crannot', '2025-07-23 07:59:39', '2025-07-23 08:57:16', 0),
(11, 3, 'Prise de wifi', 'K-7860', 200, 0.00, NULL, '1753257652.jpeg', 'Crannot', '2025-07-23 08:00:52', '2025-07-23 08:00:52', 0),
(12, 3, 'PRISE ELECTRIUQUE', '6013', 200, 0.00, NULL, '1753257707.jpeg', 'Crannot', '2025-07-23 08:01:47', '2025-07-23 08:57:45', 0),
(13, 3, 'Interrupteur', '6011', 200, 0.00, NULL, '1753257757.jpeg', 'Crannot', '2025-07-23 08:02:37', '2025-07-23 08:02:37', 0),
(14, 3, 'Interrupteur', '6012', 200, 0.00, NULL, '1753257858.jpeg', 'Crannot', '2025-07-23 08:04:18', '2025-07-23 08:04:18', 0),
(15, 3, 'Douille simple', '823-w', 1000, 0.00, NULL, '1753257935.jpeg', 'Crannot', '2025-07-23 08:05:35', '2025-07-23 08:07:00', 0),
(16, 3, 'Inverseur', '2P-100A', 24, 0.00, NULL, '1753258215.jpeg', 'CRAUNOT', '2025-07-23 08:10:15', '2025-07-23 08:10:15', 0),
(17, 3, 'Inverseur', '4P-100A', 8, 0.00, NULL, '1753258405.jpeg', 'CRAUNOT', '2025-07-23 08:13:25', '2025-07-23 08:13:25', 0),
(18, 3, 'Inverseur', '4P-160A', 8, 0.00, NULL, '1753258470.jpeg', 'CRAUNOT', '2025-07-23 08:14:30', '2025-07-23 08:14:30', 0),
(19, 3, 'INVERSEUR', '4P-225A', 4, 0.00, NULL, '1753258568.jpeg', 'CRAUNOT', '2025-07-23 08:16:08', '2025-07-23 08:16:08', 0),
(20, 3, 'INVERSEUR', '200*155*80', 40, 0.00, NULL, '1753258667.jpeg', 'CRAUNOT', '2025-07-23 08:17:47', '2025-07-23 08:17:47', 0),
(21, 3, 'INVERSEUR', '100*100*70', 100, 0.00, NULL, '1753258712.jpeg', 'CRAUNOT', '2025-07-23 08:18:32', '2025-07-23 08:18:32', 0),
(22, 3, 'INVERSEUR', '85*85*50', 200, 0.00, NULL, '1753258755.jpeg', 'CRAUNOT', '2025-07-23 08:19:15', '2025-07-23 08:19:15', 0),
(23, 3, 'INVERSEUR', '2316', 120, 0.00, NULL, '1753258802.jpeg', 'CRAUNOT', '2025-07-23 08:20:02', '2025-07-23 08:20:02', 0),
(24, 3, 'DUILLE SIMPLE', '803-M', 1000, 0.00, NULL, '1753258944.jpeg', 'CRAUNOT', '2025-07-23 08:22:24', '2025-07-23 08:22:24', 0),
(25, 3, 'DUILLE PLAFOND', '812', 600, 0.00, NULL, '1753259006.jpeg', 'CRAUNOT', '2025-07-23 08:23:26', '2025-07-23 08:23:26', 0),
(26, 3, 'BOÎTE D’ENCADREMENT', '2001', 1000, 0.00, NULL, '1753259147.jpeg', 'CRAUNOT', '2025-07-23 08:25:47', '2025-07-23 08:28:08', 0),
(27, 3, 'PRISE ÉLECTRIQUE SIMPLE', '537', 240, 0.00, NULL, '1753259211.jpeg', 'CRAUNOT', '2025-07-23 08:26:51', '2025-07-23 08:26:51', 0),
(30, 3, 'RESSO ÉLECTRIQUE', 'BM-100B-1000W', 10, 0.00, NULL, '1753259565.jpeg', 'BOMA', '2025-07-23 08:32:45', '2025-07-23 08:32:45', 0),
(31, 3, 'PRISE SIMPLE', '168-4.8mm', 600, 0.00, NULL, '1753259595.jpeg', 'CRAUNOT', '2025-07-23 08:33:15', '2025-07-23 08:33:15', 0),
(32, 3, 'PRISE SIMPLE', '605-4.8mm', 600, 0.00, NULL, '1753259676.jpeg', 'CRAUNOT', '2025-07-23 08:34:36', '2025-07-23 08:34:36', 0),
(33, 3, 'BOITE D’ENCADREMENT', '2014', 500, 0.00, NULL, '1753259859.jpeg', 'CRAUNOT', '2025-07-23 08:37:39', '2025-07-23 08:37:39', 0),
(34, 3, 'POINTE D’ATTACHE FILS', '8mm', 300, 0.00, NULL, '1753259949.jpeg', 'CRAUNOT', '2025-07-23 08:39:09', '2025-07-23 08:39:09', 0),
(35, 3, 'POINTE D’ATTACHE FILS', '9mm', 200, 0.00, NULL, '1753260047.jpeg', 'CRAUNOT', '2025-07-23 08:40:47', '2025-07-23 08:40:47', 0),
(36, 3, 'POINTE D’ATTACHE', '10mm', 200, 0.00, NULL, '1753260119.jpeg', 'CRAUNOT', '2025-07-23 08:41:59', '2025-07-23 08:41:59', 0),
(37, 3, 'POINTE D’ATTACHE', '12mm', 150, 0.00, NULL, '1753260168.jpeg', 'CRAUNOT', '2025-07-23 08:42:48', '2025-07-23 08:42:48', 0),
(38, 3, 'ADAPTATEUR', '022-E27', 1000, 0.00, NULL, '1753260310.jpeg', 'CRAUNOT', '2025-07-23 08:45:10', '2025-07-23 08:45:10', 0),
(40, 3, 'PRISE SIMPLE', '4083', 600, 0.00, NULL, '1753260616.jpeg', 'CRAUNOT', '2025-07-23 08:50:16', '2025-07-23 08:50:16', 0),
(41, 3, 'GAZINIERE', 'BM-301', 1, 0.00, NULL, '1753260737.jpeg', 'BOMA', '2025-07-23 08:52:17', '2025-07-23 08:52:17', 0),
(42, 3, 'INTERRUPTEUR', '5081', 600, 0.00, NULL, '1753260742.jpeg', 'CRAUNOT', '2025-07-23 08:52:22', '2025-07-23 08:52:22', 0),
(43, 3, 'GAZINIERE', 'BM-307', 1, 0.00, NULL, '1753260928.jpeg', 'BOMA', '2025-07-23 08:55:28', '2025-07-23 08:55:28', 0),
(44, 3, 'FICHE MALE', '6096', 400, 0.00, NULL, '1753261044.jpeg', 'CRAUNOT', '2025-07-23 08:57:24', '2025-07-23 08:57:24', 0),
(45, 3, 'BOUILLOIRE ÉLECTRONIQUE', 'BM-0403', 16, 0.00, NULL, '1753261084.jpeg', 'BOMA', '2025-07-23 08:58:04', '2025-07-23 08:59:29', 0),
(46, 3, 'FICHE FEMALE', '6095', 400, 0.00, NULL, '1753261132.jpeg', 'CRAUNOT', '2025-07-23 08:58:52', '2025-07-23 08:58:52', 0),
(47, 3, 'ADAPTATEUR POINTE', '6mm', 100, 0.00, NULL, '1753261245.jpeg', 'CRAUNOT', '2025-07-23 09:00:45', '2025-07-23 09:00:45', 0),
(50, 3, 'CAFETIÈRE', 'BM-1703', 16, 0.00, NULL, '1753261485.jpeg', 'BOMA', '2025-07-23 09:04:45', '2025-07-23 09:04:45', 0),
(53, 3, 'PROJECTEUR OPTIQUE', '609-1', 10, 0.00, NULL, '1753261818.jpeg', 'CRAUNOT', '2025-07-23 09:10:18', '2025-07-23 09:10:18', 0),
(54, 3, 'PROJECTEUR OPTIQUE', '609-2', 10, 0.00, NULL, '1753261899.jpeg', 'CRAUNOT', '2025-07-23 09:11:39', '2025-07-23 09:11:39', 0),
(55, 3, 'PROJECTEUR OPTIQUE', '609-3', 5, 0.00, NULL, '1753261963.jpeg', 'CRAUNOT', '2025-07-23 09:12:43', '2025-07-23 09:12:43', 0),
(56, 3, 'LUMIÈRE PROJECTIVE LENTILLE', '609-4', 5, 0.00, NULL, '1753262050.jpeg', 'CRAUNOT', '2025-07-23 09:14:10', '2025-07-23 09:14:10', 0),
(57, 3, 'CAFETIÈRE', 'BM-005', 12, 0.00, NULL, '1753262059.jpeg', 'BOMA', '2025-07-23 09:14:19', '2025-07-23 09:14:19', 0),
(58, 3, 'LUMIÈRE PROJECTIVE LENTILLE', '609-5', 10, 0.00, NULL, '1753262149.jpeg', 'CRAUNOT', '2025-07-23 09:15:49', '2025-07-23 09:15:49', 0),
(59, 3, 'LUMIÈRE PROJECTIVE LENTILLE', '609-6', 5, 0.00, NULL, '1753262220.jpeg', 'CRAUNOT', '2025-07-23 09:17:00', '2025-07-23 09:17:00', 0),
(60, 3, 'MICRO-ONDE', 'BM-20MX82-L', 1, 0.00, NULL, '1753262292.jpeg', 'BOMA', '2025-07-23 09:18:12', '2025-07-23 09:18:12', 0),
(61, 3, 'TORCHE RECHARGEABLE', '609-7', 120, 0.00, NULL, '1753262411.jpeg', 'CRAUNOT', '2025-07-23 09:20:11', '2025-07-23 11:05:50', 0),
(62, 3, 'MICRO-ONDE COULEUR BLANCHE', 'BM-C20MXP23', 1, 0.00, NULL, '1753262424.jpeg', 'BOMA', '2025-07-23 09:20:24', '2025-07-23 09:20:24', 0),
(63, 3, 'AMPOULE', '609-8', 100, 0.00, NULL, '1753262461.jpeg', 'CRAUNOT', '2025-07-23 09:21:01', '2025-07-23 09:21:01', 0),
(64, 3, 'AMPOULE', '609-9', 50, 0.00, NULL, '1753262517.jpeg', 'CRAUNOT', '2025-07-23 09:21:57', '2025-07-23 09:21:57', 0),
(65, 3, 'AMPOULE', '609-10', 50, 0.00, NULL, '1753262558.jpeg', 'CRAUNOT', '2025-07-23 09:22:38', '2025-07-23 09:22:38', 0),
(66, 3, 'FOUR A MICRO-ONDES', 'BL-C28PXP02', 1, 0.00, NULL, '1753262603.jpeg', 'BOMA', '2025-07-23 09:23:23', '2025-07-23 09:23:23', 0),
(67, 3, 'AMPOULE', '609-11', 50, 0.00, NULL, '1753262607.jpeg', 'CRAUNOT', '2025-07-23 09:23:27', '2025-07-23 09:23:27', 0),
(68, 3, 'AMPOULE', '609-12', 30, 0.00, NULL, '1753262652.jpeg', 'CRAUNOT', '2025-07-23 09:24:12', '2025-07-23 09:24:12', 0),
(69, 3, 'FOUR', 'BM-50B-ZF', 1, 0.00, NULL, '1753262714.jpeg', 'BOMA', '2025-07-23 09:25:15', '2025-07-23 09:25:15', 0),
(70, 3, 'PETITE AMPOULE BLANCHE', '609-13', 100, 0.00, NULL, '1753262767.jpeg', 'CRAUNOT', '2025-07-23 09:26:07', '2025-07-23 09:26:07', 0),
(71, 3, 'FOUR ELECTRIC', 'BM-45G-ZF', 1, 0.00, NULL, '1753262836.jpeg', 'BOMA', '2025-07-23 09:27:16', '2025-07-23 09:27:16', 0),
(72, 3, 'AMPOULE DOUBLE COULEUR', '609-14', 200, 0.00, NULL, '1753262857.jpeg', 'CRAUNOT', '2025-07-23 09:27:37', '2025-07-23 09:27:37', 0),
(73, 3, 'FRITEUSE À AIR', 'BM-789', 2, 0.00, NULL, '1753262925.jpeg', 'BOMA', '2025-07-23 09:28:45', '2025-07-23 09:28:45', 0),
(74, 3, 'AMPOULE DOUBLE COULEUR', '609-15', 200, 0.00, NULL, '1753262934.jpeg', 'CRAUNOT', '2025-07-23 09:28:54', '2025-07-23 09:28:54', 0),
(75, 3, 'STAND MIXER 12l', 'SF-8082', 1, 0.00, NULL, '1753263093.png', 'SONIFER', '2025-07-23 09:31:33', '2025-07-23 09:31:33', 0),
(76, 3, 'MACHINE A LAVER', 'BM-126', 1, 0.00, NULL, '1753263096.jpeg', 'BOMA', '2025-07-23 09:31:36', '2025-07-23 09:31:36', 0),
(77, 3, 'STAND MIXER 7l', 'SF-8076', 1, 0.00, NULL, '1753263167.png', 'SONIFER', '2025-07-23 09:32:47', '2025-07-23 09:32:47', 0),
(78, 3, 'ROBOT CULINAIRE', 'BM-6182', 4, 0.00, NULL, '1753263179.jpeg', 'BOMA', '2025-07-23 09:32:59', '2025-07-23 09:32:59', 0),
(79, 3, 'MIXEUR', 'BM-996', 2, 0.00, NULL, '1753263261.jpeg', 'BOMA', '2025-07-23 09:34:21', '2025-07-23 09:34:21', 0),
(80, 3, 'COFFEE MAKER', 'SF-3590', 1, 0.00, NULL, '1753263271.png', 'SONIFER', '2025-07-23 09:34:31', '2025-07-23 09:34:31', 0),
(81, 3, 'COFFEE MAKER', 'SF–3528', 2, 0.00, NULL, '1753263492.png', 'SONIFER', '2025-07-23 09:38:12', '2025-07-23 09:40:53', 0),
(82, 3, 'RÉGULATEUR DE TENSION', 'YFVR-2000', 4, 0.00, NULL, '1753263596.jpeg', 'YAKI', '2025-07-23 09:39:56', '2025-07-23 09:39:56', 0),
(83, 3, 'RÉGULATEUR TENSION', 'YFVR-1500', 4, 0.00, NULL, '1753263708.jpeg', 'YAKI', '2025-07-23 09:41:48', '2025-07-23 09:41:48', 0),
(84, 3, 'SLOW JUICER', 'SF-5538S', 4, 0.00, NULL, '1753263783.png', 'SONIFER', '2025-07-23 09:43:03', '2025-07-23 09:43:03', 0),
(85, 3, 'MACHINE DE GLACE', 'SF-6525', 1, 0.00, NULL, '1753263845.png', 'SONIFER', '2025-07-23 09:44:05', '2025-07-23 11:03:07', 0),
(88, 3, 'RÉGULATEUR TENSION', 'YFV-1000', 4, 0.00, NULL, '1753263952.jpeg', 'YAKI', '2025-07-23 09:45:52', '2025-07-23 09:45:52', 0),
(89, 3, 'CARPET CLEANER', 'SF-2246', 1, 0.00, NULL, '1753264063.png', 'SONIFER', '2025-07-23 09:47:43', '2025-07-23 09:47:43', 0),
(90, 3, 'PORTABLE CARPET CLEANER', 'SF-2251', 2, 0.00, NULL, '1753264128.png', 'SONIFER', '2025-07-23 09:48:48', '2025-07-23 09:48:48', 0),
(91, 3, 'STABILISATEURS DE TENSIONS', 'YGVR 3000VA2', 2, 0.00, NULL, '1753264129.jpeg', 'YAKI', '2025-07-23 09:48:49', '2025-07-23 09:48:49', 0),
(92, 3, 'STABILISATEURS DE TENSION', 'YGVR 5000VA', 2, 0.00, NULL, '1753264206.jpeg', 'YAKI', '2025-07-23 09:50:06', '2025-07-23 09:50:06', 0),
(93, 3, 'VACUUM CLEANER', 'SF-2253', 4, 0.00, NULL, '1753264210.png', 'SONIFER', '2025-07-23 09:50:10', '2025-07-23 09:50:10', 0),
(94, 3, 'COFFEE MAKER', 'SF-3547', 4, 0.00, NULL, '1753264276.png', 'SONIFER', '2025-07-23 09:51:16', '2025-07-23 09:51:16', 0),
(95, 3, 'RÉGULATEUR DE TENSION', 'YFVR 3000', 1, 0.00, NULL, '1753264309.jpeg', 'YAKI', '2025-07-23 09:51:49', '2025-07-23 09:51:49', 0),
(96, 3, '38l ELECTRIC OVEN', 'SF-4044', 1, 0.00, NULL, '1753264412.png', 'SONIFER', '2025-07-23 09:53:32', '2025-07-23 09:53:32', 0),
(97, 3, 'PRISE MURALE', 'Y4226S', 200, 0.00, NULL, '1753264417.jpeg', 'YAKI', '2025-07-23 09:53:37', '2025-07-23 09:53:37', 0),
(98, 3, 'PRISE MURALE', 'Y4223S', 200, 0.00, NULL, '1753264469.jpeg', 'YAKI', '2025-07-23 09:54:29', '2025-07-23 09:54:29', 0),
(99, 3, 'CITRUS JUICER', 'SF-5523', 6, 0.00, NULL, '1753264480.png', 'SONIFER', '2025-07-23 09:54:40', '2025-07-23 09:54:40', 0),
(100, 3, 'MEAT GRINDER', 'SF-5018', 6, 0.00, NULL, '1753264612.png', 'SONIFER', '2025-07-23 09:56:52', '2025-07-23 09:56:52', 0),
(101, 3, 'INTERRUPTEUR MURAL', 'Y5221/10', 200, 0.00, NULL, '1753264659.jpeg', 'YAKI', '2025-07-23 09:57:39', '2025-07-23 09:57:39', 0),
(102, 3, 'INTERUPTEUR MURAL', 'Y5222/10', 200, 0.00, NULL, '1753264766.jpeg', 'YAKI', '2025-07-23 09:59:26', '2025-07-23 09:59:26', 0),
(103, 3, 'INTERUPTEUR MURAL', 'Y5222/20', 200, 0.00, NULL, '1753266203.jpeg', 'YAKI', '2025-07-23 10:23:23', '2025-07-23 10:23:23', 0),
(104, 3, 'GRINDER A VIANDE', 'SF-5015', 2, 0.00, NULL, '1753266338.png', 'SONIFER', '2025-07-23 10:25:38', '2025-07-23 10:32:12', 0),
(105, 3, 'INTERUPTEUR', 'Y3551/10WG', 200, 0.00, NULL, '1753266455.jpeg', 'YAKI', '2025-07-23 10:27:35', '2025-07-23 10:27:35', 0),
(106, 3, 'INTERUPTEUR', 'Y3552/20WG', 200, 0.00, NULL, '1753266686.jpeg', 'YAKI', '2025-07-23 10:31:26', '2025-07-23 10:31:26', 0),
(107, 3, 'PRISE MURALE', 'Y3446WG', 200, 0.00, NULL, '1753266802.jpeg', 'YAKI', '2025-07-23 10:33:22', '2025-07-23 10:33:22', 0),
(108, 3, 'BOUILLOIRE ÉLECTRIQUE 2,5l', 'SF-2097', 12, 0.00, NULL, '1753266814.png', 'SONIFER', '2025-07-23 10:33:34', '2025-07-23 10:33:34', 0),
(109, 3, 'PRISE MURAL', 'Y3443WG', 200, 0.00, NULL, '1753266902.jpeg', 'YAKI', '2025-07-23 10:35:02', '2025-07-23 10:35:02', 0),
(110, 3, 'MACHINE A CAFÉ', 'SF-3579', 4, 0.00, NULL, '1753266916.png', 'SONIFER', '2025-07-23 10:35:16', '2025-07-23 10:35:16', 0),
(111, 3, 'ASPIRATEUR', 'SF-2247', 6, 0.00, NULL, '1753267000.png', 'SONIFER', '2025-07-23 10:36:40', '2025-07-23 10:36:40', 0),
(113, 3, 'ASPIRATEUR', 'SF-2239', 4, 0.00, NULL, '1753267353.png', 'SONIFER', '2025-07-23 10:42:33', '2025-07-23 10:42:33', 0),
(114, 3, 'FICHES MAL', 'Y6096G', 400, 0.00, NULL, '1753267476.jpeg', 'YAKI', '2025-07-23 10:44:36', '2025-07-23 10:44:36', 0),
(115, 3, 'NETTOYEUR A VAPEUR MULTIFONCTIONNEL', 'SF-2256', 8, 0.00, NULL, '1753267569.png', 'SONIFER', '2025-07-23 10:46:09', '2025-07-23 10:46:09', 0),
(116, 3, 'FICHES FEMELLE', 'Y6095G', 400, 0.00, NULL, '1753267617.jpeg', 'YAKI', '2025-07-23 10:46:57', '2025-07-23 10:46:57', 0),
(117, 3, 'MIXEUR', 'SF-8118', 6, 0.00, NULL, '1753267780.png', 'SONIFER', '2025-07-23 10:49:40', '2025-07-23 10:49:40', 0),
(118, 3, 'Rallonge', 'Y1133/1 FS', 80, 0.00, NULL, '1753267837.jpeg', 'YAKI', '2025-07-23 10:50:37', '2025-07-23 10:50:37', 0),
(119, 3, 'FER A VAPEUR ÉLECTRIQUE', 'SF-1017', 2, 0.00, NULL, '1753267877.png', 'SONIFER', '2025-07-23 10:51:17', '2025-07-23 10:51:17', 0),
(120, 3, 'FER ÉLECTRIQUE', 'SF-9142B', 10, 0.00, NULL, '1753267972.png', 'SONIFER', '2025-07-23 10:52:52', '2025-07-23 10:52:52', 0),
(121, 3, 'Rallonge', 'Y1134/1 FS', 80, 0.00, NULL, '1753268031.jpeg', 'YAKI', '2025-07-23 10:53:51', '2025-07-23 10:53:51', 0),
(122, 3, 'FER ÉLECTRIQUE', 'SF-9034', 10, 0.00, NULL, '1753268046.png', 'SONIFER', '2025-07-23 10:54:06', '2025-07-23 10:54:06', 0),
(123, 3, 'PLAQUE ÉLECTRIQUE', 'SF-3069', 12, 0.00, NULL, '1753268128.png', 'SONIFER', '2025-07-23 10:55:28', '2025-07-23 10:55:28', 0),
(125, 3, 'Rallonge', 'Y1133-3 FS', 80, 0.00, NULL, '1753268246.jpeg', 'YAKI', '2025-07-23 10:57:26', '2025-07-23 10:57:26', 0),
(128, 3, 'AMPOULE LAID', 'YLED 7W E27', 100, 0.00, NULL, '1753269700.jpeg', 'YAKI', '2025-07-23 11:21:40', '2025-07-23 11:21:40', 0),
(129, 3, 'AMPOULE LAID', 'YLED 9 E27', 100, 0.00, NULL, '1753269958.jpeg', 'YAKI', '2025-07-23 11:25:58', '2025-07-23 11:25:58', 0),
(130, 3, 'AMPOULE LAID', 'YLED 5W E27', 100, 0.00, NULL, '1753270040.jpeg', 'YAKI', '2025-07-23 11:27:20', '2025-07-23 11:27:20', 0),
(131, 3, 'PRISE MURALE', 'Y4896', 100, 0.00, NULL, '1753270171.jpeg', 'YAKI', '2025-07-23 11:29:31', '2025-07-23 11:29:31', 0),
(132, 3, 'PRISE MURALE', 'YD03N', 200, 0.00, NULL, '1753270260.jpeg', 'YAKI', '2025-07-23 11:31:00', '2025-07-23 11:31:00', 0),
(133, 3, 'PRISE MURALE', 'YD13N', 200, 0.00, NULL, '1753270334.jpeg', 'YAKI', '2025-07-23 11:32:14', '2025-07-23 11:32:14', 0),
(134, 3, 'BOÎTE COMPTEUR', 'YLQX 1-1-HA 500Vdc', 6, 0.00, NULL, '1753270381.jpeg', 'YAKI', '2025-07-23 11:33:01', '2025-07-23 11:33:01', 0),
(135, 3, 'INTERRUPTEUR MURAL', 'YD01', 200, 0.00, NULL, '1753270412.jpeg', 'YAKI', '2025-07-23 11:33:32', '2025-07-23 11:33:32', 0),
(136, 3, 'INTERRUPTEUR MURAL', 'YD02', 200, 0.00, NULL, '1753270477.jpeg', 'YAKI', '2025-07-23 11:34:37', '2025-07-23 11:34:37', 0),
(137, 3, 'BOÎTE COMPTEUR', 'YHA-LQX2-1 100V-QS', 6, 0.00, NULL, '1753270545.png', 'YAKI', '2025-07-23 11:35:45', '2025-07-23 11:35:45', 0),
(138, 3, 'RENVERSEUR', 'Y2P 100A', 24, 0.00, NULL, '1753270768.jpeg', 'YAKI', '2025-07-23 11:39:28', '2025-07-23 11:39:28', 0),
(139, 3, 'RENVERSSEUR', 'Y4P 225A', 4, 0.00, NULL, '1753270877.jpeg', 'YAKI', '2025-07-23 11:41:17', '2025-07-23 11:41:17', 0),
(140, 3, 'RÉCHAUD JAUNE', 'RJ-B36', 10, 0.00, NULL, '1753271162.jpeg', 'KYD', '2025-07-23 11:46:02', '2025-07-23 11:46:02', 0),
(141, 3, 'DISJONCTEUR', 'YPG 30A-60A', 30, 0.00, NULL, '1753271212.jpeg', 'YAKI', '2025-07-23 11:46:52', '2025-07-23 11:46:52', 0),
(142, 3, 'STABILISATEUR DE TENSION', 'YGVR 20000VA', 1, 0.00, NULL, '1753271314.jpeg', 'YAKI', '2025-07-23 11:48:34', '2025-07-23 11:48:34', 0),
(143, 3, 'STABILISATEUR DE TENSION', 'YGVR 15000VA', 1, 0.00, NULL, '1753271375.jpeg', 'YAKI', '2025-07-23 11:49:35', '2025-07-23 11:49:35', 0),
(144, 3, 'RÉGULATEUR DE TENSION', 'YMVR-2000', 4, 0.00, NULL, '1753271461.jpeg', 'YAKI', '2025-07-23 11:51:01', '2025-07-23 11:51:01', 0),
(145, 3, 'RÉGULATEUR DE TENSION', 'YTNS-15KVA', 1, 0.00, NULL, '1753271583.jpeg', 'YAKI', '2025-07-23 11:53:03', '2025-07-23 11:53:03', 0),
(146, 3, 'RÉGULATEUR DE TENSION', 'YTNS-20KVA', 1, 0.00, NULL, '1753271698.jpeg', 'YAKI', '2025-07-23 11:54:58', '2025-07-23 11:54:58', 0),
(147, 3, 'STABILISATEUR DE TENSION', 'YDVR-2000VA', 4, 0.00, NULL, '1753271771.jpeg', 'YAKI', '2025-07-23 11:56:11', '2025-07-23 11:56:11', 0),
(148, 3, 'STABILISATEUR', 'YCVR-1000', 6, 0.00, NULL, '1753271843.jpeg', 'YAKI', '2025-07-23 11:57:23', '2025-07-23 11:57:23', 0),
(149, 3, 'SEA YOGA TRIANGLE 1000W', 'TR-1000', 4, 0.00, NULL, '1753272663.jpeg', 'TRIANGLE', '2025-07-23 12:11:03', '2025-07-23 12:11:03', 0),
(150, 3, 'SEA YOGA TRIANGLE 1250W', 'TR-1250W', 1, 0.00, NULL, '1753272789.jpeg', 'TRIANGLE', '2025-07-23 12:13:09', '2025-07-23 12:13:09', 0),
(151, 3, 'SEA YOKA TRIANGLE 1550W', 'TR-1550', 1, 0.00, NULL, '1753272960.jpeg', 'TRIANGLE', '2025-07-23 12:16:00', '2025-07-23 12:16:00', 0),
(152, 3, 'SEA YOGA 2000W', 'TR-2000-13', 1, 0.00, NULL, '1753273048.jpeg', 'TRIANGLE', '2025-07-23 12:17:28', '2025-07-23 12:17:28', 0),
(153, 3, 'SEA YOGA 2500', 'TR-2500w', 1, 0.00, NULL, '1753273137.jpeg', 'TRIANGLE', '2025-07-23 12:18:57', '2025-07-23 12:18:57', 0),
(154, 3, 'SEA YOGA', 'TR-2500w-18', 1, 0.00, NULL, '1753273229.jpeg', 'TRIANGLE', '2025-07-23 12:20:29', '2025-07-23 12:20:29', 0),
(155, 3, 'SEA YOGA TRIANGLE 3000', 'TR-3000-23', 1, 0.00, NULL, '1753273295.jpeg', 'TRIANGLE', '2025-07-23 12:21:35', '2025-07-23 12:21:35', 0),
(156, 3, 'RICE COOKER', '70D15A 1300W', 6, 0.00, NULL, '1753273354.jpeg', 'BOMA', '2025-07-23 12:22:34', '2025-07-23 12:22:34', 0),
(157, 3, 'SEA YOGA TRIANGLE 3650', 'TR-3650', 1, 0.00, NULL, '1753273499.jpeg', 'TRIANGLE', '2025-07-23 12:24:59', '2025-07-23 12:24:59', 0),
(158, 3, 'SEA YOKA TRIANGLE 4150/36l', 'TR-4150-36', 1, 0.00, NULL, '1753273633.jpeg', 'TRIANGLE', '2025-07-23 12:27:13', '2025-07-23 12:27:13', 0),
(159, 3, 'MICRO-ONDE NOIR', 'BM-F20MXP13', 1, 0.00, NULL, '1753273705.jpeg', 'YAKI', '2025-07-23 12:28:25', '2025-07-23 12:28:25', 0),
(160, 3, 'MICRO-ONDE BLANC', 'BM-F20MXP16', 1, 0.00, NULL, '1753273802.jpeg', 'BOMA', '2025-07-23 12:30:02', '2025-07-23 12:30:02', 0),
(161, 3, 'ONDULEUR', '300w-12v', 10, 0.00, NULL, '1753273891.jpeg', 'APCNEW', '2025-07-23 12:31:31', '2025-07-23 12:31:31', 0),
(162, 3, 'Mixeur', 'BM-7018', 8, 0.00, NULL, '1753273928.jpeg', 'BOMA', '2025-07-23 12:32:08', '2025-07-23 12:32:08', 0),
(163, 3, 'ONDULEUR', '500W-12v', 10, 0.00, NULL, '1753273965.jpeg', 'APCNEW', '2025-07-23 12:32:45', '2025-07-23 12:32:45', 0),
(164, 3, 'MIXEUR', 'BM-7013 2L', 12, 0.00, NULL, '1753274044.jpeg', 'BOMA', '2025-07-23 12:34:04', '2025-07-23 12:34:04', 0),
(165, 3, 'ONDULEUR', '1000w-12w', 6, 0.00, NULL, '1753274083.jpeg', 'APCNEW', '2025-07-23 12:34:43', '2025-07-23 12:34:43', 0),
(166, 3, 'MACHINE A JUS', 'BM-992', 4, 0.00, NULL, '1753274164.jpeg', 'BOMA', '2025-07-23 12:36:04', '2025-07-23 12:36:04', 0),
(167, 3, 'ONDULEUR', '1000w-24v', 6, 0.00, NULL, '1753274182.jpeg', 'APCNEW', '2025-07-23 12:36:22', '2025-07-23 12:36:22', 0),
(169, 3, 'VACUUM CLEANERU', 'VACUUM CLEANERU', 4, 0.00, NULL, 'KTC.png', 'VACUUM CLEANERU', '2025-07-26 11:37:07', '2025-07-26 11:37:07', 0),
(170, 5, 'lisboa ampoule 7w', 'am7w', 6, 0.00, NULL, '1755524741.jpg', 'ampoule economique', '2025-08-18 13:45:41', '2025-10-10 10:50:32', 0.006),
(171, 5, 'lisboa ampoule 7w7', 'lisboa ampoule 7w7', 12, 0.00, NULL, '1756120701.jpeg', 'lisboa ampoule 7w7', '2025-08-18 13:54:37', '2025-08-25 11:18:21', 0),
(180, 2, 'RECHAUD 2 BRAS', 'AS-004', 10, 0.00, NULL, '1756729416.jpg', 'RECHAUD 2 BRAS PLAT', '2025-09-01 12:23:36', '2025-09-01 12:23:36', 0),
(181, 2, 'VERRE 8', '103', 288, 0.00, NULL, '1756729626.jpeg', 'VERRE ATTAYA', '2025-09-01 12:27:06', '2025-10-05 13:42:53', 0.05),
(188, 4, 'macbook', 'DS-1539WN', 100, 1000000.00, 1300000.00, '1759304174.jpg', 'mcmmd n;w', '2025-10-01 07:36:14', '2025-11-17 18:51:59', 0),
(190, 2, 'VERRE CARRÉ', 'JH-19002', 144, 0.00, NULL, '1759667288.jpeg', 'VERRE ATTAYA CARRÉ', '2025-10-05 12:28:08', '2025-10-05 12:28:08', 0),
(191, 2, 'VERRE A PIED', 'GL3796', 48, 0.00, NULL, '1759667466.jpeg', 'VERRE A PIED LONG', '2025-10-05 12:31:06', '2025-10-05 12:31:06', 0),
(192, 2, 'VERRE A PIED COURT', 'GL3057', 48, 0.00, NULL, '1759667562.jpeg', 'VERRE A PIED POUR VIN', '2025-10-05 12:32:42', '2025-10-05 12:32:42', 0),
(193, 2, 'VERRE A MAIN ATTAYA', 'F-99', 144, 0.00, NULL, '1759667705.jpeg', 'VERRE A MAIN ATTAYA', '2025-10-05 12:35:05', '2025-10-05 12:35:05', 0),
(194, 2, 'VERRE COURT', 'Y6003', 96, 0.00, NULL, '1759667769.jpeg', 'VERRE COURT', '2025-10-05 12:36:09', '2025-10-05 12:36:09', 0),
(196, 2, 'VERRE A PIED JUS', 'GE-181A', 48, 0.00, NULL, '1759667946.jpeg', 'VERRE A PIED JUS', '2025-10-05 12:39:06', '2025-10-05 12:39:06', 0),
(197, 2, 'VERRE N6', 'VERRE ATTAYA N6', 288, 0.00, NULL, '1759668095.jpeg', 'VERRE ATTAYA N6', '2025-10-05 12:41:35', '2025-10-05 12:41:35', 0),
(198, 2, 'SUVOLTEUR 200', 'SVR-2000', 4, 0.00, NULL, '1759668264.jpeg', 'SURVOLTEUR YAKI 2000V', '2025-10-05 12:44:24', '2025-10-05 12:44:24', 0),
(199, 2, 'CUILLÈRE 271', 'O271-1', 100, 0.00, NULL, '1759668383.jpeg', 'CUILLÈRE 0271', '2025-10-05 12:46:23', '2025-10-05 12:46:23', 0),
(200, 2, 'CUILLÈRE 209', 'CUILLÈRE 209', 100, 0.00, NULL, '1759668481.jpeg', 'CUILLÈRE 209', '2025-10-05 12:48:01', '2025-10-05 12:48:01', 0),
(201, 2, 'TASSE PLASTIC', '6233', 175, 0.00, NULL, '1759668628.jpeg', 'TASSE PLASTIC', '2025-10-05 12:50:28', '2025-10-05 12:50:28', 0),
(202, 2, 'SUCRIÈRE', 'YJ8086', 20, 0.00, NULL, '1759668761.jpeg', 'SUCRIÈRE', '2025-10-05 12:52:41', '2025-10-05 12:52:41', 0),
(203, 2, 'SUCRIÈRE', '8241', 32, 0.00, NULL, '1759668827.jpeg', 'SUCRIÈRE', '2025-10-05 12:53:47', '2025-10-05 12:53:47', 0),
(204, 2, 'SUCRIÈRE', '8082', 36, 0.00, NULL, '1759668984.jpeg', 'SUCRIERE NOIR BLANC', '2025-10-05 12:56:24', '2025-10-05 12:56:24', 0),
(205, 2, 'TASSE PLASTIC', '8880', 175, 0.00, NULL, '1759669131.jpeg', 'TASSE PLASTIC GOOD MORNING', '2025-10-05 12:58:51', '2025-10-05 12:58:51', 0),
(206, 2, 'TASSE PLASTIC', '8849', 175, 0.00, NULL, '1759669281.jpeg', 'TASSE PLASTIC', '2025-10-05 13:01:21', '2025-10-05 13:01:21', 0),
(207, 2, 'TASSE PLASTIC', '759', 140, 0.00, NULL, '1759669336.jpeg', 'TASSE PLASTIC', '2025-10-05 13:02:16', '2025-10-05 13:02:16', 0),
(208, 2, 'ÉTAGÈRE PLASTIC', '307', 12, 0.00, NULL, '1759669647.jpeg', 'ÉTAGÈRE PLASTIC', '2025-10-05 13:07:27', '2025-10-05 13:07:27', 0),
(209, 2, 'ÉTAGÈRE PLASTIC', '318', 10, 0.00, NULL, '1759669690.jpeg', 'ÉTAGÈRE PLASTIC', '2025-10-05 13:08:10', '2025-10-05 13:08:10', 0),
(210, 2, 'ÉTAGÈRE PLASTIC', '319', 10, 0.00, NULL, '1759669729.jpeg', 'ÉTAGÈRE', '2025-10-05 13:08:49', '2025-10-05 13:08:49', 0),
(211, 5, 'Marmite SAFIAH', '2 kilo', 4, 0.00, NULL, '1760094391.jpeg', 'Propre marque', '2025-10-10 11:06:31', '2025-10-10 11:13:48', 0.135),
(213, 4, 'abaya', 'abaya', 100, 103000.00, 133900.00, 'KTC.png', 'abaya', '2025-10-18 13:45:37', '2025-11-17 18:51:59', 0.3),
(214, 4, 'A50-BT', 'A50-BT', 24, 60600.00, 78780.00, '1763407561.jpg', 'A50-BT', '2025-10-18 13:45:38', '2025-11-17 19:26:01', 0),
(215, 4, 'produi2', 'produi2', 250, 25000.00, 32500.00, '1763407659.png', 'produi2', '2025-10-18 14:31:25', '2025-11-17 19:27:39', 0.05),
(216, 4, 'Pro9-G', 'Pro9-G', 100, 50500.00, 65650.00, '1760811020_product_1.jpg', 'Pro9-G', '2025-10-18 18:10:20', '2025-11-17 18:51:59', 0.3),
(218, 6, 'Jean simple', 'JEANS', 570, 50300.00, 62000.00, '1761122422.jpg', 'JEANS SIMPLE', '2025-10-22 08:40:22', '2026-02-16 08:18:22', 0.65),
(219, 6, 'MAILLOT', 'ORIGINAL', 1056, 35500.00, 65000.00, '1761122592.jpg', 'ORIGINL', '2025-10-22 08:43:12', '2026-02-13 23:33:28', 0),
(220, 6, 'HABIT 4', 'SOUS VETMENT', 680, 40700.00, 55000.00, '1763982429_product_1.jpg', 'LES GRAND', '2025-10-22 08:47:55', '2026-02-16 08:15:26', 0.75),
(224, 6, 'HABIT 2', 'SOUS VETMENT 1', 250, 45000.00, 80000.00, '1761124456.jpg', 'POUR LES ENFANS', '2025-10-22 09:14:16', '2026-02-13 23:39:53', 0),
(226, 6, 'HABIT 2', 'SOUS VETMENT 2', 150, 43000.00, 75000.00, '1761124993.jpg', 'LES CULLOTE', '2025-10-22 09:23:13', '2026-02-13 23:38:56', 0),
(227, 6, 'CASQUETTE 1', 'FERME', 357, 21000.00, 40000.00, '1761125463.jpg', 'FERMER', '2025-10-22 09:31:03', '2026-02-16 06:55:31', 1.518),
(228, 6, 'HABIT FERMETURE', 'FERMETURE', 300, 30333.00, 55000.00, '1761127925.jpg', 'LES FERMETTURE EN BAS', '2025-10-22 10:12:05', '2026-02-16 08:16:50', 0.2),
(229, 6, 'TSH', 'DESSINS', 100, 32000.00, 50000.00, '1761128128.jpg', 'LES PHOTO', '2025-10-22 10:15:28', '2026-02-13 23:28:13', 0),
(230, 6, 'T SHIRT 1', 'BRILANT', 300, 32000.00, 50000.00, '1761128414.jpg', 'BRILANT', '2025-10-22 10:20:14', '2026-02-13 23:25:54', 0),
(231, 6, 'TSH 2', 'COULEUR', 250, 32000.00, 50000.00, '1761128598.jpg', 'DE COULEUR', '2025-10-22 10:23:18', '2026-02-13 23:26:19', 0),
(232, 6, 'THURST', 'DEBARDEUR', 200, 32000.00, 50000.00, '1761128754.jpg', 'COMME DEBARDEUR', '2025-10-22 10:25:54', '2026-02-16 08:30:31', 0.195),
(233, 6, 'TSHT', 'DECHIRE', 500, 32000.00, 50000.00, '1761128869.jpg', 'DECHIRE', '2025-10-22 10:27:49', '2026-02-13 23:26:45', 0),
(234, 6, 'Jeans', 'Balaise', 340, 75000.00, 80000.00, '1761211397.jpeg', 'Pantalon balaise', '2025-10-23 09:23:17', '2026-02-02 10:08:26', 0.65),
(235, 4, 'SUPER RACINE', 'mt1', 400, 20.00, 26.00, '1761239867.jpg', 'ddd', '2025-10-23 17:17:47', '2025-11-17 18:51:59', 0),
(236, 4, 'Soc', 'Soc', 1, 63000.00, 81900.00, '1761240046_product_1.jpg', 'Soc', '2025-10-23 17:20:46', '2025-11-17 18:51:59', 0),
(237, 6, 'Casquette 2', 'képi', 344, 20000.00, 35000.00, '1763017426.jpeg', 'non fermé', '2025-11-13 07:03:46', '2026-02-16 06:54:47', 1.518),
(238, 6, 'Lacost', 'T-Lacoste', 2000, 20000.00, 50000.00, '1763046608.jpeg', 'Lascost', '2025-11-13 15:10:08', '2026-02-16 06:58:07', 1.3),
(239, 4, '00366-1', '00366-1', 500, 50400.00, 65520.00, '1763139741_product_1.png', '00366-1', '2025-11-14 17:02:21', '2025-11-17 18:51:59', 0.12),
(240, 4, 'XPB90-8B', 'XPB90-8B', 100, 137000.00, 178100.00, '1763213170_product_1.jpg', 'XPB90-8B', '2025-11-15 13:26:10', '2025-11-17 18:51:59', 1),
(241, 4, 'XPB70-*E', 'XPB70-*E', 100, 73000.00, 94900.00, '1763387274_product_1.png', 'XPB70-*E', '2025-11-17 13:47:54', '2025-11-17 18:51:59', 1),
(242, 4, 'XPB130-8B', 'XPB130-8B', 300, 75333.33, 97933.33, '1763387274_product_2.jpeg', 'XPB130-8B', '2025-11-17 13:47:54', '2025-11-17 18:51:59', 1),
(243, 4, 'KONEH 2', 'KONEH 2', 20, 23000.00, 29900.00, '1763387327_product_3.jpg', 'KONEH 2', '2025-11-17 13:48:47', '2025-11-17 18:51:59', 1),
(244, 4, 'debardeur-e', 'debardeur-e', 100, 25200.00, 32760.00, '1763403653_product_1.jpeg', 'debardeur-e', '2025-11-17 18:20:53', '2025-11-17 18:51:59', 0.1),
(245, 4, 'tshirt-nike2', 'tshirt-nike2', 50, 35000.00, 55000.00, '1763407456.png', 'un tshirt original', '2025-11-17 19:24:16', '2025-11-17 19:24:37', 0),
(246, 10, 'Climatiseur fawz 9000TBU', 'CF9000', 1, 1000000.00, 1800000.00, '1765951417.jpg', 'Climatiseur 9000TBU de première qualité, silencieux, avec une bonne fraicheur', '2025-12-17 06:03:37', '2025-12-17 06:09:37', 0.2),
(247, 10, 'Climatiseur fawz 12000TBU', 'Climatiseur fawz 12000TBU', 1, 2476470.59, 3219411.77, '1765951777_product_2.jpg', 'Climatiseur fawz 12000TBU', '2025-12-17 06:09:37', '2025-12-17 06:09:37', 0.4);

-- --------------------------------------------------------

--
-- Structure de la table `purchases`
--

CREATE TABLE `purchases` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `price` double(20,2) NOT NULL,
  `numeroPurchase` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nameRole` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `roles`
--

INSERT INTO `roles` (`id`, `slug`, `nameRole`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'Administrator', NULL, NULL),
(2, 'superuser', 'Store Administrator', NULL, NULL),
(3, 'user', 'store manager', NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `sales`
--

CREATE TABLE `sales` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `numeroFacture` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL,
  `prix` double(20,2) NOT NULL,
  `prixTotal` double(20,2) NOT NULL,
  `interet` double(20,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sales`
--

INSERT INTO `sales` (`id`, `tenant_id`, `numeroFacture`, `product_id`, `store_id`, `quantity`, `prix`, `prixTotal`, `interet`, `created_at`, `updated_at`) VALUES
(1, 3, '2025070001', 2, 1, 4, 165000.00, 660000.00, 120000.00, '2025-07-20 14:54:27', '2025-07-20 14:54:27'),
(2, 3, '2025070002', 2, 1, 9, 150000.00, 1350000.00, 135000.00, '2025-07-20 15:15:10', '2025-07-20 15:15:10'),
(3, 3, '2025070003', 169, 1, 1, 560000.00, 560000.00, 334139.00, '2025-07-26 11:41:21', '2025-07-26 11:41:21'),
(4, 5, '2025080001', 171, 3, 3, 2200.00, 6600.00, 1600.00, '2025-08-18 13:56:42', '2025-08-18 13:56:42'),
(12, 2, '2025100001', 181, 9, 1, 1250.00, 1250.00, 1248.25, '2025-10-05 13:51:05', '2025-10-05 13:51:05'),
(13, 2, '2025100002', 181, 9, 2, 1250.00, 2500.00, 2496.50, '2025-10-05 13:54:15', '2025-10-05 13:54:15'),
(16, 5, '2025100002', 170, 3, 1, 20.00, 20.00, -3113.33, '2025-10-10 10:55:08', '2025-10-10 10:55:08'),
(17, 5, '2025100002', 170, 3, 1, 20.00, 20.00, -3113.33, '2025-10-10 10:55:08', '2025-10-10 10:55:08'),
(18, 5, '2025100002', 171, 3, 1, 40.00, 40.00, -1626.67, '2025-10-10 10:55:08', '2025-10-10 10:55:08'),
(19, 5, '2025100002', 171, 3, 1, 40.00, 40.00, -1626.67, '2025-10-10 10:55:08', '2025-10-10 10:55:08'),
(20, 5, '2025100002', 170, 3, 1, 20.00, 20.00, -3113.33, '2025-10-10 10:55:08', '2025-10-10 10:55:08'),
(21, 5, '2025100002', 171, 3, 1, 40.00, 40.00, -1626.67, '2025-10-10 10:55:08', '2025-10-10 10:55:08'),
(36, 4, '2025110002', 213, 2, 10, 103000.00, 1030000.00, 1019700.00, '2025-11-01 08:01:47', '2025-11-01 08:01:47'),
(37, 4, '2025110002', 213, 2, 10, 103000.00, 1030000.00, 1019700.00, '2025-11-01 08:09:57', '2025-11-01 08:09:57'),
(38, 4, '2025110003', 213, 2, 10, 103000.00, 1030000.00, 1019700.00, '2025-11-01 08:49:48', '2025-11-01 08:49:48'),
(39, 4, '2025110004', 213, 2, 16, 150000.00, 2400000.00, 2383520.00, '2025-11-05 15:18:35', '2025-11-05 15:18:35'),
(40, 4, '2025110005', 213, 2, 1, 104500.00, 104500.00, 103470.00, '2025-11-13 11:24:02', '2025-11-13 11:24:02'),
(41, 4, '2025110006', 239, 2, 2, 54000.00, 108000.00, 107798.40, '2025-11-15 13:29:04', '2025-11-15 13:29:04'),
(42, 4, '2025110007', 216, 10, 2, 50500.00, 101000.00, 99990.00, '2025-11-15 13:34:06', '2025-11-15 13:34:06'),
(43, 4, '2025110007', 239, 10, 2, 50400.00, 100800.00, 100598.40, '2025-11-15 13:34:06', '2025-11-15 13:34:06'),
(44, 4, '2025110007', 215, 10, 4, 25000.00, 100000.00, 99600.00, '2025-11-15 13:34:06', '2025-11-15 13:34:06'),
(45, 4, '2025110008', 239, 2, 100, 60400.00, 6040000.00, 1000000.00, '2025-11-15 18:27:31', '2025-11-15 20:09:28'),
(46, 4, '2025110009', 239, 10, 2, 52000.00, 104000.00, 3200.00, '2025-11-17 14:07:04', '2025-11-17 14:07:04'),
(47, 4, '2025110009', 214, 10, 2, 60600.00, 121200.00, 0.00, '2025-11-17 14:07:04', '2025-11-17 14:07:04'),
(48, 4, '2025110009', 243, 10, 3, 23000.00, 69000.00, 0.00, '2025-11-17 14:07:04', '2025-11-17 14:07:04'),
(49, 4, '2025110009', 240, 10, 2, 137000.00, 274000.00, 0.00, '2025-11-17 14:07:04', '2025-11-17 14:07:04'),
(50, 4, '2025110010', 213, 2, 1, 133900.00, 133900.00, 30900.00, '2025-11-17 19:35:57', '2025-11-17 19:35:57'),
(51, 4, '2025110010', 214, 2, 1, 78780.00, 78780.00, 18180.00, '2025-11-17 19:35:57', '2025-11-17 19:35:57'),
(52, 4, '2025110010', 215, 2, 1, 32500.00, 32500.00, 7500.00, '2025-11-17 19:35:57', '2025-11-17 19:35:57'),
(53, 4, '2025110011', 239, 2, 100, 65520.00, 6552000.00, 1512000.00, '2025-11-18 10:49:11', '2025-11-18 10:49:11'),
(54, 4, '2025110012', 239, 2, 1000, 65520.00, 65520000.00, 15120000.00, '2025-11-23 08:18:44', '2025-11-23 08:18:44'),
(55, 10, '2025120001', 246, 12, 3, 1950000.00, 5850000.00, 2850000.00, '2025-12-17 06:16:40', '2025-12-17 06:16:40');

-- --------------------------------------------------------

--
-- Structure de la table `settings`
--

CREATE TABLE `settings` (
  `id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `stock_transfers`
--

CREATE TABLE `stock_transfers` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `from_store_id` bigint UNSIGNED NOT NULL,
  `to_store_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `stock_transfers`
--

INSERT INTO `stock_transfers` (`id`, `tenant_id`, `product_id`, `from_store_id`, `to_store_id`, `quantity`, `created_at`, `updated_at`) VALUES
(1, 4, 239, 2, 10, 2, '2025-11-15 16:55:35', '2025-11-15 16:55:35'),
(2, 4, 214, 2, 10, 75, '2025-11-15 17:31:55', '2025-11-15 17:31:55');

-- --------------------------------------------------------

--
-- Structure de la table `stores`
--

CREATE TABLE `stores` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `store_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `place_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `store_picture` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `stores`
--

INSERT INTO `stores` (`id`, `tenant_id`, `store_name`, `place_id`, `user_id`, `store_picture`, `status`, `description`, `created_at`, `updated_at`) VALUES
(1, 3, 'POWER KONNECT', 1, 6, '1753022450.jpg', 1, 'CENTRE HAFIA MAFANCO', '2025-07-20 14:40:50', '2025-07-20 14:40:50'),
(2, 4, 'BAH KOBAYA', 1, 9, '1753553324.jpg', 1, 'Boutique principale', '2025-07-26 18:08:44', '2025-07-26 18:08:44'),
(3, 5, 'madina', 1, 12, '1755525054.jpg', 1, 'la place de madina', '2025-08-18 13:50:54', '2025-08-18 13:50:54'),
(5, 6, 'Gomboyah', 2, 23, '1755758620.png', 1, 'Shop se trouvant à Labe', '2025-08-21 06:43:40', '2026-01-12 15:22:53'),
(8, 6, 'MadinaShop', 1, 31, '1759052937.JPG', 1, 'ddd', '2025-09-28 09:48:57', '2026-01-13 07:17:01'),
(9, 2, 'MANTA GLOBAL TRADING', 4, 20, '1759670510.jpeg', 1, 'Ventes d’articles de ménages', '2025-10-05 13:21:50', '2025-10-05 13:21:50'),
(10, 4, 'TEST', 1, 26, '1763038584.png', 1, 'test', '2025-11-13 12:56:24', '2025-11-13 12:56:24'),
(11, 10, 'MMJ BOUTIQUE', 1, 29, '1765951159.jpg', 1, 'Boutique de vente de produits de première qualité almagnole', '2025-12-17 05:59:19', '2025-12-17 05:59:19'),
(12, 10, 'FAWZ BOUTIQUE', 1, 30, '1765951205.jpg', 1, 'Vendeur de climatiseur de bonne qualités à prix bas', '2025-12-17 06:00:05', '2025-12-17 06:00:05');

-- --------------------------------------------------------

--
-- Structure de la table `store_products`
--

CREATE TABLE `store_products` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `store_id` bigint UNSIGNED NOT NULL,
  `quantity` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `store_products`
--

INSERT INTO `store_products` (`id`, `tenant_id`, `product_id`, `store_id`, `quantity`, `created_at`, `updated_at`) VALUES
(1, 3, 2, 1, 7, '2025-07-20 14:52:49', '2025-07-20 14:52:49'),
(2, 3, 169, 1, 7, '2025-07-26 11:37:07', '2025-07-26 11:37:07'),
(3, 5, 171, 3, 114, '2025-08-18 13:54:37', '2025-08-18 14:34:27'),
(14, 2, 181, 9, 5757, '2025-10-05 13:42:01', '2025-10-05 13:42:53'),
(16, 5, 170, 3, 23, '2025-10-10 10:50:32', '2025-10-10 10:50:32'),
(17, 5, 211, 3, 100, '2025-10-10 11:13:48', '2025-10-10 11:22:43'),
(18, 4, 213, 2, 19322, '2025-10-18 13:45:38', '2025-11-05 15:16:04'),
(19, 4, 214, 2, 5094, '2025-10-18 13:45:38', '2025-11-05 15:16:04'),
(20, 4, 215, 2, 2499, '2025-10-18 14:31:25', '2025-10-18 14:31:25'),
(21, 4, 216, 2, 5000, '2025-10-18 18:10:20', '2025-10-18 18:10:20'),
(22, 4, 236, 2, 1005, '2025-10-23 17:20:46', '2025-11-15 13:21:19'),
(23, 6, 227, 8, 2499, '2025-10-28 17:09:27', '2025-11-13 06:48:17'),
(24, 6, 237, 8, 2752, '2025-11-13 07:05:47', '2025-11-13 07:05:47'),
(25, 6, 218, 8, 1140, '2025-11-13 09:13:17', '2025-11-13 13:29:38'),
(26, 6, 234, 8, 680, '2025-11-13 09:18:31', '2025-11-13 13:27:24'),
(27, 6, 238, 8, 2000, '2025-11-13 15:15:07', '2025-11-13 15:15:07'),
(28, 4, 239, 2, 48782, '2025-11-14 17:02:21', '2025-11-15 19:07:09'),
(29, 4, 240, 10, 2398, '2025-11-15 13:26:10', '2025-11-15 13:26:10'),
(30, 4, 239, 10, 0, '2025-11-15 16:55:35', '2025-11-15 16:55:35'),
(31, 4, 214, 10, 73, '2025-11-15 17:31:55', '2025-11-15 17:31:55'),
(32, 4, 241, 10, 500, '2025-11-17 13:47:54', '2025-11-17 13:47:54'),
(33, 4, 242, 10, 1500, '2025-11-17 13:47:54', '2025-11-17 13:47:54'),
(34, 4, 243, 10, 97, '2025-11-17 13:48:47', '2025-11-17 13:48:47'),
(35, 4, 244, 2, 1000, '2025-11-17 18:20:53', '2025-11-17 18:20:53'),
(36, 6, 220, 8, 1360, '2025-11-24 11:07:09', '2026-02-16 08:13:51'),
(37, 10, 246, 12, 177, '2025-12-17 06:09:37', '2025-12-17 06:09:37'),
(38, 10, 247, 12, 80, '2025-12-17 06:09:37', '2025-12-17 06:09:37'),
(39, 6, 228, 8, 300, '2026-02-16 07:16:33', '2026-02-16 07:16:33'),
(40, 6, 232, 8, 200, '2026-02-16 08:30:31', '2026-02-16 08:30:31');

-- --------------------------------------------------------

--
-- Structure de la table `temoignages`
--

CREATE TABLE `temoignages` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `tenants`
--

CREATE TABLE `tenants` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `tenants`
--

INSERT INTO `tenants` (`id`, `name`, `slug`, `email`, `created_at`, `updated_at`) VALUES
(1, 'DIALLO ELHADJ MAMADOU', 'IbraSHOP', 'ibrahimamariama21@outlook.com', '2025-07-19 13:16:19', '2025-07-19 13:16:19'),
(2, 'HABIB', 'HABIB', 'mantadiallo224@gmail.com', '2025-07-19 14:22:06', '2025-07-19 14:22:06'),
(3, 'DIALLO MAMADOU DJAN KONA', 'konahb26', 'diallokonah92@gmail.com', '2025-07-20 14:24:58', '2025-07-20 14:24:58'),
(4, 'BAH IBRAHIMA', 'BahShop', 'ibrahimabahperso@gmail.com', '2025-07-26 08:08:34', '2025-07-26 08:08:34'),
(5, 'BOUBACAR THIERNO', 'SHOP', 'ptcgroup.bdtod@gmail.com', '2025-08-18 13:34:09', '2025-08-18 13:34:09'),
(6, 'Omar Diallo', 'SHOPOMAR', 'dialosal@gmail.com', '2025-08-21 06:22:08', '2025-08-21 06:22:08'),
(7, 'PETIT FRERE NANKINA CEDWIKA', 'Nankina', 'cedwikapetitfrere@gmail.com', '2025-09-09 12:30:49', '2025-09-09 12:30:49'),
(8, 'DIALLO ABOUBACAR FATOUMATA', 'ALBISS GROUP', 'dboubacar209@gmail.com', '2025-11-06 06:26:57', '2025-11-06 06:26:57'),
(9, 'BAH MARIAMA BENTHE', 'mariambah', '20205220003nuist@gmail.com', '2025-11-15 15:55:33', '2025-11-15 15:55:33'),
(10, 'Mohamed Dia', 'djamiljah', 'mamadoutidia58@gmail.com', '2025-12-17 05:50:32', '2025-12-17 05:50:32');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` bigint UNSIGNED DEFAULT NULL,
  `role_id` bigint UNSIGNED NOT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'Indicates if the user is an admin',
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `motdepasse` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profilePic` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `tenant_id`, `role_id`, `is_admin`, `description`, `name`, `username`, `email`, `password`, `motdepasse`, `status`, `token`, `profilePic`, `phone`, `created_at`, `updated_at`) VALUES
(1, NULL, 1, 1, 'Le manager principale du site, il est chargé de la gestion complète et mis à jour du site', 'Administrator', 'admin', 'info@ibratechengineer.com', '$2y$10$qIYhB8GxWvjGP6ZKng9HpeDk3ugjXuAI9cBT2YA5PSMhE/fuuFR1a', 'Abdoulaye156@', 'Active', '8012ae6a242a645f669e49bfd890af7adbb84c875d59cdcda0047d2a23f48495', NULL, '19511319802', NULL, NULL),
(2, 1, 2, 0, 'Utilisateur de base', 'DIALLO ELHADJ MAMADOU', 'IbraSHOP', 'ibrahimamariama21@outlook.com', '$2y$10$5ef9YG0Ky77OwpA6FsYa0ORv0IWxgFa8AsLbP1HLztp544BR1Yzt.', 'IbraSHOP@', 'Active', '374497a0f96cd450f6e661f130a258f4dd455e15941ff6e4760b8c73701a1249', 'default.png', '621534834', '2025-07-19 13:16:19', '2025-07-19 13:16:19'),
(3, 2, 2, 0, 'Utilisateur de base', 'HABIB', 'HABIB2025', 'mantadiallo224@gmail.com', '$2y$10$MDyd.9.jNoi5yOSl74rdL.R6xfCDVoJq41jCGq3XCkmrDM.P3NOD.', 'HABIB2025@', 'Active', '15466f8b9a890facf5fc27961096f5b05f1a1acc7fe4ab2566bfed0ec9458442', '1752934926.png', '13250778090', '2025-07-19 14:22:06', '2025-07-19 14:22:06'),
(4, 3, 2, 0, 'Utilisateur de base', 'DIALLO MAMADOU DJAN KONA', 'konahb26', 'diallokonah92@gmail.com', '$2y$10$EhnyJgJZ4Wku7mH6Irra/usezBgbjn.NybGZp6OAG430LB4VxsMsW', 'konahb26@', 'Active', '04df28dab3f0d98bacbdf9918dacc0f3550fbd66c6bf1dd6318533b24e9fc86d', '1753021498.jpg', '15858952337', '2025-07-20 14:24:58', '2025-07-20 14:24:58'),
(6, 3, 3, 0, 'GERANT DE CETTE BOUTIQUE', 'DIALO MAMADOU ADAMA', 'adamakonah', 'yiwuchigui@gmail.com', '$2y$10$9WKDhO3RsYoiorLYDyd07ubjLRtOuielvNS59MIxNPDhT8n0weqPW', 'Konahadama@36', 'Active', 'a323e5f8b7d907778ab646460c8024af6d001598e1793a21f2f1a702a91857ff', '1725478994.png', '00224669909337', '2025-07-20 14:37:56', '2025-10-06 11:16:04'),
(8, 4, 2, 0, 'Utilisateur de base', 'BAH IBRAHIMA', 'BahShop', 'ibrahimabahperso@gmail.com', '$2y$10$JV2sGnkEknPx6m7HA.QBeu7noRnytTng.qQw55QFq4lPXiMoo46XG', 'BahShop@', 'Active', '2796bb54daa9ba6211a27e2aca9e9db751ebc82652f6630dd1fb202081d2f07a', '1753517314.png', '19511319802', '2025-07-26 08:08:34', '2025-07-26 08:08:34'),
(9, 4, 3, 0, 'Le gérant principal du shop de kobaya', 'BAH ABDOURAHMANE', 'Abdourahmane', 'abdourahmanesatinabah@gmail.com', '$2y$10$hR.fA/VWwPZrrFt6aWDPe.VhowmHy/0M4yrcLVGHoxEc4fkrd3Axu', 'BahShopmanager', 'Active', 'f4ff96d1950f7d722581b01972724d224140b6c8e9015f9ddc44fad4091e357f', '1725478994.png', '628264952', '2025-07-26 18:02:39', '2025-09-06 16:27:44'),
(10, 5, 2, 0, 'Utilisateur de base', 'BOUBACAR THIERNO', 'SHOP2025', 'ptcgroup.bdtod@gmail.com', '$2y$10$8pfZYC41AnN8dNBLMjSqe.VMSyDHmJQruZw5CZjO.xblrhZDVTVT.', 'SHOP2025@', 'Active', 'e4548acf409e560200384b363a1ec17ea33650c32b295d810c343618ee0c5d8e', '1755524049.jpg', '13247537726', '2025-08-18 13:34:09', '2025-08-18 13:34:09'),
(12, 5, 3, 0, 'employe de madina', 'Ibrahima', 'Diallo', 'dialloibrahimambemba1958@gmail.com', '$2y$10$ZF26OZme/WH.CBojTwodj./gsP3O1w6FBJJ8wvyespgQyj0HQhDJ.', 'Ibra2025@', 'Active', '571e636a02f583694720227088e733c55839c4d53809e8acf7e9bb15f2597e4d', '1725478994.png', '0622704535', '2025-08-18 13:50:09', '2025-08-18 14:23:31'),
(15, 7, 2, 0, 'Utilisateur de base', 'PETIT FRERE NANKINA CEDWIKA', 'Nankina', 'cedwikapetitfrere@gmail.com', '$2y$10$4K9we96YdL./ZEtvUp4qj.xkQiTp5SUCc0XMHqbrHorjmPhhGFN3.', 'Nankina@', 'Active', 'b4d565114fb03276e715ce6dfed430e9351e41edd182288877896da2aad23c05', 'default.png', '17606810641', '2025-09-09 12:30:49', '2025-09-09 12:30:49'),
(18, 6, 2, 0, 'ffff', 'Omar', 'dialosal@gmail.com', 'persomarb@gmail.com', '$2y$10$jRAUfqhofxK9P80CV/U9feebaNJoDQJEPhlR8fwnAclKnfsZtF0lW', 'SHOPOMAR@', 'Active', 'e2661800ca34f653476c0d6d2d0aaf334d8e8a1a2cbceea59e808051171e0dfd', '1725478994.png', '13758230254', '2025-09-28 09:44:48', '2025-09-28 09:44:48'),
(20, 2, 3, 0, 'Responsable de la Boutique de Kindia', 'BACHIR', 'BACHIR224', 'bachirdiallodiallo@gmail.com', '$2y$10$TsBRLdG45o7omwzSZHm16OH7u/0mFn/zRcAaFgFWIshJU6XVLMe4q', 'HABIB2025@', 'Active', 'a9f2d0b1358da55f93c4868da0aa326de8de34657277d97571039188d2a2e806', '1725478994.png', '628 53 65 13', '2025-10-05 13:16:52', '2025-10-05 13:16:52'),
(22, 6, 2, 0, 'manager', 'Aliou', 'Aliou', 'barmamadou.62277@gmail.com', '$2y$10$Glo1Un8OWggLuYNUcT1Kc.QzBWhjb1S/z3qZtFpo.yx.xMNcCq4KK', 'Aliou@1234', 'Active', 'e83cf79e9308549ecf51be922934feba6521c19b25b28d72c73f68f536d3d116', '1725478994.png', '13758230254', '2025-10-13 14:03:02', '2025-10-13 14:03:02'),
(23, 6, 3, 0, 'employe', 'Alwahide', 'Alhawide', 'alwahidediallo224@gmail.com', '$2y$10$qpZEu5s675x91mX//Rt6SOINsYOIGbtUHWM2bM8afitGQPLuj72Aq', 'Alwahide@1234', 'Active', 'a023e910d4103604fa47ee416c9368102ba84bb4c3e282c27b2916abaed78d10', '1725478994.png', '13758230254', '2025-10-13 14:06:46', '2025-10-13 14:06:46'),
(24, 6, 3, 0, 'employee', 'Barry', 'Mamadou', 'dialloal353@gmail.com', '$2y$10$JJ1sy9dVwGo0WVaCnDmzVOwo2wRv.C0LEzJmdZQ9x6EgOcSf3kF2.', 'Mamad62241.5', 'Active', '1f91929d6c1695e11f16fdbd038521bcb6ebf429581adaa04bef5907910c1e59', '1725478994.png', '13758230254', '2025-10-13 14:07:55', '2026-01-09 10:06:26'),
(25, 8, 2, 0, 'Utilisateur de base', 'DIALLO ABOUBACAR FATOUMATA', 'ALBISS GROUP', 'dboubacar209@gmail.com', '$2y$10$0SqNuiIV0BnxEc9hTPxdWuvlEyPZ1QzBwkCQGWccJl2SDLEI5ms36', 'ALBISS GROUP@', 'Active', '73f7bc2933c4ea2884d43e84587eb7cc3e40afaf58793ff73bb1800beaa483db', '1762410417.jpg', '18664647344', '2025-11-06 06:26:57', '2025-11-06 06:26:57'),
(26, 4, 3, 0, 'tes user', 'test', 'Test', 'test@gmail.com', '$2y$10$pviAhZX6133ykbWshg8t9.TFWC0RyA.bavi117M9Jza8VTxOjXjFS', 'Test@1234', 'Active', '22d341d98ecc8c390f8596bc1df0925752a3ca2b1fe737b54ffedb9d893cf7b5', '1725478994.png', '620277302', '2025-11-13 12:54:34', '2025-11-13 12:54:34'),
(27, 9, 2, 0, 'Utilisateur de base', 'BAH MARIAMA BENTHE', 'mariambah', '20205220003nuist@gmail.com', '$2y$10$7MIzy9RrKLN9zGMXmqfWpO8BfL8t8akRcpddbrnp0IHjA4fNnR2KS', 'mariambah@', 'Active', 'bc9ed433806f935aa1c86241a322353b6a9e76e4a1ba7937f265ca9d4fc7c276', '1763222133.png', '18983989839', '2025-11-15 15:55:33', '2025-11-15 15:55:33'),
(28, 10, 2, 0, 'Utilisateur de base', 'Mohamed Dia', 'djamiljah', 'mamadoutidia58@gmail.com', '$2y$10$U/sQi7k8pjq2ZSz6vxQCcepnDnlU8dBYEnuLwPsDZ4.4ZA2UZFKGu', 'djamiljah@', 'Active', 'bc0ca9f2a530974723deac260dc0e89480b34474ed4da5688c5beb0a3d17a77f', '1765950632.jpg', '+8613501504143', '2025-12-17 05:50:32', '2025-12-17 05:50:32'),
(29, 10, 3, 0, 'Gerant de la boutique MMJ BOUTIQUE No1', 'Mohamed Dia 2', 'MMJ-Boutique1-admin', 'yaghoubadiallo648@gmail.com', '$2y$10$VNL4HMGGjTOpOZB6kPu/f.CMQCGEdD32B/rr6LTWmcBOJny13IPbS', 'Mmjboutique1@', 'Active', '84b658446164977314619d9222146fc6d294e8b88fcd3171372ba2cfae59d5fa', '1725478994.png', '627384854', '2025-12-17 05:56:00', '2025-12-20 19:44:51'),
(30, 10, 3, 0, 'Gerant de la boutique FAWZ BOUTIQUE', 'Mohamed Dia 3', 'fawz-boutique-2', 'technosystemeguineetsg@gmail.com', '$2y$10$WgDrICPh3Pv7wYOH.i5kSecy5pP5JcT9SKmKhlnLiXp0GNRMZ33l6', 'Fawzboutique2', 'Active', '755d3a055a480f0b6da341a9650a10307dcd3be9dd6fa74ba151d9966c0ac380', '1725478994.png', '628611438', '2025-12-17 05:57:18', '2025-12-20 19:42:38'),
(31, 6, 3, 0, 'Verify', 'Barry', 'Mamadou barry', 'mamadoubantignel@gmail.com', '$2y$10$iwLKRapCV4UlhRAFivMUguNYV7TZV7nIw4I8VSJVP2fYwRAkmawl.', 'Md62241.5', 'Active', 'dfec15648313d82780c2b602e98b31c45519feb46c311fd8b1afad154b809a9f', '1725478994.png', '17288114781', '2026-01-09 10:10:15', '2026-01-13 07:16:31');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `abonements`
--
ALTER TABLE `abonements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `abonements_tenant_id_foreign` (`tenant_id`);

--
-- Index pour la table `achats`
--
ALTER TABLE `achats`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `achats_tenant_id_identifier_unique` (`tenant_id`,`identifier`),
  ADD KEY `achats_store_id_foreign` (`store_id`);

--
-- Index pour la table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_tenant_id_slug_unique` (`tenant_id`,`slug`);

--
-- Index pour la table `category_products`
--
ALTER TABLE `category_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_products_tenant_id_foreign` (`tenant_id`),
  ADD KEY `category_products_product_id_foreign` (`product_id`),
  ADD KEY `category_products_category_id_foreign` (`category_id`);

--
-- Index pour la table `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `companies_tenant_id_foreign` (`tenant_id`);

--
-- Index pour la table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `currency_settings`
--
ALTER TABLE `currency_settings`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customers_tenant_id_foreign` (`tenant_id`);

--
-- Index pour la table `dettes`
--
ALTER TABLE `dettes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `dettes_tenant_id_foreign` (`tenant_id`),
  ADD KEY `dettes_customer_id_foreign` (`customer_id`),
  ADD KEY `dettes_store_id_foreign` (`store_id`);

--
-- Index pour la table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expenses_tenant_id_foreign` (`tenant_id`),
  ADD KEY `expenses_expense_categories_id_foreign` (`expense_categories_id`),
  ADD KEY `expenses_user_id_foreign` (`user_id`);

--
-- Index pour la table `expense_categories`
--
ALTER TABLE `expense_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expense_categories_tenant_id_foreign` (`tenant_id`);

--
-- Index pour la table `factures`
--
ALTER TABLE `factures`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `factures_tenant_id_numero_facture_unique` (`tenant_id`,`numero_facture`),
  ADD KEY `factures_customer_id_foreign` (`customer_id`),
  ADD KEY `factures_store_id_foreign` (`store_id`);

--
-- Index pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Index pour la table `ligne_commandes`
--
ALTER TABLE `ligne_commandes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ligne_commandes_tenant_id_foreign` (`tenant_id`),
  ADD KEY `ligne_commandes_achat_id_foreign` (`achat_id`),
  ADD KEY `ligne_commandes_product_id_foreign` (`product_id`);

--
-- Index pour la table `logistics`
--
ALTER TABLE `logistics`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `logistics_tenant_id_numeropurchase_unique` (`tenant_id`,`numeroPurchase`),
  ADD KEY `logistics_store_id_foreign` (`store_id`);

--
-- Index pour la table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`email`);

--
-- Index pour la table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_tenant_id_foreign` (`tenant_id`),
  ADD KEY `payments_facture_id_foreign` (`facture_id`);

--
-- Index pour la table `payment_dettes`
--
ALTER TABLE `payment_dettes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payment_dettes_tenant_id_foreign` (`tenant_id`),
  ADD KEY `payment_dettes_dette_id_foreign` (`dette_id`);

--
-- Index pour la table `payment_settings`
--
ALTER TABLE `payment_settings`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Index pour la table `places`
--
ALTER TABLE `places`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_tenant_id_sku_unique` (`tenant_id`,`sku`);

--
-- Index pour la table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchases_tenant_id_foreign` (`tenant_id`),
  ADD KEY `purchases_product_id_foreign` (`product_id`),
  ADD KEY `purchases_store_id_foreign` (`store_id`);

--
-- Index pour la table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sales_tenant_id_foreign` (`tenant_id`),
  ADD KEY `sales_product_id_foreign` (`product_id`),
  ADD KEY `sales_store_id_foreign` (`store_id`);

--
-- Index pour la table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `stock_transfers`
--
ALTER TABLE `stock_transfers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_transfers_tenant_id_foreign` (`tenant_id`),
  ADD KEY `stock_transfers_product_id_foreign` (`product_id`),
  ADD KEY `stock_transfers_from_store_id_foreign` (`from_store_id`),
  ADD KEY `stock_transfers_to_store_id_foreign` (`to_store_id`);

--
-- Index pour la table `stores`
--
ALTER TABLE `stores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `stores_store_name_unique` (`store_name`),
  ADD KEY `stores_tenant_id_foreign` (`tenant_id`),
  ADD KEY `stores_place_id_foreign` (`place_id`),
  ADD KEY `stores_user_id_foreign` (`user_id`);

--
-- Index pour la table `store_products`
--
ALTER TABLE `store_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `store_products_tenant_id_foreign` (`tenant_id`),
  ADD KEY `store_products_product_id_foreign` (`product_id`),
  ADD KEY `store_products_store_id_foreign` (`store_id`);

--
-- Index pour la table `temoignages`
--
ALTER TABLE `temoignages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `temoignages_tenant_id_foreign` (`tenant_id`);

--
-- Index pour la table `tenants`
--
ALTER TABLE `tenants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tenants_name_unique` (`name`),
  ADD UNIQUE KEY `tenants_slug_unique` (`slug`),
  ADD UNIQUE KEY `tenants_email_unique` (`email`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_tenant_id_foreign` (`tenant_id`),
  ADD KEY `users_role_id_foreign` (`role_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `abonements`
--
ALTER TABLE `abonements`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `achats`
--
ALTER TABLE `achats`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT pour la table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT pour la table `category_products`
--
ALTER TABLE `category_products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=225;

--
-- AUTO_INCREMENT pour la table `companies`
--
ALTER TABLE `companies`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT pour la table `currency_settings`
--
ALTER TABLE `currency_settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `dettes`
--
ALTER TABLE `dettes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `expense_categories`
--
ALTER TABLE `expense_categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `factures`
--
ALTER TABLE `factures`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `ligne_commandes`
--
ALTER TABLE `ligne_commandes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT pour la table `logistics`
--
ALTER TABLE `logistics`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT pour la table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT pour la table `payment_dettes`
--
ALTER TABLE `payment_dettes`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `payment_settings`
--
ALTER TABLE `payment_settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `places`
--
ALTER TABLE `places`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=248;

--
-- AUTO_INCREMENT pour la table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT pour la table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `stock_transfers`
--
ALTER TABLE `stock_transfers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `stores`
--
ALTER TABLE `stores`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT pour la table `store_products`
--
ALTER TABLE `store_products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT pour la table `temoignages`
--
ALTER TABLE `temoignages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `tenants`
--
ALTER TABLE `tenants`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `abonements`
--
ALTER TABLE `abonements`
  ADD CONSTRAINT `abonements_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `achats`
--
ALTER TABLE `achats`
  ADD CONSTRAINT `achats_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `achats_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `category_products`
--
ALTER TABLE `category_products`
  ADD CONSTRAINT `category_products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `category_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `category_products_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `companies`
--
ALTER TABLE `companies`
  ADD CONSTRAINT `companies_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `dettes`
--
ALTER TABLE `dettes`
  ADD CONSTRAINT `dettes_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `dettes_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `dettes_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_expense_categories_id_foreign` FOREIGN KEY (`expense_categories_id`) REFERENCES `expense_categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expenses_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `expenses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `expense_categories`
--
ALTER TABLE `expense_categories`
  ADD CONSTRAINT `expense_categories_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `factures`
--
ALTER TABLE `factures`
  ADD CONSTRAINT `factures_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `factures_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `factures_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `ligne_commandes`
--
ALTER TABLE `ligne_commandes`
  ADD CONSTRAINT `ligne_commandes_achat_id_foreign` FOREIGN KEY (`achat_id`) REFERENCES `achats` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `ligne_commandes_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `ligne_commandes_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `logistics`
--
ALTER TABLE `logistics`
  ADD CONSTRAINT `logistics_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `logistics_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_facture_id_foreign` FOREIGN KEY (`facture_id`) REFERENCES `factures` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `payment_dettes`
--
ALTER TABLE `payment_dettes`
  ADD CONSTRAINT `payment_dettes_dette_id_foreign` FOREIGN KEY (`dette_id`) REFERENCES `dettes` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `payment_dettes_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `purchases`
--
ALTER TABLE `purchases`
  ADD CONSTRAINT `purchases_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `purchases_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `purchases_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `sales_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `sales_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `sales_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `stock_transfers`
--
ALTER TABLE `stock_transfers`
  ADD CONSTRAINT `stock_transfers_from_store_id_foreign` FOREIGN KEY (`from_store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `stock_transfers_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `stock_transfers_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `stock_transfers_to_store_id_foreign` FOREIGN KEY (`to_store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `stores`
--
ALTER TABLE `stores`
  ADD CONSTRAINT `stores_place_id_foreign` FOREIGN KEY (`place_id`) REFERENCES `places` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `stores_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `stores_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `store_products`
--
ALTER TABLE `store_products`
  ADD CONSTRAINT `store_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `store_products_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `stores` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `store_products_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `temoignages`
--
ALTER TABLE `temoignages`
  ADD CONSTRAINT `temoignages_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;

--
-- Contraintes pour la table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `users_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
