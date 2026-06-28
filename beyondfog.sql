-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : db
-- Généré le : dim. 28 juin 2026 à 20:35
-- Version du serveur : 5.7.44
-- Version de PHP : 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `beyondfog`
--

-- --------------------------------------------------------

--
-- Structure de la table `addons`
--

CREATE TABLE `addons` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `role` enum('survivor','killer') NOT NULL,
  `character_id` int(11) DEFAULT NULL,
  `item_type_id` int(11) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `addons`
--

INSERT INTO `addons` (`id`, `name`, `description`, `role`, `character_id`, `item_type_id`, `icon`) VALUES
(1, 'Battery', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409b1c441.91041604.png'),
(2, 'Broken Flashlight Bulb', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409b536b4.69919338.png'),
(3, 'Focus Lens', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409b93ca5.22443047.png'),
(4, 'Heavy Duty Battery', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409bc9030.18880354.png'),
(5, 'High End Sapphire Lens', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409bfdc16.12841119.png'),
(6, 'Intense Halogen', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409c2b723.40093163.png'),
(7, 'Leather Grip', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409c5bde5.08863619.png'),
(8, 'Long Life Battery', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409c8c925.34327711.png'),
(9, 'Odd Bulb', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409cbf011.45209127.png'),
(10, 'Power Bulb', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409ce9ed3.24022752.png'),
(11, 'Rubber Grip', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409d1ae98.93765058.png'),
(12, 'Threaded Filament', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409d4c274.30371562.png'),
(13, 'Tir Optic', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409d76351.95808759.png'),
(14, 'Wide Lens', 'An addon designed for Flashlight.', 'survivor', NULL, 1, '/frontend/assets/addons/survivor/addons_6a418409da8676.90145433.png'),
(15, 'mushroom Formula', 'An addon designed for Fog Vial.', 'survivor', NULL, 3, '/frontend/assets/addons/survivor/addons_6a418409ddeee3.88044712.png'),
(16, 'oily Sap', 'An addon designed for Fog Vial.', 'survivor', NULL, 3, '/frontend/assets/addons/survivor/addons_6a418409e14e94.51627371.png'),
(17, 'potent Extract', 'An addon designed for Fog Vial.', 'survivor', NULL, 3, '/frontend/assets/addons/survivor/addons_6a418409e46a07.61315830.png'),
(18, 'reactive Compound', 'An addon designed for Fog Vial.', 'survivor', NULL, 3, '/frontend/assets/addons/survivor/addons_6a418409e744d1.18504025.png'),
(19, 'volcanic Stone', 'An addon designed for Fog Vial.', 'survivor', NULL, 3, '/frontend/assets/addons/survivor/addons_6a418409ea5282.71446662.png'),
(20, 'Braided Bauble', 'An addon designed for Key.', 'survivor', NULL, 4, '/frontend/assets/addons/survivor/addons_6a418409ed40c3.87170977.png'),
(21, 'Shrill Whistle', 'An addon designed for Key.', 'survivor', NULL, 4, '/frontend/assets/addons/survivor/addons_6a418409f05683.74000128.png'),
(22, 'Friendship Charm', 'An addon designed for Key.', 'survivor', NULL, 4, '/frontend/assets/addons/survivor/addons_6a418409f2e747.17282724.png'),
(23, 'Blood Amber', 'An addon designed for Key.', 'survivor', NULL, 4, '/frontend/assets/addons/survivor/addons_6a41840a01b4d4.33472649.png'),
(24, 'Milky Glass', 'An addon designed for Key.', 'survivor', NULL, 4, '/frontend/assets/addons/survivor/addons_6a41840a04c655.68594553.png'),
(25, 'Prayer Beads', 'An addon designed for Key.', 'survivor', NULL, 4, '/frontend/assets/addons/survivor/addons_6a41840a07c045.25515548.png'),
(26, 'Token Gold', 'An addon designed for Key.', 'survivor', NULL, 4, '/frontend/assets/addons/survivor/addons_6a41840a0a9630.66424168.png'),
(27, 'Unique Ring', 'An addon designed for Key.', 'survivor', NULL, 4, '/frontend/assets/addons/survivor/addons_6a41840a0dc929.58771068.png'),
(28, 'Weaved Ring', 'An addon designed for Key.', 'survivor', NULL, 4, '/frontend/assets/addons/survivor/addons_6a41840a10bdb6.48907894.png'),
(29, 'Battered Tape', 'An addon designed for Map.', 'survivor', NULL, 5, '/frontend/assets/addons/survivor/addons_6a41840a138db5.50589593.png'),
(30, 'Crimson Stamp', 'An addon designed for Map.', 'survivor', NULL, 5, '/frontend/assets/addons/survivor/addons_6a41840a165c76.55888312.png'),
(31, 'Glowing Ink', 'An addon designed for Map.', 'survivor', NULL, 5, '/frontend/assets/addons/survivor/addons_6a41840a19cc17.45146196.png'),
(32, 'Gnarled Compass', 'An addon designed for Map.', 'survivor', NULL, 5, '/frontend/assets/addons/survivor/addons_6a41840a1db383.08391068.png'),
(33, 'Sharpened Flint', 'An addon designed for Map.', 'survivor', NULL, 5, '/frontend/assets/addons/survivor/addons_6a41840a209f39.12810061.png'),
(34, 'Retardant Jelly', 'An addon designed for Map.', 'survivor', NULL, 5, '/frontend/assets/addons/survivor/addons_6a41840a2496f2.10415645.png'),
(35, 'Rope Yellow', 'An addon designed for Map.', 'survivor', NULL, 5, '/frontend/assets/addons/survivor/addons_6a41840a278737.65665169.png'),
(36, 'Stamp Odd', 'An addon designed for Map.', 'survivor', NULL, 5, '/frontend/assets/addons/survivor/addons_6a41840a2ae131.17084824.png'),
(37, 'Stamp Unusual', 'An addon designed for Map.', 'survivor', NULL, 5, '/frontend/assets/addons/survivor/addons_6a41840a2df352.72145080.png'),
(38, 'Abdominal Dressing', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a3180b3.65427408.png'),
(39, 'Bandages', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a3524a3.91040258.png'),
(40, 'Blighted Syringe', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a38a092.64107459.png'),
(41, 'Butterfly Tape', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a3c1eb7.50808545.png'),
(42, 'Gause Roll', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a3fb800.05524582.png'),
(43, 'Gel Dressings', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a42c340.69097039.png'),
(44, 'Gloves', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a462060.92067371.png'),
(45, 'Need And Thread', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a497d61.18491427.png'),
(46, 'Scissors', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a4c49d8.37205227.png'),
(47, 'Self Adherent Wrap', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a4faa26.01240014.png'),
(48, 'Sponge', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a530ef8.05697850.png'),
(49, 'Styptic Agent', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a55d250.16482033.png'),
(50, 'Surgical Suture', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a589474.51029413.png'),
(51, 'Syringe', 'An addon designed for Medkit.', 'survivor', NULL, 6, '/frontend/assets/addons/survivor/addons_6a41840a5b39f4.22546054.png'),
(52, 'Brand New Part', 'An addon designed for Toolbox.', 'survivor', NULL, 7, '/frontend/assets/addons/survivor/addons_6a41840a5f1161.59692993.png'),
(53, 'Clean Rag', 'An addon designed for Toolbox.', 'survivor', NULL, 7, '/frontend/assets/addons/survivor/addons_6a41840a623262.89994681.png'),
(54, 'Cutting Wire', 'An addon designed for Toolbox.', 'survivor', NULL, 7, '/frontend/assets/addons/survivor/addons_6a41840a6561c0.55284815.png'),
(55, 'Grip Wrench', 'An addon designed for Toolbox.', 'survivor', NULL, 7, '/frontend/assets/addons/survivor/addons_6a41840a6861d1.89342724.png'),
(56, 'Instructions', 'An addon designed for Toolbox.', 'survivor', NULL, 7, '/frontend/assets/addons/survivor/addons_6a41840a6bba25.39630952.png'),
(57, 'Metal Saw', 'An addon designed for Toolbox.', 'survivor', NULL, 7, '/frontend/assets/addons/survivor/addons_6a41840a6ebd81.93256114.png'),
(58, 'Protective Gloves', 'An addon designed for Toolbox.', 'survivor', NULL, 7, '/frontend/assets/addons/survivor/addons_6a41840a72be44.41406788.png'),
(59, 'Scraps', 'An addon designed for Toolbox.', 'survivor', NULL, 7, '/frontend/assets/addons/survivor/addons_6a41840a754bc1.34051852.png'),
(60, 'Socket Swivels', 'An addon designed for Toolbox.', 'survivor', NULL, 7, '/frontend/assets/addons/survivor/addons_6a41840a78cc75.74277289.png'),
(61, 'Spool Of Wire', 'An addon designed for Toolbox.', 'survivor', NULL, 7, '/frontend/assets/addons/survivor/addons_6a41840a7c8e71.25231927.png'),
(62, 'Spring Clamp', 'An addon designed for Toolbox.', 'survivor', NULL, 7, '/frontend/assets/addons/survivor/addons_6a41840a7f98c8.48080506.png'),
(63, 'Access Panel', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840a827b18.90738874.png'),
(64, 'Bonnies Guitar Strings', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840a860606.01153531.png'),
(65, 'Celebrate Poster', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840a8a5456.26389814.png'),
(66, 'Chicas Bib', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840a8e2df4.32927982.png'),
(67, 'Endo C P U', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840a91b828.38260532.png'),
(68, 'Faz Coin', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840a95b6c2.07903183.png'),
(69, 'Foxy Hook', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840a9bde50.70679431.png'),
(70, 'Freddys Hat', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840a9ee1e0.11094623.png'),
(71, 'Greasy Paper Plate', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840aa35f34.14258146.png'),
(72, 'Help Wanted Ad', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840aa6fc69.11427677.png'),
(73, 'Iridescent Remnant', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840aabdb53.44409302.png'),
(74, 'Loot Bag', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840ab06995.44544581.png'),
(75, 'Office Phone', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840ab4ae61.33497343.png'),
(76, 'Party Hat', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840ab88620.92882783.png'),
(77, 'Purple Guy Drawing', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840abbdf47.18701641.png'),
(78, 'Restaurant Menu', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840abfacc8.65648502.png'),
(79, 'Ripped Curtain', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840ac33ab0.77591668.png'),
(80, 'Rotten Pizza', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840ac756c7.84530185.png'),
(81, 'Security Guards Badge', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840acb8256.02203068.png'),
(82, 'Streamers', 'A special modification for the The Animatronic\'s power.', 'killer', 40, NULL, '/frontend/assets/addons/killer/addons_6a41840acf7028.98952494.png'),
(83, 'Automatic Drawing', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840ad4f3b8.21533153.png'),
(84, 'Charcoal Stick', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840ad98e77.03926495.png'),
(85, 'Choclo Corn', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840ade2075.77839741.png'),
(86, 'Darkest Ink', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840ae434a0.88468777.png'),
(87, 'Festering Carrion', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840aead398.45696229.png'),
(88, 'Gardenof Rot', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840af1d4f1.86887776.png'),
(89, 'Ink Egg', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b033932.74336936.png'),
(90, 'Iridescent Feather', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b08eb87.83288579.png'),
(91, 'Jacob\'s Baby Shoes', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b0e35e3.75801436.png'),
(92, 'O Grief O Lover', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b13b951.12119586.png'),
(93, 'Oil Paints', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b184484.42546388.png'),
(94, 'Severed Hands', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b1e4383.01015790.png'),
(95, 'Severed Tongue', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b22d738.81739981.png'),
(96, 'Silver Bell', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b263244.60283467.png'),
(97, 'Still Life Crow', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b297494.34256839.png'),
(98, 'Thick Tar', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b2ce098.55434922.png'),
(99, 'Thorny Nest', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b311968.95982106.png'),
(100, 'Untitled Agony', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b34e9a5.38113397.png'),
(101, 'Velvet Fabric', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b3a2da0.97778391.png'),
(102, 'Vibrant Obituary', 'A special modification for the The Artist\'s power.', 'killer', 26, NULL, '/frontend/assets/addons/killer/addons_6a41840b3f8768.63913544.png'),
(103, 'adrenaline Vial', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b43c007.77453761.png'),
(104, 'alchemists Ring', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b48c969.96849265.png'),
(105, 'blighted Crow', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b4c7460.95388986.png'),
(106, 'blighted Rat', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b4f62b4.75748876.png'),
(107, 'canker Thorn', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b5321f9.33100223.png'),
(108, 'chipped Monocle', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b566fb7.94774287.png'),
(109, 'compound Seven', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b5a5bf4.74985803.png'),
(110, 'compound Thirty Three', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b5e7ca1.68728887.png'),
(111, 'compound Twenty One', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b61e0c8.33252239.png'),
(112, 'foxglove', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b6611f2.81794119.png'),
(113, 'iridescent Blight Tag', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b6a8418.88261167.png'),
(114, 'placebo Tablet', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b705cf4.90943180.png'),
(115, 'plague Bile', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b7503c9.27847938.png'),
(116, 'pustula Dust', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b783d86.11081532.png'),
(117, 'rose Tonic', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b7c8550.54695504.png'),
(118, 'shredded Notes', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b813f49.67671558.png'),
(119, 'soul Chemical', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b84c541.91573927.png'),
(120, 'summoning Stone', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b8829a4.68910091.png'),
(121, 'umbra Salts', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b8c54c4.29465700.png'),
(122, 'vigos Journal', 'A special modification for the The Blight\'s power.', 'killer', 21, NULL, '/frontend/assets/addons/killer/addons_6a41840b904c81.74523246.png'),
(123, 'bent Nail', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840b9337c8.75671159.png'),
(124, 'burning Candle', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840b971b65.87930788.png'),
(125, 'chatterers Tooth', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840b9b02a9.34168381.png'),
(126, 'engineers Fang', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840ba02ab7.77892635.png'),
(127, 'flickering Television', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840ba61c81.17667177.png'),
(128, 'franks Heart', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bacd651.51991739.png'),
(129, 'greasy Black Lens', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bb25df2.09711516.png'),
(130, 'impaling Wire', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bb6cca5.83991383.png'),
(131, 'iridescent Lament Configuration', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bbaef58.83325758.png'),
(132, 'larrys Blood', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bbea954.88159228.png'),
(133, 'larrys Remains', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bc1c4b6.55591025.png'),
(134, 'leather Strip', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bc53074.50840070.png'),
(135, 'liquified Gore', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bc845b1.92020676.png'),
(136, 'lively Crickets', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bcb6a67.08500077.png'),
(137, 'original Pain', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bce6183.93240522.png'),
(138, 'skewered Rat', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bd1c345.52089281.png'),
(139, 'sliceof Frank', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bd54fd5.79404520.png'),
(140, 'spoiled Meal', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bd869c6.58233199.png'),
(141, 'torture Pillar', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840bdba1f4.80148600.png'),
(142, 'wriggling Maggots', 'A special modification for the The Cenobite\'s power.', 'killer', 25, NULL, '/frontend/assets/addons/killer/addons_6a41840be08bd7.28378088.png'),
(143, 'bottle Of Chloroform', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840be5bab3.32375929.png'),
(144, 'cheap Gin Bottle', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840bea49c2.81421581.png'),
(145, 'cigar Box', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840bee5088.72661357.png'),
(146, 'ether15', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840bf30193.40567109.png'),
(147, 'fingerless Parade Gloves', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c0428b9.48150774.png'),
(148, 'flask Of Bleach', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c0a56a7.02580692.png'),
(149, 'garish Makeup Kit', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c0df9d7.47827936.png'),
(150, 'kerosene Can', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c112282.87398818.png'),
(151, 'party Bottle', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c14a5b3.90368425.png'),
(152, 'redheads Pinky Finger', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c183f22.26758715.png'),
(153, 'robin Feather', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c1b9244.12455096.png'),
(154, 'smelly Inner Soles', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c1e6d46.82855528.png'),
(155, 'solvent Jug', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c217258.30264167.png'),
(156, 'spirit Of Hartshorn', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c2488b0.10917722.png'),
(157, 'starling Feather', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c2876e8.22084251.png'),
(158, 'sticky Soda Bottle', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c2cc7a8.58987284.png'),
(159, 'sulfuric Acid Vial', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c312889.52955891.png'),
(160, 'tattoos Middle Finger', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c357d84.17803887.png'),
(161, 'thick Cork Stopper', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c398684.98767990.png'),
(162, 'vhs Porn', 'A special modification for the The Clown\'s power.', 'killer', 12, NULL, '/frontend/assets/addons/killer/addons_6a41840c3d2d10.44927320.png'),
(163, 'Alucards Shield', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c413e31.80788609.png'),
(164, 'Blood Filled Goblet', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c452df5.57342549.png'),
(165, 'Cerberus Talon', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c495b41.63561589.png'),
(166, 'Clock Tower Gear', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c4ee345.46724831.png'),
(167, 'Cube Of Zoe', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c531082.47739010.png'),
(168, 'Force Of Echo', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c56b266.41699179.png'),
(169, 'Iridescent Ring Of Vlad', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c5b2cc7.44882695.png'),
(170, 'Killer Doll', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c6964a0.42380447.png'),
(171, 'Lapis Lazuli', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c6e0717.28485760.png'),
(172, 'Magical Ticket', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c7c29a5.55305948.png'),
(173, 'Medusas Hair', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c81bce8.41513902.png'),
(174, 'Moonstone Necklace', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c89c868.28708513.png'),
(175, 'Pocket Watch', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c8f9086.72381232.png'),
(176, 'Ruby Circlet', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c951154.11497418.png'),
(177, 'Sunglasses', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c9a82c3.81968535.png'),
(178, 'Sylph Feather', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840c9ff7f7.80318681.png'),
(179, 'Travelers Hat', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840ca70a11.20691695.png'),
(180, 'Wargs Fang', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840cac2a70.12398478.png'),
(181, 'White Wolf Medallion', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840cb1bc38.93789050.png'),
(182, 'Winged Boots', 'A special modification for the The Dark Lord\'s power.', 'killer', 37, NULL, '/frontend/assets/addons/killer/addons_6a41840cb5bcf0.35135452.png'),
(183, 'barbed Wire', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840cb974a7.05512450.png'),
(184, 'bayshores Cigar', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840cbd82e0.88820411.png'),
(185, 'bayshores Gold Tooth', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840cc158d9.68826346.png'),
(186, 'chewing Tobacco', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840cc4db48.33578051.png'),
(187, 'clear Creek Whiskey', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840cc8e818.11107555.png'),
(188, 'hellshire Iron', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840cccb450.41524278.png'),
(189, 'honey Locust Thorns', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840cd13c64.32060788.png'),
(190, 'iridescent Coin', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840cd55dc7.20387563.png'),
(191, 'jaw Smasher', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840cd94ff0.39592003.png'),
(192, 'marshals Badge', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840cdcfa64.90797798.png'),
(193, 'modified Ammo Belt', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840ce0a0a1.56796733.png'),
(194, 'poison Oak Leaves', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840ce3f189.75393149.png'),
(195, 'prison Chain', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840ce72db8.79888500.png'),
(196, 'rickety Chain', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840cea92f5.09174510.png'),
(197, 'rusted Spike', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840cedf8a7.24777766.png'),
(198, 'snake Oil', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840cf151d7.83927844.png'),
(199, 'spit Polish Rag', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840d00bd02.31333325.png'),
(200, 'tin Oil Can', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840d0454f9.27998040.png'),
(201, 'wanted Poster', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840d082596.70624533.png'),
(202, 'wardens Keys', 'A special modification for the The Deathslinger\'s power.', 'killer', 19, NULL, '/frontend/assets/addons/killer/addons_6a41840d0b8651.61877411.png'),
(203, 'barbs Glasses', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d0f28e5.38011164.png'),
(204, 'black Heart', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d126b35.23753411.png'),
(205, 'brass Case Lighter', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d15e782.67994351.png'),
(206, 'deer Lung', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d1999f2.45035554.png'),
(207, 'elevens Soda', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d1f0626.08770919.png'),
(208, 'leprose Lichen', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d23cce3.01958574.png'),
(209, 'lifeguard Whistle', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d2722b3.32878542.png'),
(210, 'mews Guts', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d2b1852.97412710.png'),
(211, 'rat Liver', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d2f2378.52776754.png'),
(212, 'rat Tail', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d330790.37366391.png'),
(213, 'red Moss', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d3785e0.21235597.png'),
(214, 'rotten Green Tripe', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d3c6da2.92917341.png'),
(215, 'rotten Pumpkin', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d407329.12455744.png'),
(216, 'sticky Lining', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d448b01.21306278.png'),
(217, 'thorny Vines', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d48b484.83020832.png'),
(218, 'unknown Egg', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d516ba3.16457910.png'),
(219, 'upsidedown Resin', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d570218.90904756.png'),
(220, 'vermillion Webcap', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d5ba510.98842087.png'),
(221, 'violet Waxcap', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d5ed431.91824812.png'),
(222, 'viscous Webbing', 'A special modification for the The Demogorgon\'s power.', 'killer', 17, NULL, '/frontend/assets/addons/killer/addons_6a41840d6283c2.63127926.png'),
(223, 'calm Carters Notes', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840d668a46.89345470.png'),
(224, 'calm Class I', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840d6a40d4.34377354.png'),
(225, 'calm Class I I', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840d6dd695.96426882.png'),
(226, 'dicipline Carters Notes', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840d70f1b9.85755109.png'),
(227, 'dicipline Class I I', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840d7442d6.66796587.png'),
(228, 'dicipline Class I I I', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840d78b7c3.57191183.png'),
(229, 'high Stimulus Electrode', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840d7cd464.60553970.png'),
(230, 'interview Tape', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840d8103d4.98297893.png'),
(231, 'iridescent King', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840d873b16.82121616.png'),
(232, 'iridescent Queen', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840d8ed892.85181317.png'),
(233, 'maple Knight', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840d949ca2.78526316.png'),
(234, 'moldy Electrode', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840d995fd0.56283762.png'),
(235, 'order Carters Notes', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840d9e0878.52390518.png'),
(236, 'order Class I', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840da3f1a3.57973268.png'),
(237, 'order Class I I', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840daa4c03.27949909.png'),
(238, 'polished Electrode', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840daf7482.95202575.png'),
(239, 'restraint Carters Notes', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840db3b5f8.43269196.png'),
(240, 'restraint Class I I', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840dba5c68.54751114.png'),
(241, 'restraint Class I I I', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840dbfbc65.60268948.png'),
(242, 'scrapped Tape', 'A special modification for the The Doctor\'s power.', 'killer', 7, NULL, '/frontend/assets/addons/killer/addons_6a41840dc57631.12806115.png'),
(243, 'Air Freshner', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840dc994e5.79040317.png'),
(244, 'Boat Key', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840dce0283.11721063.png'),
(245, 'Broken Doll', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840dd24307.60836654.png'),
(246, 'Burnt Letters', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840dd853a9.35825405.png'),
(247, 'Caffeine Tablets', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840ddcf840.97005672.png'),
(248, 'Destroyed Pillow', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840de25366.51380616.png'),
(249, 'Fallen Shingle', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840de7c3b0.11661299.png'),
(250, 'Field Recorder', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840dec69e3.86493210.png'),
(251, 'Followers Cowl', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840df0b824.06646683.png'),
(252, 'Haddies Calendar', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840df3cb81.49701971.png'),
(253, 'Iridescent Wooden Plank', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840e02bf40.93511870.png'),
(254, 'Lavalier Microphone', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840e067fe4.93483114.png'),
(255, 'Malthinkers Skull', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840e09ef33.77638962.png'),
(256, 'Mortar And Pestle', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840e0d17d1.06500519.png'),
(257, 'Ottomarian Writing', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840e1032a8.06764689.png'),
(258, 'Sacrificial Knife', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840e13cba7.45139078.png'),
(259, 'Tiling Blade', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840e174b60.73218114.png'),
(260, 'War Helmet', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840e1ad002.07928956.png'),
(261, 'Wooden Plank', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840e1ee578.91550648.png'),
(262, 'Worry Stones', 'A special modification for the The Dredge\'s power.', 'killer', 28, NULL, '/frontend/assets/addons/killer/addons_6a41840e22ae31.29888801.png'),
(263, 'Bead Maze', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e268af2.17132819.png'),
(264, 'Black Widow Spider', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e2aaf15.49763860.png'),
(265, 'Bloody Roller Skate', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e2f8e46.55813092.png'),
(266, 'Broken Skateboard', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e337239.99179660.png'),
(267, 'Chess Piece', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e372a17.78508138.png'),
(268, 'Clock Hands', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e3a5a74.22168237.png'),
(269, 'Electrode Cap', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e3d6df0.55816649.png'),
(270, 'Electroshock Collar', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e40e585.22697580.png'),
(271, 'Forged Death Certificate', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e43d7c9.56370344.png'),
(272, 'Gutted Supercom', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e472fc5.73025226.png'),
(273, 'Iridescent Soteria Chip', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e4a9045.75777745.png'),
(274, 'Mid- Century Radio', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e50a358.71274647.png'),
(275, 'Neck Tendril', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e586870.26069230.png'),
(276, 'Orderly I D', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e5bac17.39843253.png'),
(277, 'Pizza Goggles', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e5f25c3.10595186.png'),
(278, 'Rabbit Remains', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e631329.68839033.png'),
(279, 'Shattered Wrist Rocket', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e66dd69.70373822.png'),
(280, 'Smashed Cassette Deck', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e6ba195.01621436.png'),
(281, 'Stained Glass Mural', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e7049e2.94356598.png'),
(282, 'Victors Razor Blade', 'A special modification for the The First\'s power.', 'killer', 42, NULL, '/frontend/assets/addons/killer/addons_6a41840e74ba50.91322077.png'),
(283, 'caught On Tape', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840e7991f7.75957467.png'),
(284, 'cheap Cologne', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840e7ddd72.65950690.png'),
(285, 'chewed Pen', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840e81ee49.97757889.png'),
(286, 'drivers License', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840e85fb31.40334455.png'),
(287, 'drop Leg Knife Sheath', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840e894a45.95705307.png'),
(288, 'headlines Cutouts', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840e8c5a92.26360171.png'),
(289, 'knife Belt Clip', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840e8feec8.68082414.png'),
(290, 'lasting Perfume', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840e93a9d8.34489150.png'),
(291, 'leather Knife Sheath', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840e97a027.73095721.png'),
(292, 'marked Map', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840e9b2692.63924668.png'),
(293, 'nightvision Moncular', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840e9eae39.15364841.png'),
(294, 'olsens Address Book', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840ea27a60.22567771.png'),
(295, 'olsens Journal', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840ea61221.33239636.png'),
(296, 'olsens Wallet', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840eaa4516.17020169.png'),
(297, 'outdoor Security Camera', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840eae0083.69614133.png'),
(298, 'philly', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840eb322f1.42733433.png'),
(299, 'reusuable Cinch Straps', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840eb73826.65916012.png'),
(300, 'telephoto Lens', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840eba6df2.37773546.png'),
(301, 'victims Detailed Routine', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840ebe2180.47870453.png'),
(302, 'walleyes Matchbook', 'A special modification for the Ghostface\'s power.', 'killer', 16, NULL, '/frontend/assets/addons/killer/addons_6a41840ec28d30.25260861.png'),
(303, 'Amons Necktie', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840ec6a2f3.57893250.png');
INSERT INTO `addons` (`id`, `name`, `description`, `role`, `character_id`, `item_type_id`, `icon`) VALUES
(304, 'Anteiku Apron', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840eca2943.33136587.png'),
(305, 'Aogiri Tree Robe', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840ecd7322.96808270.png'),
(306, 'C C G I D Card', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840ed0da05.60670354.png'),
(307, 'Hides Headphones', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840ed4e171.59036770.png'),
(308, 'Hinamis Umbrella', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840ed87a00.12351430.png'),
(309, 'Kanekis Wallet', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840edbf583.33742498.png'),
(310, 'Mados Glove', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840edf8e42.03203932.png'),
(311, 'Rizes Glasses', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840ee2c9b2.18209047.png'),
(312, 'The Black Goats Egg', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840ee62a41.33659651.png'),
(313, 'Yamoris Mask', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840ee992c7.50435971.png'),
(314, 'blood Stained Handkerchief', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840eececa3.20613956.png'),
(315, 'broken Chain', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840ef05b04.20291577.png'),
(316, 'fresh Coffee', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840ef40811.14330811.png'),
(317, 'iridescent Eye Patch', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840f044f33.24595167.png'),
(318, 'medical Apparatus', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840f089099.52209950.png'),
(319, 'red Headed Centipede', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840f0c6bf7.90921731.png'),
(320, 'red Spider Lily', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840f0ff5b0.28737244.png'),
(321, 'satchel', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840f13a023.68571600.png'),
(322, 'taiyaki', 'A special modification for the The Ghoul\'s power.', 'killer', 39, NULL, '/frontend/assets/addons/killer/addons_6a41840f16ea12.29326452.png'),
(323, 'automatic Screwdriver', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f1a7261.69005627.png'),
(324, 'doll Eyes', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f1eb299.56823791.png'),
(325, 'electric Carving Knife', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f222de8.89490864.png'),
(326, 'flaming Hair Spray', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f272053.61572194.png'),
(327, 'good Guy Box', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f2ba379.24736891.png'),
(328, 'hard Hat', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f2f51b0.88072743.png'),
(329, 'iridescent Amulet', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f3398a4.52082669.png'),
(330, 'jump Rope', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f39d378.01141061.png'),
(331, 'mirror Shards', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f3e9b81.74639718.png'),
(332, 'pile Of Nails', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f439079.85047244.png'),
(333, 'plastic Bag', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f475d84.21907508.png'),
(334, 'portable T V', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f4d4964.69052312.png'),
(335, 'power Drill', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f5407b5.56474069.png'),
(336, 'rat Poison', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f594515.93712818.png'),
(337, 'running Shoes', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f5d7c67.96505920.png'),
(338, 'silk Pillow', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f601fd8.43983312.png'),
(339, 'straight Razor', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f638649.71745229.png'),
(340, 'strobing Light', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f671cc7.80023912.png'),
(341, 'tiny Scalpel', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f6a7261.72671006.png'),
(342, 'yardstick', 'A special modification for the The Good Guy\'s power.', 'killer', 34, NULL, '/frontend/assets/addons/killer/addons_6a41840f6e0f87.33005118.png'),
(343, 'bloodied Mud', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f723405.47926522.png'),
(344, 'bloodied Water', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f750415.53459085.png'),
(345, 'bog Water', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f78eb80.23117715.png'),
(346, 'cracked Turtle Egg', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f7c05f9.05425904.png'),
(347, 'cypress Necklet', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f7f1719.18206240.png'),
(348, 'dead Fly Mud', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f8231c2.33608752.png'),
(349, 'disfigured Ear', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f85d801.38558892.png'),
(350, 'dragonfly Wings', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f88ade1.37202507.png'),
(351, 'dried Cicada', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f8c1251.24467068.png'),
(352, 'granmas Heart', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f8f25f2.67681052.png'),
(353, 'half Eggshell', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f923466.10444179.png'),
(354, 'mint Rag', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f94f726.03092599.png'),
(355, 'powdered Eggshell', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f98d984.03553784.png'),
(356, 'pussy Willow Catkins', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840f9c4a14.96271563.png'),
(357, 'rope Necklet', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840fa07b48.36414258.png'),
(358, 'rusty Shackles', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840fa3c622.15492575.png'),
(359, 'scarred Hand', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840fa6b7d1.24135092.png'),
(360, 'swamp Orchid Necklet', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840fa9d866.59982060.png'),
(361, 'waterlogged Shoe', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840facc096.50707944.png'),
(362, 'willow Wreath', 'A special modification for the The Hag\'s power.', 'killer', 5, NULL, '/frontend/assets/addons/killer/addons_6a41840fafb3b2.02830396.png'),
(363, 'apex Muffler', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fb2b3f7.93613265.png'),
(364, 'chains Bloody', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fb59018.69745278.png'),
(365, 'clogged Intake', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fb91690.93567012.png'),
(366, 'counterweight', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fbc8901.84332248.png'),
(367, 'cracked Primer Bulb', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fc074e6.27651854.png'),
(368, 'dads Boots', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fc3bb64.82280251.png'),
(369, 'discarded Air Filter', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fc746d8.75366392.png'),
(370, 'filthy Slippers', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fcb4df9.13642394.png'),
(371, 'greased Throttle', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fd292b2.22672933.png'),
(372, 'high Speed Idler Screw', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fd7a866.10704352.png'),
(373, 'iridescent Engravings', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fdc84c9.10188926.png'),
(374, 'low Kickback Chains', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fe29506.31339016.png'),
(375, 'low Pro Chains', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fe81527.83904488.png'),
(376, 'off Brand Motor Oil', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840fedeee4.08707436.png'),
(377, 'ragged Engine', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a41840ff35eb2.10923182.png'),
(378, 'spiked Boots', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a4184100488e0.01151209.png'),
(379, 'steel Toe Boots', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a4184100b5a29.69970013.png'),
(380, 'the Thompsons Mix', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a418410102ed9.84517891.png'),
(381, 'thermal Casing', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a4184101a53b5.39885640.png'),
(382, 'tuned Carburetor', 'A special modification for the The Hillbilly\'s power.', 'killer', 3, NULL, '/frontend/assets/addons/killer/addons_6a4184101f73a1.14562234.png'),
(383, 'Barley Meal', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a418410234282.36995333.png'),
(384, 'Belaying Pins', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a41841026c6a7.46612054.png'),
(385, 'Creatures Bone', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a41841029f741.19109860.png'),
(386, 'Fatty Meat', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a4184102e32f7.04807395.png'),
(387, 'Gunpowder Tin', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a418410329595.67301927.png'),
(388, 'Iridescent Wheel Handle', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a4184103718a7.92457837.png'),
(389, 'Knotted Rope', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a4184103bde87.11465068.png'),
(390, 'Leather Harness', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a4184104235e5.74256676.png'),
(391, 'Marlinspike', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a418410481f03.54409018.png'),
(392, 'Ship Figurehead', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a4184104e13f5.69270916.png'),
(393, 'Smoked Snapper', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a418410537716.18582529.png'),
(394, 'Spiked Collar', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a418410581b99.91709296.png'),
(395, 'Spyglass', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a4184105d58b7.62202006.png'),
(396, 'Sticky Pitch', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a418410648602.94533057.png'),
(397, 'Torn Novel', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a4184106acec0.29182721.png'),
(398, 'Trainers Book', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a4184106f9617.02723411.png'),
(399, 'Training Bell', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a4184107405a0.74483199.png'),
(400, 'Unfinished Map', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a4184107a7bb5.01453071.png'),
(401, 'Waterskin', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a41841080c472.96681043.png'),
(402, 'Young Coconut', 'A special modification for the The Houndmaster\'s power.', 'killer', 38, NULL, '/frontend/assets/addons/killer/addons_6a41841084c974.80769025.png'),
(403, 'amanita Toxin', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a41841088b9a3.94395586.png'),
(404, 'bandaged Haft', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a4184108d3393.11138239.png'),
(405, 'begrimed Head', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410930595.45872189.png'),
(406, 'coarse Stone', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a4184109aa7a6.09823938.png'),
(407, 'deerskin Gloves', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410a1a647.92166462.png'),
(408, 'flower Babushka', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410a79d45.16359521.png'),
(409, 'glowing Concoction', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410abe8f9.60466378.png'),
(410, 'infantry Belt', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410afe349.96764405.png'),
(411, 'iridescent Head', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410b3c1a2.51746952.png'),
(412, 'leather Loop', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410b73b86.58049912.png'),
(413, 'manna Grass Braid', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410bb79b3.69583254.png'),
(414, 'oak Haft', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410c07b28.50166726.png'),
(415, 'rose Root', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410c5af22.29577627.png'),
(416, 'rusty Head', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410cc76d0.12493019.png'),
(417, 'shiny Pin', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410d05e96.07096058.png'),
(418, 'soldiers Puttee', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410d550c8.84888334.png'),
(419, 'venomous Concoction', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410d904f4.90657690.png'),
(420, 'weighted Head', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410dd9f04.98206834.png'),
(421, 'wooden Fox', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410e1b3d5.39528590.png'),
(422, 'yellowed Cloth', 'A special modification for the The Huntress\'s power.', 'killer', 8, NULL, '/frontend/assets/addons/killer/addons_6a418410e7eaa4.66393948.png'),
(423, 'Battleaxe Head', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a418410ee2909.41572322.png'),
(424, 'Blacksmith Hammer', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a418410f347a4.13106821.png'),
(425, 'Broken Hilt', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a4184110295b1.30716210.png'),
(426, 'Call To Arms', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a418411062184.42661083.png'),
(427, 'Cold Steel Manacles', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a4184110ac9e8.98586924.png'),
(428, 'Dried Horsemeat', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a418411110ff9.43789984.png'),
(429, 'Flintand Steel', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a4184111601d8.15375823.png'),
(430, 'Grim Iron Mask', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a4184111b95d3.53601802.png'),
(431, 'Gritty Lump', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a41841121e4e6.93780209.png'),
(432, 'Healing Poultice', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a418411273391.81317831.png'),
(433, 'Iridescent Company Banner', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a4184112ec978.53143352.png'),
(434, 'Ironworker Tongs', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a41841133ee29.22905598.png'),
(435, 'Jailers Chimes', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a4184113756c5.71893467.png'),
(436, 'Knight Contract', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a4184113abbe1.50303154.png'),
(437, 'Mapofthe Realms', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a4184113e0e32.59844728.png'),
(438, 'Pillaged Mead', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a418411420ba5.48702971.png'),
(439, 'Sharpened Mount', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a418411466ce7.80228950.png'),
(440, 'Tattered Tabard', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a4184114b2cc7.25946336.png'),
(441, 'Town Watct Torch', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a4184115106a3.09881488.png'),
(442, 'Treated Blade', 'A special modification for the The Knight\'s power.', 'killer', 30, NULL, '/frontend/assets/addons/killer/addons_6a4184115866a8.51058614.png'),
(443, 'Broken Tiara', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a4184115ed5d6.47069843.png'),
(444, 'Chicken Head', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a41841163ad58.70256305.png'),
(445, 'Chunk Of Malai', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a4184116782d7.88698452.png'),
(446, 'Crumpled Sheet Music', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a4184116ba3e8.68892856.png'),
(447, 'Defective Metronome', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a4184116f3d69.77328459.png'),
(448, 'Dulled Knife', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a418411732827.04154526.png'),
(449, 'First Libretto', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a4184117714d8.60858999.png'),
(450, 'Framed Newspaper', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a4184117b5505.92576143.png'),
(451, 'Iridescent Elixir', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a4184117faa93.25571746.png'),
(452, 'Janjiras Hand', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a4184118327e0.61340256.png'),
(453, 'Lorenzas Remains', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a418411873e58.79907550.png'),
(454, 'Luckless Mouse', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a4184118a8c75.94113153.png'),
(455, 'Pigs Eye', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a4184118dd7d8.27704290.png'),
(456, 'Queens Scepter', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a418411910e75.16178611.png'),
(457, 'Rotten Swine', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a418411943ab0.96898139.png'),
(458, 'Shredded Gown', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a418411973fd5.78967239.png'),
(459, 'Spotted Handkerchief', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a4184119a78b7.43949731.png'),
(460, 'Sticky Lozenge', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a4184119d25c5.47639087.png'),
(461, 'Theater Binoculars', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a418411a05b09.79885883.png'),
(462, 'Wriggling Parasite', 'A special modification for the The Krasue\'s power.', 'killer', 41, NULL, '/frontend/assets/addons/killer/addons_6a418411a41934.60215755.png'),
(463, 'awardwinning Chili', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411a88790.63757024.png'),
(464, 'carburetor Tuning Guide', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411ace172.13636193.png'),
(465, 'chains Bloody', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411b0cb64.97257976.png'),
(466, 'chains Grisly', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411b4c553.62118047.png'),
(467, 'chains Rusted', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411b84620.11452353.png'),
(468, 'chainsaw File', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411bbdc32.62474556.png'),
(469, 'chili', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411bfce56.70912592.png'),
(470, 'depth Gauge Rake', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411c3e206.53196154.png'),
(471, 'homemade Muffler', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411c73609.25195659.png'),
(472, 'iridescent Flesh', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411cb1ec6.79289788.png'),
(473, 'knife Scratches', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411ce3390.82462545.png'),
(474, 'light Chassis', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411d1fdb0.71918684.png'),
(475, 'long Guide Bar', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411d5f987.99614319.png'),
(476, 'primer Bulb', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411d9edf0.72890498.png'),
(477, 'shop Lubricant', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411dd7a74.17629274.png'),
(478, 'spark Plug', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411e14766.57513989.png'),
(479, 'speed Limiter', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411e515e0.77571571.png'),
(480, 'the Beasts Mark', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411e8fcc7.75744369.png'),
(481, 'the Grease', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411ecfe70.17046978.png'),
(482, 'vegetable Oil', 'A special modification for the The Cannibal\'s power.', 'killer', 9, NULL, '/frontend/assets/addons/killer/addons_6a418411f12ff6.52353435.png'),
(483, 'cold Dirt', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a418412027600.56290981.png'),
(484, 'defaced Smiley Button', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a41841207d260.73096498.png'),
(485, 'etched Ruler', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a4184120dc1c5.04952458.png'),
(486, 'filthy Blade', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a418412127939.74829048.png'),
(487, 'franks Mixtape', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a41841216e112.49741950.png'),
(488, 'friendship Bracelet', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a4184121bf8b2.68748737.png'),
(489, 'fuming Mixtape', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a418412222151.04578008.png'),
(490, 'iridescent Button', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a418412483cc0.30917994.png'),
(491, 'joeys Mixtape', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a418412669477.30701457.png'),
(492, 'julies Mixtape', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a4184126b1509.01929788.png'),
(493, 'mischief List', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a4184126f9319.58637015.png'),
(494, 'mural Sketch', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a41841274aa92.08855406.png'),
(495, 'nasty Blade', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a418412781819.64027970.png'),
(496, 'never Sleep Pills', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a4184127c02a4.08747495.png'),
(497, 'scratched Ruler', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a418412804d62.94808751.png'),
(498, 'smiley Face Button', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a4184128413e2.57618757.png'),
(499, 'stab Wounds Study', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a41841287d330.93375642.png'),
(500, 'stolen Sketchbook', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a4184128b75f0.16471760.png'),
(501, 'suzies Mixtape', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a4184128edd85.96297588.png'),
(502, 'the Legion Button', 'A special modification for the The Legion\'s power.', 'killer', 14, NULL, '/frontend/assets/addons/killer/addons_6a41841291aa44.48428936.png'),
(503, 'Bag Of Holding', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a41841295dc68.19215810.png'),
(504, 'Boots Of Speed', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412998b52.64758047.png'),
(505, 'Cloak Of Elvenkind', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a4184129d5324.79155392.png'),
(506, 'Cloak Of Invisibility', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412a0f6f0.30822449.png'),
(507, 'Crystal Ball', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412a63410.81134662.png'),
(508, 'Dragontooth Dagger', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412aad3e1.52754199.png'),
(509, 'Glass Eye', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412aef7c0.45212530.png'),
(510, 'Iridescent Book Of Vile Darkness', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412b20128.08183759.png'),
(511, 'Lantern Of Revealing', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412b526a3.30173474.png'),
(512, 'Ornate Horn', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412b89b97.73477070.png'),
(513, 'Pearl Of Power', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412bcbf74.14563063.png'),
(514, 'Potion Of Speed', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412c0c015.39012602.png'),
(515, 'Ravens Feather', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412c706c5.14383101.png'),
(516, 'Ring Of Spell Storing', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412cd8711.13805021.png'),
(517, 'Ring Of Telekinesis', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412d4b889.91744958.png'),
(518, 'Robe Of Eyes', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412d92766.91717091.png'),
(519, 'Staff Of Withering', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412de06c4.36248117.png'),
(520, 'Sword Of Kass', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412e2c1e9.25361126.png'),
(521, 'Tattered Headband', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412e72005.63386976.png'),
(522, 'Tricksters Glove', 'A special modification for the The Lich\'s power.', 'killer', 36, NULL, '/frontend/assets/addons/killer/addons_6a418412ee5611.46275471.png'),
(523, 'R P D Shoulder Walkie', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a418412f25db2.77442559.png'),
(524, 'bullhorn', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a418413049207.39114745.png'),
(525, 'dark Sunglasses', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a41841309f838.12525266.png'),
(526, 'gold Chalice', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a4184130f0c56.18805296.png'),
(527, 'golden Egg', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a41841314dce6.38912451.png'),
(528, 'green Herb', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a41841318f339.13444644.png'),
(529, 'helicopter Stick', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a4184131d5cd7.15177200.png'),
(530, 'iridescent Uroboros Vial', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a4184132162c2.84631551.png'),
(531, 'jewel Beetle', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a4184132838f3.70863970.png'),
(532, 'lab Photo', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a4184132dfbf6.14042126.png'),
(533, 'las Plagas Variant', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a418413323e82.61969865.png'),
(534, 'leather Gloves', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a418413361090.06073848.png'),
(535, 'lion Medallion', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a4184133b5496.03875593.png'),
(536, 'loose Crank', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a41841340f705.75378579.png'),
(537, 'maiden Medalliom', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a418413467690.59651349.png'),
(538, 'portable Safe', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a4184134d4c35.80766705.png'),
(539, 'red Herb', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a418413531795.41662015.png'),
(540, 'unicorn Medallion', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a41841359ffe8.70165697.png'),
(541, 'uroboros Tendril', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a418413619362.37089275.png'),
(542, 'video Conference Device', 'A special modification for the The Mastermind\'s power.', 'killer', 29, NULL, '/frontend/assets/addons/killer/addons_6a418413697ad8.24518682.png'),
(543, 'T Virus Sample', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a4184136ebf93.31978676.png'),
(544, 'admin Wristband', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a41841372ceb5.62840638.png'),
(545, 'adrenaline Injector', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a418413763d09.40253526.png'),
(546, 'brians Intestines', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a4184137998d7.48518431.png'),
(547, 'broken Recovery Coin', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a4184137d4250.77354925.png'),
(548, 'damaged Syringe', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a4184138141f7.89501117.png'),
(549, 'depleted Ink Ribbon', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a41841384b803.37190907.png'),
(550, 'iridescent Umbrella Badge', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a4184138a9be9.09667943.png'),
(551, 'jill Sandwich', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a418413901fb1.52362041.png'),
(552, 'licker Tongue', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a4184139637f6.55758367.png'),
(553, 'marvins Blood', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a4184139db231.51152108.png'),
(554, 'mikhails Eye', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a418413a3b9a4.07022356.png'),
(555, 'nea Parasite', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a418413a8bc59.90041325.png'),
(556, 'plant43 Vines', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a418413accb49.01381651.png'),
(557, 'serotonin Injector', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a418413b26968.96146339.png'),
(558, 'shattered Stars Badge', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a418413b7b5b8.23605588.png'),
(559, 'stars Field Combat Manual', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a418413bb7184.11785172.png'),
(560, 'tyrant Gore', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a418413bf6664.80290929.png'),
(561, 'visitor Wristband', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a418413c2eab6.93352758.png'),
(562, 'zombie Heart', 'A special modification for the The Nemesis\'s power.', 'killer', 24, NULL, '/frontend/assets/addons/killer/addons_6a418413c68aa1.21472960.png'),
(563, 'black Box', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a418413ca8403.34156665.png'),
(564, 'blue Dress', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a418413d1b3e0.33881796.png'),
(565, 'cat Block', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a418413d7bf47.13528505.png'),
(566, 'class Photo', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a418413dd5590.07058036.png'),
(567, 'garden Rake', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a418413e1eb15.08397648.png'),
(568, 'green Dress', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a418413e67c70.81882631.png'),
(569, 'jump Rope', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a418413eb31b3.56198823.png'),
(570, 'kids Drawing', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a418413f12f65.66295819.png'),
(571, 'nancys Masterpiece', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a4184140119c2.12555432.png'),
(572, 'nancys Sketch', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a4184140543f1.62956623.png'),
(573, 'outdoor Rope', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a4184140c14f6.11552906.png'),
(574, 'paint Thinner', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a41841411f048.08901517.png'),
(575, 'pill Bottle', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a418414192523.92074093.png'),
(576, 'prototype Claw', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a418414206199.79522696.png'),
(577, 'red Paint Brush', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a418414261961.81042193.png'),
(578, 'sheep Block', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a4184142b2f21.31185450.png'),
(579, 'swing Chains', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a4184142f7da6.51813194.png'),
(580, 'unicorn Block', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a41841433d498.87014743.png'),
(581, 'wool Shirt', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a41841437a967.13176206.png'),
(582, 'z Block', 'A special modification for the The Nightmare\'s power.', 'killer', 10, NULL, '/frontend/assets/addons/killer/addons_6a4184143d5760.13095272.png'),
(583, 'anxious Gasp', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a4184144484f9.33116629.png'),
(584, 'ataxic Respiration', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a4184144c1755.16351921.png'),
(585, 'bad Man Keepsake', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a418414533cb7.96697424.png'),
(586, 'bad Mans Last Breath', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a418414574062.39995549.png'),
(587, 'campbells Last Breath', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a4184145b7323.40137606.png'),
(588, 'catatonic Treasure', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a4184145f5500.55520328.png'),
(589, 'dark Cincture', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a41841463cb74.01030864.png'),
(590, 'dull Bracelet', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a4184146897f7.89220895.png'),
(591, 'fragile Wheeze', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a4184146be9a4.46060800.png'),
(592, 'heavy Panting', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a4184146eeed9.03978502.png'),
(593, 'jenners Last Breath', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a418414724ef1.27329110.png'),
(594, 'kavanaghs Last Breath', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a41841476a0e4.73915821.png'),
(595, 'match Box', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a4184147ac3a6.25728729.png'),
(596, 'metal Spoon', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a4184147f0269.24425841.png'),
(597, 'plaid Flannel', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a418414837c62.09216678.png'),
(598, 'pocket Watch', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a418414873c59.96032392.png'),
(599, 'spasmodic Breath', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a4184148af7e5.41364395.png');
INSERT INTO `addons` (`id`, `name`, `description`, `role`, `character_id`, `item_type_id`, `icon`) VALUES
(600, 'torn Bookmark', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a4184148ea136.20907962.png'),
(601, 'white Nit Comb', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a41841492d297.27035207.png'),
(602, 'wooden Horse', 'A special modification for the The Nurse\'s power.', 'killer', 4, NULL, '/frontend/assets/addons/killer/addons_6a418414986488.91484647.png'),
(603, 'Iridescent Family Crest', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a4184149c7421.33664579.png'),
(604, 'akitos Crutch', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414a12687.10942947.png'),
(605, 'blackened Toenail', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414a5b146.76540313.png'),
(606, 'bloody Sash', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414aaa296.13411919.png'),
(607, 'childs Wooden Sword', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414aefa90.85070317.png'),
(608, 'chipped Saihai', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414b3ea34.62468946.png'),
(609, 'cracked Sakazuki', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414ba0ac8.01063086.png'),
(610, 'ink Lion', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414c2a947.93151871.png'),
(611, 'kanaianzen Talisman', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414cab678.07228024.png'),
(612, 'lion Fang', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414d12f30.88879931.png'),
(613, 'paper Lantern', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414d7ea46.70973568.png'),
(614, 'polished Maedate', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414de3db4.24286470.png'),
(615, 'reniros Bloody Glove', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414e511c0.79328663.png'),
(616, 'rotting Rope', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414ecbf33.64054075.png'),
(617, 'scalped Topknot', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418414f33ed2.94365408.png'),
(618, 'shattered Wakizashi', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418415064048.62091649.png'),
(619, 'splintered Hull', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a4184150dbd00.22855651.png'),
(620, 'tear Soaked Tenugui', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a41841514f5e9.31401661.png'),
(621, 'wooden Oni Mask', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a418415193084.00786011.png'),
(622, 'yamaoka Sashimono', 'A special modification for the The Oni\'s power.', 'killer', 18, NULL, '/frontend/assets/addons/killer/addons_6a4184151f1d26.51168527.png'),
(623, 'Bloody Fingernail', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a4184152398d0.40282693.png'),
(624, 'Cabin Sign', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a41841527fff7.52345450.png'),
(625, 'Clump Of Hair', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a4184152c06c9.47876833.png'),
(626, 'Disorted Photo', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a4184152fd3b6.64064749.png'),
(627, 'Iridescent V H Stape', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a418415338769.39385776.png'),
(628, 'Mothers Comb', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a418415375333.65613764.png'),
(629, 'Mothers Mirror', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a4184153bc697.52033639.png'),
(630, 'Old Newspaper', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a418415409896.81070489.png'),
(631, 'Reikos Watch', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a41841545a027.05433563.png'),
(632, 'Remote Control', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a4184154a4381.10939913.png'),
(633, 'Rickety Pinwheel', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a4184154e9858.58977108.png'),
(634, 'Ring Drawing', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a418415535d77.91121642.png'),
(635, 'Sea Soaked Cloth', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a418415577f73.18896166.png'),
(636, 'Tape Editing Deck', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a4184155b28f7.21954146.png'),
(637, 'Telephone', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a4184155f0819.06439851.png'),
(638, 'V C R', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a418415638cb3.01327832.png'),
(639, 'Vhs Copy', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a418415672678.20678627.png'),
(640, 'Well Stone', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a4184156ab685.82298352.png'),
(641, 'Well Water', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a4184156de6a0.70900071.png'),
(642, 'Yoichis Fishing Net', 'A special modification for the The Onryo\'s power.', 'killer', 27, NULL, '/frontend/assets/addons/killer/addons_6a41841570c155.72199846.png'),
(643, 'amandas Letter', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a4184157406c9.03698175.png'),
(644, 'amandas Secret', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a4184157752a5.53358260.png'),
(645, 'bag Of Gears', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a4184157bdb53.71692699.png'),
(646, 'combat Straps', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a4184157f5af5.54071141.png'),
(647, 'crate Of Gears', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a4184158365a0.54557191.png'),
(648, 'face Mask', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a41841587bfb8.14312526.png'),
(649, 'interlocking Razor', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a4184158b63d8.04471841.png'),
(650, 'jigsaws Annotated Plan', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a4184158f3dd8.63496010.png'),
(651, 'jigsaws Sketch', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a41841592cfb7.22600977.png'),
(652, 'johns Medical File', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a41841596d462.63301193.png'),
(653, 'last Will', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a4184159a9379.02827962.png'),
(654, 'razer Wire', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a4184159dc8c1.89128808.png'),
(655, 'rules Set N2', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a418415a0d2c1.84802165.png'),
(656, 'rusty Attachments', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a418415a480d4.39342308.png'),
(657, 'shattered Syringe', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a418415a87a83.88104404.png'),
(658, 'slow Release Toxin', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a418415adf251.12393976.png'),
(659, 'tampered Timer', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a418415b1bb06.57176724.png'),
(660, 'utility Blades', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a418415b7b0f6.48267784.png'),
(661, 'video Tape', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a418415bb9b96.75151725.png'),
(662, 'workshop Grease', 'A special modification for the The Pig\'s power.', 'killer', 11, NULL, '/frontend/assets/addons/killer/addons_6a418415c06e36.64126185.png'),
(663, 'Iridescent Seal', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a418415c4b194.57396913.png'),
(664, 'ashen Apple', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a418415c9aba9.63885851.png'),
(665, 'black Incense', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a418415ce3198.39214605.png'),
(666, 'devotees Amulet', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a418415d40c68.63459556.png'),
(667, 'emetic Potion', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a418415da1d33.84940838.png'),
(668, 'exorcism Amulet', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a418415defb78.66750784.png'),
(669, 'healing Salve', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a418415e4dfb5.90041425.png'),
(670, 'hematite Seal', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a418415eb3693.71534571.png'),
(671, 'incensed Ointment', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a418415efe958.23447208.png'),
(672, 'infected Emetic', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a41841600ef66.44290307.png'),
(673, 'limestone Seal', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a418416081d71.13892988.png'),
(674, 'olibanum Incense', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a4184160d1a88.00258011.png'),
(675, 'potent Tincture', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a41841611cbb6.89890627.png'),
(676, 'prayer Apple', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a418416161ac1.94837799.png'),
(677, 'prayer Tablet Fragment', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a41841619ff61.41668334.png'),
(678, 'prophylactic Amulet', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a4184161deab8.65473038.png'),
(679, 'rubbing Oil', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a41841621d111.31583605.png'),
(680, 'severed Toe', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a418416262c01.84535567.png'),
(681, 'vile Emetic', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a41841629ff77.96264648.png'),
(682, 'worship Tablet', 'A special modification for the The Plague\'s power.', 'killer', 15, NULL, '/frontend/assets/addons/killer/addons_6a4184162dfd17.35926897.png'),
(683, 'black Strap', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a41841632ef56.95660820.png'),
(684, 'burning Man Painting', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a418416374c35.29565469.png'),
(685, 'cinderella Music Box', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a4184163bc422.04437236.png'),
(686, 'copper Ring', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a41841640bda0.63968456.png'),
(687, 'crimson Ceremony Book', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a4184164447d9.80999479.png'),
(688, 'dead Butterfly', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a418416484c90.84804743.png'),
(689, 'forgotten Video Tape', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a4184164c8d52.61651385.png'),
(690, 'iridescent Seal', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a418416517e01.09212730.png'),
(691, 'lead Ring', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a418416567ad3.05438517.png'),
(692, 'leopard Print Fabric', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a4184165b8d58.50501540.png'),
(693, 'lost Memories Book', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a4184166000a5.74500963.png'),
(694, 'mannequin Foot', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a41841665c920.00999976.png'),
(695, 'misty Day', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a4184166bccb1.58443577.png'),
(696, 'obsidian Goblet', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a41841671b508.52151463.png'),
(697, 'rust Colored Egg', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a4184167b11d9.31885076.png'),
(698, 'scarlet Egg', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a41841680ae09.62324402.png'),
(699, 'spearhead', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a4184168729b4.94979101.png'),
(700, 'tablet Of The Oppressor', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a4184168c6fd9.96144108.png'),
(701, 'valtiel Sect Photograph', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a418416906d66.90568685.png'),
(702, 'wax Doll', 'A special modification for the The Executioner\'s power.', 'killer', 20, NULL, '/frontend/assets/addons/killer/addons_6a418416951f80.51178579.png'),
(703, 'blonde Hair', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a4184169a3686.58840684.png'),
(704, 'boyfriends Memo', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a418416a03ec6.58935123.png'),
(705, 'dead Rabbit', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a418416a72559.42243468.png'),
(706, 'glass Fragment', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a418416ac2032.76897656.png'),
(707, 'hair Bow', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a418416b41ed5.21768654.png'),
(708, 'hair Brush', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a418416ba6928.80711446.png'),
(709, 'j Myers Memorial', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a418416c0bba1.66417511.png'),
(710, 'jewelry', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a418416d1f927.36020013.png'),
(711, 'jewelry Box', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a418416dde472.34570861.png'),
(712, 'judiths Journal', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a418416e887a4.46407718.png'),
(713, 'judiths Tombstone', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a418416efc175.58915868.png'),
(714, 'lock Of Hair', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a41841702d246.71538370.png'),
(715, 'memorial Flower', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a41841708d438.30765361.png'),
(716, 'mirror Shard', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a4184170cea05.52405053.png'),
(717, 'reflective Fragment', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a418417129d83.85083050.png'),
(718, 'scratched Mirror', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a418417198a73.88158688.png'),
(719, 'tacky Earrings', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a4184171fada7.67495191.png'),
(720, 'tombstone Piece', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a4184172414a3.45703985.png'),
(721, 'tuft Of Hair', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a41841728cfc0.71004501.png'),
(722, 'vanity Mirror', 'A special modification for the The Shape\'s power.', 'killer', 6, NULL, '/frontend/assets/addons/killer/addons_6a4184172ca6e4.29401051.png'),
(723, 'android Arm', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a4184173088f9.32622109.png'),
(724, 'broken Security Key', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a418417345230.05647677.png'),
(725, 'cremated Remains', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a418417385870.26733720.png'),
(726, 'crew Manifest', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a4184173bef29.92499817.png'),
(727, 'cryo Gel', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a4184173fd027.32353779.png'),
(728, 'denied Requisition Form', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a4184174393c2.39802431.png'),
(729, 'diagnostic Tool Construction', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a418417476914.32368877.png'),
(730, 'diagnostic Tool Repair', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a4184174bcdd0.17415631.png'),
(731, 'foreign Plant Fibers', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a4184174fc246.19042507.png'),
(732, 'heavy Water', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a41841753b676.69060743.png'),
(733, 'hologram Generator', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a4184175796d8.26894587.png'),
(734, 'hyperawareness Spray', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a4184175bb0d6.88317036.png'),
(735, 'iridiscent Crystal Shard', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a4184175f4323.44419395.png'),
(736, 'kids Ball Glove', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a41841762afd7.88866074.png'),
(737, 'live Wires', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a41841766ad52.68407475.png'),
(738, 'nanomachine Gel', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a4184176aea37.31356166.png'),
(739, 'nutritional Slurry', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a4184176ed704.10273154.png'),
(740, 'soma Family Photo', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a4184177241b2.76259758.png'),
(741, 'spent Oxygen Tank', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a41841775eac1.57111113.png'),
(742, 'ultrasonic Sensor', 'A special modification for the The Singularity\'s power.', 'killer', 32, NULL, '/frontend/assets/addons/killer/addons_6a4184177991d0.02806156.png'),
(743, 'Adaptive Lighting', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a4184177d1e50.65697269.png'),
(744, 'Adi Valente1', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417806dc8.06850358.png'),
(745, 'Advanced Movement Prediction', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a4184178417b1.86555908.png'),
(746, 'Brown Noise Generator', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a4184178a0237.89324004.png'),
(747, 'Expired Batteries', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a4184178f6448.22778611.png'),
(748, 'Geographical Readout', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417942b88.08585263.png'),
(749, 'High Current Upgrade', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a4184179a4f90.29790940.png'),
(750, 'High Power Floodlight', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417a28309.81357008.png'),
(751, 'Infared Upgrade', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417adce13.09982135.png'),
(752, 'Iridescent Unpublished Manuscript', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417b3b095.76956964.png'),
(753, 'Loose Screw', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417c794a8.99465877.png'),
(754, 'Low Power Mode', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417ce4200.22875293.png'),
(755, 'Overcharge', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417d28885.18814187.png'),
(756, 'Powdered Glass', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417d85919.32630141.png'),
(757, 'Prototype Rotor', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417dde1b3.86246310.png'),
(758, 'Randomized Strobes', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417e39d08.94821916.png'),
(759, 'Shotgun Speakers', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417e85176.00815139.png'),
(760, 'Stereo Remote Mic', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417ecee92.11482416.png'),
(761, 'Ultrasonic Trap Speaker', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a418417f15e69.83257044.png'),
(762, 'Vital Targeting Processor', 'A special modification for the The Skull Merchant\'s power.', 'killer', 31, NULL, '/frontend/assets/addons/killer/addons_6a4184180146a2.26392275.png'),
(763, 'Bent Wheel', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a41841804b543.85040345.png'),
(764, 'Bloody Magazine', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a418418091336.48295684.png'),
(765, 'Bloody Smile', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a4184180cec05.91370679.png'),
(766, 'Burnt Fuse', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a418418111ee7.31552073.png'),
(767, 'Coroners Coffee', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a41841815e4e1.32261707.png'),
(768, 'Deputys Badge', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a4184181a45a7.40627785.png'),
(769, 'Dirty Money', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a4184181ef087.97107183.png'),
(770, 'Eye Goop', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a418418236f45.37290811.png'),
(771, 'Garden Claw', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a41841827e2d6.17435896.png'),
(772, 'Imprinted Aluminum', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a4184182b9ca3.37725941.png'),
(773, 'Iridescent Boat Motor', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a4184182f6212.33635137.png'),
(774, 'Knitting Needle', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a4184183386e0.55150193.png'),
(775, 'Mirror Shards', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a418418371068.38267544.png'),
(776, 'Missing Corkscrew', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a4184183b1428.25775731.png'),
(777, 'Orderlys Shoe', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a4184184045b2.15146421.png'),
(778, 'Party Noisemaker', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a418418443775.34724246.png'),
(779, 'Sauna Rock', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a4184184859a4.39704164.png'),
(780, 'Sleeping Bag', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a4184184cb982.53701152.png'),
(781, 'Toxic Waste', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a41841850f0a6.18181974.png'),
(782, 'Two Nails', 'A special modification for the The Slasher\'s power.', 'killer', 43, NULL, '/frontend/assets/addons/killer/addons_6a418418549e44.73424122.png'),
(783, 'Shiawase Amulet', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a418418588ba9.90117337.png'),
(784, 'dried Cherry Blossom', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a4184185c4ae3.30700775.png'),
(785, 'furin', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a4184186090a5.33325122.png'),
(786, 'gifted Bamboo Comb', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a41841864e854.30620988.png'),
(787, 'juniper Bonzai', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a41841868c5d2.49569614.png'),
(788, 'kaiun Talisman', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a4184186ccc81.85265962.png'),
(789, 'katana Tsuba', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a418418728a19.07923543.png'),
(790, 'kintsugi Teacup', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a4184187873f0.78788430.png'),
(791, 'mother Daughter Ring', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a418418803d47.85180362.png'),
(792, 'mothers Glasses', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a41841885fde6.36160182.png'),
(793, 'muddy Sport Cap', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a4184188bd616.95792087.png'),
(794, 'origami Crane', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a418418942568.61761207.png'),
(795, 'rins Broken Watch', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a41841899c8b6.89900689.png'),
(796, 'rusty Flute', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a4184189d7fc6.67827165.png'),
(797, 'senko Hanabi', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a418418a1e857.86182442.png'),
(798, 'uchiwa', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a418418a5b6b5.85247872.png'),
(799, 'wakizashi Saya', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a418418ab37e6.47390875.png'),
(800, 'white Hair Ribbon', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a418418b21415.92654085.png'),
(801, 'yakuyoke Amulet', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a418418b7cdc5.59662289.png'),
(802, 'zori', 'A special modification for the The Spirit\'s power.', 'killer', 13, NULL, '/frontend/assets/addons/killer/addons_6a418418be2843.17838349.png'),
(803, 'Bloody Boa', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418c1f9c6.88531365.png'),
(804, 'Caged Heart Shoes', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418c60198.76147066.png'),
(805, 'Cut Thru Usingle', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418c99531.35738123.png'),
(806, 'Death Throes Compilation', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418ccfed9.76363933.png'),
(807, 'Diamond Cufflinks', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418d0c8f8.83603186.png'),
(808, 'Edge Of Revival Album', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418d423b2.04690137.png'),
(809, 'Fizz Spin Soda', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418d7d5d1.34818010.png'),
(810, 'Inferno Wires', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418db2ef9.49146598.png'),
(811, 'Iridescent Photocard', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418df4e30.28664558.png'),
(812, 'Ji Woons Autograph', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418e29776.81439558.png'),
(813, 'Killing Part Chords', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418e62cb6.39573301.png'),
(814, 'Lucky Blade', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418e9e034.83176902.png'),
(815, 'Memento Blades', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418edd9c6.66019221.png'),
(816, 'On Target Single', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418418f17480.29545135.png'),
(817, 'Ripper Brace', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a41841900ac49.73066061.png'),
(818, 'Tequila Moonrock', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418419043e07.50453963.png'),
(819, 'Trick Blades', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418419081b52.41938398.png'),
(820, 'Trick Pouch', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a4184190bdad3.11047114.png'),
(821, 'Waiting For You Watch', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a4184190fe2b5.39018059.png'),
(822, 'Yumis Murder', 'A special modification for the The Trickster\'s power.', 'killer', 23, NULL, '/frontend/assets/addons/killer/addons_6a418419140cd4.24669152.png'),
(823, 'baby Teeth', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a41841917b1d6.90117679.png'),
(824, 'bloodied Black Hood', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a4184191b7d10.68275073.png'),
(825, 'cat Figurine', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a4184191f9c37.04057652.png'),
(826, 'cats Eye', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a418419235cc2.91674841.png'),
(827, 'ceremonial Candelabrum', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a418419271934.95716523.png'),
(828, 'drop Of Perfume', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a4184192ad7b7.61793063.png'),
(829, 'forest Stew', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a4184192e6cb2.99216294.png'),
(830, 'iridescent Pendant', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a418419322424.89515728.png'),
(831, 'madeleines Glove', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a41841935b818.83196264.png'),
(832, 'madeleines Scarf', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a418419396dd5.22251395.png'),
(833, 'rusted Needle', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a4184193d22e1.08687641.png'),
(834, 'sewer Sludge', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a4184194073f5.39573131.png'),
(835, 'silencing Cloth', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a41841943c611.61374835.png'),
(836, 'soured Milk', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a418419474a19.32214538.png'),
(837, 'spinning Top', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a4184194aaa24.47463480.png'),
(838, 'stale Biscuit', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a4184194dcf04.59021031.png'),
(839, 'tiny Fingernail', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a418419518a73.21909801.png'),
(840, 'toy Sword', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a418419551042.16507742.png'),
(841, 'victors Soldier', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a418419585597.80902571.png'),
(842, 'weighty Rattle', 'A special modification for the The Twins\'s power.', 'killer', 22, NULL, '/frontend/assets/addons/killer/addons_6a4184195bead1.78640596.png'),
(843, 'b-movie Poster', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a4184195f5065.37329521.png'),
(844, 'blurry Photo', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a41841962bb47.82937345.png'),
(845, 'captured By The Dark', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a418419662674.75045741.png'),
(846, 'device Of Undisclosed Origin', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a41841969b375.32149963.png'),
(847, 'discarded Milk Carton', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a4184196d17b7.65819719.png'),
(848, 'footprint Cast', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a4184197068c2.33335782.png'),
(849, 'front Page Article', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a41841973cb93.81612119.png'),
(850, 'homemade Mask', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a41841976fc87.45020856.png'),
(851, 'hypnotists Watch', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a4184197a7173.99178855.png'),
(852, 'iridescent OSS Report', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a4184197dc2e3.37848665.png'),
(853, 'last Known Recording', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a418419811f93.76567597.png'),
(854, 'notebook Of Theories', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a4184198472e9.30845037.png'),
(855, 'obscure Game Cartridge', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a41841987a2d8.14054815.png'),
(856, 'punctured Eyeball', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a4184198af185.70166627.png'),
(857, 'rabbits Foot', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a4184198e82e2.67423425.png'),
(858, 'serum Vial', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a41841991b026.29922107.png'),
(859, 'sketch Attempt', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a41841994e3a5.84567556.png'),
(860, 'slashed Backpack', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a418419994520.85129240.png'),
(861, 'vanishing Box', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a4184199d16a5.78407141.png'),
(862, 'victims Map', 'A special modification for the The Unknown\'s power.', 'killer', 35, NULL, '/frontend/assets/addons/killer/addons_6a418419a05559.77045317.png'),
(863, 'Cereal Rations', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419a3bb93.54816366.png'),
(864, 'acidic Blood', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419a712d9.62015557.png'),
(865, 'ashs Innards', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419aab4b6.78632229.png'),
(866, 'bretts Cap', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419add6b7.67400617.png'),
(867, 'cat Carrier', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419b13dd8.67638994.png'),
(868, 'crew Headset', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419b49ed2.04374964.png'),
(869, 'drinking Bird', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419b7de75.30471048.png'),
(870, 'emergency Helmet', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419bb5d25.42964697.png'),
(871, 'harpoon Gun', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419bee4f1.05767375.png'),
(872, 'improvised Cattle Prod', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419c25da5.67511837.png'),
(873, 'kanes Helmet', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419c60217.57421569.png'),
(874, 'lamberts Star Map', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419c981f5.16112160.png'),
(875, 'light Wand', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419cd32a1.66119096.png'),
(876, 'molted Skin', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419d08cc9.00782594.png'),
(877, 'multipurpose Hatchet', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419d3bda2.85538965.png'),
(878, 'ovomorph', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419d73b92.56151654.png'),
(879, 'parkers Headband', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419dae803.44275267.png'),
(880, 'ripleys Watch', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419defc87.72484951.png'),
(881, 'self Destruct Bolt', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419e4d4c2.08927352.png'),
(882, 'semiotic Keyboard', 'A special modification for the The Xenomorph\'s power.', 'killer', 33, NULL, '/frontend/assets/addons/killer/addons_6a418419e84f71.97535396.png'),
(883, 'Bear Oil', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a418419ebee83.94272557.png'),
(884, 'Bloody Coil', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a418419efa1c8.75296314.png'),
(885, 'Coffee Grinds', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a418419f37819.50263711.png'),
(886, 'Coils Kit4', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a027aa1.54337882.png'),
(887, 'Diamond Stone', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a062014.30094789.png'),
(888, 'Fastening Tools', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a097e67.92215692.png'),
(889, 'Honing Stone', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a0cd888.67739286.png'),
(890, 'Lengthened Jaws', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a1050b2.95931798.png'),
(891, 'Makeshift Wrap', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a140495.45659310.png'),
(892, 'Oily Coil', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a17b5e1.87170818.png'),
(893, 'Padded Jaws', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a1b2e66.65696897.png');
INSERT INTO `addons` (`id`, `name`, `description`, `role`, `character_id`, `item_type_id`, `icon`) VALUES
(894, 'Rusted Jaws', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a1f9da6.40444877.png'),
(895, 'Secondary Coil', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a239439.33153606.png'),
(896, 'Serrated Jaws', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a276519.15336452.png'),
(897, 'Tar Bottle', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a2b9915.50536103.png'),
(898, 'Tension Spring', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a301757.25641409.png'),
(899, 'Trapper Bag', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a344676.62927063.png'),
(900, 'Trapper Gloves', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a387da0.45974024.png'),
(901, 'Trapper Sack', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a3d0024.05916888.png'),
(902, 'Wax Brick', 'A special modification for the The Trapper\'s power.', 'killer', 1, NULL, '/frontend/assets/addons/killer/addons_6a41841a4c95a6.68555785.png');

-- --------------------------------------------------------

--
-- Structure de la table `builds`
--

CREATE TABLE `builds` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `team_id` int(11) DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `description` text,
  `visibility` enum('public','private','team') DEFAULT 'public',
  `build_type` enum('survivor','killer') NOT NULL,
  `character_id` int(11) DEFAULT NULL,
  `item_id` int(11) DEFAULT NULL,
  `offering_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `build_addons`
--

CREATE TABLE `build_addons` (
  `build_id` int(11) NOT NULL,
  `addon_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `build_perks`
--

CREATE TABLE `build_perks` (
  `build_id` int(11) NOT NULL,
  `perk_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `build_tags`
--

CREATE TABLE `build_tags` (
  `build_id` int(11) NOT NULL,
  `tag_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `characters`
--

CREATE TABLE `characters` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `role` enum('survivor','killer') NOT NULL,
  `icon` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `characters`
--

INSERT INTO `characters` (`id`, `name`, `role`, `icon`) VALUES
(1, 'The Trapper', 'killer', '/frontend/assets/characters/killer/characters_6a4183ff726485.13842578.png'),
(2, 'The Wraith', 'killer', '/frontend/assets/characters/killer/characters_6a4183ff751088.93067154.png'),
(3, 'The Hillbilly', 'killer', '/frontend/assets/characters/killer/characters_6a4183ff782c55.18571315.png'),
(4, 'The Nurse', 'killer', '/frontend/assets/characters/killer/characters_6a4183ff7b9753.05281592.png'),
(5, 'The Hag', 'killer', '/frontend/assets/characters/killer/characters_6a4183ff7f6991.93694878.png'),
(6, 'The Shape', 'killer', '/frontend/assets/characters/killer/characters_6a4183ff82d327.21619705.png'),
(7, 'The Doctor', 'killer', '/frontend/assets/characters/killer/characters_6a4183ff86b530.92998366.png'),
(8, 'The Huntress', 'killer', '/frontend/assets/characters/killer/characters_6a4183ff8b9bb6.23509738.png'),
(9, 'The Cannibal', 'killer', '/frontend/assets/characters/killer/characters_6a4183ff8fb487.39013325.png'),
(10, 'The Nightmare', 'killer', '/frontend/assets/characters/killer/characters_6a4183ff93abb3.02166239.png'),
(11, 'The Pig', 'killer', '/frontend/assets/characters/killer/characters_6a4183ff9877d5.49840896.png'),
(12, 'The Clown', 'killer', '/frontend/assets/characters/killer/characters_6a4183ff9dbcd6.25298671.png'),
(13, 'The Spirit', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffa14642.60512198.png'),
(14, 'The Legion', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffa4b083.75414050.png'),
(15, 'The Plague', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffa965c9.53385781.png'),
(16, 'Ghostface', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffadb129.86256643.png'),
(17, 'The Demogorgon', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffb269c0.15013752.png'),
(18, 'The Oni', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffb61dd0.29011867.png'),
(19, 'The Deathslinger', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffba3e40.52468657.png'),
(20, 'The Executioner', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffbdf741.69855429.png'),
(21, 'The Blight', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffc101b0.11168058.png'),
(22, 'The Twins', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffc4a222.94216194.png'),
(23, 'The Trickster', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffc98731.31973689.png'),
(24, 'The Nemesis', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffcf3cb2.05942000.png'),
(25, 'The Cenobite', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffd4ebf7.50270649.png'),
(26, 'The Artist', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffd95f10.25832066.png'),
(27, 'The Onryo', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffddf481.80044782.png'),
(28, 'The Dredge', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffe382a4.24016004.png'),
(29, 'The Mastermind', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffe8ad54.01424899.png'),
(30, 'The Knight', 'killer', '/frontend/assets/characters/killer/characters_6a4183ffecc9f4.58019508.png'),
(31, 'The Skull Merchant', 'killer', '/frontend/assets/characters/killer/characters_6a4183fff1a715.96339960.png'),
(32, 'The Singularity', 'killer', '/frontend/assets/characters/killer/characters_6a418400016855.96331948.png'),
(33, 'The Xenomorph', 'killer', '/frontend/assets/characters/killer/characters_6a41840004f3e6.03017225.png'),
(34, 'The Good Guy', 'killer', '/frontend/assets/characters/killer/characters_6a418400086f59.22337718.png'),
(35, 'The Unknown', 'killer', '/frontend/assets/characters/killer/characters_6a4184000be6e4.93555171.png'),
(36, 'The Lich', 'killer', '/frontend/assets/characters/killer/characters_6a4184000ed809.67224407.png'),
(37, 'The Dark Lord', 'killer', '/frontend/assets/characters/killer/characters_6a4184001266b1.94479920.png'),
(38, 'The Houndmaster', 'killer', '/frontend/assets/characters/killer/characters_6a41840015ee81.53620133.png'),
(39, 'The Ghoul', 'killer', '/frontend/assets/characters/killer/characters_6a418400195008.89402900.png'),
(40, 'The Animatronic', 'killer', '/frontend/assets/characters/killer/characters_6a4184001c9ec4.97884743.png'),
(41, 'The Krasue', 'killer', '/frontend/assets/characters/killer/characters_6a4184001fa564.36849833.png'),
(42, 'The First', 'killer', '/frontend/assets/characters/killer/characters_6a41840022e022.42517440.png'),
(43, 'The Slasher', 'killer', '/frontend/assets/characters/killer/characters_6a418400258e41.23254534.png'),
(44, 'Dwight Fairfield', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184002803d6.89341043.png'),
(45, 'Meg Thomas', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184002ad025.23535128.png'),
(46, 'Claudette Morel', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184002d9ee3.07109625.png'),
(47, 'Jake Park', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400303e00.30642859.png'),
(48, 'Nea Karlsson', 'survivor', '/frontend/assets/characters/survivor/characters_6a41840032f689.47364185.png'),
(49, 'Laurie Strode', 'survivor', '/frontend/assets/characters/survivor/characters_6a41840035d7d0.54010158.png'),
(50, 'Ace Visconti', 'survivor', '/frontend/assets/characters/survivor/characters_6a41840038d0e1.83749211.png'),
(51, 'Bill Overbeck', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184003b5da8.13699112.png'),
(52, 'Feng Min', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184003e5679.54238226.png'),
(53, 'David King', 'survivor', '/frontend/assets/characters/survivor/characters_6a41840041a017.89641782.png'),
(54, 'Quentin Smith', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400450010.48689401.png'),
(55, 'Detective David Tapp', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184004797e1.14771809.png'),
(56, 'Kate Denson', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184004a4403.22117901.png'),
(57, 'Adam Francis', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184004d1372.41560679.png'),
(58, 'Jeff Johansen', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184004f6c23.78254813.png'),
(59, 'Jane Romero', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400520385.35659742.png'),
(60, 'Ashley J. Williams', 'survivor', '/frontend/assets/characters/survivor/characters_6a41840054b1f5.80903304.png'),
(61, 'Steve Harrington', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400581dd2.23513869.png'),
(62, 'Yui Kimura', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184005aff56.56668569.png'),
(63, 'Zarina Kassir', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184005d7d66.21680064.png'),
(64, 'Cheryl Mason', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400605773.05057207.png'),
(65, 'Felix Richter', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400631ed9.20112705.png'),
(66, 'Elodie Rakoto', 'survivor', '/frontend/assets/characters/survivor/characters_6a41840065cc66.13892927.png'),
(67, 'Yun Jin Lee', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400682a83.66050606.png'),
(68, 'Jill Valentine', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184006b46d1.42714250.png'),
(69, 'Leon S Kennedy', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184006e4ca4.73074079.png'),
(70, 'Mikaela Reid', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184007160e1.98950388.png'),
(71, 'Jonah Vasquez', 'survivor', '/frontend/assets/characters/survivor/characters_6a41840073ab75.22603535.png'),
(72, 'Yoichi Asakawa', 'survivor', '/frontend/assets/characters/survivor/characters_6a41840076b1e7.08301763.png'),
(73, 'Haddie Kaur', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184007a0a89.21656051.png'),
(74, 'Ada Wong', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184007cc873.63953284.png'),
(75, 'Rebecca Chambers', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184007f5852.77547827.png'),
(76, 'Vittorio Toscano', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400821a17.91339122.png'),
(77, 'Thalita Lyra', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400855ec2.08256369.png'),
(78, 'Renato Lyra', 'survivor', '/frontend/assets/characters/survivor/characters_6a41840087e338.74795367.png'),
(79, 'Gabriel Soma', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184008b1627.19623152.png'),
(80, 'Nicolas Cage', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184008f7fd6.13926205.png'),
(81, 'Ellen Ripley', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400963e03.15783118.png'),
(82, 'Alan Wake', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184009bb225.56414010.png'),
(83, 'Sable Ward', 'survivor', '/frontend/assets/characters/survivor/characters_6a4184009fd106.96923226.png'),
(84, 'The Troupe', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400a32f49.71219569.png'),
(85, 'Lara Croft', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400a6f857.81994958.png'),
(86, 'Trevor Belmont', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400aa2662.41472575.png'),
(87, 'Taurie Cain', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400acbbd6.00002452.png'),
(88, 'Orela Rose', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400afde65.17750295.png'),
(89, 'Rick Grimes', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400b28cc9.94631908.png'),
(90, 'Michonne Grimes', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400b50564.10402305.png'),
(91, 'Nancy Wheeler', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400b7bad5.85140312.png'),
(92, 'Vee Boonyasak', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400ba3514.21254456.png'),
(93, 'Dustin Henderson', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400bcc2b5.81505076.png'),
(94, 'Eleven', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400bfcc27.76944251.png'),
(95, 'Kwon Tae Young', 'survivor', '/frontend/assets/characters/survivor/characters_6a418400c20fa2.34871269.png');

-- --------------------------------------------------------

--
-- Structure de la table `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `build_id` int(11) NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `favorites`
--

CREATE TABLE `favorites` (
  `user_id` int(11) NOT NULL,
  `build_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `items`
--

CREATE TABLE `items` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `item_type_id` int(11) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `items`
--

INSERT INTO `items` (`id`, `name`, `description`, `item_type_id`, `icon`) VALUES
(1, 'Chinese Firecracker', 'A quality item of type Firecracker.', 2, '/frontend/assets/items/survivor/items_6a41841a51a956.95851929.png'),
(2, 'Party Popper', 'A quality item of type Firecracker.', 2, '/frontend/assets/items/survivor/items_6a41841a5a0747.90889583.png'),
(3, 'Winter Event Firecracker', 'A quality item of type Firecracker.', 2, '/frontend/assets/items/survivor/items_6a41841a5d6d23.13919538.png'),
(4, 'Flashlight', 'A quality item of type Flashlight.', 1, '/frontend/assets/items/survivor/items_6a41841a61b4a2.14656305.png'),
(5, 'Flashlight Halloween', 'A quality item of type Flashlight.', 1, '/frontend/assets/items/survivor/items_6a41841a64ebf1.78508091.png'),
(6, 'Flashlight Sport', 'A quality item of type Flashlight.', 1, '/frontend/assets/items/survivor/items_6a41841a6845a9.03284116.png'),
(7, 'Flashlight Utility', 'A quality item of type Flashlight.', 1, '/frontend/assets/items/survivor/items_6a41841a6c6095.69672099.png'),
(8, 'Anniversary Flashlight 2020', 'A quality item of type Flashlight.', 1, '/frontend/assets/items/survivor/items_6a41841a705fb3.16197920.png'),
(9, 'Anniversary Flashlight 2022', 'A quality item of type Flashlight.', 1, '/frontend/assets/items/survivor/items_6a41841a73eab1.49190244.png'),
(10, 'apprentices Fog Vial', 'A quality item of type Fog Vial.', 3, '/frontend/assets/items/survivor/items_6a41841a776e88.57155275.png'),
(11, 'artisans Fog Vial', 'A quality item of type Fog Vial.', 3, '/frontend/assets/items/survivor/items_6a41841a7ab831.80715438.png'),
(12, 'vigos Fog Vial', 'A quality item of type Fog Vial.', 3, '/frontend/assets/items/survivor/items_6a41841a7dff68.16902100.png'),
(13, 'Broken Key', 'A quality item of type Key.', 4, '/frontend/assets/items/survivor/items_6a41841a811c26.46845738.png'),
(14, 'Dull Key', 'A quality item of type Key.', 4, '/frontend/assets/items/survivor/items_6a41841a847e42.03782297.png'),
(15, 'Key', 'A quality item of type Key.', 4, '/frontend/assets/items/survivor/items_6a41841a881727.85983912.png'),
(16, 'Cryptic Map', 'A quality item of type Map.', 5, '/frontend/assets/items/survivor/items_6a41841a8b6e35.09450531.png'),
(17, 'Blood Map', 'A quality item of type Map.', 5, '/frontend/assets/items/survivor/items_6a41841a9016a8.78981065.png'),
(18, 'Map', 'A quality item of type Map.', 5, '/frontend/assets/items/survivor/items_6a41841a936b15.97907342.png'),
(19, 'Rainbow Map', 'A quality item of type Map.', 5, '/frontend/assets/items/survivor/items_6a41841a96ed21.69934540.png'),
(20, 'First Aid Kit', 'A quality item of type Medkit.', 6, '/frontend/assets/items/survivor/items_6a41841a99f657.19123056.png'),
(21, 'Medkit', 'A quality item of type Medkit.', 6, '/frontend/assets/items/survivor/items_6a41841a9d0b95.16520819.png'),
(22, 'Medkit Halloween', 'A quality item of type Medkit.', 6, '/frontend/assets/items/survivor/items_6a41841aa06400.68546949.png'),
(23, 'Anniversary Medkit 2020', 'A quality item of type Medkit.', 6, '/frontend/assets/items/survivor/items_6a41841aa3e314.90446747.png'),
(24, 'Anniversary Medkit 2022', 'A quality item of type Medkit.', 6, '/frontend/assets/items/survivor/items_6a41841aa77043.60574886.png'),
(25, 'Rangers Aid Kit', 'A quality item of type Medkit.', 6, '/frontend/assets/items/survivor/items_6a41841aab3016.71164886.png'),
(26, 'Rundown Aid Kit', 'A quality item of type Medkit.', 6, '/frontend/assets/items/survivor/items_6a41841aae4c72.12845927.png'),
(27, 'Toolbox', 'A quality item of type Toolbox.', 7, '/frontend/assets/items/survivor/items_6a41841ab1af31.51539433.png'),
(28, 'Toolbox Alexs', 'A quality item of type Toolbox.', 7, '/frontend/assets/items/survivor/items_6a41841ab569a9.84083724.png'),
(29, 'Toolbox Commodious', 'A quality item of type Toolbox.', 7, '/frontend/assets/items/survivor/items_6a41841ab966a0.36730198.png'),
(30, 'Toolbox Engineers', 'A quality item of type Toolbox.', 7, '/frontend/assets/items/survivor/items_6a41841abd6bf0.32168765.png'),
(31, 'Toolbox Lunar', 'A quality item of type Toolbox.', 7, '/frontend/assets/items/survivor/items_6a41841ac10c62.05361460.png'),
(32, 'Toolbox Mechanics', 'A quality item of type Toolbox.', 7, '/frontend/assets/items/survivor/items_6a41841ac4ac53.86620074.png'),
(33, 'Toolbox Worn Out', 'A quality item of type Toolbox.', 7, '/frontend/assets/items/survivor/items_6a41841ac802d8.29196871.png'),
(34, 'Anniversary Toolbox 2021', 'A quality item of type Toolbox.', 7, '/frontend/assets/items/survivor/items_6a41841acb3547.09743360.png'),
(35, 'Anniversary Toolbox 2022', 'A quality item of type Toolbox.', 7, '/frontend/assets/items/survivor/items_6a41841acef143.71979143.png');

-- --------------------------------------------------------

--
-- Structure de la table `item_types`
--

CREATE TABLE `item_types` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `item_types`
--

INSERT INTO `item_types` (`id`, `name`) VALUES
(2, 'Firecracker'),
(1, 'Flashlight'),
(3, 'Fog Vial'),
(4, 'Key'),
(5, 'Map'),
(6, 'Medical Kit'),
(7, 'Toolbox');

-- --------------------------------------------------------

--
-- Structure de la table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `type` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `data` text,
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `offerings`
--

CREATE TABLE `offerings` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `role` enum('survivor','killer','both') NOT NULL,
  `icon` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `offerings`
--

INSERT INTO `offerings` (`id`, `name`, `description`, `role`, `icon`) VALUES
(1, '9th Anniversary', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841ad2a7f1.45899956.png'),
(2, 'VIP Wristband', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841ad6cde7.37173447.png'),
(3, '4th Anniversary', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841ada8fc1.88839082.png'),
(4, 'Arcane Dowsing Rod', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841adf2691.69428913.png'),
(5, 'Beef Tallow Mixture', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841ae33aa1.29456260.png'),
(6, 'Cursed Seed', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841ae6f574.82354001.png'),
(7, 'Ichorous Loam', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841aeaa463.28883961.png'),
(8, 'Shattered Bottle', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841aee65a3.10037726.png'),
(9, 'Airlock Doors', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841af287c5.90440606.png'),
(10, 'Alien Flora', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b027961.69862044.png'),
(11, 'Annotated Blueprint', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b06c108.82878632.png'),
(12, 'Azarovs Key', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b0a8010.13368427.png'),
(13, 'Bbq Invitation', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b0e1f70.85399925.png'),
(14, 'Bloodied Blueprint', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b11d932.06242169.png'),
(15, 'Bloodshot Eye', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b15d579.50639928.png'),
(16, 'Bloody Party Streamers', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b1966f0.76724931.png'),
(17, 'Charred Wedding Photograph', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b1f2d12.04699472.png'),
(18, 'Clear Reagent', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b2269c0.20085440.png'),
(19, 'Crows Eye', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b271a03.39933189.png'),
(20, 'Damaged Photo', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b2b7436.48087650.png'),
(21, 'Faint Reagent', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b2f1fd0.88627826.png'),
(22, 'Granmas Cookbook', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b32e814.05003318.png'),
(23, 'Gruesome Gateau', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b36b776.65369646.png'),
(24, 'Hawkins National Laboratory I D', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b3b65d1.79238313.png'),
(25, 'Hazy Reagent', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b3f2006.96279235.png'),
(26, 'Heart Locket', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b42e081.42424748.png'),
(27, 'Jigsaw Piece', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b46bfa4.42612621.png'),
(28, 'Macmillians Phalanx Bone', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b4ac386.35160042.png'),
(29, 'Marys Letter', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b4f1b41.46668370.png'),
(30, 'Murky Reagent', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b546d79.65041684.png'),
(31, 'Pustula Petals', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b584c05.47704878.png'),
(32, 'Red Money Packet', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b5c59e4.90510949.png'),
(33, 'Shattered Glasses', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b5fbf48.45171232.png'),
(34, 'Strode Realty Key', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b63e184.51850287.png'),
(35, 'The Last Mask', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b67ed43.33118058.png'),
(36, 'The Pied Piper', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b6b9068.57696531.png'),
(37, 'Torn Blueprint', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b6fc9a3.45177649.png'),
(38, 'Vigos Blueprint', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b740a34.49396983.png'),
(39, 'Ward Black', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b784463.35371020.png'),
(40, 'Ward Sacrificial', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b7c22d6.41448249.png'),
(41, 'Yamaokas Crest', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b805309.10872876.png'),
(42, '5th Anniversary', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b83c640.86143326.png'),
(43, '6th Anniversary', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b86ea95.91049759.png'),
(44, '7th Anniversary', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b8a23a8.17982927.png'),
(45, '8th Anniversary', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b8d3884.58452305.png'),
(46, 'RPD Badge', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b908995.85573357.png'),
(47, 'Winter', 'An offering of role both to influence the trial.', 'both', '/frontend/assets/offerings/both/offerings_6a41841b93fbe3.57017311.png'),
(48, 'Shroud Of Vanishing', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841b97d7d4.69273411.png'),
(49, 'Ardent Raven Wreath', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841b9c34b7.05394071.png'),
(50, 'Ardent Shrike Wreath', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841ba00a95.83612604.png'),
(51, 'Ardent Spotted Owl Wreath', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841ba3ca54.18864021.png'),
(52, 'Ardent Tanager Wreath', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841ba74196.64005398.png'),
(53, 'Cut Coin', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841baadee0.86006475.png'),
(54, 'Devout Raven Wreath', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bae79d5.12695972.png'),
(55, 'Devout Shrike Wreath', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bb1f024.10776573.png'),
(56, 'Devout Spotted Owl Wreath', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bb530f7.26228013.png'),
(57, 'Devout Tanager Wreath', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bb91d02.74226690.png'),
(58, 'Hollow Shell', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bbc9190.38838926.png'),
(59, 'Moldy Oak', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bc014a6.16965984.png'),
(60, 'Momento Mori Cypress', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bc39311.70295700.png'),
(61, 'Momento Mori Ebony', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bc75a09.18570486.png'),
(62, 'Momento Mori Ivory', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bca7e82.09420013.png'),
(63, 'Putrid Oak', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bceccf5.40756851.png'),
(64, 'Raven Wreath', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bd2e123.12725151.png'),
(65, 'Rotten Oak', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bd780f8.19541337.png'),
(66, 'Scratched Coin', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bdb34e4.34106706.png'),
(67, 'Shrike Wreath', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bdeb792.94592942.png'),
(68, 'Spotted Owl Wreath', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841be299f6.88364097.png'),
(69, 'Survivor Pudding', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841be62c71.44019371.png'),
(70, 'Tanager Wreath', 'An offering of role killer to influence the trial.', 'killer', '/frontend/assets/offerings/killer/offerings_6a41841bea2d02.56425596.png'),
(71, 'Black Salt Statuette', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841bee0ce9.01189964.png'),
(72, 'Bog Laurel Sachet', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841bf19360.36960696.png'),
(73, 'Bound Envelope', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c00ad16.83116792.png'),
(74, 'Chalk Pouch', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c042709.78575021.png'),
(75, 'Cream Chalk Pouch', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c084515.12431862.png'),
(76, 'Crispleaf Amaranth Sachet', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c0d7fc3.21944341.png'),
(77, 'Escape Cake', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c12c762.72752819.png'),
(78, 'Fragrant Bog Laurel', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c178c75.39359881.png'),
(79, 'Fragrant Crispleaf Amaranth', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c1c63d6.94326567.png'),
(80, 'Fragrant Primrose Blossom', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c20b4c9.21169792.png'),
(81, 'Fragrant Sweet William', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c23e210.31526751.png'),
(82, 'Fresh Bog Laurel', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c26d1c6.94747213.png'),
(83, 'Fresh Crispleaf Amaranth', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c299255.17413988.png'),
(84, 'Fresh Primrose Blossom', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c2c75a4.37900807.png'),
(85, 'Fresh Sweet William', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c2f1781.54397171.png'),
(86, 'Ivory Chalk Pouch', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c31be80.00921207.png'),
(87, 'Jar Of Salty Lips', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c3537b9.06719149.png'),
(88, 'Petrified Oak', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c3870f7.11152513.png'),
(89, 'Primrose Blossom Sachet', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c3d7f93.70604933.png'),
(90, 'Salt Pouch', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c416c71.93918975.png'),
(91, 'Sealed Envelope', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c474224.45379037.png'),
(92, 'Shiny Coin', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c4ba5e3.93332545.png'),
(93, 'Shroud Of Separation', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c4f3442.10792046.png'),
(94, 'Shroud Of Union', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c52fb63.09617431.png'),
(95, 'Sweet William Sachet', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c57d0f7.70700804.png'),
(96, 'Tarnished Coin', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c5c07b7.31243362.png'),
(97, 'Vigos Shroud', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c5f87b8.10477772.png'),
(98, 'Ward White', 'An offering of role survivor to influence the trial.', 'survivor', '/frontend/assets/offerings/survivor/offerings_6a41841c630dd7.91597566.png');

-- --------------------------------------------------------

--
-- Structure de la table `perks`
--

CREATE TABLE `perks` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `category` enum('survivor','killer') NOT NULL,
  `icon` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `perks`
--

INSERT INTO `perks` (`id`, `name`, `description`, `category`, `icon`) VALUES
(1, 'A Nurse\'s Calling', 'While healing yourself or another Survivor, Nurse\'s Calling activates when the Killer is within a certain radius.', 'killer', '/frontend/assets/perks/killer/perks_6a418400c4c171.99665637.webp'),
(2, 'Agitation', 'The Killer\'s movement speed while transporting a Survivor is increased. Causes the Killer\'s Terror Radius to be revealed to nearby Survivors.', 'killer', '/frontend/assets/perks/killer/perks_6a418400cb8f49.43722700.webp'),
(3, 'Alien Instinct', 'Alien Instinct activates when a Survivor performs certain actions, revealing their location briefly.', 'killer', '/frontend/assets/perks/killer/perks_6a418400d13523.35571418.webp'),
(4, 'All-Shaking Thunder', 'When a Survivor within the Terror Radius loses a health state due to bleeding, the Killer gains the effect.', 'killer', '/frontend/assets/perks/killer/perks_6a418400d83845.44965872.webp'),
(5, 'Awakened Awareness', 'The Killer sees the auras of Survivors within a certain range when performing certain actions.', 'killer', '/frontend/assets/perks/killer/perks_6a418400de76e1.86001223.webp'),
(6, 'Bamboozle', 'Vaulting a window causes the Killer to move faster, and Survivors are blocked from vaulting it for a short time.', 'killer', '/frontend/assets/perks/killer/perks_6a418400e3ec42.51903727.webp'),
(7, 'Barbecue and Chili', 'When the Killer hooks a Survivor, the auras of other Survivors are revealed to them at certain distances.', 'killer', '/frontend/assets/perks/killer/perks_6a418400e95bb6.60585350.webp'),
(8, 'Batteries Included', 'The Killer sees the auras of all Generators being repaired and can damage them instantly for Bloodpoints.', 'killer', '/frontend/assets/perks/killer/perks_6a418400ee9ca4.28832940.webp'),
(9, 'Beast of Prey', 'The Killer\'s Red Stain is hidden while stalking Survivors, and attacks become more efficient.', 'killer', '/frontend/assets/perks/killer/perks_6a418400f3cb35.42577428.webp'),
(10, 'Bitter Murmur', 'When a Generator is completed, the auras of Survivors repairing it are revealed to the Killer.', 'killer', '/frontend/assets/perks/killer/perks_6a418401040346.99013906.webp'),
(11, 'Blood Echo', 'When a Survivor is hooked, other Survivors within a certain range suffer from certain negative effects.', 'killer', '/frontend/assets/perks/killer/perks_6a41840108db86.38006697.webp'),
(12, 'Blood Warden', 'When a Survivor attempts to escape, they are blocked for a short time if the Killer has recently hooked another Survivor.', 'killer', '/frontend/assets/perks/killer/perks_6a418401108740.73512102.webp'),
(13, 'Bloodhound', 'Scratch marks and blood pools are highlighted for the Killer, making Survivors easier to track.', 'killer', '/frontend/assets/perks/killer/perks_6a41840115fe40.08411323.webp'),
(14, 'Brutal Strength', 'The Killer breaks Pallets, Doors, and Generators faster, helping to control the map.', 'killer', '/frontend/assets/perks/killer/perks_6a4184011f22d4.83049151.webp'),
(15, 'Call of Brine', 'When the Killer damages a Generator, they see its aura and can damage it remotely.', 'killer', '/frontend/assets/perks/killer/perks_6a418401251bc6.07110842.webp'),
(16, 'Corrupt Intervention', 'At the start of the Trial, 3 random Generators are blocked from being repaired for a short time.', 'killer', '/frontend/assets/perks/killer/perks_6a41840129c7d7.58312152.webp'),
(17, 'Coulrophobia', 'The Killer\'s Terror Radius is increased, and Survivors within it suffer from certain negative effects.', 'killer', '/frontend/assets/perks/killer/perks_6a4184012edfd3.10971003.webp'),
(18, 'Coup de Grâce', 'When performing a certain action, the Killer gains a boost in attack speed against nearby Survivors.', 'killer', '/frontend/assets/perks/killer/perks_6a41840138eaf2.40005586.webp'),
(19, 'Cruel Limits', 'When a Survivor interacts with certain objects, they are blocked from vaulting nearby windows.', 'killer', '/frontend/assets/perks/killer/perks_6a41840144c315.09012563.webp'),
(20, 'Dark Arrogance', 'The Killer sees the auras of Survivors within their Terror Radius when performing certain actions.', 'killer', '/frontend/assets/perks/killer/perks_6a4184014b7d07.31124655.webp'),
(21, 'Dark Devotion', 'When the Killer hits a Survivor, that Survivor glows and other Survivors nearby cannot be seen.', 'killer', '/frontend/assets/perks/killer/perks_6a4184015175c2.61521841.webp'),
(22, 'Darkness Revealed', 'When a Survivor completes a Generator, the Killer sees their aura for a short time.', 'killer', '/frontend/assets/perks/killer/perks_6a4184015746b3.43377927.webp'),
(23, 'Dead Man\'s Switch', 'When a Survivor is hooked, all other Survivors cannot repair Generators for a short time.', 'killer', '/frontend/assets/perks/killer/perks_6a4184015cd246.10977260.webp'),
(24, 'Deadlock', 'When a Generator is almost finished, it becomes blocked for the Survivors.', 'killer', '/frontend/assets/perks/killer/perks_6a4184016487a1.68086437.webp'),
(25, 'Deathbound', 'When a Survivor performs certain actions, the Killer sees their aura and gains a speed boost.', 'killer', '/frontend/assets/perks/killer/perks_6a41840169fef0.65299732.webp'),
(26, 'Deerstalker', 'The Killer can see the auras of downed Survivors at certain distances.', 'killer', '/frontend/assets/perks/killer/perks_6a418401703f74.04055377.webp'),
(27, 'Discordance', 'When Survivors repair a Generator together, the Killer sees their auras.', 'killer', '/frontend/assets/perks/killer/perks_6a4184017629f7.90279177.webp'),
(28, 'Dissolution', 'When a Survivor cleanse a Totem, they become exhausted and exposed.', 'killer', '/frontend/assets/perks/killer/perks_6a4184017d58f1.81353626.webp'),
(29, 'Distressing', 'The Killer\'s Terror Radius is increased, making it easier to locate Survivors.', 'killer', '/frontend/assets/perks/killer/perks_6a418401825ba2.26505634.webp'),
(30, 'Dominance', 'When a Survivor completes a Generator, the Killer can damage it remotely.', 'killer', '/frontend/assets/perks/killer/perks_6a41840186b1d3.80870201.webp'),
(31, 'Dragon\'s Grip', 'When a Survivor fast vaults a window, they become injured and exposed.', 'killer', '/frontend/assets/perks/killer/perks_6a4184018a79e8.37353547.webp'),
(32, 'Dying Light', 'When the Killer hookes a Survivor, other Survivors are penalized in their actions.', 'killer', '/frontend/assets/perks/killer/perks_6a418401900c83.31417709.webp'),
(33, 'Enduring', 'The Killer can recover from being stunned by Pallets faster.', 'killer', '/frontend/assets/perks/killer/perks_6a41840195a401.94050579.webp'),
(34, 'Eruption', 'When a Survivor damages a Generator, it explodes and affects nearby Survivors.', 'killer', '/frontend/assets/perks/killer/perks_6a4184019c3f29.43073893.webp'),
(35, 'Fire Up', 'When the Killer initiates a challenge, their action speed is increased.', 'killer', '/frontend/assets/perks/killer/perks_6a418401a2f3f3.37844007.webp'),
(36, 'Forced Hesitation', 'When a Survivor vaults or drops a Pallet, they are slowed down.', 'killer', '/frontend/assets/perks/killer/perks_6a418401a6fd43.49018492.webp'),
(37, 'Forced Penance', 'When a Survivor heals another Survivor, both gain a negative effect.', 'killer', '/frontend/assets/perks/killer/perks_6a418401ac4943.06386835.webp'),
(38, 'Forever Entwined', 'When a Survivor completes an action, their location is revealed to the Killer.', 'killer', '/frontend/assets/perks/killer/perks_6a418401b1a4e7.19380793.webp'),
(39, 'Franklin\'s Demise', 'When the Killer hits a Survivor, they drop their item temporarily.', 'killer', '/frontend/assets/perks/killer/perks_6a418401b5dff3.36387798.webp'),
(40, 'Friends Till The End', 'The Killer can see the auras of Survivors who heal other Survivors.', 'killer', '/frontend/assets/perks/killer/perks_6a418401ba4025.16150243.webp'),
(41, 'Furtive Chase', 'Each time a Survivor is hooked, the Killer gains a small boost.', 'killer', '/frontend/assets/perks/killer/perks_6a418401c0be56.29179342.webp'),
(42, 'Game Afoot', 'When the Killer destroys a Pallet, nearby Survivors become exposed.', 'killer', '/frontend/assets/perks/killer/perks_6a418401c7ad62.42945657.webp'),
(43, 'Gearhead', 'When a Survivor completes a skill check on a Generator, the Killer is notified.', 'killer', '/frontend/assets/perks/killer/perks_6a418401cbe204.31252300.webp'),
(44, 'Genetic Limits', 'The Killer can limit Survivor healing capabilities.', 'killer', '/frontend/assets/perks/killer/perks_6a418401d1a445.39171982.webp'),
(45, 'Grim Embrace', 'When a Survivor cleanses a Totem, all Generators become blocked for a time.', 'killer', '/frontend/assets/perks/killer/perks_6a418401d76030.53056295.webp'),
(46, 'Haywire', 'When a Survivor completes a Generator, random Generators become blocked.', 'killer', '/frontend/assets/perks/killer/perks_6a418401de1174.96293516.webp'),
(47, 'Help Wanted', 'The Killer gains bonus Bloodpoints in certain categories.', 'killer', '/frontend/assets/perks/killer/perks_6a418401e4ef92.74495405.webp'),
(48, 'Hex: Blood Favor', 'When a Survivor stuns the Killer, nearby Pallets become blocked.', 'killer', '/frontend/assets/perks/killer/perks_6a418401e8b832.70230553.webp'),
(49, 'Hex: Crowd Control', 'When a Survivor vaults, they are slowed and the vault is blocked.', 'killer', '/frontend/assets/perks/killer/perks_6a418401ef6c39.78453121.webp'),
(50, 'Hex: Devour Hope', 'Each time a Survivor is hooked, the Killer gains a stack and powerful benefits.', 'killer', '/frontend/assets/perks/killer/perks_6a418402034150.01225655.webp'),
(51, 'Hex: Face The Darkness', 'Survivors in the dark gain a hindered effect.', 'killer', '/frontend/assets/perks/killer/perks_6a4184020ace20.81910126.webp'),
(52, 'Hex: Haunted Grounds', 'When a Survivor cleanses a Totem, they become exposed.', 'killer', '/frontend/assets/perks/killer/perks_6a41840211c106.72482543.webp'),
(53, 'Hex: Hive Mind', 'When a Survivor is in a chase, other Survivors are hindered.', 'killer', '/frontend/assets/perks/killer/perks_6a418402172be4.17707880.webp'),
(54, 'Hex: Huntress Lullaby', 'Each time a Survivor completes a skill check, they gain a penalty.', 'killer', '/frontend/assets/perks/killer/perks_6a4184021f7c35.67243838.webp'),
(55, 'Hex: No One Escapes Death', 'At the end of the game, Survivors become exposed if a Totem is active.', 'killer', '/frontend/assets/perks/killer/perks_6a418402275e27.48990914.webp'),
(56, 'Hex: Nothing But Misery', 'Survivors suffer from certain negative effects when near the Killer.', 'killer', '/frontend/assets/perks/killer/perks_6a4184022bc202.98464890.webp'),
(57, 'Hex: Overture of Doom', 'When a Survivor performs certain actions, they trigger a penalty.', 'killer', '/frontend/assets/perks/killer/perks_6a4184023219a4.96546747.webp'),
(58, 'Hex: Pentimento', 'When a Survivor cleanses a Totem, it can be reignited by the Killer.', 'killer', '/frontend/assets/perks/killer/perks_6a4184023a97b9.62110440.webp'),
(59, 'Hex: Plaything', 'When a Survivor is hooked, they cannot cleanse Totems.', 'killer', '/frontend/assets/perks/killer/perks_6a418402441ac0.32737670.webp'),
(60, 'Hex: Retribution', 'When a Survivor cleanses a Totem, all Survivors are revealed.', 'killer', '/frontend/assets/perks/killer/perks_6a418402508238.17969539.webp'),
(61, 'Hex: Ruin', 'All Generators regress when Survivors are not repairing them.', 'killer', '/frontend/assets/perks/killer/perks_6a4184025fe330.35118102.webp'),
(62, 'Hex: The Third Seal', 'When a Survivor is hooked, all Survivors are afflicted with a penalty.', 'killer', '/frontend/assets/perks/killer/perks_6a4184027a7a15.40356158.webp'),
(63, 'Hex: Thrill of The Hunt', 'Survivors cannot cleanse Totems without alerting the Killer.', 'killer', '/frontend/assets/perks/killer/perks_6a41840291af22.93192910.webp'),
(64, 'Hex: Two Can Play', 'When a Survivor stuns the Killer with a Pallet, it applies an effect.', 'killer', '/frontend/assets/perks/killer/perks_6a4184029f4043.00385198.webp'),
(65, 'Hex: Undying', 'When a Survivor cleanses a Totem, the Killer can move it to another location.', 'killer', '/frontend/assets/perks/killer/perks_6a418402aa4196.52185882.webp'),
(66, 'Hex: Wretched Fate', 'When a Survivor performs certain actions, they are afflicted with a penalty.', 'killer', '/frontend/assets/perks/killer/perks_6a418402b6c6a3.57079484.webp'),
(67, 'Hoarder', 'The Killer can see the auras of Chests and Items.', 'killer', '/frontend/assets/perks/killer/perks_6a418402c1b337.92677439.webp'),
(68, 'Hubris', 'When the Killer performs certain actions, they gain a speed boost.', 'killer', '/frontend/assets/perks/killer/perks_6a418402cc93d9.03768392.webp'),
(69, 'Human Greed', 'The Killer benefits from Survivor mistakes on Generators.', 'killer', '/frontend/assets/perks/killer/perks_6a418402d7d0a9.97702367.webp'),
(70, 'Hysteria', 'When a Survivor performs certain actions, they scream and reveal their location.', 'killer', '/frontend/assets/perks/killer/perks_6a418402dd4aa0.42032372.webp'),
(71, 'Infectious Fright', 'When the Killer downs a Survivor, nearby Survivors scream and reveal their location.', 'killer', '/frontend/assets/perks/killer/perks_6a418402e4d3e2.12556474.webp'),
(72, 'Insidious', 'The Killer can see through walls while standing still.', 'killer', '/frontend/assets/perks/killer/perks_6a418402eba047.60960256.webp'),
(73, 'Iron Grasp', 'The Killer gains increased wiggle resistance when carrying Survivors.', 'killer', '/frontend/assets/perks/killer/perks_6a418402f09604.28752211.webp'),
(74, 'Iron Maiden', 'When a Survivor vaults, they become injured and exposed.', 'killer', '/frontend/assets/perks/killer/perks_6a418403025057.37056004.webp'),
(75, 'I\'m All Ears', 'When a Survivor performs certain actions, the Killer hears them.', 'killer', '/frontend/assets/perks/killer/perks_6a4184030a5c01.50789594.webp'),
(76, 'Knockout', 'When the Killer downs a Survivor, they cannot see their allies.', 'killer', '/frontend/assets/perks/killer/perks_6a418403147a56.81423235.webp'),
(77, 'Languid Touch', 'The Killer can damage Generators remotely.', 'killer', '/frontend/assets/perks/killer/perks_6a4184031cd870.93638718.webp'),
(78, 'Lethal Pursuer', 'At the start of the trial, the Killer sees the auras of nearby Survivors.', 'killer', '/frontend/assets/perks/killer/perks_6a418403250000.02715334.webp'),
(79, 'Leverage', 'The Killer gains information when Survivors perform certain actions.', 'killer', '/frontend/assets/perks/killer/perks_6a4184032bf016.63865079.webp'),
(80, 'Lightborn', 'The Killer is protected from flashlight effects.', 'killer', '/frontend/assets/perks/killer/perks_6a418403361b57.12122520.webp'),
(81, 'Machine Learning', 'When a Survivor completes a skill check, the Killer is notified.', 'killer', '/frontend/assets/perks/killer/perks_6a4184033c7160.85928454.webp'),
(82, 'Mad Grit', 'The Killer can perform attacks while carrying a Survivor.', 'killer', '/frontend/assets/perks/killer/perks_6a418403485155.22847113.webp'),
(83, 'Make Your Choice', 'When a Survivor rescues a hooked Survivor, they become exposed.', 'killer', '/frontend/assets/perks/killer/perks_6a4184034f8b33.31963142.webp'),
(84, 'Merciless Storm', 'When Survivors work on Generators, they have increased chances of failing skill checks.', 'killer', '/frontend/assets/perks/killer/perks_6a418403566ea3.09093653.webp'),
(85, 'Mindbreaker', 'Survivors who perform certain actions become exhausted.', 'killer', '/frontend/assets/perks/killer/perks_6a4184035da2d3.58218758.webp'),
(86, 'Monitor and Abuse', 'The Killer\'s Terror Radius changes based on Survivor proximity.', 'killer', '/frontend/assets/perks/killer/perks_6a418403682f81.84684655.webp'),
(87, 'Nemesis', 'When a Survivor unhooks themselves or another, they become the Nemesis and exposed.', 'killer', '/frontend/assets/perks/killer/perks_6a4184036fc0b3.40086218.webp'),
(88, 'No Quarter', 'When the Killer performs a mori, they gain bloodpoints.', 'killer', '/frontend/assets/perks/killer/perks_6a418403763dd3.78545705.webp'),
(89, 'No Way Out', 'At the end of the trial, Exit Gates are blocked for a time.', 'killer', '/frontend/assets/perks/killer/perks_6a4184037c9b87.63577833.webp'),
(90, 'None Are Free', 'When a Survivor performs certain actions, all Survivors are affected.', 'killer', '/frontend/assets/perks/killer/perks_6a418403854ec3.91286405.webp'),
(91, 'Nowhere To Hide', 'Survivors within a certain distance of Generators are highlighted.', 'killer', '/frontend/assets/perks/killer/perks_6a4184038e1818.68112399.webp'),
(92, 'Oppression', 'When a Survivor works on a Generator, all other Generators are damaged.', 'killer', '/frontend/assets/perks/killer/perks_6a4184039a1c22.62820262.webp'),
(93, 'Overcharge', 'The Killer can damage a Generator to overcharge it.', 'killer', '/frontend/assets/perks/killer/perks_6a418403a2f094.24776261.webp'),
(94, 'Overwhelming Presence', 'Survivors within the Terror Radius are affected by various penalties.', 'killer', NULL),
(95, 'Phantom Fear', 'When a Survivor performs certain actions within Terror Radius, they become afraid.', 'killer', '/frontend/assets/perks/killer/perks_6a418403b09808.03518482.webp'),
(96, 'Play With Your Food', 'Each time a Survivor stuns the Killer, they gain a stack.', 'killer', '/frontend/assets/perks/killer/perks_6a418403bb7301.68261191.webp'),
(97, 'Pop Goes The Weasel', 'When the Killer hooks a Survivor, they can destroy a Generator.', 'killer', '/frontend/assets/perks/killer/perks_6a418403c75510.45802716.webp'),
(98, 'Predator', 'The Killer can track Survivors\' footprints and blood trails.', 'killer', '/frontend/assets/perks/killer/perks_6a418403cde314.58123207.webp'),
(99, 'Rancor', 'When the last Generator is repaired, the Killer knows where all Survivors are.', 'killer', '/frontend/assets/perks/killer/perks_6a418403d36ec3.28694210.webp'),
(100, 'Rapid Brutality', 'After hitting a Survivor, the Killer gains a speed boost.', 'killer', '/frontend/assets/perks/killer/perks_6a418403dcf858.63104458.webp'),
(101, 'Ravenous', 'The Killer gains benefits when eating Survivor remains.', 'killer', '/frontend/assets/perks/killer/perks_6a418403e49775.15301750.webp'),
(102, 'Remember Me', 'Each time a Survivor interacts with the Exit Gates, the Killer gains a stack.', 'killer', '/frontend/assets/perks/killer/perks_6a418403e9c878.45865473.webp'),
(103, 'Save The Best For Last', 'Each time the Killer hits a Survivor that isn\'t their obsession, they gain a stack.', 'killer', '/frontend/assets/perks/killer/perks_6a418403f142a8.94439779.webp'),
(104, 'Scourge Hook: Floods of Rage', 'When a Survivor is hooked on a Scourge Hook, nearby Generators are affected.', 'killer', '/frontend/assets/perks/killer/perks_6a418404065e97.95991958.webp'),
(105, 'Scourge Hook: Gift of Pain', 'When a Survivor is hooked on a Scourge Hook, they suffer from a status effect.', 'killer', '/frontend/assets/perks/killer/perks_6a418404104186.48710538.webp'),
(106, 'Scourge Hook: Hangman\'s Trick', 'When a Survivor is hooked on a Scourge Hook, the Killer can trap Pallets and Windows.', 'killer', '/frontend/assets/perks/killer/perks_6a4184041ca060.63945092.webp'),
(107, 'Scourge Hook: Jagged Compass', 'When a Survivor is hooked on a Scourge Hook, Generators become blocked.', 'killer', '/frontend/assets/perks/killer/perks_6a418404274379.20324431.webp'),
(108, 'Scourge Hook: Monstrous Shrine', 'Survivors are more affected by status effects when hooked on a Scourge Hook.', 'killer', '/frontend/assets/perks/killer/perks_6a4184042ff8c2.47212232.webp'),
(109, 'Scourge Hook: Pain Resonance', 'When a Survivor is hooked on a Scourge Hook, the most advanced Generator explodes.', 'killer', '/frontend/assets/perks/killer/perks_6a4184043938c3.67757458.webp'),
(110, 'Secret Project', 'The Killer gains bonuses when performing certain actions.', 'killer', '/frontend/assets/perks/killer/perks_6a41840440fed3.62686363.webp'),
(111, 'Septic Touch', 'When the Killer destroys Pallets, Generators are affected.', 'killer', '/frontend/assets/perks/killer/perks_6a41840445d255.30899311.webp'),
(112, 'Shadowborn', 'The Killer gains an increased field of view.', 'killer', '/frontend/assets/perks/killer/perks_6a4184044bdd27.44150545.webp'),
(113, 'Shattered Hope', 'When a Survivor uses a Boon, it is broken and cannot be reignited.', 'killer', '/frontend/assets/perks/killer/perks_6a4184045148d3.82102351.webp'),
(114, 'Sloppy Butcher', 'When the Killer hits a Survivor, bleeding is increased.', 'killer', '/frontend/assets/perks/killer/perks_6a41840456d212.66783386.webp'),
(115, 'Spies from The Shadows', 'When Survivors work on Generators or repair items, the Killer sees a notification.', 'killer', '/frontend/assets/perks/killer/perks_6a4184045e67c4.92009732.webp'),
(116, 'Spirit Fury', 'When a Survivor stuns the Killer with a Pallet, they gain a boost and can break Pallets easier.', 'killer', '/frontend/assets/perks/killer/perks_6a41840463b751.24250624.webp'),
(117, 'Starstruck', 'When the Killer is in a chase with a Survivor, nearby Survivors become exposed.', 'killer', '/frontend/assets/perks/killer/perks_6a4184046ad8f9.82090844.webp'),
(118, 'Stridor', 'The Killer can hear the breathing and groaning of Survivors louder.', 'killer', '/frontend/assets/perks/killer/perks_6a41840470f829.47991394.webp'),
(119, 'Superior Anatomy', 'The Killer has an increased vaulting speed.', 'killer', '/frontend/assets/perks/killer/perks_6a418404776bf3.61623785.webp'),
(120, 'Surge', 'When the Killer destroys a Generator, all other Generators regress.', 'killer', '/frontend/assets/perks/killer/perks_6a4184047e1848.75188677.webp'),
(121, 'Surveillance', 'The Killer can see the auras of Generators being worked on.', 'killer', '/frontend/assets/perks/killer/perks_6a41840484b721.06324223.webp'),
(122, 'Terminus', 'When the Killer performs a certain action, all Survivors are affected.', 'killer', '/frontend/assets/perks/killer/perks_6a4184048b8776.78926816.webp'),
(123, 'Territorial Imperative', 'When a Survivor enters the Basement, the Killer sees their aura.', 'killer', '/frontend/assets/perks/killer/perks_6a41840490f4a7.92279083.webp'),
(124, 'Thanatophobia', 'Injured Survivors suffer from penalties when repairing Generators.', 'killer', '/frontend/assets/perks/killer/perks_6a41840497bc22.91863306.webp'),
(125, 'Thrilling Tremors', 'When the Killer carries a Survivor, all Generators nearby the Survivors are revealed.', 'killer', '/frontend/assets/perks/killer/perks_6a418404a01a58.33317873.webp'),
(126, 'Thwack', 'When the Killer stuns a Survivor, they gain a temporary boost.', 'killer', '/frontend/assets/perks/killer/perks_6a418404a7efb7.44685741.webp'),
(127, 'Tinkerer', 'When a Generator is almost finished, the Killer is notified and silenced.', 'killer', '/frontend/assets/perks/killer/perks_6a418404aeeba2.38177648.webp'),
(128, 'Trail of Torment', 'When the Killer hooks a Survivor, totems cannot be cleansed.', 'killer', '/frontend/assets/perks/killer/perks_6a418404b5dee2.34871077.webp'),
(129, 'Turn Back The Clock', 'When the Killer performs certain actions, they gain time benefits.', 'killer', '/frontend/assets/perks/killer/perks_6a418404bd7525.23177374.webp'),
(130, 'Ultimate Weapon', 'The Killer\'s attacks become more powerful as the trial progresses.', 'killer', '/frontend/assets/perks/killer/perks_6a418404c1ca54.36543028.webp'),
(131, 'Unbound', 'When a Survivor is hooked, the Killer gains information about other Survivors.', 'killer', '/frontend/assets/perks/killer/perks_6a418404cb15a3.30317762.webp'),
(132, 'Undone', 'The Killer gains bonuses for performing certain actions during the trial.', 'killer', '/frontend/assets/perks/killer/perks_6a418404d4e500.63300633.webp'),
(133, 'Unforeseen', 'When a Survivor performs certain actions, they trigger a trap.', 'killer', '/frontend/assets/perks/killer/perks_6a418404da5631.84012758.webp'),
(134, 'Unnerving Presence', 'Survivors within the Terror Radius have increased chances of failing skill checks.', 'killer', '/frontend/assets/perks/killer/perks_6a418404e154a6.20813475.webp'),
(135, 'Unrelenting', 'After hitting a Survivor, the Killer has reduced attack cooldown.', 'killer', '/frontend/assets/perks/killer/perks_6a418404e70fe2.55377681.webp'),
(136, 'Wandering Eye', 'The Killer can see the auras of Survivors when certain conditions are met.', 'killer', '/frontend/assets/perks/killer/perks_6a418404f000b5.05480792.webp'),
(137, 'Weave Attunement', 'The Killer can see the auras of Survivors near Generators.', 'killer', '/frontend/assets/perks/killer/perks_6a4184050326f5.97165593.webp'),
(138, 'Whispers', 'The Killer hears whispers when a Survivor is nearby.', 'killer', '/frontend/assets/perks/killer/perks_6a41840508b767.21934188.webp'),
(139, 'Zanshin Tactics', 'After hitting a Survivor, the Killer can see scratch marks for longer.', 'killer', '/frontend/assets/perks/killer/perks_6a4184050e0ac5.96915137.webp'),
(140, 'A Place For Us', 'When Survivors are hooked, other team members gain bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184051379c3.98815794.webp'),
(141, 'Ace In The Hole', 'When searching chests, Survivors find better items.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840519f203.96832257.webp'),
(142, 'Adrenaline', 'When the last Generator is repaired, Survivors gain a boost.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184051f53d8.19237832.webp'),
(143, 'Aftercare', 'When a Survivor is unhooked, they see the auras of others.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184052a0516.90850126.webp'),
(144, 'Alert', 'When the Killer is near, Survivors are notified.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840531ea62.87177166.webp'),
(145, 'Any Means Necessary', 'When a Pallet is dropped on the Killer, Survivors can reuse it.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840536c091.88282543.webp'),
(146, 'Apocalyptic Ingenuity', 'When the Killer destroys a Pallet, Survivors gain a speed boost.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184053d96f2.61294488.webp'),
(147, 'Appraisal', 'When searching chests, Survivors learn the status of nearby Survivors.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840549bac2.49564892.webp'),
(148, 'Autodidact', 'Survivors gain bonuses when failing skill checks.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405524ef8.27117152.webp'),
(149, 'Background Player', 'When Survivors are performing actions, other Survivors are harder to see.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405582a58.62821066.webp'),
(150, 'Bada Bada Boom', 'When the Killer destroys a Pallet, nearby Survivors are healed.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405624f38.63879363.webp'),
(151, 'Balanced Landing', 'When falling from a high place, Survivors gain a speed boost.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840569d623.73049568.webp'),
(152, 'Bardic Inspiration', 'When Survivors perform certain actions, they gain bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405737675.75647326.webp'),
(153, 'Better Than New', 'When Survivors repair items, they become stronger.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184057ae195.13958536.webp'),
(154, 'Bite The Bullet', 'When Survivors perform medical actions, they remain silent.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405815223.33452407.webp'),
(155, 'Blast Mine', 'When the Killer gets close to a trap, it explodes.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405865477.19030702.webp'),
(156, 'Blood Pact', 'When a Survivor is hooked, others gain a temporary speed boost.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184058c6a50.58819234.webp'),
(157, 'Blood Rush', 'When chased, Survivors gain a temporary speed boost.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405917b10.17253959.webp'),
(158, 'Boil Over', 'When being carried, Survivors struggle harder against the Killer.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840597aae4.18532894.webp'),
(159, 'Bond', 'Survivors can see each other\'s auras when nearby.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184059c62f8.60826773.webp'),
(160, 'Boon: Circle of Healing', 'Survivors can create a blessing totem for faster healing.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405a22099.94750436.webp'),
(161, 'Boon: Dark Theory', 'Survivors can create a blessing totem for Generator work bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405a85a25.41545098.webp'),
(162, 'Boon: Exponential', 'Survivors can create a blessing totem to slow rescues.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405af20c3.02375467.webp'),
(163, 'Boon: Illumination', 'Survivors can create a blessing totem for improved vision.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405b546b6.91505602.webp'),
(164, 'Boon: Shadow Step', 'Survivors can create a blessing totem to hide footprints.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405be3550.77431825.webp'),
(165, 'Borrowed Time', 'When unhooked, Survivors gain temporary invulnerability.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405c52928.57392850.webp'),
(166, 'Botany Knowledge', 'Survivors heal others and themselves faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405ca95a6.71827683.webp'),
(167, 'Breakdown', 'When unhooked, the Killer cannot pick up that Survivor for a time.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405ce5845.00514383.webp'),
(168, 'Breakout', 'When being carried, Survivors can struggle out earlier.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405d58dd6.77047682.webp'),
(169, 'Buckle Up', 'When a Survivor is rescued from a hook, they are protected briefly.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405dcf708.39178767.webp'),
(170, 'Built To Last', 'When using items, Survivors can recharge them faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405e3d894.78285500.webp'),
(171, 'Calm Spirit', 'When the Killer is nearby, Survivors do not make noise.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405e86c84.28150724.webp'),
(172, 'Champion Of Light', 'Survivors near others gain bonuses to actions.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418405f08c06.70472261.webp'),
(173, 'Change Of Plan', 'When a Killer tries to trap a Pallet or Window, Survivors are notified.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406049b56.17508519.webp'),
(174, 'Chemical Trap', 'Survivors can set traps to slow the Killer.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184060b7f06.46987049.webp'),
(175, 'Clairvoyance', 'Survivors can see through walls for a short time.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840610d840.17062822.webp'),
(176, 'Clean Break', 'When vaulting, Survivors gain a temporary speed boost.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184061750f2.55219184.webp'),
(177, 'Come And Get Me', 'When rescued from a hook, Survivors taunt the Killer.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184061e4dd0.78224245.webp'),
(178, 'Conviction', 'When Survivors perform actions near each other, they gain bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840625b517.56014190.webp'),
(179, 'Corrective Action', 'Survivors repairing together reduce Generator regression.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184062aef31.78159026.webp'),
(180, 'Counterforce', 'When Survivors cleanse totems, the Killer gains less information.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184062fcb02.01196502.webp'),
(181, 'Cut Loose', 'When the Killer attempts to pick up a Survivor, it fails temporarily.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840637ac62.73225749.webp'),
(182, 'Dance With Me', 'When vaulting or dropping a Pallet, Survivors gain a speed boost.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184063f5f18.59046743.webp'),
(183, 'Dark Sense', 'When the last Generator is repaired, Survivors see the Killer\'s aura.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840646ecf6.67422302.webp'),
(184, 'Dead Hard', 'When in danger, Survivors can dash to safety.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184064e89f1.23538927.webp'),
(185, 'Deadline', 'Survivors have extended time to perform certain actions.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406555595.08804258.webp'),
(186, 'Deception', 'Survivors can fake their location when being chased.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184065d17c9.42632128.webp'),
(187, 'Decisive Strike', 'When being carried, Survivors can escape with a skill check.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840663cce1.80050392.webp'),
(188, 'Deja Vu', 'At the start, Survivors see three Generators\' auras.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184066a9905.51370465.webp'),
(189, 'Deliverance', 'When hooked, Survivors can unhook themselves.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406709507.30079231.webp'),
(190, 'Desperate Measures', 'Survivors rescue hooked Survivors and heal faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840674e991.58326280.webp'),
(191, 'Detective\'s Hunch', 'When a Generator is repaired, Survivors see nearby chests and totems.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184067b07a0.26825979.webp'),
(192, 'Distortion', 'When the Killer looks at a Survivor, they lose their aura for a time.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184067edda1.85596083.webp'),
(193, 'Diversion', 'Survivors can create distractions to break the Killer\'s chase.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406897a14.48162966.webp'),
(194, 'Do No Harm', 'When healing others, Survivors gain temporary protection.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184068feae2.10467438.webp'),
(195, 'Dramaturgy', 'Survivors gain bonuses based on their performance.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840697cec5.11607508.webp'),
(196, 'Duty Of Care', 'When rescuing others, Survivors gain healing bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184069ff838.69366279.webp'),
(197, 'Empathic Connection', 'Survivors can see the Injured status of others at certain distances.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406a85f28.67075799.webp'),
(198, 'Empathy', 'Survivors can see injured Survivors and auras.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406b1aa27.72950578.webp'),
(199, 'Extrasensory Perception', 'Survivors can sense nearby Killers and events.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406b9b7f4.34989688.webp'),
(200, 'Exultation', 'When a Survivor is healed, others gain action bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406c0ac21.82396146.webp'),
(201, 'Eyes Of Belmont', 'Survivors can see the auras of specific items.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406c85c03.39511823.webp'),
(202, 'Fast Track', 'Survivors can progress through skill checks faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406cfe3c3.03114164.webp'),
(203, 'Finesse', 'When performing actions, Survivors are faster and quieter.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406d52430.67172240.webp'),
(204, 'Five Moves Ahead', 'Survivors can predict the Killer\'s movements.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406de1451.26688278.webp'),
(205, 'Flashbang', 'Survivors can create a flash to stun the Killer.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406e35143.90537461.webp'),
(206, 'Flip Flop', 'When being carried, Survivors can flip their position.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406e9eeb2.47322924.webp'),
(207, 'Flow State', 'Survivors in a chase gain temporary bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418406f06165.96812768.webp'),
(208, 'Fogwise', 'Survivors can navigate the fog better and see further.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840701f049.01448046.webp'),
(209, 'For The People', 'When a Survivor is hooked, others gain a boost and protection.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407088325.16096170.webp'),
(210, 'Friendly Competition', 'When Survivors work together, they all gain bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407120cf4.30732751.webp'),
(211, 'Ghost Notes', 'Survivors can see the Killer\'s recent actions marked on the ground.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184071c85b9.82270295.webp'),
(212, 'Guardian', 'When a Survivor is rescued, the rescuer gains protective benefits.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840727a166.02263874.webp'),
(213, 'Hardened', 'Survivors are more resistant to certain Killer effects.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840730dc38.39416824.webp'),
(214, 'Head On', 'When the Killer gets close to a Survivor in a locker, they stun the Killer.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184073ecc84.63279458.webp'),
(215, 'Hope', 'After the exit gates are powered, Survivors gain a speed boost.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184074997b4.55438319.webp'),
(216, 'Hyperfocus', 'When focusing on a task, Survivors perform faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184074f98b8.37898356.webp'),
(217, 'Inner Focus', 'Survivors can sense when others are being attacked or hooked.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407566304.70176392.webp'),
(218, 'Inner Healing', 'Survivors can heal themselves without items.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184075d8ef9.85437475.webp'),
(219, 'Invocation: Treacherous Crows', 'Survivors can create a blessing to damage the Killer.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407635894.94533927.webp'),
(220, 'Invocation: Weaving Spiders', 'Survivors can create a blessing to protect allies.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184076a71d7.52809666.webp'),
(221, 'Iron Will', 'When injured, Survivors remain silent.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407712033.23908869.webp'),
(222, 'Kindred', 'When a Survivor is hooked, others can see the Killer and all hooked Survivors.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407773777.98645129.webp'),
(223, 'Kinship', 'When a Survivor is on the hook, others gain extended rescue time.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407802c15.34962411.webp'),
(224, 'Last Stand', 'When rescued from a hook, Survivors have time to escape danger.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407851700.03210300.webp'),
(225, 'Leader', 'Survivors near each other work faster on cooperative tasks.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184078c67d6.29723784.webp'),
(226, 'Left Behind', 'When all other Survivors are dead, the remaining Survivor gains bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407917648.03943550.webp'),
(227, 'Light Footed', 'Survivors are quieter and harder to track.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407980cd9.83329550.webp'),
(228, 'Lightweight', 'Survivors leave less evidence behind.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184079c9772.43339470.webp'),
(229, 'Lithe', 'When vaulting, Survivors gain a temporary speed boost.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407a35d97.26051981.webp'),
(230, 'Low Profile', 'Survivors are less visible to the Killer.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407aa9b84.68090374.webp'),
(231, 'Lucky Break', 'After being hit, Survivors leave no blood trails for a time.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407aee335.33649281.webp'),
(232, 'Lucky Star', 'When performing tasks, Survivors have better chances at skill checks.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407b45c37.65516078.webp'),
(233, 'Made For This', 'When being chased, Survivors perform actions faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407ba1266.25626084.webp'),
(234, 'Mettle Of Man', 'When the Killer hits a Survivor multiple times, they gain protection.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407c06235.76116435.webp'),
(235, 'Mirrored Illusion', 'Survivors can create illusions to confuse the Killer.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407c72730.98523757.webp'),
(236, 'Moment Of Glory', 'When in a difficult situation, Survivors gain a boost.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407ccb443.13823327.webp'),
(237, 'No Mither', 'Survivors start injured but gain certain advantages.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407d29072.67235329.webp'),
(238, 'No One Left Behind', 'When the exit gates are open, all Survivors gain bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407d934a8.22496472.webp'),
(239, 'Object Of Obsession', 'Survivors can see the Killer\'s aura when the Killer can see theirs.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407e305c8.36434512.webp'),
(240, 'Off The Record', 'When unhooked, Survivors are temporarily protected and undetectable.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418407ebe054.81144044.webp'),
(241, 'One Two Three Four', 'Survivors working together gain progressive bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184080009d4.59656063.webp'),
(242, 'Open Handed', 'Survivors can see each other\'s auras from further away.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408087108.48147302.webp'),
(243, 'Overcome', 'When being hit or in danger, Survivors gain a speed boost.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184080def32.72989920.webp'),
(244, 'Overzealous', 'When Survivors perform certain actions, they gain temporary bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840816b948.00309996.webp'),
(245, 'Parental Guidance', 'When Survivors work on tasks, they remain safer.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184081edc21.82562914.webp'),
(246, 'Pharmacy', 'When searching chests, Survivors find medical supplies more often.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408267565.64173406.webp'),
(247, 'Plot Twist', 'Survivors can hide their hooked status from the Killer briefly.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184082d65b5.26324067.webp'),
(248, 'Plunderer\'s Instinct', 'Survivors can see item locations and open chests faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840834dad3.03772224.webp'),
(249, 'Poised', 'After performing certain actions, Survivors are undetectable.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408384d59.25220685.webp'),
(250, 'Potential Energy', 'When the Killer performs certain actions, Survivors gain bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408409204.14843931.webp'),
(251, 'Power Struggle', 'When being carried, Survivors can fight back more effectively.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840845dc21.70617993.webp'),
(252, 'Premonition', 'When the Killer is nearby, Survivors feel a premonition.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184084ba973.95716225.webp'),
(253, 'Prove Thyself', 'When Survivors work together, they repair faster and gain bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408514610.99508350.webp'),
(254, 'Quick And Quiet', 'When vaulting or dropping pallets, Survivors remain quiet.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840856e5f3.23630641.webp'),
(255, 'Quick Gambit', 'When being chased, Survivors can dash away.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184085c40f9.02445894.webp'),
(256, 'Rapid Response', 'When a Survivor is rescued, the rescuer gains temporary protection.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408638086.93178077.webp'),
(257, 'Reactive Healing', 'When near others performing actions, Survivors heal slowly.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184086a8715.21199902.webp'),
(258, 'Reassurance', 'When a Survivor is on the hook, others can comfort them.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184086f04b8.96598513.webp'),
(259, 'Red Herring', 'Survivors can distract the Killer by creating false evidence.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840875a387.16022177.webp'),
(260, 'Renewal', 'When repairing Generators, Survivors heal themselves slowly.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184087cdeb4.74885165.webp'),
(261, 'Repressed Alliance', 'Survivors can block the Killer from using certain abilities.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840881ce40.24735948.webp'),
(262, 'Residual Manifest', 'Survivors can detect lingering Killer powers and effects.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184088652b2.16147852.webp'),
(263, 'Resilience', 'When injured and crouching, Survivors repair and heal faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184088beaf8.01808154.webp'),
(264, 'Resurgence', 'When being rescued from a hook, Survivors heal themselves instantly.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184088f93b8.39308679.webp'),
(265, 'Road Life', 'Survivors working on objectives gain increased bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184089485e4.62451754.webp'),
(266, 'Rookie Spirit', 'Survivors new to challenges gain bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408995a90.54694282.webp'),
(267, 'Saboteur', 'Survivors can sabotage Hooks and Killer traps.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184089f1b44.35349739.webp'),
(268, 'Scavenger', 'When searching chests, Survivors find more items.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408a3e2a8.65334581.webp'),
(269, 'Scene Partner', 'When near others, Survivors perform tasks more effectively.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408a90b84.30400655.webp'),
(270, 'Self Aware', 'Survivors can see their own status and nearby Generators.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408af0295.54123166.webp'),
(271, 'Self Care', 'Survivors can heal themselves without medkits.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408b3f607.74885860.webp'),
(272, 'Self Preservation', 'When the Killer is near, Survivors gain temporary protection.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408b861c7.53366614.webp'),
(273, 'Shoulder The Burden', 'When rescued from a hook, Survivors create a safe zone.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408bd8b04.25695899.webp'),
(274, 'Situational Awareness', 'Survivors can sense the Killer\'s position and actions.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408c39a52.23498378.webp'),
(275, 'Slippery Meat', 'When being carried, Survivors struggle more effectively.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408cadfd7.18770469.webp'),
(276, 'Small Game', 'When near Totems, Survivors are notified.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408cfd245.53066103.webp'),
(277, 'Smash Hit', 'When vaulting over a Pallet, Survivors can knock back the Killer.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408d57c10.57772127.webp'),
(278, 'Sole Survivor', 'When other Survivors die, the remaining Survivor gains bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408dae569.82133696.webp'),
(279, 'Solidarity', 'When a Survivor is injured, others gain empathy bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408df9f79.52967576.webp'),
(280, 'Soul Guard', 'When hit by certain Killer abilities, Survivors gain protection.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408e4e5d1.56965756.webp'),
(281, 'Specialist', 'When performing certain tasks, Survivors are faster and quieter.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408ea11c2.73883719.webp'),
(282, 'Spine Chill', 'When the Killer is nearby, Survivors sense danger.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418408ef1125.31393423.webp'),
(283, 'Sprint Burst', 'When running, Survivors gain a temporary speed boost.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418409011122.26328264.webp'),
(284, 'Stake Out', 'When performing certain actions near the Killer, Survivors remain hidden.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184090845f2.78594110.webp'),
(285, 'Still Sight', 'When injured, Survivors are harder to see.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184090ea579.32011979.webp'),
(286, 'Streetwise', 'Items last longer and actions near items are faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418409144230.80171856.webp'),
(287, 'Strength In Shadows', 'When hiding, Survivors are protected from the Killer\'s aura reading.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840918a399.57364481.webp'),
(288, 'Teamwork: Collective Stealth', 'When working together, Survivors are quieter.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184091ef8b9.88527541.webp'),
(289, 'Teamwork: Full Circuit', 'When working together, Survivors complete tasks faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184092360b8.30339711.webp'),
(290, 'Teamwork: Power Of Two', 'When working together, Survivors share benefits.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840927c4d5.55534825.webp'),
(291, 'Teamwork: Soft Spoken', 'When near each other, Survivors make less noise.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184092d21e0.24564689.webp'),
(292, 'Teamwork: Throw Down', 'When working together, Survivors can throw pallets faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418409366793.41659643.webp'),
(293, 'Teamwork: Toughen Up', 'When together, Survivors heal faster and are tougher.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184093d93f0.40990401.webp');
INSERT INTO `perks` (`id`, `name`, `description`, `category`, `icon`) VALUES
(294, 'Technician', 'When working on Generators, Survivors are silent and cause no sparks.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184094726c6.26264176.webp'),
(295, 'Tenacity', 'When downed, Survivors crawl faster and escape easier.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184094da5b5.84960250.webp'),
(296, 'This Is Not Happening', 'When performing skill checks, Survivors have bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418409548417.06997866.webp'),
(297, 'Troubleshooter', 'When near Generators, Survivors repair them faster and protect them.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184095aa554.92762952.webp'),
(298, 'Unbreakable', 'When downed, Survivors can recover themselves.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418409615b56.06927415.webp'),
(299, 'Up The Ante', 'Survivors gain bonuses based on how many are alive.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840967f0d4.91988482.webp'),
(300, 'Urban Evasion', 'Survivors vault through windows and over pallets faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184096ce279.26442194.webp'),
(301, 'Vigil', 'Survivors recover from exhaustion faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840972b501.71191198.webp'),
(302, 'Visionary', 'When a Generator is completed nearby, Survivors see it.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840978d121.25855571.webp'),
(303, 'Wake Up', 'When the exit gates are powered, Survivors see their locations.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184097debf6.44086637.webp'),
(304, 'We See You', 'When the Killer is exposed, Survivors see their aura.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418409841951.30610535.webp'),
(305, 'We\'ll Make It', 'When rescuing hooked Survivors, the rescuer heals faster.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840989fb91.30768618.webp'),
(306, 'We\'re Gonna Live Forever', 'When saving hooked Survivors, the rescuer gains bonuses.', 'survivor', '/frontend/assets/perks/survivor/perks_6a4184098f49b7.49056002.webp'),
(307, 'Wicked', 'Survivors hiding near the Killer gain temporary advantages.', 'survivor', '/frontend/assets/perks/survivor/perks_6a41840996ec96.77110905.webp'),
(308, 'Windows Of Opportunity', 'Survivors can see vault locations through walls.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418409a14f51.77336502.webp'),
(309, 'Wiretap', 'Survivors can hear the Killer\'s recent actions through walls.', 'survivor', '/frontend/assets/perks/survivor/perks_6a418409a9e259.46930032.webp');

-- --------------------------------------------------------

--
-- Structure de la table `perk_tags`
--

CREATE TABLE `perk_tags` (
  `perk_id` int(11) NOT NULL,
  `tag` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `perk_tags`
--

INSERT INTO `perk_tags` (`perk_id`, `tag`) VALUES
(1, 'aura'),
(1, 'healing'),
(1, 'information'),
(2, 'hook'),
(2, 'speed'),
(3, 'aura'),
(3, 'information'),
(4, 'chase'),
(4, 'slowdown'),
(5, 'aura'),
(5, 'information'),
(6, 'chase'),
(6, 'speed'),
(7, 'aura'),
(7, 'hook'),
(7, 'information'),
(8, 'aura'),
(8, 'gen_pressure'),
(8, 'information'),
(9, 'chase'),
(9, 'stealth'),
(10, 'aura'),
(10, 'information'),
(11, 'exhaustion'),
(11, 'hook'),
(11, 'slowdown'),
(12, 'hook'),
(12, 'slowdown'),
(13, 'chase'),
(13, 'information'),
(14, 'gen_pressure'),
(14, 'speed'),
(15, 'aura'),
(15, 'gen_pressure'),
(16, 'gen_pressure'),
(16, 'slowdown'),
(17, 'healing'),
(17, 'slowdown'),
(18, 'chase'),
(18, 'speed'),
(19, 'chase'),
(19, 'slowdown'),
(20, 'aura'),
(20, 'information'),
(21, 'obsession'),
(21, 'stealth'),
(22, 'aura'),
(22, 'information'),
(23, 'gen_pressure'),
(23, 'hook'),
(23, 'obsession'),
(23, 'slowdown'),
(24, 'gen_pressure'),
(24, 'slowdown'),
(25, 'aura'),
(25, 'healing'),
(25, 'information'),
(26, 'aura'),
(26, 'information'),
(27, 'aura'),
(27, 'gen_pressure'),
(27, 'information'),
(28, 'exhaustion'),
(28, 'totem'),
(29, 'information'),
(30, 'gen_pressure'),
(31, 'chase'),
(31, 'gen_pressure'),
(32, 'hook'),
(32, 'obsession'),
(32, 'slowdown'),
(33, 'chase'),
(33, 'speed'),
(34, 'gen_pressure'),
(34, 'slowdown'),
(35, 'speed'),
(36, 'chase'),
(36, 'slowdown'),
(37, 'healing'),
(37, 'slowdown'),
(38, 'aura'),
(38, 'information'),
(39, 'chase'),
(40, 'aura'),
(40, 'information'),
(40, 'obsession'),
(41, 'hook'),
(41, 'obsession'),
(41, 'stealth'),
(42, 'chase'),
(43, 'gen_pressure'),
(43, 'information'),
(44, 'healing'),
(44, 'slowdown'),
(45, 'gen_pressure'),
(45, 'hook'),
(45, 'slowdown'),
(46, 'gen_pressure'),
(46, 'slowdown'),
(48, 'chase'),
(48, 'hex'),
(48, 'totem'),
(49, 'chase'),
(49, 'hex'),
(49, 'slowdown'),
(49, 'totem'),
(50, 'hex'),
(50, 'hook'),
(50, 'speed'),
(50, 'totem'),
(51, 'hex'),
(51, 'slowdown'),
(51, 'totem'),
(52, 'hex'),
(52, 'totem'),
(53, 'chase'),
(53, 'hex'),
(53, 'slowdown'),
(53, 'totem'),
(54, 'gen_pressure'),
(54, 'hex'),
(54, 'slowdown'),
(54, 'totem'),
(55, 'hex'),
(55, 'totem'),
(56, 'healing'),
(56, 'hex'),
(56, 'slowdown'),
(56, 'totem'),
(57, 'gen_pressure'),
(57, 'hex'),
(57, 'totem'),
(58, 'hex'),
(58, 'slowdown'),
(58, 'totem'),
(59, 'hex'),
(59, 'hook'),
(59, 'totem'),
(60, 'aura'),
(60, 'hex'),
(60, 'information'),
(60, 'totem'),
(61, 'gen_pressure'),
(61, 'hex'),
(61, 'slowdown'),
(61, 'totem'),
(62, 'hex'),
(62, 'hook'),
(62, 'information'),
(62, 'totem'),
(63, 'hex'),
(63, 'slowdown'),
(63, 'totem'),
(64, 'chase'),
(64, 'hex'),
(64, 'totem'),
(65, 'aura'),
(65, 'hex'),
(65, 'information'),
(65, 'totem'),
(66, 'hex'),
(66, 'slowdown'),
(66, 'totem'),
(67, 'aura'),
(67, 'information'),
(68, 'chase'),
(68, 'speed'),
(69, 'gen_pressure'),
(70, 'information'),
(70, 'slowdown'),
(71, 'chase'),
(71, 'information'),
(72, 'stealth'),
(73, 'hook'),
(74, 'chase'),
(74, 'information'),
(75, 'aura'),
(75, 'chase'),
(75, 'information'),
(76, 'chase'),
(76, 'information'),
(77, 'gen_pressure'),
(78, 'aura'),
(78, 'information'),
(79, 'healing'),
(79, 'hook'),
(79, 'slowdown'),
(80, 'chase'),
(81, 'gen_pressure'),
(81, 'information'),
(81, 'speed'),
(82, 'chase'),
(82, 'hook'),
(83, 'hook'),
(84, 'gen_pressure'),
(84, 'slowdown'),
(85, 'exhaustion'),
(85, 'gen_pressure'),
(85, 'slowdown'),
(86, 'chase'),
(86, 'stealth'),
(87, 'hook'),
(87, 'obsession'),
(89, 'hook'),
(89, 'slowdown'),
(90, 'hook'),
(90, 'slowdown'),
(91, 'aura'),
(91, 'gen_pressure'),
(91, 'information'),
(92, 'gen_pressure'),
(92, 'slowdown'),
(93, 'gen_pressure'),
(93, 'slowdown'),
(94, 'slowdown'),
(95, 'chase'),
(95, 'exhaustion'),
(95, 'slowdown'),
(96, 'chase'),
(96, 'obsession'),
(96, 'speed'),
(97, 'gen_pressure'),
(97, 'hook'),
(98, 'chase'),
(98, 'information'),
(99, 'aura'),
(99, 'information'),
(99, 'obsession'),
(100, 'chase'),
(100, 'speed'),
(101, 'speed'),
(102, 'obsession'),
(102, 'slowdown'),
(103, 'chase'),
(103, 'obsession'),
(103, 'speed'),
(104, 'aura'),
(104, 'hook'),
(104, 'scourge_hook'),
(105, 'healing'),
(105, 'hook'),
(105, 'scourge_hook'),
(105, 'slowdown'),
(106, 'aura'),
(106, 'hook'),
(106, 'scourge_hook'),
(107, 'gen_pressure'),
(107, 'hook'),
(107, 'scourge_hook'),
(108, 'hook'),
(108, 'scourge_hook'),
(108, 'slowdown'),
(109, 'gen_pressure'),
(109, 'hook'),
(109, 'scourge_hook'),
(110, 'stealth'),
(111, 'healing'),
(111, 'slowdown'),
(112, 'chase'),
(113, 'aura'),
(113, 'totem'),
(114, 'chase'),
(114, 'healing'),
(114, 'slowdown'),
(115, 'information'),
(116, 'chase'),
(116, 'speed'),
(117, 'chase'),
(117, 'hook'),
(118, 'healing'),
(118, 'information'),
(119, 'chase'),
(119, 'speed'),
(120, 'gen_pressure'),
(120, 'slowdown'),
(121, 'aura'),
(121, 'gen_pressure'),
(121, 'information'),
(122, 'hook'),
(122, 'slowdown'),
(123, 'aura'),
(123, 'information'),
(124, 'gen_pressure'),
(124, 'slowdown'),
(125, 'aura'),
(125, 'gen_pressure'),
(125, 'hook'),
(126, 'chase'),
(126, 'speed'),
(127, 'gen_pressure'),
(127, 'information'),
(127, 'stealth'),
(128, 'gen_pressure'),
(128, 'stealth'),
(129, 'gen_pressure'),
(130, 'aura'),
(130, 'exhaustion'),
(130, 'information'),
(131, 'aura'),
(131, 'hook'),
(131, 'information'),
(132, 'gen_pressure'),
(133, 'gen_pressure'),
(133, 'stealth'),
(134, 'gen_pressure'),
(134, 'slowdown'),
(135, 'chase'),
(135, 'speed'),
(136, 'aura'),
(136, 'information'),
(137, 'aura'),
(137, 'information'),
(138, 'information'),
(139, 'aura'),
(139, 'chase'),
(140, 'healing'),
(140, 'hook'),
(141, 'item'),
(142, 'exhaustion'),
(142, 'healing'),
(142, 'speed'),
(143, 'aura'),
(143, 'healing'),
(143, 'information'),
(144, 'aura'),
(144, 'information'),
(145, 'chase'),
(145, 'item'),
(146, 'chase'),
(146, 'speed'),
(147, 'information'),
(147, 'item'),
(148, 'healing'),
(149, 'exhaustion'),
(149, 'speed'),
(149, 'stealth'),
(150, 'chase'),
(150, 'healing'),
(151, 'chase'),
(151, 'exhaustion'),
(151, 'speed'),
(152, 'gen_pressure'),
(152, 'speed'),
(153, 'healing'),
(153, 'speed'),
(154, 'healing'),
(154, 'stealth'),
(155, 'chase'),
(155, 'gen_pressure'),
(155, 'information'),
(156, 'aura'),
(156, 'speed'),
(157, 'healing'),
(157, 'speed'),
(158, 'chase'),
(159, 'aura'),
(159, 'information'),
(160, 'boon'),
(160, 'healing'),
(160, 'totem'),
(161, 'boon'),
(161, 'speed'),
(161, 'totem'),
(162, 'boon'),
(162, 'healing'),
(162, 'totem'),
(163, 'aura'),
(163, 'boon'),
(163, 'information'),
(163, 'totem'),
(164, 'boon'),
(164, 'stealth'),
(164, 'totem'),
(165, 'hook'),
(165, 'speed'),
(166, 'healing'),
(167, 'chase'),
(167, 'hook'),
(168, 'chase'),
(168, 'hook'),
(168, 'speed'),
(169, 'aura'),
(169, 'hook'),
(170, 'item'),
(171, 'information'),
(171, 'stealth'),
(172, 'chase'),
(172, 'speed'),
(173, 'aura'),
(173, 'information'),
(174, 'chase'),
(175, 'aura'),
(175, 'information'),
(176, 'chase'),
(176, 'speed'),
(177, 'chase'),
(177, 'hook'),
(178, 'speed'),
(179, 'gen_pressure'),
(180, 'aura'),
(180, 'speed'),
(180, 'totem'),
(181, 'chase'),
(181, 'stealth'),
(182, 'chase'),
(182, 'stealth'),
(183, 'aura'),
(183, 'information'),
(184, 'chase'),
(184, 'exhaustion'),
(185, 'gen_pressure'),
(185, 'healing'),
(186, 'chase'),
(186, 'stealth'),
(187, 'chase'),
(187, 'hook'),
(188, 'aura'),
(188, 'gen_pressure'),
(189, 'hook'),
(190, 'healing'),
(190, 'hook'),
(192, 'aura'),
(192, 'information'),
(192, 'stealth'),
(193, 'chase'),
(193, 'stealth'),
(194, 'healing'),
(194, 'stealth'),
(195, 'exhaustion'),
(195, 'item'),
(195, 'speed'),
(196, 'healing'),
(196, 'hook'),
(197, 'aura'),
(197, 'healing'),
(198, 'aura'),
(198, 'healing'),
(198, 'information'),
(199, 'aura'),
(199, 'information'),
(200, 'healing'),
(200, 'speed'),
(201, 'aura'),
(201, 'information'),
(202, 'gen_pressure'),
(203, 'chase'),
(203, 'speed'),
(204, 'information'),
(205, 'chase'),
(205, 'item'),
(206, 'healing'),
(206, 'hook'),
(207, 'chase'),
(207, 'speed'),
(208, 'aura'),
(208, 'information'),
(209, 'healing'),
(209, 'hook'),
(209, 'obsession'),
(210, 'gen_pressure'),
(210, 'speed'),
(211, 'aura'),
(211, 'information'),
(212, 'aura'),
(212, 'hook'),
(212, 'speed'),
(213, 'information'),
(213, 'stealth'),
(214, 'chase'),
(214, 'exhaustion'),
(215, 'speed'),
(216, 'gen_pressure'),
(216, 'healing'),
(217, 'aura'),
(217, 'information'),
(218, 'healing'),
(218, 'totem'),
(219, 'invocation'),
(219, 'slowdown'),
(220, 'gen_pressure'),
(220, 'invocation'),
(221, 'stealth'),
(222, 'aura'),
(222, 'hook'),
(222, 'information'),
(223, 'hook'),
(224, 'hook'),
(225, 'speed'),
(226, 'aura'),
(226, 'speed'),
(227, 'stealth'),
(228, 'chase'),
(228, 'stealth'),
(229, 'chase'),
(229, 'exhaustion'),
(229, 'speed'),
(230, 'stealth'),
(231, 'chase'),
(231, 'stealth'),
(232, 'information'),
(232, 'stealth'),
(233, 'healing'),
(233, 'speed'),
(234, 'chase'),
(234, 'hook'),
(234, 'obsession'),
(235, 'chase'),
(235, 'stealth'),
(236, 'healing'),
(237, 'healing'),
(237, 'stealth'),
(238, 'healing'),
(238, 'hook'),
(238, 'speed'),
(239, 'aura'),
(239, 'information'),
(239, 'obsession'),
(240, 'hook'),
(240, 'stealth'),
(241, 'gen_pressure'),
(241, 'speed'),
(242, 'aura'),
(243, 'chase'),
(243, 'exhaustion'),
(243, 'speed'),
(244, 'gen_pressure'),
(244, 'totem'),
(245, 'chase'),
(245, 'stealth'),
(246, 'healing'),
(246, 'item'),
(247, 'healing'),
(247, 'stealth'),
(249, 'gen_pressure'),
(249, 'stealth'),
(250, 'gen_pressure'),
(251, 'chase'),
(252, 'information'),
(253, 'gen_pressure'),
(253, 'speed'),
(254, 'chase'),
(254, 'stealth'),
(255, 'chase'),
(255, 'speed'),
(256, 'hook'),
(256, 'speed'),
(257, 'healing'),
(258, 'hook'),
(259, 'gen_pressure'),
(259, 'stealth'),
(260, 'healing'),
(261, 'gen_pressure'),
(262, 'chase'),
(262, 'item'),
(263, 'speed'),
(264, 'healing'),
(264, 'hook'),
(265, 'speed'),
(266, 'aura'),
(266, 'gen_pressure'),
(267, 'aura'),
(267, 'hook'),
(268, 'item'),
(269, 'aura'),
(269, 'information'),
(270, 'chase'),
(270, 'speed'),
(271, 'healing'),
(272, 'chase'),
(272, 'stealth'),
(273, 'hook'),
(274, 'aura'),
(274, 'gen_pressure'),
(274, 'information'),
(275, 'hook'),
(276, 'information'),
(276, 'totem'),
(277, 'chase'),
(277, 'exhaustion'),
(277, 'speed'),
(278, 'aura'),
(278, 'stealth'),
(279, 'healing'),
(280, 'healing'),
(281, 'gen_pressure'),
(282, 'information'),
(282, 'speed'),
(283, 'chase'),
(283, 'exhaustion'),
(283, 'speed'),
(284, 'gen_pressure'),
(284, 'stealth'),
(285, 'aura'),
(285, 'stealth'),
(286, 'item'),
(287, 'aura'),
(287, 'healing'),
(288, 'stealth'),
(289, 'speed'),
(290, 'speed'),
(291, 'stealth'),
(292, 'chase'),
(292, 'speed'),
(293, 'healing'),
(294, 'gen_pressure'),
(294, 'stealth'),
(295, 'speed'),
(295, 'stealth'),
(296, 'gen_pressure'),
(296, 'healing'),
(297, 'aura'),
(297, 'gen_pressure'),
(298, 'healing'),
(298, 'speed'),
(299, 'hook'),
(300, 'speed'),
(300, 'stealth'),
(301, 'exhaustion'),
(301, 'speed'),
(302, 'aura'),
(302, 'information'),
(303, 'aura'),
(303, 'speed'),
(304, 'aura'),
(304, 'information'),
(307, 'aura'),
(307, 'hook'),
(308, 'aura'),
(308, 'chase'),
(308, 'information'),
(309, 'aura'),
(309, 'gen_pressure'),
(309, 'information');

-- --------------------------------------------------------

--
-- Structure de la table `tags`
--

CREATE TABLE `tags` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `tags`
--

INSERT INTO `tags` (`id`, `name`, `created_at`) VALUES
(1, 'Meta', '2026-06-28 20:27:17'),
(2, 'Fun', '2026-06-28 20:27:17'),
(3, 'Looping', '2026-06-28 20:27:17'),
(4, 'Stealth', '2026-06-28 20:27:17'),
(5, 'Gen Rush', '2026-06-28 20:27:17'),
(6, 'Anti-Gen', '2026-06-28 20:27:17');

-- --------------------------------------------------------

--
-- Structure de la table `teams`
--

CREATE TABLE `teams` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text,
  `logo` varchar(255) DEFAULT 'default_team.png',
  `owner_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `team_invitations`
--

CREATE TABLE `team_invitations` (
  `id` int(11) NOT NULL,
  `team_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `token` varchar(64) DEFAULT NULL,
  `verification_code` varchar(6) DEFAULT NULL,
  `status` enum('pending','accepted','declined','expired') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `expires_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `team_members`
--

CREATE TABLE `team_members` (
  `team_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `team_role` enum('captain','manager','member') DEFAULT 'member',
  `joined_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(30) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT '0',
  `verification_code` varchar(6) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT 'default_avatar.png',
  `bio` varchar(1000) DEFAULT NULL,
  `role` enum('user','moderator','admin') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `addons`
--
ALTER TABLE `addons`
  ADD PRIMARY KEY (`id`),
  ADD KEY `character_id` (`character_id`),
  ADD KEY `item_type_id` (`item_type_id`);

--
-- Index pour la table `builds`
--
ALTER TABLE `builds`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `team_id` (`team_id`),
  ADD KEY `character_id` (`character_id`),
  ADD KEY `item_id` (`item_id`),
  ADD KEY `offering_id` (`offering_id`);

--
-- Index pour la table `build_addons`
--
ALTER TABLE `build_addons`
  ADD PRIMARY KEY (`build_id`,`addon_id`),
  ADD KEY `addon_id` (`addon_id`);

--
-- Index pour la table `build_perks`
--
ALTER TABLE `build_perks`
  ADD PRIMARY KEY (`build_id`,`perk_id`),
  ADD KEY `perk_id` (`perk_id`);

--
-- Index pour la table `build_tags`
--
ALTER TABLE `build_tags`
  ADD PRIMARY KEY (`build_id`,`tag_id`),
  ADD KEY `tag_id` (`tag_id`);

--
-- Index pour la table `characters`
--
ALTER TABLE `characters`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `build_id` (`build_id`);

--
-- Index pour la table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`user_id`,`build_id`),
  ADD KEY `build_id` (`build_id`);

--
-- Index pour la table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `item_type_id` (`item_type_id`);

--
-- Index pour la table `item_types`
--
ALTER TABLE `item_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Index pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Index pour la table `offerings`
--
ALTER TABLE `offerings`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `perks`
--
ALTER TABLE `perks`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `perk_tags`
--
ALTER TABLE `perk_tags`
  ADD PRIMARY KEY (`perk_id`,`tag`);

--
-- Index pour la table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Index pour la table `teams`
--
ALTER TABLE `teams`
  ADD PRIMARY KEY (`id`),
  ADD KEY `owner_id` (`owner_id`);

--
-- Index pour la table `team_invitations`
--
ALTER TABLE `team_invitations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `team_id` (`team_id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `receiver_id` (`receiver_id`);

--
-- Index pour la table `team_members`
--
ALTER TABLE `team_members`
  ADD PRIMARY KEY (`team_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `addons`
--
ALTER TABLE `addons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=903;

--
-- AUTO_INCREMENT pour la table `builds`
--
ALTER TABLE `builds`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `characters`
--
ALTER TABLE `characters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=96;

--
-- AUTO_INCREMENT pour la table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `items`
--
ALTER TABLE `items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT pour la table `item_types`
--
ALTER TABLE `item_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `offerings`
--
ALTER TABLE `offerings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT pour la table `perks`
--
ALTER TABLE `perks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=310;

--
-- AUTO_INCREMENT pour la table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `teams`
--
ALTER TABLE `teams`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `team_invitations`
--
ALTER TABLE `team_invitations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `addons`
--
ALTER TABLE `addons`
  ADD CONSTRAINT `addons_ibfk_1` FOREIGN KEY (`character_id`) REFERENCES `characters` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `addons_ibfk_2` FOREIGN KEY (`item_type_id`) REFERENCES `item_types` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `builds`
--
ALTER TABLE `builds`
  ADD CONSTRAINT `builds_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `builds_ibfk_2` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `builds_ibfk_3` FOREIGN KEY (`character_id`) REFERENCES `characters` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `builds_ibfk_4` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `builds_ibfk_5` FOREIGN KEY (`offering_id`) REFERENCES `offerings` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `build_addons`
--
ALTER TABLE `build_addons`
  ADD CONSTRAINT `build_addons_ibfk_1` FOREIGN KEY (`build_id`) REFERENCES `builds` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `build_addons_ibfk_2` FOREIGN KEY (`addon_id`) REFERENCES `addons` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `build_perks`
--
ALTER TABLE `build_perks`
  ADD CONSTRAINT `build_perks_ibfk_1` FOREIGN KEY (`build_id`) REFERENCES `builds` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `build_perks_ibfk_2` FOREIGN KEY (`perk_id`) REFERENCES `perks` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `build_tags`
--
ALTER TABLE `build_tags`
  ADD CONSTRAINT `build_tags_ibfk_1` FOREIGN KEY (`build_id`) REFERENCES `builds` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `build_tags_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`build_id`) REFERENCES `builds` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favorites_ibfk_2` FOREIGN KEY (`build_id`) REFERENCES `builds` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `items`
--
ALTER TABLE `items`
  ADD CONSTRAINT `items_ibfk_1` FOREIGN KEY (`item_type_id`) REFERENCES `item_types` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `perk_tags`
--
ALTER TABLE `perk_tags`
  ADD CONSTRAINT `perk_tags_ibfk_1` FOREIGN KEY (`perk_id`) REFERENCES `perks` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `teams`
--
ALTER TABLE `teams`
  ADD CONSTRAINT `teams_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `team_invitations`
--
ALTER TABLE `team_invitations`
  ADD CONSTRAINT `team_invitations_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `team_invitations_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `team_invitations_ibfk_3` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `team_members`
--
ALTER TABLE `team_members`
  ADD CONSTRAINT `team_members_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `team_members_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
