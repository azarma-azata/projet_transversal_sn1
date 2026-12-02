-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : mer. 02 déc. 2026 à 10:18
-- Version du serveur : 10.11.19-MariaDB
-- Version de PHP : 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `pendu`
--

-- --------------------------------------------------------

--
-- Structure de la table `constellation`
--

CREATE TABLE `constellation` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `star_count` int(11) NOT NULL,
  `svg_path` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `constellation`
--

INSERT INTO `constellation` (`id`, `name`, `star_count`, `svg_path`) VALUES
(1, 'crux', 4, '/assets/crux.svg'),
(2, 'big-dipper', 7, 'assets/big-dipper.svg'),
(3, 'cassiopeia', 5, '/assets/cassiopeia.svg');

-- --------------------------------------------------------

--
-- Structure de la table `games`
--

CREATE TABLE `games` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `word_id` int(11) NOT NULL,
  `attempts` int(11) NOT NULL DEFAULT 0,
  `victory` tinyint(1) NOT NULL DEFAULT 0,
  `points` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(32) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `email` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `words`
--

CREATE TABLE `words` (
  `id` int(11) NOT NULL,
  `word` varchar(32) NOT NULL,
  `difficulty` enum('easy','medium','hard') NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `words`
--

INSERT INTO `words` (`id`, `word`, `difficulty`) VALUES
(1, 'hello', 'easy'),
(2, 'apple', 'easy'),
(3, 'bread', 'easy'),
(4, 'chair', 'easy'),
(5, 'dance', 'easy'),
(6, 'earth', 'easy'),
(7, 'flame', 'easy'),
(8, 'grape', 'easy'),
(9, 'house', 'easy'),
(10, 'juice', 'easy'),
(11, 'knife', 'easy'),
(12, 'lemon', 'easy'),
(13, 'music', 'easy'),
(14, 'night', 'easy'),
(15, 'ocean', 'easy'),
(16, 'plant', 'easy'),
(17, 'queen', 'easy'),
(18, 'river', 'easy'),
(19, 'smile', 'easy'),
(20, 'table', 'easy'),
(21, 'tiger', 'easy'),
(22, 'uncle', 'easy'),
(23, 'voice', 'easy'),
(24, 'water', 'easy'),
(25, 'young', 'easy'),
(26, 'zebra', 'easy'),
(27, 'beach', 'easy'),
(28, 'brick', 'easy'),
(29, 'cloud', 'easy'),
(30, 'clock', 'easy'),
(31, 'dream', 'easy'),
(32, 'eagle', 'easy'),
(33, 'fruit', 'easy'),
(34, 'ghost', 'easy'),
(35, 'heart', 'easy'),
(36, 'horse', 'easy'),
(37, 'igloo', 'easy'),
(38, 'jelly', 'easy'),
(39, 'kitten', 'easy'),
(40, 'ladder', 'easy'),
(41, 'magic', 'easy'),
(42, 'noodle', 'easy'),
(43, 'orange', 'easy'),
(44, 'pencil', 'easy'),
(45, 'rabbit', 'easy'),
(46, 'school', 'easy'),
(47, 'spoon', 'easy'),
(48, 'sugar', 'easy'),
(49, 'train', 'easy'),
(50, 'wheel', 'easy'),
(51, 'window', 'easy'),
(52, 'yellow', 'easy'),
(53, 'garden', 'easy'),
(54, 'button', 'easy'),
(55, 'candle', 'easy'),
(56, 'castle', 'easy'),
(57, 'circle', 'easy'),
(58, 'doctor', 'easy'),
(59, 'dragon', 'easy'),
(60, 'engine', 'easy'),
(61, 'farmer', 'easy'),
(62, 'finger', 'easy'),
(63, 'forest', 'easy'),
(64, 'guitar', 'easy'),
(65, 'hammer', 'easy'),
(66, 'island', 'easy'),
(67, 'jacket', 'easy'),
(68, 'jungle', 'easy'),
(69, 'lizard', 'easy'),
(70, 'market', 'easy'),
(71, 'monkey', 'easy'),
(72, 'mirror', 'easy'),
(73, 'nature', 'easy'),
(74, 'pillow', 'easy'),
(75, 'planet', 'easy'),
(76, 'pocket', 'easy'),
(77, 'potato', 'easy'),
(78, 'rocket', 'easy'),
(79, 'shadow', 'easy'),
(80, 'silver', 'easy'),
(81, 'spider', 'easy'),
(82, 'summer', 'easy'),
(83, 'tomato', 'easy'),
(84, 'turtle', 'easy'),
(85, 'valley', 'easy'),
(86, 'winter', 'easy'),
(87, 'wizard', 'easy'),
(88, 'bottle', 'easy'),
(89, 'camera', 'easy'),
(90, 'carpet', 'easy'),
(91, 'cheese', 'easy'),
(92, 'cookie', 'easy'),
(93, 'desert', 'easy'),
(94, 'dinner', 'easy'),
(95, 'flower', 'easy'),
(96, 'friend', 'easy'),
(97, 'galaxy', 'easy'),
(98, 'hunter', 'easy'),
(99, 'insect', 'easy'),
(100, 'letter', 'easy'),
(101, 'mother', 'easy'),
(102, 'adventure', 'medium'),
(103, 'airplane', 'medium'),
(104, 'backpack', 'medium'),
(105, 'balloon', 'medium'),
(106, 'bicycle', 'medium'),
(107, 'blanket', 'medium'),
(108, 'butterfly', 'medium'),
(109, 'calendar', 'medium'),
(110, 'captain', 'medium'),
(111, 'chicken', 'medium'),
(112, 'chocolate', 'medium'),
(113, 'computer', 'medium'),
(114, 'crocodile', 'medium'),
(115, 'dinosaur', 'medium'),
(116, 'dolphin', 'medium'),
(117, 'elephant', 'medium'),
(118, 'festival', 'medium'),
(119, 'firework', 'medium'),
(120, 'football', 'medium'),
(121, 'giraffe', 'medium'),
(122, 'hospital', 'medium'),
(123, 'kangaroo', 'medium'),
(124, 'keyboard', 'medium'),
(125, 'lantern', 'medium'),
(126, 'library', 'medium'),
(127, 'mountain', 'medium'),
(128, 'mushroom', 'medium'),
(129, 'notebook', 'medium'),
(130, 'octopus', 'medium'),
(131, 'painting', 'medium'),
(132, 'penguin', 'medium'),
(133, 'pyramid', 'medium'),
(134, 'rainbow', 'medium'),
(135, 'sandwich', 'medium'),
(136, 'scissors', 'medium'),
(137, 'skeleton', 'medium'),
(138, 'snowman', 'medium'),
(139, 'sunshine', 'medium'),
(140, 'swimming', 'medium'),
(141, 'teacher', 'medium'),
(142, 'thunder', 'medium'),
(143, 'tornado', 'medium'),
(144, 'tractor', 'medium'),
(145, 'treasure', 'medium'),
(146, 'umbrella', 'medium'),
(147, 'universe', 'medium'),
(148, 'vacation', 'medium'),
(149, 'volcano', 'medium'),
(150, 'waterfall', 'medium'),
(151, 'whistle', 'medium'),
(152, 'wildlife', 'medium'),
(153, 'airport', 'medium'),
(154, 'alphabet', 'medium'),
(155, 'ambulance', 'medium'),
(156, 'astronaut', 'medium'),
(157, 'battery', 'medium'),
(158, 'bathroom', 'medium'),
(159, 'bedroom', 'medium'),
(160, 'birthday', 'medium'),
(161, 'blizzard', 'medium'),
(162, 'bracelet', 'medium'),
(163, 'broccoli', 'medium'),
(164, 'building', 'medium'),
(165, 'cabinet', 'medium'),
(166, 'cathedral', 'medium'),
(167, 'champion', 'medium'),
(168, 'children', 'medium'),
(169, 'cinnamon', 'medium'),
(170, 'cucumber', 'medium'),
(171, 'daughter', 'medium'),
(172, 'diamond', 'medium'),
(173, 'diploma', 'medium'),
(174, 'engineer', 'medium'),
(175, 'evening', 'medium'),
(176, 'fireplace', 'medium'),
(177, 'fountain', 'medium'),
(178, 'furniture', 'medium'),
(179, 'gardener', 'medium'),
(180, 'hamburger', 'medium'),
(181, 'highway', 'medium'),
(182, 'hurricane', 'medium'),
(183, 'industry', 'medium'),
(184, 'journey', 'medium'),
(185, 'kitchen', 'medium'),
(186, 'lightning', 'medium'),
(187, 'magazine', 'medium'),
(188, 'marathon', 'medium'),
(189, 'medicine', 'medium'),
(190, 'midnight', 'medium'),
(191, 'mosquito', 'medium'),
(192, 'moustache', 'medium'),
(193, 'neighbor', 'medium'),
(194, 'nightmare', 'medium'),
(195, 'orchestra', 'medium'),
(196, 'paradise', 'medium'),
(197, 'passport', 'medium'),
(198, 'pineapple', 'medium'),
(199, 'platform', 'medium'),
(200, 'question', 'medium'),
(201, 'railway', 'medium'),
(202, 'sapphire', 'medium'),
(203, 'shoulder', 'medium'),
(204, 'strategy', 'medium'),
(205, 'telephone', 'medium'),
(206, 'triangle', 'medium'),
(207, 'acquaintance', 'hard'),
(208, 'archaeology', 'hard'),
(209, 'atmosphere', 'hard'),
(210, 'authenticity', 'hard'),
(211, 'bureaucracy', 'hard'),
(212, 'catastrophe', 'hard'),
(213, 'championship', 'hard'),
(214, 'chrysanthemum', 'hard'),
(215, 'claustrophobia', 'hard'),
(216, 'communication', 'hard'),
(217, 'conscientious', 'hard'),
(218, 'constellation', 'hard'),
(219, 'correspondence', 'hard'),
(220, 'crystallography', 'hard'),
(221, 'questionnaire', 'hard'),
(222, 'development', 'hard'),
(223, 'disappearance', 'hard'),
(224, 'encyclopedia', 'hard'),
(225, 'entrepreneur', 'hard'),
(226, 'extraordinary', 'hard'),
(227, 'fluorescent', 'hard'),
(228, 'hallucination', 'hard'),
(229, 'hippopotamus', 'hard'),
(230, 'hypothesis', 'hard'),
(231, 'imagination', 'hard'),
(232, 'independence', 'hard'),
(233, 'infrastructure', 'hard'),
(234, 'jurisdiction', 'hard'),
(235, 'kaleidoscope', 'hard'),
(236, 'knowledgeable', 'hard'),
(237, 'laboratory', 'hard'),
(238, 'legislature', 'hard'),
(239, 'magnificent', 'hard'),
(240, 'mathematician', 'hard'),
(241, 'metamorphosis', 'hard'),
(242, 'microscope', 'hard'),
(243, 'mysterious', 'hard'),
(244, 'neighborhood', 'hard'),
(245, 'nevertheless', 'hard'),
(246, 'observatory', 'hard'),
(247, 'onomatopoeia', 'hard'),
(248, 'paleontology', 'hard'),
(249, 'perpendicular', 'hard'),
(250, 'philosophical', 'hard'),
(251, 'photosynthesis', 'hard'),
(252, 'psychological', 'hard'),
(253, 'quarantine', 'hard'),
(254, 'refrigerator', 'hard'),
(255, 'relationship', 'hard'),
(256, 'revolutionary', 'hard'),
(257, 'rhinoceros', 'hard'),
(258, 'scholarship', 'hard'),
(259, 'sophisticated', 'hard'),
(260, 'spectacular', 'hard'),
(261, 'sustainability', 'hard'),
(262, 'symmetrical', 'hard'),
(263, 'synchronize', 'hard'),
(264, 'technological', 'hard'),
(265, 'temperature', 'hard'),
(266, 'thermometer', 'hard'),
(267, 'thunderstorm', 'hard'),
(268, 'transparent', 'hard'),
(269, 'unbelievable', 'hard'),
(270, 'undergraduate', 'hard'),
(271, 'vocabulary', 'hard'),
(272, 'vulnerability', 'hard'),
(273, 'wheelbarrow', 'hard'),
(274, 'zoological', 'hard'),
(275, 'astronomical', 'hard'),
(276, 'astrophysics', 'hard'),
(277, 'interstellar', 'hard'),
(278, 'gravitational', 'hard'),
(279, 'intergalactic', 'hard'),
(280, 'extraterrestrial', 'hard'),
(281, 'cosmopolitan', 'hard'),
(282, 'troubleshooting', 'hard'),
(283, 'acknowledgement', 'hard'),
(284, 'accommodation', 'hard'),
(285, 'archipelago', 'hard'),
(286, 'biodiversity', 'hard'),
(287, 'characteristic', 'hard'),
(288, 'choreography', 'hard'),
(289, 'circumference', 'hard'),
(290, 'collaboration', 'hard'),
(291, 'comprehensive', 'hard'),
(292, 'controversial', 'hard'),
(293, 'counterclockwise', 'hard'),
(294, 'deforestation', 'hard'),
(295, 'dehydration', 'hard'),
(296, 'electromagnetic', 'hard'),
(297, 'environmental', 'hard'),
(298, 'experimental', 'hard'),
(299, 'fascinating', 'hard'),
(300, 'geographical', 'hard'),
(301, 'hieroglyphics', 'hard'),
(302, 'illumination', 'hard'),
(303, 'inexplicable', 'hard'),
(304, 'maintenance', 'hard'),
(305, 'miscellaneous', 'hard'),
(306, 'mischievous', 'hard'),
(307, 'parliamentary', 'hard'),
(308, 'pronunciation', 'hard'),
(309, 'psychology', 'hard');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `constellation`
--
ALTER TABLE `constellation`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `games`
--
ALTER TABLE `games`
  ADD PRIMARY KEY (`id`),
  ADD KEY `games_index_0` (`user_id`),
  ADD KEY `word_id` (`word_id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Index pour la table `words`
--
ALTER TABLE `words`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `word` (`word`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `constellation`
--
ALTER TABLE `constellation`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `games`
--
ALTER TABLE `games`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `words`
--
ALTER TABLE `words`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=310;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
