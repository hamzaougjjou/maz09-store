-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : sam. 14 fév. 2026 à 19:07
-- Version du serveur : 11.8.3-MariaDB-log
-- Version de PHP : 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `u545296540_maz09`
--

-- --------------------------------------------------------

--
-- Structure de la table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cart` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`cart`)),
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_auth` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `image_path` text NOT NULL,
  `level` enum('child','parent') DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `slug` text NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `categories`
--

INSERT INTO `categories` (`id`, `title`, `description`, `image_path`, `level`, `created_at`, `updated_at`, `parent_id`, `slug`, `deleted_at`) VALUES
(1, 'أعشاب طبية', NULL, 'images/categories/CXDrVxMThgqoFJZWFXusZBfvhAOgwyZUsicj5LdS.jpg', 'parent', '2025-08-10 12:31:33', '2025-08-10 12:31:33', NULL, 'أعشاب-طبية-44013', NULL),
(2, 'زيوت طبيعية', NULL, 'images/categories/p44LOsSlaRUUNPw8zyCY2R3E2xn3S9XpdiJ807vu.jpg', 'parent', '2025-08-10 12:32:02', '2025-08-10 12:32:02', NULL, 'زيوت-طبيعية-94312', NULL),
(3, 'كريمات طبيعية', NULL, 'images/categories/AVPslbHkUWtq7dKDX4Ja7f2LxijqsQEnL7wBYIHF.jpg', 'parent', '2025-08-10 12:32:33', '2025-08-10 12:32:33', NULL, 'كريمات-طبيعية-39333', NULL),
(4, 'عسل طبيعي', NULL, 'images/categories/lcXBnRC8GanqrDK4G7cUpZ5SuCbEH143yCaJZ6Y6.jpg', 'parent', '2025-08-10 12:32:58', '2025-08-10 12:32:58', NULL, 'عسل-طبيعي-58497', NULL),
(5, 'بخور', NULL, 'images/categories/IMoerKkDS9IZHUC3XBVGZqc9IP2JUkWGKN9Pj7Y5.jpg', 'parent', '2025-08-10 12:33:25', '2025-08-10 12:33:25', NULL, 'بخور-18281', NULL),
(6, 'مكملات', NULL, 'images/categories/8pVNrPvD4IcCmgjW3r1UD1unFfhTTjJ2N5Eg3O6U.jpg', 'parent', '2025-08-10 12:33:55', '2025-08-10 12:33:55', NULL, 'مكملات-87072', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `phone`, `message`, `created_at`, `updated_at`) VALUES
(1, 'Mike Jesse Frangois', 'info@digital-x-press.com', '89747649165', 'Hi, \r\nI understand that some companies struggle recognizing that SEO is a long-term game and a strategically planned ongoing investment. \r\n \r\nThe reality is, very few website owners have the dedication to observe the gradual yet meaningful improvements that can completely transform their digital visibility. \r\n \r\nWith constant algorithm changes, a consistent, continuous SEO strategy including Answer Engine Optimization (AEO) is vital for getting a positive ROI. \r\n \r\nIf you recognize this as the ideal strategy, collaborate with us! \r\n \r\nExplore Our Monthly SEO Services https://www.digital-x-press.com/unbeatable-seo/ \r\n \r\nChat With Us on Instant Messaging https://www.digital-x-press.com/whatsapp-us/ \r\n \r\nWe provide unbeatable results for your resources, and you will value choosing us as your digital marketing ally. \r\n \r\nWarm regards, \r\nDigital X SEO Experts \r\nPhone/WhatsApp: +1 (844) 754-1148', '2025-10-27 01:47:49', '2025-10-27 01:47:49'),
(2, 'Nikita', 'nikita.roketdigitech@gmail.com', '7532833829', 'Hi http://maz09.com/mailto:contact@maz09.com,\r\n\r\nJust had a look at your site – it’s well-designed, but not performing well in search engines.\r\n\r\nWould you be interested in improving your SEO and getting more traffic?\r\n\r\nIf you’re interested, then I will send you SEO Packages and strategies.\r\n\r\nWarm regards,\r\nNikita', '2025-10-28 08:52:25', '2025-10-28 08:52:25'),
(3, 'Mike Frederic Bernard', 'mike@monkeydigital.co', '86253382475', 'Dear Webmaster, \r\n \r\nI wanted to connect with something that could seriously improve your website’s traffic. We work with a trusted ad network that allows us to deliver genuine, location-based social ads traffic for just $10 per 10,000 visits. \r\n \r\nThis isn\'t bot traffic—it’s engaged traffic, tailored to your target country and niche. \r\n \r\nWhat you get: \r\n \r\n10,000+ genuine visitors for just $10 \r\nLocalized traffic for any country \r\nHigher volumes available based on your needs \r\nUsed by marketers—we even use this for our SEO clients! \r\n \r\nInterested? Check out the details here: \r\nhttps://www.monkeydigital.co/product/country-targeted-traffic/ \r\n \r\nOr chat with us on WhatsApp: \r\nhttps://monkeydigital.co/whatsapp-us/ \r\n \r\nLet\'s get started today! \r\n \r\nBest, \r\nMike Frederic Bernard\r\n \r\nPhone/whatsapp: +1 (775) 314-7914', '2025-11-01 21:43:12', '2025-11-01 21:43:12'),
(4, 'Mike Mikael Olsen', 'info@strictlydigital.net', '86345548114', 'Greetings, \r\n \r\nGetting some set of links linking to maz09.com may result in no value or harmful results for your website. \r\n \r\nIt really makes no difference how many backlinks you have, what is key is the amount of ranking terms those websites rank for. \r\n \r\nThat is the most important element. \r\nNot the meaningless third-party metrics or Domain Rating. \r\nThat anyone can do these days. \r\nBUT the volume of high-traffic search terms the domains that point to your site rank for. \r\nThat’s it. \r\n \r\nHave such links link to your domain and your rankings will skyrocket! \r\n \r\nWe are introducing this special offer here: \r\nhttps://www.strictlydigital.net/product/semrush-backlinks/ \r\n \r\nHave questions, or want clarification, message us here: \r\nhttps://www.strictlydigital.net/whatsapp-us/ \r\n \r\nBest regards, \r\nMike Mikael Olsen\r\n \r\nstrictlydigital.net \r\nPhone/WhatsApp: +1 (877) 566-3738', '2025-11-01 23:19:34', '2025-11-01 23:19:34'),
(5, 'my full name', 'me@mydomain.com', '(123) 456-7890', '30', '2025-11-06 01:35:27', '2025-11-06 01:35:27'),
(6, 'my full name', 'me@mydomain.com', '(123) 456-7890', '30', '2025-11-06 01:38:05', '2025-11-06 01:38:05'),
(7, 'Deepa Gupta', 'elliot.crampton83@hotmail.com', '9266141479', 'Hi http://maz09.com/mailto:contact@maz09.com,\r\n \r\nI help businesses get more customers through proven SEO strategies and better online visibility.\r\n \r\nWith 8 years of experience in SEO, I can help you grow your traffic, brand, and sales effectively.\r\n \r\nif you are interested please share:\r\n \r\n1) Reference website.\r\n\r\n2) Targeted keywords.\r\n\r\n3)Targeted locations.\r\n \r\nIf you are interested, please share your WhatsApp number so I can send you our past work and pricing details and strategies.\r\n \r\n \r\nIf possible we can also do an online meeting and explain our proposal.\r\n \r\nLook forward to hearing from you.\r\n \r\nThank You,\r\nDeepa', '2025-11-06 12:12:00', '2025-11-06 12:12:00'),
(8, 'YLFrIFeUudWiutFElYTmBO', 'diyoxefudo41@gmail.com', '2267570777', 'RTZfXVNDtZOGwpZjsLrp', '2025-11-09 15:33:54', '2025-11-09 15:33:54'),
(9, 'Mike Tim Schneider', 'info@professionalseocleanup.com', '83193774875', 'Hi, \r\nWhile reviewing maz09.com, we spotted toxic backlinks that could put your site at risk of a Google penalty. Especially that this Google SPAM update had a high impact in ranks. This is an easy and quick fix for you. Totally free of charge. No obligations. \r\n \r\nFix it now: \r\nhttps://www.professionalseocleanup.com/ \r\n \r\nNeed help or questions? Chat here: \r\nhttps://www.professionalseocleanup.com/whatsapp/ \r\n \r\nBest, \r\nMike Tim Schneider\r\n \r\n+1 (855) 221-7591 \r\ninfo@professionalseocleanup.com', '2025-11-15 00:07:42', '2025-11-15 00:07:42'),
(10, 'eNnbdRfizGAPgHcqNUQVB', 'ulewakuqid42@gmail.com', '3483768708', 'kSPwoYKHDIHJtWirONNxARKH', '2025-11-15 17:28:54', '2025-11-15 17:28:54'),
(11, 'NAEWTRER3187056NEWETREWT', 'gshyjibl@tacoblastmail.com', '87957624591', 'METYUTYJ3187056MAYTRYR', '2025-11-16 11:00:11', '2025-11-16 11:00:11'),
(12, 'Falcon Messenger', 'falcon.messenger@awardsofts.com', '87677262899', 'Falcon Messenger is a self-hosted business chat for companies worldwide. Run it entirely on your own servers to keep all data under your control and in your country. SSO, roles, archives, and audit logs. Mobile & desktop apps. Switch from WhatsApp or Slack while staying compliant. \r\n \r\nURL: https://awardsofts.com/products/falcon-messenger \r\nContact: Rustam Kiyomov \r\nMobile: +971557029435 \r\nEmail: sales@awardsofts.com', '2025-11-17 08:28:13', '2025-11-17 08:28:13'),
(13, 'iTFKHkhyUYaLPLrNGZHw', 'saligoyob44@gmail.com', '3362514376', 'TgShBowsapxqKXDhqrkA', '2025-11-19 10:24:45', '2025-11-19 10:24:45'),
(14, 'Mike Alexander Leroy', 'info@digital-x-press.com', '88141461829', 'Hi, \r\nI realize that some companies find it challenging understanding that organic ranking growth is a continuous effort and a carefully organized ongoing investment. \r\n \r\nThe reality is, very few website owners have the willingness to recognize the gradual yet impactful results that can completely boost their online presence. \r\n \r\nWith regular search engine updates, a stable, continuous SEO strategy including Answer Engine Optimization (AEO) is vital for achieving a positive ROI. \r\n \r\nIf you recognize this as the right strategy, partner with us! \r\n \r\nDiscover Our Monthly SEO Services https://www.digital-x-press.com/unbeatable-seo/ \r\n \r\nTalk to Us on Instant Messaging https://www.digital-x-press.com/whatsapp-us/ \r\n \r\nWe provide exceptional results for your investment, and you will appreciate choosing us as your digital marketing ally. \r\n \r\nKind regards, \r\nDigital X SEO Experts \r\nPhone/WhatsApp: +1 (844) 754-1148', '2025-11-21 17:15:22', '2025-11-21 17:15:22'),
(15, 'Mike Luc Goossens', 'mike@monkeydigital.co', '83464837825', 'Hello, \r\n \r\nI wanted to connect with something that could seriously boost your website’s visitor count. We work with a trusted ad network that allows us to deliver real, country-targeted social ads traffic for just $10 per 10,000 visits. \r\n \r\nThis isn\'t fake traffic—it’s engaged traffic, tailored to your target country and niche. \r\n \r\nWhat you get: \r\n \r\n10,000+ real visitors for just $10 \r\nGeo-targeted traffic for your chosen location \r\nLarger traffic packages available based on your needs \r\nTrusted by SEO experts—we even use this for our SEO clients! \r\n \r\nInterested? Check out the details here: \r\nhttps://www.monkeydigital.co/product/country-targeted-traffic/ \r\n \r\nOr ask any questions on WhatsApp: \r\nhttps://monkeydigital.co/whatsapp-us/ \r\n \r\nLet\'s get started today! \r\n \r\nBest, \r\nMike Luc Goossens\r\n \r\nPhone/whatsapp: +1 (775) 314-7914', '2025-11-26 15:24:47', '2025-11-26 15:24:47'),
(16, 'Mike Florian Janssens', 'info@strictlydigital.net', '85578317886', 'Hello, \r\n \r\nGetting some collection of links pointing to maz09.com could have zero worth or worse for your site. \r\n \r\nIt really isn’t important the number of external links you have, what matters is the number of search terms those websites appear in search for. \r\n \r\nThat is the key factor. \r\nNot the overrated Moz DA or Domain Rating. \r\nThese can be faked easily. \r\nBUT the volume of high-traffic search terms the websites that link to you contain. \r\nThat’s it. \r\n \r\nGet these quality links redirect to your site and your site will see real growth! \r\n \r\nWe are introducing this powerful offer here: \r\nhttps://www.strictlydigital.net/product/semrush-backlinks/ \r\n \r\nIn doubt, or need more information, reach out here: \r\nhttps://www.strictlydigital.net/whatsapp-us/ \r\n \r\nSincerely, \r\nMike Florian Janssens\r\n \r\nstrictlydigital.net \r\nPhone/WhatsApp: +1 (877) 566-3738', '2025-11-26 16:42:36', '2025-11-26 16:42:36'),
(17, 'evinamma', 'zxza3zms@gmail.com', '86141591686', 'Photos for my escort application are uploaded.   \r\nLet me know if the quality is good.   \r\nPreview: https://tinyurl.com/4x4bvjms', '2025-11-28 22:01:04', '2025-11-28 22:01:04'),
(18, 'Nikita', 'nikitajoshi.sale@gmail.com', NULL, 'Hello http://maz09.com/mailto:contact@maz09.com,\r\n\r\nI hope you\'re doing well.\r\n\r\nI wanted to check if you\'re looking to improve your website’s traffic and Google rankings. I help businesses fix SEO issues and increase organic visibility.\r\n\r\nIf you share your target keywords and target market, I’ll prepare a complete SEO proposal for your review.\r\n\r\nBest regards,\r\nNikita', '2025-11-29 18:02:27', '2025-11-29 18:02:27'),
(19, 'evinamma', '12iwsqo6@gmail.com', '87536862263', 'Photos for my escort application are uploaded.   \r\nLet me know if the quality is good.   \r\nPreview: https://tinyurl.com/mnc2rwet', '2025-11-29 20:22:30', '2025-11-29 20:22:30'),
(20, 'Gemma Marshall', 'gemma.marshall112@gmail.com', '3958170468', 'Hi,\r\n\r\nWe run an Instagram service, which grows your followers both safely and practically.\r\n\r\nBy engaging with real users based on their location, age, gender, and interests, we help you attract genuine followers who are truly interested in what you do.\r\n\r\nI\'d be happy to forward you some further information if that would be of interest?\r\n\r\nKind Regards,\r\nGemma', '2025-12-03 11:09:29', '2025-12-03 11:09:29'),
(21, 'evinamma', 'hubera9o@hotmail.com', '89659825744', 'Photos for my escort application are uploaded.   \r\nLet me know if the quality is good.   \r\nPreview: https://tinyurl.com/musmzy2f', '2025-12-04 19:46:08', '2025-12-04 19:46:08'),
(22, 'AhmetSeida', 'morrismi1@outlook.com', '85376828182', 'I\'m Ahmet, a bank staff in a Turkish bank. I\'ve been looking for someone who has the same nationality as you. A citizen of your country died in the recent earthquake in Turkey, he had in our bank fixed deposit of $11.5 million. \r\n \r\nIf my bank executive finds out about his death ,They would use the funds for themselves, I would like to prevent that from happening only if I get your cooperation, I knew about it because I was his account manager. Last week my bank held a meeting for the purpose of a bank audit to note abandoned deposit accounts. that\'s why I\'m looking for a solution to deal with this situation because if my bank discovers his death, they will divert the funds to the board of directors.  I don\'t want that to happen. \r\n \r\nI request your cooperation to introduce you as the kin/heir of the account as you are of the same nationality as him.  There is no risk;  the transaction is carried out under a legal agreement that protects you from infringement. I suggest we split the funds, 60/40 and 40 for me. I need this fund for my daughter\'s surgery so keep this info confidential. email me so i can provide you with more info  ahmetartk67@outlook.com .', '2025-12-05 22:08:21', '2025-12-05 22:08:21'),
(23, 'evinamma', 'rpj6ibgx@gmail.com', '86365332268', 'Photos for my escort application are uploaded.   \r\nLet me know if the quality is good.   \r\nPreview: https://tinyurl.com/3e69eu3t', '2025-12-07 22:42:09', '2025-12-07 22:42:09'),
(24, 'Joanna Riggs', 'joannariggs83@gmail.com', '7814303007', 'Hi,\r\n\r\nI just visited maz09.com and wondered if you\'d ever thought about having an engaging video to explain what you do?\r\n\r\nOur videos cost just $195 (USD) for a 30 second video ($239 for 60 seconds) and include a full script, voice-over and video.\r\n\r\nI can show you some previous videos we\'ve done if you want me to send some over. Let me know if you\'re interested in seeing samples of our previous work.\r\n\r\nRegards,\r\nJoanna', '2025-12-08 12:59:47', '2025-12-08 12:59:47'),
(25, 'Nikita', 'nikitajoshi.sale@gmail.com', '7532833829', 'Hi http://maz09.com/mailto:contact@maz09.com,\r\n\r\nI came across your website and noticed a few opportunities where SEO can help you grow your online presence.\r\n\r\nI provide customized SEO strategies that deliver measurable improvements in traffic and visibility.\r\n\r\nShare your target keywords and market, and I’ll send you a full proposal.\r\n\r\nWarm regards,\r\nNikita', '2025-12-09 18:38:23', '2025-12-09 18:38:23'),
(26, 'evinamma', 'p35api71@gmail.com', '87815354863', 'Photos for my escort application are uploaded.   \r\nLet me know if the quality is good.   \r\nPreview: https://tinyurl.com/535bs76z', '2025-12-10 08:27:44', '2025-12-10 08:27:44'),
(27, 'Lorraine Barton', 'lorrainebartonseo@gmail.com', '610639274', 'Hi,\r\n\r\nI\'ve just been looking at maz09.com.\r\n\r\nYour content is solid, but the site’s Domain Authority (DA) could be higher to help you rank for competitive keywords.\r\n\r\nWe run a manual backlink service designed specifically to safe-boost your site\'s authority and search position.\r\n\r\nLet me know if you\'d like me to send over the pricing and package details.\r\n\r\nKind Regards,\r\nLorraine', '2025-12-16 12:14:02', '2025-12-16 12:14:02'),
(28, 'HRH Bah Mbi', 'mbimartin2@gmail.com', '81312625127', 'Attention: Director \r\n \r\nWe are planning to purchase a bulk order of your products for a project in Cameroon. We would like to know if your company can supply and ship to Cameroon. If that is the case, please send us a reply with your product catalog and a price list. \r\n \r\nYou can reply to us at the following email address: mbahmbi3@aghem-fondom.com \r\n \r\nThank you! \r\nHRH Bah Mbi', '2025-12-19 18:06:24', '2025-12-19 18:06:24'),
(29, 'Joanna Riggs', 'joannariggs83@gmail.com', '318178468', 'Hi,\r\n\r\nI just visited maz09.com and wondered if you\'ve ever considered an impactful video to advertise your business? Our videos can generate impressive results on both your website and across social media.\r\n\r\nOur videos cost just $195 (USD) for a 30 second video ($239 for 60 seconds) and include a full script, voice-over and video.\r\n\r\nI can show you some previous videos we\'ve done if you want me to send some over. Let me know if you\'re interested in seeing samples of our previous work.\r\n\r\nRegards,\r\nJoanna', '2025-12-19 22:42:18', '2025-12-19 22:42:18'),
(30, 'Mike Gerhardt Williams', 'info@strictlydigital.net', '88574157897', 'Hello, \r\n \r\nHaving some collection of links redirecting to maz09.com might bring 0 value or worse for your site. \r\n \r\nIt really isn’t important the total inbound links you have, what is key is the number of search terms those domains are optimized for. \r\n \r\nThat is the most important factor. \r\nNot the meaningless Domain Authority or ahrefs DR score. \r\nThat anyone can do these days. \r\nBUT the number of Google-ranked terms the sites that point to your site have. \r\nThat’s what really matters. \r\n \r\nGet these quality links point to your website and you will ROCK! \r\n \r\nWe are providing this powerful SEO package here: \r\nhttps://www.strictlydigital.net/product/semrush-backlinks/ \r\n \r\nNeed more details, or want to know more, chat with us here: \r\nhttps://www.strictlydigital.net/whatsapp-us/ \r\n \r\nSincerely, \r\nMike Gerhardt Williams\r\n \r\nstrictlydigital.net \r\nPhone/WhatsApp: +1 (877) 566-3738', '2025-12-22 19:07:27', '2025-12-22 19:07:27'),
(31, 'Mike Christopher Meyer', 'mike@monkeydigital.co', '89723233777', 'Hi there, \r\n \r\nI wanted to check in with something that could seriously improve your website’s traffic. We work with a trusted ad network that allows us to deliver authentic, country-targeted social ads traffic for just $10 per 10,000 visits. \r\n \r\nThis isn\'t bot traffic—it’s actual users, tailored to your chosen market and niche. \r\n \r\nWhat you get: \r\n \r\n10,000+ real visitors for just $10 \r\nGeo-targeted traffic for any country \r\nLarger traffic packages available based on your needs \r\nTrusted by SEO experts—we even use this for our SEO clients! \r\n \r\nInterested? Check out the details here: \r\nhttps://www.monkeydigital.co/product/country-targeted-traffic/ \r\n \r\nOr chat with us on WhatsApp: \r\nhttps://monkeydigital.co/whatsapp-us/ \r\n \r\nLet\'s get started today! \r\n \r\nBest, \r\nMike Christopher Meyer\r\n \r\nPhone/whatsapp: +1 (775) 314-7914', '2025-12-27 17:17:38', '2025-12-27 17:17:38'),
(32, 'Saffet Erdogan', 'ceylanturks41@gmail.com', '85786326324', 'Greetings, \r\n \r\nI am writing to present a brief biography about myself and to seek your business cooperation. \r\n \r\nI was born on 15 March 1968 in Turkey. I have lived a life defined by vision, resilience, and integrity. I am a devoted husband and a proud father of one son, and I embody the values of family, responsibility, and leadership in both my personal and professional journey. \r\n \r\nAs the Managing Director of a furniture manufacturing company and a towel and textile manufacturing company, I have built a reputation as a dynamic entrepreneur whose work combines creativity with discipline. My leadership style is marked by fairness, dedication, and a deep sense of responsibility toward my employees and business partners. I am admired for my ability to transform challenges into opportunities, guiding my businesses with wisdom and foresight. \r\n \r\nAs a Turkish Christian, I hold a strong belief in freedom of worship and advocate for respect, tolerance, and unity among people of different faiths. My spiritual values inspire me to live with compassion, humility, and a commitment to justice. I am known not only for my professional achievements but also for my moral strength and unwavering principles. \r\n \r\nMy personality reflects qualities that attract admiration: \r\n \r\n* Integrity and honesty in all dealings \r\n* Visionary leadership that inspires growth and innovation \r\n* Compassion and generosity, always mindful of the needs of others \r\n* Resilience and determination, never deterred by obstacles \r\n* Faith and humility, grounding success in values that transcend material wealth \r\n \r\nThrough my journey, I have become more than a successful businessman—a role model of responsibility, a man of faith, and a beacon of perseverance. My life story continues to inspire those around me, proving that true greatness lies not only in achievements but in the character and values that sustain them. \r\n \r\nI am currently experiencing issues with the Turkish government, as the Government of Turkey is planning to confiscate my assets. Therefore, I wish to invest my funds, totaling 85,000,000 euros, with you. \r\n \r\nFor further information, I would appreciate it if you could write to me with a brief biography about yourself as well. Please write to me directly at this email address, as I have this email application on my phone and can read emails quickly and give a prompt reply: *<>esaffet81@gmail.com ]   (mailto: esaffet81@gmail.com)*. \r\n \r\nMy regards, \r\n \r\nMr. Saffet Erdogan', '2026-01-04 04:23:14', '2026-01-04 04:23:14'),
(33, 'Mike Alain Lambert', 'mike@monkeydigital.co', '83983617397', 'Hi, \r\n \r\nSearch is changing faster than most businesses realize. \r\n \r\nMore buyers are now discovering products and services through AI-driven platforms — not only traditional search results. This is why we created the AI Rankings SEO Plan at Monkey Digital. \r\n \r\nIt’s designed to help websites become clear, trusted, and discoverable by AI systems that increasingly influence how people find and choose businesses. \r\n \r\nYou can view the plan here: \r\nhttps://www.monkeydigital.co/ai-rankings/ \r\n \r\nIf you’d like to see whether this approach makes sense for your site, feel free to reach out directly — even a quick question is fine. Whatsapp: https://wa.link/b87jor \r\n \r\n \r\n \r\nBest regards, \r\nMike Alain Lambert\r\n \r\nMonkey Digital \r\nmike@monkeydigital.co \r\nPhone/Whatsapp: +1 (775) 314-7914', '2026-01-04 21:34:25', '2026-01-04 21:34:25'),
(34, 'Mike Jules Garcia', 'info@professionalseocleanup.com', '86614186821', 'Hi, \r\nWhile reviewing maz09.com, we spotted toxic backlinks that could put your site at risk of a Google penalty. Especially that this Google SPAM update had a high impact in ranks. This is an easy and quick fix for you. Totally free of charge. No obligations. \r\n \r\nFix it now: \r\nhttps://www.professionalseocleanup.com/ \r\n \r\nNeed help or questions? Chat here: \r\nhttps://www.professionalseocleanup.com/whatsapp/ \r\n \r\nBest, \r\nMike Jules Garcia\r\n \r\n+1 (855) 221-7591 \r\ninfo@professionalseocleanup.com', '2026-01-10 10:33:38', '2026-01-10 10:33:38'),
(35, 'evinamma', 'zp0mi3rk@hotmail.com', '86159647127', 'Photos for my escort application are uploaded.   \r\nLet me know if the quality is good.   \r\nPreview: https://tinyurl.com/48esx32y', '2026-01-11 08:56:41', '2026-01-11 08:56:41'),
(36, 'evinamma', 'a6z2p1bz@hotmail.com', '85282678342', 'Photos for my escort application are uploaded.   \r\nLet me know if the quality is good.   \r\nPreview: https://tinyurl.com/23mbmc76', '2026-01-13 05:13:10', '2026-01-13 05:13:10'),
(37, 'Gemma Marshall', 'gemma.marshall112@gmail.com', '414667090', 'Hi,\r\n\r\nAre you looking to grow your Instagram audience (or perhaps launch a new page)?\r\n\r\nWe run a manual Instagram service that acts as your dedicated assistant. We can build your profile from scratch or grow your existing account by 300+ real followers a month.\r\n\r\nMind if I send over the details?\r\n\r\nKind Regards,\r\nGemma\r\n\r\nhttps://unsubscribe.social/unsubscribe.php?d=maz09.com', '2026-01-13 07:59:16', '2026-01-13 07:59:16'),
(38, 'evinamma', '277a08rw@hotmail.com', '89845651724', 'Photos for my escort application are uploaded.   \r\nLet me know if the quality is good.   \r\nPreview: https://tinyurl.com/2n7ax488', '2026-01-14 04:28:46', '2026-01-14 04:28:46'),
(39, 'sdfsdf', 'dsfsd@sdfsd.dsf', '23423423424', 'wdfsdf', '2026-01-14 16:23:54', '2026-01-14 16:23:54'),
(40, 'evinamma', 'd19s9hu9@gmail.com', '86152749865', 'Photos for my escort application are uploaded.   \r\nLet me know if the quality is good.   \r\nPreview: https://tinyurl.com/2udnuw3n', '2026-01-15 00:21:23', '2026-01-15 00:21:23'),
(41, 'evinamma', '7rvknncq@gmail.com', '89615732488', 'Photos for my escort application are uploaded.   \r\nLet me know if the quality is good.   \r\nPreview: https://tinyurl.com/35sm6vth', '2026-01-15 06:41:15', '2026-01-15 06:41:15'),
(42, 'Michael Williams', 'michaelswills2022@gmail.com', '88324956198', 'Greetings, Mr./Ms., \r\n \r\nI’m Michael Williams from an investment consultancy. We connect clients globally with low interest loans to help achieve your goals. Whether for personal, business or project funding, we collaborate with reputable investors to turn your proposals into reality. Share your business plan and executive summary with us at: michael.williams@lotusfinconsults.com to explore funding options. \r\n \r\nSincerely, Michael Williams \r\nSenior Financial Consultant \r\nhttp://www.lotusfinanceconsults.com/', '2026-01-15 22:46:03', '2026-01-15 22:46:03'),
(43, 'Mike Filip Schulz', 'info@digital-x-press.com', '87645576246', 'Hi, \r\nI understand that most website owners find it challenging understanding that organic ranking growth is a long-term game and a strategically planned monthly initiative. \r\n \r\nUnfortunately, very few businesses have the willingness to wait for the gradual yet significant benefits that can completely boost their search performance. \r\n \r\nWith regular search engine updates, a reliable, continuous SEO strategy including Answer Engine Optimization (AEO) is critical for securing a positive ROI. \r\n \r\nIf you agree this as the right approach, partner with us! \r\n \r\nExplore Our Monthly SEO Services https://www.digital-x-press.com/unbeatable-seo/ \r\n \r\nChat With Us on Instant Messaging https://www.digital-x-press.com/whatsapp-us/ \r\n \r\nWe offer exceptional outcomes for your resources, and you will enjoy choosing us as your SEO partner. \r\n \r\nBest regards, \r\nDigital X SEO Experts \r\nPhone/WhatsApp: +1 (844) 754-1148', '2026-01-19 03:01:52', '2026-01-19 03:01:52'),
(44, 'Maxim WebDesign', 'maxim.durham1@gmail.com', '2102102101', 'Hey,\r\n\r\nAI search (like ChatGPT) is starting to kill traditional Google search.\r\n\r\nMost small businesses are seeing their traffic and revenue take a hit because of it.\r\n\r\nAEO is the new version of SEO, and it’s a lot more affordable than you\'d think. I made a 2-minute video showing how it works and the pricing.\r\n\r\nWant me to send it over?\r\n\r\nThanks', '2026-01-22 06:11:14', '2026-01-22 06:11:14'),
(45, 'Mike Rodrigo Smit', 'mike@monkeydigital.co', '84853183425', 'Hi there, \r\n \r\nI wanted to reach out with something that could seriously improve your website’s reach. We work with a trusted ad network that allows us to deliver genuine, geo-targeted social ads traffic for just $10 per 10,000 visits. \r\n \r\nThis isn\'t junk clicks—it’s real visitors, tailored to your chosen market and niche. \r\n \r\nWhat you get: \r\n \r\n10,000+ high-quality visitors for just $10 \r\nLocalized traffic for multiple regions \r\nLarger traffic packages available based on your needs \r\nUsed by marketers—we even use this for our SEO clients! \r\n \r\nInterested? Check out the details here: \r\nhttps://www.monkeydigital.co/product/country-targeted-traffic/ \r\n \r\nOr ask any questions on WhatsApp: \r\nhttps://monkeydigital.co/whatsapp-us/ \r\n \r\nLooking forward to working with you! \r\n \r\nBest, \r\nMike Rodrigo Smit\r\n \r\nPhone/whatsapp: +1 (775) 314-7914', '2026-01-24 01:31:44', '2026-01-24 01:31:44'),
(46, 'Mike Matthias Johnson', 'info@strictlydigital.net', '82142944958', 'Greetings, \r\n \r\nHaving some collection of links linking to maz09.com may result in no value or harmful results for your business. \r\n \r\nIt really makes no difference the total inbound links you have, what matters is the amount of ranking terms those platforms rank for. \r\n \r\nThat is the most important thing. \r\nNot the overrated third-party metrics or Domain Rating. \r\nThese can be faked easily. \r\nBUT the volume of Google-ranked terms the websites that point to your site contain. \r\nThat’s it. \r\n \r\nMake sure these backlinks redirect to your site and you will ROCK! \r\n \r\nWe are offering this powerful offer here: \r\nhttps://www.strictlydigital.net/product/semrush-backlinks/ \r\n \r\nNeed more details, or want to know more, chat with us here: \r\nhttps://www.strictlydigital.net/whatsapp-us/ \r\n \r\nSincerely, \r\nMike Matthias Johnson\r\n \r\nstrictlydigital.net \r\nPhone/WhatsApp: +1 (877) 566-3738', '2026-01-25 23:34:52', '2026-01-25 23:34:52'),
(47, 'RobertImity', 'mariajesusmateo79@gmail.com', '88288492799', 'Through death, the family is not destroyed, it is transformed; a part of it passes into the unseen. We believe that death is an absence, when in fact it is a discreet presence. \r\nI am suffering from a serious illness that will lead to my certain death. \r\nI have €512,000 in my bank account, which I would like to donate. \r\nPlease contact me if you are interested. \r\n \r\nEmail: mariajesusgarciaa86@gmail.com', '2026-01-27 10:59:18', '2026-01-27 10:59:18'),
(48, 'Mike Manfred Karlsen', 'mike@monkeydigital.co', '81214854595', 'Hi, \r\n \r\nSearch is changing faster than most businesses realize. \r\n \r\nMore buyers are now discovering products and services through AI-driven platforms — not only traditional search results. This is why we created the AI Rankings SEO Plan at Monkey Digital. \r\n \r\nIt’s designed to help websites become clear, trusted, and discoverable by AI systems that increasingly influence how people find and choose businesses. \r\n \r\nYou can view the plan here: \r\nhttps://www.monkeydigital.co/ai-rankings/ \r\n \r\nIf you’d like to see whether this approach makes sense for your site, feel free to reach out directly — even a quick question is fine. Whatsapp: https://wa.link/b87jor \r\n \r\n \r\n \r\nBest regards, \r\nMike Manfred Karlsen\r\n \r\nMonkey Digital \r\nmike@monkeydigital.co \r\nPhone/Whatsapp: +1 (775) 314-7914', '2026-01-28 10:35:35', '2026-01-28 10:35:35');

-- --------------------------------------------------------

--
-- Structure de la table `conversations`
--

CREATE TABLE `conversations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `last_message` longtext NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `seen` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question` varchar(255) NOT NULL,
  `answer` longtext NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `home_reviews`
--

CREATE TABLE `home_reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `review_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `media`
--

CREATE TABLE `media` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `file_type` varchar(255) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `folder` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `media`
--

INSERT INTO `media` (`id`, `name`, `file_type`, `file_path`, `folder`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'null', 'image/png', 'uploads/null/1763340634_ChatGPT Image 14 nov. 2025, 10_09_20.png', NULL, NULL, '2025-11-17 00:50:35', '2025-11-17 00:50:35');

-- --------------------------------------------------------

--
-- Structure de la table `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `message` longtext NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `conversation_id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2024_04_14_131814_create_visitors_table', 1),
(6, '2024_09_22_210222_create_categories_table', 1),
(7, '2024_09_22_211839_create_products_table', 1),
(8, '2024_09_22_212706_create_reviews_table', 1),
(9, '2024_09_22_231940_add_category_id_to_categories_table', 1),
(10, '2024_09_24_085212_add_email_verification_code_to_users', 1),
(11, '2024_09_24_233948_create_home_reviews_table', 1),
(12, '2024_09_25_173926_create_faqs_table', 1),
(13, '2024_09_26_003424_create_notifications_table', 1),
(14, '2024_09_26_045620_add_slug_to_categories_table', 1),
(15, '2024_09_26_140710_create_carts_table', 1),
(16, '2024_09_26_143248_create_contacts_table', 1),
(17, '2024_09_27_023323_create_newsletters_table', 1),
(18, '2024_09_29_120052_create_sessions_table', 1),
(19, '2024_10_02_232002_create_orders_table', 1),
(20, '2024_10_02_232703_create_order_items_table', 1),
(21, '2024_10_06_013232_create_stores_table', 1),
(22, '2024_10_09_122502_add_about_to_stores_table', 1),
(23, '2024_10_09_232637_create_conversations_table', 1),
(24, '2024_10_09_233713_create_messages_table', 1),
(25, '2024_10_10_174743_add_disabled_at_to_users_table', 1),
(26, '2024_10_15_211621_create_product_sub_images_table', 1),
(27, '2024_10_18_015358_create_media_table', 1),
(28, '2024_12_03_201129_add_status_to_newsletters_table', 1),
(29, '2025_01_06_113949_add_currency_logo_icon_to_stores_table', 1),
(30, '2025_01_11_231543_add_remarks_to_orders_table', 1),
(31, '2025_01_12_221619_create_shipping_table', 1),
(32, '2025_01_15_232347_add_body_to_products_table', 1),
(33, '2025_01_16_113607_add_featured_products_to_products_table', 1),
(34, '2025_01_17_125914_create_sliders_table', 1),
(35, '2025_01_27_032146_create_sizes_and_colors_tables', 1),
(36, '2025_01_31_020725_update_order_items_on_product_delete', 1),
(37, '2025_01_31_210657_add_soft_deletes_to_orders_table', 1),
(38, '2025_02_04_225823_add_buy_from_product_page_to_products_table', 1),
(39, '2025_02_06_125047_create_settings_table', 1),
(40, '2025_02_09_112938_add_client_id_to_visitors_table', 1),
(41, '2025_02_11_001924_add_soft_deletes_to_faqs_table', 1),
(42, '2025_02_14_232751_create_pages_table', 1),
(43, '2025_02_17_040426_add_color_and_size_to_order_items_table', 1),
(44, '2025_07_08_005402_add_deleted_at_to_pages_table', 1),
(45, '2025_07_13_101218_add_soft_deletes_to_categories_table', 1);

-- --------------------------------------------------------

--
-- Structure de la table `newsletters`
--

CREATE TABLE `newsletters` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` enum('subscribed','unsubscribed') NOT NULL DEFAULT 'subscribed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `newsletters`
--

INSERT INTO `newsletters` (`id`, `email`, `created_at`, `updated_at`, `status`) VALUES
(1, 'bead1yltqb@yahoo.com', '2025-09-16 19:45:18', '2025-09-16 19:45:18', 'subscribed'),
(2, 'uxuboponeg02@gmail.com', '2025-09-20 17:23:36', '2025-09-20 17:23:36', 'subscribed'),
(3, 'zehusoxu459@gmail.com', '2025-09-22 19:05:35', '2025-09-22 19:05:35', 'subscribed'),
(4, 'kmcvxcv@c', '2025-11-17 00:58:35', '2025-11-17 00:58:35', 'subscribed'),
(5, 'store@dssd.ds', '2025-11-17 00:58:58', '2025-11-17 00:58:58', 'subscribed'),
(6, 'zxczxc@sd.ds', '2025-11-17 01:01:26', '2025-11-17 01:01:26', 'subscribed'),
(7, 't.ip.i.roy.am.e.co.7.0@gmail.com', '2026-01-07 02:40:12', '2026-01-07 02:40:12', 'subscribed'),
(8, 'elu.l.ewo.z.akuz.22@gmail.com', '2026-01-11 05:31:06', '2026-01-11 05:31:06', 'subscribed');

-- --------------------------------------------------------

--
-- Structure de la table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `phone` text NOT NULL,
  `city` text DEFAULT NULL,
  `address` longtext DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `remarks` longtext DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `order_status` enum('pending','shipped','confirmed','completed','returned','canceled','failed') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `orders`
--

INSERT INTO `orders` (`id`, `name`, `phone`, `city`, `address`, `amount`, `remarks`, `user_id`, `order_status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Roma Waelchi', '328-843-5162', NULL, '58184 Johathan Underpass', 500.00, NULL, NULL, 'pending', '2025-10-04 11:25:34', '2025-10-04 11:25:34', NULL),
(2, 'klknm lkj lk', '0690909090', NULL, 'knlnmlk', 500.00, NULL, NULL, 'pending', '2025-10-30 17:14:50', '2025-10-30 17:14:50', NULL),
(3, 'sdkmf;sldfm', '984843984398', NULL, 'kd;knd g', 500.00, NULL, NULL, 'pending', '2025-10-30 23:17:32', '2025-10-30 23:17:33', NULL),
(4, 'Hamza', '0690721742', NULL, 'Sidi bnour al3alya', 779.00, NULL, NULL, 'pending', '2025-11-15 19:00:47', '2025-11-15 19:00:48', NULL),
(5, 'Hello kitty', '0690721742', NULL, 'Sidi bnour al3alya', 130.00, NULL, NULL, 'canceled', '2025-11-15 19:06:41', '2025-11-17 23:36:32', NULL),
(6, 'ertertret', '345345345345', NULL, '3teryterteey', 1473.00, NULL, NULL, 'pending', '2025-11-16 14:42:32', '2025-11-16 14:42:32', NULL),
(7, 'Anouar', '739373638', NULL, 'Marrakech', 55.00, NULL, NULL, 'canceled', '2025-12-06 16:41:35', '2025-12-14 14:36:16', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `price` decimal(10,2) NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `color` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`color`)),
  `size` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`size`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `order_items`
--

INSERT INTO `order_items` (`id`, `quantity`, `price`, `order_id`, `product_id`, `created_at`, `updated_at`, `color`, `size`) VALUES
(1, 1, 500.00, 1, 1, '2025-10-04 11:25:34', '2025-10-04 11:25:34', NULL, '{\"id\":1,\"name\":\"1 \\u0644\\u062a\\u0631\"}'),
(2, 1, 500.00, 2, 1, '2025-10-30 17:14:50', '2025-10-30 17:14:50', NULL, '{\"id\":2,\"name\":\"1\\/2 \\u0644\\u062a\\u0631\"}'),
(3, 1, 500.00, 3, 1, '2025-10-30 23:17:32', '2025-10-30 23:17:32', NULL, '{\"id\":2,\"name\":\"1\\/2 \\u0644\\u062a\\u0631\"}'),
(4, 1, 500.00, 4, 1, '2025-11-15 19:00:48', '2025-11-15 19:00:48', NULL, NULL),
(5, 1, 99.00, 4, 8, '2025-11-15 19:00:48', '2025-11-15 19:00:48', NULL, NULL),
(6, 1, 85.00, 4, 11, '2025-11-15 19:00:48', '2025-11-15 19:00:48', NULL, NULL),
(7, 1, 95.00, 4, 10, '2025-11-15 19:00:48', '2025-11-15 19:00:48', NULL, NULL),
(8, 1, 55.00, 5, 7, '2025-11-15 19:06:41', '2025-11-15 19:06:41', NULL, NULL),
(9, 1, 75.00, 5, 9, '2025-11-15 19:06:41', '2025-11-15 19:06:41', NULL, NULL),
(10, 2, 1000.00, 6, 1, '2025-11-16 14:42:32', '2025-11-16 14:42:32', NULL, NULL),
(11, 5, 275.00, 6, 7, '2025-11-16 14:42:32', '2025-11-16 14:42:32', NULL, NULL),
(12, 2, 198.00, 6, 8, '2025-11-16 14:42:32', '2025-11-16 14:42:32', NULL, NULL),
(13, 1, 55.00, 7, 7, '2025-12-06 16:41:35', '2025-12-06 16:41:35', NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `pages`
--

CREATE TABLE `pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `is_static` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `pages`
--

INSERT INTO `pages` (`id`, `title`, `slug`, `content`, `is_static`, `deleted_at`) VALUES
(1, 'الأسئلة الشائعة', 'faqs', '<h1>الأسئلة الشائعة</h1><p>هنا يمكنك العثور على الأسئلة الأكثر شيوعًا...</p>', 1, NULL),
(2, 'سياسة الخصوصية', 'privacy-policy', '<h1>سياسة الخصوصية</h1><p>كيف نحمي بياناتك الشخصية...</p>', 1, NULL),
(3, 'سياسة الإرجاع', 'return-policy', '<h1>سياسة الإرجاع</h1><p>يمكنك إرجاع المنتج خلال 14 يومًا...</p>', 1, NULL),
(4, 'من نحن', 'about-us', '<h1>من نحن</h1><p>نحن متجر متخصص في...</p>', 1, NULL),
(5, 'طريقة الدفع', 'payment-methods', '<h1>طريقة الدفع</h1><p>نقبل جميع وسائل الدفع المتاحة...</p>', 1, NULL),
(6, 'دليل المستخدم', 'user-guide', '<h1>دليل المستخدم</h1><p>كيفية استخدام المتجر وشراء المنتجات...</p>', 1, NULL),
(7, 'التوصيل', 'shipping', '<h1><h1>التوصيل</p></p>', 1, NULL),
(8, 'hjghj', 'hjghj-29350', '<p>gj</p>', 0, '2025-09-14 11:15:21'),
(9, 'vxcv', 'vxcv-48599', '<p>xcv<br></p><p>,mcx v</p>', 0, '2025-11-17 01:07:35');

-- --------------------------------------------------------

--
-- Structure de la table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `body` longtext DEFAULT NULL,
  `slug` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `buy_from_product_page` tinyint(1) NOT NULL DEFAULT 0,
  `discount_price` decimal(10,2) DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `meta_keywords` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `featured` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `body`, `slug`, `price`, `buy_from_product_page`, `discount_price`, `category_id`, `thumbnail`, `meta_title`, `meta_description`, `meta_keywords`, `created_at`, `updated_at`, `deleted_at`, `featured`) VALUES
(1, 'زيت الأركان الطبيعي الأصلي المغربي', 'زيت الأركان المغربي يُعد من أثمن الزيوت الطبيعية في العالم، ويُستخرج من ثمار شجرة الأركان التي تنمو فقط في جنوب المغرب.\r\nيُستخدم هذا الزيت منذ قرون للعناية بالبشرة والشعر والأظافر، بفضل غناه بفيتامين E والأحماض الدهنية الأساسية.', '<div style=\"margin-top:20px;direction:rtl;font-family:\'Cairo\',sans-serif;color:#333;line-height:1.8;\">\r\n    <h3 style=\"font-size:18px;font-weight:700;margin-bottom:10px;\">تفاصيل المنتج</h3>\r\n\r\n    <ul style=\"list-style:disc;margin-right:20px;margin-bottom:15px;\">\r\n        <li><strong>المنشأ:</strong> المغرب</li>\r\n        <li><strong>المكونات:</strong> 100% زيت الأركان البكر المعصور على البارد</li>\r\n        <li><strong>الصلاحية:</strong> 24 شهرًا من تاريخ الفتح</li>\r\n        <li><strong>طريقة الحفظ:</strong> يُحفظ في مكان بارد وجاف بعيدًا عن أشعة الشمس</li>\r\n        <li><strong>النوع:</strong> طبيعي 100% وخالٍ من المواد الكيميائية</li>\r\n    </ul>\r\n\r\n    <h4 style=\"font-size:16px;font-weight:600;margin-bottom:8px;\">الفوائد:</h4>\r\n    <ul style=\"list-style:circle;margin-right:20px;margin-bottom:15px;\">\r\n        <li>يرطب البشرة بعمق ويمنحها نعومة ولمعانًا طبيعيًا</li>\r\n        <li>يساعد على تقوية الشعر ومنع التقصف والتساقط</li>\r\n        <li>يقلل من التجاعيد وعلامات الشيخوخة المبكرة</li>\r\n        <li>يعالج جفاف الجلد والتشققات</li>\r\n        <li>مناسب لجميع أنواع البشرة</li>\r\n    </ul>\r\n\r\n    <h4 style=\"font-size:16px;font-weight:600;margin-bottom:8px;\">طريقة الاستعمال:</h4>\r\n    <p style=\"margin:0 0 15px 0;\">\r\n        ضعي بضع قطرات من الزيت على البشرة أو الشعر ودلّكي بلطف حتى يتم الامتصاص الكامل.\r\n        يُستخدم يوميًا صباحًا ومساءً للحصول على أفضل النتائج.\r\n    </p>\r\n</div>', 'زيت-الأركان-الطبيعي-الأصلي-المغربي-46092', 550.00, 1, 500.00, 2, 'images/products/pzUTGnfYLpBjwpFu4Fx40ZOQmjUOItkfDzAPQQGJ.jpg', NULL, NULL, NULL, '2025-10-04 09:43:06', '2026-01-15 18:48:46', '2026-01-15 18:48:46', 1),
(7, 'صابون الأركان الطبيعي المغربي', 'صابون الأركان الطبيعي يغذي البشرة بعمق بفضل احتوائه على زيت الأركان الغني بفيتامين E.', '<div style=\"margin-top:20px;direction:rtl;font-family:\'Cairo\',sans-serif;color:#333;line-height:1.8;\"><h3 style=\"font-size:18px;font-weight:700;margin-bottom:10px;\">تفاصيل المنتج</h3><ul style=\"list-style:disc;margin-right:20px;margin-bottom:15px;\"><li><strong>المنشأ:</strong> المغرب</li><li><strong>المكونات:</strong> زيت الأركان الطبيعي + مكونات نباتية</li><li><strong>الصلاحية:</strong> 24 شهرًا</li><li><strong>طريقة الحفظ:</strong> يحفظ بعيدًا عن الحرارة</li><li><strong>النوع:</strong> عضوي</li></ul><h4 style=\"font-size:16px;font-weight:600;margin-bottom:8px;\">الفوائد:</h4><ul style=\"list-style:circle;margin-right:20px;margin-bottom:15px;\"><li>ينعم البشرة</li><li>يعالج التشققات</li><li>يمنح ترطيب طويل الأمد</li></ul></div>', 'صابون-الأركان-الطبيعي-المغربي', 65.00, 1, 55.00, 2, 'images/products/pzUTGnfYLpBjwpFu4Fx40ZOQmjUOItkfDzAPQQGJ.jpg', NULL, NULL, NULL, '2025-11-15 16:49:04', '2026-01-15 18:48:48', '2026-01-15 18:48:48', 1),
(8, 'ماسك الأركان المغربي للشعر', 'ماسك مغذي للشعر غني بزيت الأركان لتقوية الجذور وإعادة اللمعان.', '<div style=\"margin-top:20px;direction:rtl;font-family:\'Cairo\',sans-serif;color:#333;line-height:1.8;\"><h3 style=\"font-size:18px;font-weight:700;margin-bottom:10px;\">تفاصيل المنتج</h3><ul style=\"list-style:disc;margin-right:20px;margin-bottom:15px;\"><li><strong>المنشأ:</strong> المغرب</li><li><strong>المكونات:</strong> زيت الأركان + زيوت طبيعية</li><li><strong>الصلاحية:</strong> 18 شهرًا</li><li><strong>طريقة الاستعمال:</strong> يوضع 10 دقائق ثم يُشطف</li></ul></div>', 'ماسك-الأركان-المغربي-للشعر', 120.00, 1, 99.00, 2, 'images/products/pzUTGnfYLpBjwpFu4Fx40ZOQmjUOItkfDzAPQQGJ.jpg', NULL, NULL, NULL, '2025-11-15 16:49:04', '2026-01-15 18:48:47', '2026-01-15 18:48:47', 1),
(9, 'كريم الترطيب بزيت الأركان', 'كريم مرطب غني بزيت الأركان يرطب البشرة طوال اليوم ويمنع الجفاف.', '<div style=\"margin-top:20px;direction:rtl;font-family:\'Cairo\',sans-serif;color:#333;line-height:1.8;\"><h3 style=\"font-size:18px;font-weight:700;margin-bottom:10px;\">تفاصيل المنتج</h3></div>', 'كريم-الترطيب-بزيت-الأركان', 89.00, 1, 75.00, 2, 'images/products/pzUTGnfYLpBjwpFu4Fx40ZOQmjUOItkfDzAPQQGJ.jpg', NULL, NULL, NULL, '2025-11-15 16:49:04', '2026-01-15 18:48:51', '2026-01-15 18:48:51', 1),
(10, 'شامبو الأركان المغذي', 'شامبو طبيعي بزيت الأركان يعالج التقصف ويعطي لمعانًا قويًا للشعر.', '<div style=\"margin-top:20px;\"></div>', 'شامبو-الأركان-المغذي', 110.00, 1, 95.00, 2, 'images/products/pzUTGnfYLpBjwpFu4Fx40ZOQmjUOItkfDzAPQQGJ.jpg', NULL, NULL, NULL, '2025-11-15 16:49:04', '2026-01-15 18:48:50', '2026-01-15 18:48:50', 1),
(11, 'بلسم الأركان الأصلي', 'بلسم مرطب يساعد على فك تشابك الشعر وتنعيمه بفضل زيت الأركان.', '<div style=\"margin-top:20px;\"></div>', 'بلسم-الأركان-الأصلي', 95.00, 1, 85.00, 2, 'images/products/pzUTGnfYLpBjwpFu4Fx40ZOQmjUOItkfDzAPQQGJ.jpg', NULL, NULL, NULL, '2025-11-15 16:49:04', '2026-01-15 18:48:53', '2026-01-15 18:48:53', 1),
(12, 'سيروم الأركان لتنعيم الشعر', 'سيروم خفيف يعالج الهيشان ويمنح شعرك لمعانًا فوريًا.', '<div style=\"margin-top:20px;\"></div>', 'سيروم-الأركان-لتنعيم-الشعر', 140.00, 1, 120.00, 2, 'images/products/pzUTGnfYLpBjwpFu4Fx40ZOQmjUOItkfDzAPQQGJ.jpg', NULL, NULL, NULL, '2025-11-15 16:49:04', '2026-01-15 18:48:54', '2026-01-15 18:48:54', 1),
(13, 'زيت الأركان للطهي 100% طبيعي', 'زيت أركان صالح للأكل، غني بالأحماض الدهنية وله فوائد صحية كثيرة.', '<div style=\"margin-top:20px;\"></div>', 'زيت-الأركان-للطهي', 180.00, 1, 160.00, 2, 'images/products/pzUTGnfYLpBjwpFu4Fx40ZOQmjUOItkfDzAPQQGJ.jpg', NULL, NULL, NULL, '2025-11-15 16:49:04', '2026-01-15 18:48:56', '2026-01-15 18:48:56', 1),
(14, 'العسل الحر بالأركان', 'مزيج فاخر من العسل الحر بزيت الأركان يمنح فوائد غذائية ممتازة.', '<div style=\"margin-top:20px;\"></div>', 'العسل-الحر-بالأركان', 150.00, 1, 130.00, 2, 'images/products/pzUTGnfYLpBjwpFu4Fx40ZOQmjUOItkfDzAPQQGJ.jpg', NULL, NULL, NULL, '2025-11-15 16:49:04', '2026-01-15 18:48:57', '2026-01-15 18:48:57', 1),
(15, 'مقشر الجسم بزيت الأركان', 'مقشر طبيعي يزيل الخلايا الميتة ويمنح البشرة نعومة ولمعان.', '<div style=\"margin-top:20px;\"></div>', 'مقشر-الجسم-بزيت-الأركان', 75.00, 1, 60.00, 2, 'images/products/pzUTGnfYLpBjwpFu4Fx40ZOQmjUOItkfDzAPQQGJ.jpg', NULL, NULL, NULL, '2025-11-15 16:49:04', '2025-11-15 16:49:04', NULL, 1),
(16, 'عطر الأركان المغربي', 'عطر طبيعي مستوحى من روح المغرب، بنفحات دافئة ولمسة شرقية.', '<div style=\"margin-top:20px;\"></div>', 'عطر-الأركان-المغربي', 130.00, 1, 110.00, 2, 'images/products/pzUTGnfYLpBjwpFu4Fx40ZOQmjUOItkfDzAPQQGJ.jpg', NULL, NULL, NULL, '2025-11-15 16:49:04', '2025-11-15 16:49:04', NULL, 1);

-- --------------------------------------------------------

--
-- Structure de la table `product_colors`
--

CREATE TABLE `product_colors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `hex_code` varchar(255) DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `product_sizes`
--

CREATE TABLE `product_sizes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `product_sizes`
--

INSERT INTO `product_sizes` (`id`, `name`, `product_id`, `created_at`, `updated_at`) VALUES
(1, '1 لتر', 1, '2025-10-04 09:43:06', '2025-10-04 09:43:06'),
(2, '1/2 لتر', 1, '2025-10-04 09:43:07', '2025-10-04 09:43:07'),
(3, '250 مليلتر', 1, '2025-10-04 09:43:07', '2025-10-04 09:43:07');

-- --------------------------------------------------------

--
-- Structure de la table `product_sub_images`
--

CREATE TABLE `product_sub_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `comment` text DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `reviews`
--

INSERT INTO `reviews` (`id`, `name`, `email`, `user_id`, `product_id`, `rating`, `comment`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'sdfsdf', 'sdsdf@sfsdf.dfdgf', NULL, 1, 5, 'perfect product', NULL, '2025-11-03 21:12:15', '2025-11-03 21:12:15'),
(2, 'cjfjv', 'hamz@jfdjfd.com', NULL, 1, 5, 'ewuoyrweer', NULL, '2025-11-04 08:58:14', '2025-11-04 08:58:14'),
(3, 'sdfsdf', 'fsdf@sdfsd.sdf', NULL, 1, 5, NULL, NULL, '2025-11-04 09:05:45', '2025-11-04 09:05:45');

-- --------------------------------------------------------

--
-- Structure de la table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('3J8XSk6hd6p98fDbj5ZicCsTh5xmIcYLUQ6Qk01x', NULL, '136.112.189.209', 'Mozilla/5.0 (compatible; CMS-Checker/1.0; +https://example.com)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUGluTjA1TUtVc3FPaG94UkQyV0NCQ1hxb2pFcGpnSFVFOEZOOUFDRyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vbWF6MDkub3VnampvdS5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1770994415),
('cDG78G1cs6Vthmh8PiflGnbndq4sG4XYqrBYMroV', NULL, '2a02:4780:27:c0de::3cc', 'Go-http-client/2.0', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibG5XYzdoWlVkeXhVeWFCdUhvT3FYbjY2bkdFcE1uaXFsUTV1YUppbiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1771031802),
('Ch0leeTHX1PbT7f6fr00jgmxftvFSt3VmOzDxcB5', NULL, '178.128.171.243', 'Mozilla/5.0 (X11; Linux x86_64; rv:142.0) Gecko/20100101 Firefox/142.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUW0xZ1pZZzlSUEx0ZGRoRnkxaEEwT0FxMGNKaFI5RVdQMmFqdHdVcSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vbWF6MDkub3VnampvdS5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1770945215),
('eZwnrbcmN2vZyQd8XdTfKiHnoHrBMN6pi7ChbDy7', NULL, '2a02:4780:27:c0de::3cc', 'Go-http-client/2.0', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiSEJOeDBZbnVGMFgyaUVscGR3amhJaFJSN0JtaFNLT3FZa1VTNFZIYiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1770958380),
('TDcqM3GdMicFLcQc5RitY7nQV7P0kefUp7WITfZ3', NULL, '34.143.199.140', 'Mozilla/5.0 (X11; Linux x86_64) Firefox/117.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHdxTlNaVUZEeWdNSmpBMkdYRXZBWDR5cFpvRUk5RnJRWlVyYW53eSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vbWF6MDkub3VnampvdS5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1770963639),
('xUGPC1VPaFeYJhanU8Xw94mSKBNim13m5s6E2yty', NULL, '133.242.174.119', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQlRjV1BubEtKWnNDZmgzdlpzWHh3dXluMURNMzVwU2F3TTFGSHRqWiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vbWF6MDkub3VnampvdS5jb20iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1770949609);

-- --------------------------------------------------------

--
-- Structure de la table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` text NOT NULL,
  `location` varchar(255) NOT NULL DEFAULT 'head',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `shippings`
--

CREATE TABLE `shippings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `price` decimal(8,2) NOT NULL DEFAULT 0.00,
  `estimated_delivery_days` int(11) NOT NULL DEFAULT 2,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `shippings`
--

INSERT INTO `shippings` (`id`, `price`, `estimated_delivery_days`, `created_at`, `updated_at`) VALUES
(1, 0.00, 2, '2025-08-10 10:50:36', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `sliders`
--

CREATE TABLE `sliders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `background` varchar(255) DEFAULT NULL,
  `background_sm` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `button1_text` varchar(255) DEFAULT NULL,
  `button1_link` varchar(255) DEFAULT NULL,
  `button2_text` varchar(255) DEFAULT NULL,
  `button2_link` varchar(255) DEFAULT NULL,
  `location` enum('home','products','category_item') NOT NULL DEFAULT 'home',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sliders`
--

INSERT INTO `sliders` (`id`, `background`, `background_sm`, `title`, `subtitle`, `button1_text`, `button1_link`, `button2_text`, `button2_link`, `location`, `created_at`, `updated_at`) VALUES
(1, '/assets/images/hero_1.png', NULL, 'علاج طبيعي للبشرة والصحة', 'اكتشف مجموعتنا الواسعة من الأعشاب الطبيعية المغربية الأصيلة والمنتجات العضوية للعناية بالبشرة والصحة العامة', 'تسوق الآن', 'http://127.0.0.1:8000/', NULL, NULL, 'home', '2025-10-01 23:23:12', '2025-10-01 23:23:12'),
(2, '/storage/images/categories/IMoerKkDS9IZHUC3XBVGZqc9IP2JUkWGKN9Pj7Y5.jpg', NULL, 'التزامنا بالجودة والطبيعة', 'نحن ملتزمون بتقديم أفضل المنتجات الطبيعية المغربية الأصيلة. جميع منتجاتنا مصنوعة من أعشاب طبيعية 100% ومعتمدة عضوياً لضمان أعلى جودة لعملائنا الكرام.', 'اقرأ المزيد', 'http://127.0.0.1:8000/', NULL, NULL, 'home', '2025-10-01 23:30:48', '2025-10-01 23:30:48');

-- --------------------------------------------------------

--
-- Structure de la table `stores`
--

CREATE TABLE `stores` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `abr_currency` varchar(255) DEFAULT NULL,
  `currency` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `whatsapp` varchar(255) DEFAULT NULL,
  `facebook` varchar(255) DEFAULT NULL,
  `twitter` varchar(255) DEFAULT NULL,
  `instagram` varchar(255) DEFAULT NULL,
  `tiktok` varchar(255) DEFAULT NULL,
  `linkedin` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `about` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `stores`
--

INSERT INTO `stores` (`id`, `name`, `phone`, `email`, `logo`, `icon`, `abr_currency`, `currency`, `address`, `whatsapp`, `facebook`, `twitter`, `instagram`, `tiktok`, `linkedin`, `created_at`, `updated_at`, `about`) VALUES
(1, 'Herboristerie El Baraka', '+212704876134', 'herboristerie-el-baraka@gmail.com', 'logos/xGBg7vCryl1Z3cMLCjBpPIGgVtXGbFYtKXUa5rJh.png', 'icons/bIEyaCY25VXFiUl1n4Ofx2gsMGjYUTikQDbflPtQ.png', 'د.م', 'درهم', '41 Bd Anfa Casablanca', '+212704876134', 'https://www.facebook.com/Brightupconsulting/', NULL, 'https://www.instagram.com/brightup_consulting/', 'https://www.tiktok.com/@dijahdijaharr', 'https://www.linkedin.com/company/bright-up-consulting/', NULL, '2025-11-17 00:53:41', 'Votre partenaire entrepreneurial au Maroc pour un accompagnement 360° vers la réussite.نحن ملتزمون بتقديم أفضل المنتجات الطبيعية المغربية الأصيلة. جميع منتجاتنا مصنوعة من أعشاب طبيعية 100% ومعتمدة عضوياً لضمان أعلى جودة لعملائنا الكرام.');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `profile_image` text DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `gender` text DEFAULT NULL,
  `birth_day` text DEFAULT NULL,
  `role` enum('admin','user','seller') NOT NULL DEFAULT 'user',
  `phone` varchar(255) DEFAULT NULL,
  `phone_verified_at` timestamp NULL DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `disabled_at` timestamp NULL DEFAULT NULL,
  `password` longtext NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `verification_code` varchar(255) DEFAULT NULL,
  `email_verification_code_created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `profile_image`, `country`, `gender`, `birth_day`, `role`, `phone`, `phone_verified_at`, `email_verified_at`, `disabled_at`, `password`, `remember_token`, `created_at`, `updated_at`, `verification_code`, `email_verification_code_created_at`) VALUES
(1, 'hamza', 'ougjjou', 'admin@maz09.com', NULL, NULL, NULL, NULL, 'admin', NULL, NULL, NULL, NULL, '$2y$12$XTkK4rzzz0J0VYsPRHqgJe8MBOpCit4ANBgnry27Rr1jPckoQ9N2e', NULL, '2025-08-10 09:48:46', '2025-11-17 08:51:36', NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `visitors`
--

CREATE TABLE `visitors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ip_address` varchar(255) NOT NULL,
  `visited_url` varchar(255) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `client_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `visitors`
--

INSERT INTO `visitors` (`id`, `ip_address`, `visited_url`, `user_agent`, `country`, `city`, `created_at`, `updated_at`, `client_id`) VALUES
(1, '127.0.0.1', '/index.html', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-10 12:41:35', '2025-08-10 12:41:35', 83297620),
(2, '127.0.0.1', '/products.html', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-10 12:44:58', '2025-08-10 12:44:58', 83297620),
(3, '127.0.0.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-11 22:23:23', '2025-08-11 22:23:23', 83297620),
(4, '192.168.100.81', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-11 22:39:02', '2025-08-11 22:39:02', 57747773),
(5, '192.168.100.81', '/services.html', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:04:20', '2025-08-12 00:04:20', 57747773),
(6, '192.168.100.81', '/services.html', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-12 00:04:39', '2025-08-12 00:04:39', 98817630),
(7, '192.168.100.81', '/index.html', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:13:51', '2025-08-12 00:13:51', 54044852),
(8, '192.168.100.81', '/apropos.html', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:13:54', '2025-08-12 00:13:54', 54044852),
(9, '192.168.100.81', '/index.html', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:13:58', '2025-08-12 00:13:58', 54044852),
(10, '192.168.100.81', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:14:53', '2025-08-12 00:14:53', 57747773),
(11, '192.168.100.81', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:15:15', '2025-08-12 00:15:15', 57747773),
(12, '192.168.100.81', '/contact.html', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:15:29', '2025-08-12 00:15:29', 57747773),
(13, '192.168.100.81', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:15:34', '2025-08-12 00:15:34', 57747773),
(14, '192.168.100.81', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:15:56', '2025-08-12 00:15:56', 57747773),
(15, '192.168.100.81', '/services.html', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:16:18', '2025-08-12 00:16:18', 57747773),
(16, '192.168.100.81', '/services.html', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:17:25', '2025-08-12 00:17:25', 57747773),
(17, '192.168.100.81', '/apropos', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:17:28', '2025-08-12 00:17:28', 57747773),
(18, '192.168.100.81', '/index', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:17:31', '2025-08-12 00:17:31', 57747773),
(19, '192.168.100.81', '/index', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:17:35', '2025-08-12 00:17:35', 57747773),
(20, '192.168.100.81', '/index', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:17:48', '2025-08-12 00:17:48', 57747773),
(21, '192.168.100.81', '/home', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:17:51', '2025-08-12 00:17:51', 57747773),
(22, '192.168.100.81', '/home', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:17:58', '2025-08-12 00:17:58', 57747773),
(23, '192.168.100.81', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:18:03', '2025-08-12 00:18:03', 57747773),
(24, '192.168.100.81', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:18:09', '2025-08-12 00:18:09', 57747773),
(25, '192.168.100.81', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:19:31', '2025-08-12 00:19:31', 54044852),
(26, '192.168.100.81', '/packs', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:21:09', '2025-08-12 00:21:09', 54044852),
(27, '192.168.100.81', '/packs', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:25:22', '2025-08-12 00:25:22', 54044852),
(28, '192.168.100.81', '/packs', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:25:48', '2025-08-12 00:25:48', 57747773),
(29, '192.168.100.81', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:26:30', '2025-08-12 00:26:30', 54044852),
(30, '192.168.100.81', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:26:35', '2025-08-12 00:26:35', 54044852),
(31, '192.168.100.81', '/apropos', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:26:41', '2025-08-12 00:26:41', 54044852),
(32, '192.168.100.81', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:26:46', '2025-08-12 00:26:46', 54044852),
(33, '192.168.100.81', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:26:50', '2025-08-12 00:26:50', 54044852),
(34, '192.168.100.81', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:28:10', '2025-08-12 00:28:10', 54044852),
(35, '192.168.100.81', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:29:43', '2025-08-12 00:29:43', 54044852),
(36, '192.168.100.81', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:30:25', '2025-08-12 00:30:25', 54044852),
(37, '192.168.100.81', '/packs', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:30:36', '2025-08-12 00:30:36', 54044852),
(38, '192.168.100.81', '/packs', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:31:56', '2025-08-12 00:31:56', 54044852),
(39, '192.168.100.81', '/packs', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:32:19', '2025-08-12 00:32:19', 54044852),
(40, '192.168.100.81', '/apropos', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:32:26', '2025-08-12 00:32:26', 54044852),
(41, '192.168.100.81', '/apropos', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:32:51', '2025-08-12 00:32:51', 54044852),
(42, '192.168.100.81', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:32:54', '2025-08-12 00:32:54', 54044852),
(43, '192.168.100.81', '/packs', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:34:12', '2025-08-12 00:34:12', 57747773),
(44, '192.168.100.81', '/packs', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', NULL, NULL, '2025-08-12 00:35:07', '2025-08-12 00:35:07', 57747773),
(45, '192.168.100.81', '/services.html', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-12 00:37:13', '2025-08-12 00:37:13', 98817630),
(46, '192.168.100.81', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:38:33', '2025-08-12 00:38:33', 54044852),
(47, '192.168.100.81', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:40:35', '2025-08-12 00:40:35', 54044852),
(48, '192.168.100.81', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:40:49', '2025-08-12 00:40:49', 54044852),
(49, '192.168.100.81', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:41:35', '2025-08-12 00:41:35', 54044852),
(50, '192.168.100.81', '/packs', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:41:45', '2025-08-12 00:41:45', 54044852),
(51, '192.168.100.81', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:41:49', '2025-08-12 00:41:49', 54044852),
(52, '192.168.100.81', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:41:55', '2025-08-12 00:41:55', 54044852),
(53, '192.168.100.81', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:41:59', '2025-08-12 00:41:59', 54044852),
(54, '192.168.100.81', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:42:57', '2025-08-12 00:42:57', 54044852),
(55, '192.168.100.81', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:43:42', '2025-08-12 00:43:42', 54044852),
(56, '192.168.100.81', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:43:58', '2025-08-12 00:43:58', 54044852),
(57, '192.168.100.81', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:44:09', '2025-08-12 00:44:09', 54044852),
(58, '192.168.100.81', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:45:45', '2025-08-12 00:45:45', 54044852),
(59, '192.168.100.81', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:45:55', '2025-08-12 00:45:55', 54044852),
(60, '192.168.100.81', '/packs', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:46:08', '2025-08-12 00:46:08', 54044852),
(61, '192.168.100.81', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', NULL, NULL, '2025-08-12 00:46:12', '2025-08-12 00:46:12', 54044852),
(62, '41.251.167.110', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 00:47:43', '2025-08-12 00:47:43', 19133225),
(63, '41.251.167.110', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 00:48:39', '2025-08-12 00:48:39', 56558292),
(64, '192.168.100.81', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-12 00:48:42', '2025-08-12 00:48:42', 98817630),
(65, '41.251.167.110', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 00:49:04', '2025-08-12 00:49:04', 56558292),
(66, '41.251.167.110', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 00:49:26', '2025-08-12 00:49:26', 19133225),
(67, '41.251.167.110', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 00:49:34', '2025-08-12 00:49:34', 56558292),
(68, '41.251.167.110', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 00:49:50', '2025-08-12 00:49:50', 19133225),
(69, '41.251.167.110', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 00:50:42', '2025-08-12 00:50:42', 56558292),
(70, '41.251.167.110', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 00:50:56', '2025-08-12 00:50:56', 56558292),
(71, '41.251.167.110', '/', 'Mozilla/5.0 (Linux; Android 11; moto g power (2022)) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 00:51:27', '2025-08-12 00:51:27', 56558292),
(72, '41.251.167.110', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 00:51:38', '2025-08-12 00:51:38', 56558292),
(73, '41.251.167.110', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 00:51:45', '2025-08-12 00:51:45', 19133225),
(74, '105.74.64.70', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 00:59:39', '2025-08-12 00:59:39', 28183308),
(75, '105.74.64.70', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 01:00:23', '2025-08-12 01:00:23', 28183308),
(76, '105.74.64.70', '/about', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 01:00:48', '2025-08-12 01:00:48', 28183308),
(77, '41.251.167.110', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 01:05:10', '2025-08-12 01:05:10', 19133225),
(78, '41.251.167.110', '/services', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 01:05:36', '2025-08-12 01:05:36', 19133225),
(79, '41.251.167.110', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 01:05:39', '2025-08-12 01:05:39', 19133225),
(80, '66.249.93.139', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36 (compatible; Google-Read-Aloud; +https://support.google.com/webmasters/answer/1061943)', 'United States', 'Mountain View', '2025-08-12 01:05:40', '2025-08-12 01:05:40', 75460100),
(81, '105.74.64.70', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 01:10:09', '2025-08-12 01:10:09', 28183308),
(82, '105.74.64.70', '/about', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 01:10:09', '2025-08-12 01:10:09', 28183308),
(83, '105.74.64.70', '/services', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 01:11:15', '2025-08-12 01:11:15', 28183308),
(84, '105.74.64.70', '/about', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 01:12:21', '2025-08-12 01:12:21', 28183308),
(85, '105.74.64.70', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 01:42:33', '2025-08-12 01:42:33', 69698824),
(86, '105.74.64.70', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 01:47:42', '2025-08-12 01:47:42', 69698824),
(87, '105.74.64.70', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 01:48:27', '2025-08-12 01:48:27', 69698824),
(88, '105.74.64.70', '/packs', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 01:48:40', '2025-08-12 01:48:40', 69698824),
(89, '105.74.64.70', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 01:49:47', '2025-08-12 01:49:47', 69698824),
(90, '105.74.64.70', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 01:50:11', '2025-08-12 01:50:11', 69698824),
(91, '2001:ac8:25:3d::2e', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'France', 'Bellegarde', '2025-08-12 03:27:31', '2025-08-12 03:27:31', 79423172),
(92, '102.99.78.182', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 05:04:47', '2025-08-12 05:04:47', 25425186),
(93, '197.230.59.4', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/137.0.0.0 Mobile Safari/537.36 OPR/90.0.0.0', 'Morocco', 'Casablanca', '2025-08-12 05:04:51', '2025-08-12 05:04:51', 28487822),
(94, '102.99.78.182', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 05:14:58', '2025-08-12 05:14:58', 25425186),
(95, '105.74.64.70', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-12 08:42:19', '2025-08-12 08:42:19', 66088973),
(96, '205.169.39.28', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/117.0.5938.132 Safari/537.36', 'United States', 'Dallas', '2025-08-12 10:12:43', '2025-08-12 10:12:43', 50659368),
(97, '34.118.118.40', '/', 'Mozilla/5.0 (iPhone13,2; U; CPU iPhone OS 14_0 like Mac OS X) AppleWebKit/602.1.50 (KHTML, like Gecko) Version/10.0 Mobile/15E148 Safari/602.1', 'Poland', 'Warsaw', '2025-08-12 10:13:27', '2025-08-12 10:13:27', 31002447),
(98, '205.169.39.14', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/117.0.5938.132 Safari/537.36', 'United States', 'Dallas', '2025-08-12 13:50:16', '2025-08-12 13:50:16', 98396557),
(99, '102.96.78.143', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Benslimane', '2025-08-12 16:16:45', '2025-08-12 16:16:45', 19133225),
(100, '102.96.78.143', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Benslimane', '2025-08-12 16:55:24', '2025-08-12 16:55:24', 19133225),
(101, '102.96.78.143', '/about', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Benslimane', '2025-08-12 16:55:41', '2025-08-12 16:55:41', 19133225),
(102, '102.96.78.143', '/packs', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Benslimane', '2025-08-12 16:55:44', '2025-08-12 16:55:44', 19133225),
(103, '74.125.210.107', '/packs', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36 (compatible; Google-Read-Aloud; +https://support.google.com/webmasters/answer/1061943)', 'United States', 'Mountain View', '2025-08-12 16:55:46', '2025-08-12 16:55:46', 75252913),
(104, '102.96.78.143', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Benslimane', '2025-08-12 16:55:48', '2025-08-12 16:55:48', 19133225),
(105, '102.96.78.143', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Benslimane', '2025-08-12 16:55:53', '2025-08-12 16:55:53', 19133225),
(106, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 18:51:49', '2025-08-12 18:51:49', 19133225),
(107, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 18:52:01', '2025-08-12 18:52:01', 19133225),
(108, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 18:59:53', '2025-08-12 18:59:53', 19133225),
(109, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 18:59:55', '2025-08-12 18:59:55', 19133225),
(110, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:01:27', '2025-08-12 19:01:27', 19133225),
(111, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:01:29', '2025-08-12 19:01:29', 19133225),
(112, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:01:31', '2025-08-12 19:01:31', 19133225),
(113, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:01:32', '2025-08-12 19:01:32', 19133225),
(114, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:01:33', '2025-08-12 19:01:33', 19133225),
(115, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:01:54', '2025-08-12 19:01:54', 19133225),
(116, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:01:55', '2025-08-12 19:01:55', 19133225),
(117, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:02:39', '2025-08-12 19:02:39', 19133225),
(118, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:02:41', '2025-08-12 19:02:41', 19133225),
(119, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:02:47', '2025-08-12 19:02:47', 19133225),
(120, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:04:42', '2025-08-12 19:04:42', 19133225),
(121, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:04:43', '2025-08-12 19:04:43', 19133225),
(122, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:05:12', '2025-08-12 19:05:12', 19133225),
(123, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:05:14', '2025-08-12 19:05:14', 19133225),
(124, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:05:36', '2025-08-12 19:05:36', 19133225),
(125, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:05:37', '2025-08-12 19:05:37', 19133225),
(126, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:05:49', '2025-08-12 19:05:49', 19133225),
(127, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:05:50', '2025-08-12 19:05:50', 19133225),
(128, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:05:51', '2025-08-12 19:05:51', 19133225),
(129, '105.154.40.134', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:08:26', '2025-08-12 19:08:26', 19133225),
(130, '197.230.59.4', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:08:47', '2025-08-12 19:08:47', 10897632),
(131, '81.192.13.166', '/', 'Mozilla/5.0 (Linux; Android 11; Pixel 5) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/99.0.4812.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:09:17', '2025-08-12 19:09:17', 25202688),
(132, '105.154.40.134', '/services', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:20:27', '2025-08-12 19:20:27', 19133225),
(133, '105.154.40.134', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:20:29', '2025-08-12 19:20:29', 19133225),
(134, '105.154.40.134', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:20:35', '2025-08-12 19:20:35', 19133225),
(135, '105.154.40.134', '/about', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:20:40', '2025-08-12 19:20:40', 19133225),
(136, '105.154.40.134', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:20:49', '2025-08-12 19:20:49', 19133225),
(137, '105.190.161.232', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:24:26', '2025-08-12 19:24:26', 28183308),
(138, '105.154.40.134', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:24:57', '2025-08-12 19:24:57', 19133225),
(139, '105.190.161.232', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 19:25:28', '2025-08-12 19:25:28', 28183308),
(140, '105.190.164.55', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 20:25:08', '2025-08-12 20:25:08', 28183308),
(141, '102.99.40.112', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 21:12:20', '2025-08-12 21:12:20', 91872672),
(142, '105.155.238.14', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_6 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Mobile/15E148 Safari/604.1', 'Morocco', 'Casablanca', '2025-08-12 21:18:55', '2025-08-12 21:18:55', 86605091),
(143, '105.155.238.14', '/services', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_6 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Mobile/15E148 Safari/604.1', 'Morocco', 'Casablanca', '2025-08-12 21:19:01', '2025-08-12 21:19:01', 86605091),
(144, '196.115.125.54', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'Morocco', 'Casablanca', '2025-08-12 21:53:08', '2025-08-12 21:53:08', 95757099),
(145, '196.115.125.54', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36 Edg/139.0.0.0', 'Morocco', 'Casablanca', '2025-08-12 21:53:40', '2025-08-12 21:53:40', 95757099),
(146, '102.99.40.112', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-12 22:43:09', '2025-08-12 22:43:09', 91872672),
(147, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-12 23:47:32', '2025-08-12 23:47:32', 85423342),
(148, '192.168.137.1', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-12 23:47:49', '2025-08-12 23:47:49', 85423342),
(149, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-12 23:57:22', '2025-08-12 23:57:22', 85423342),
(150, '192.168.137.1', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-12 23:57:48', '2025-08-12 23:57:48', 85423342),
(151, '192.168.137.1', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-12 23:57:59', '2025-08-12 23:57:59', 85423342),
(152, '192.168.137.1', '/packs', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-12 23:58:11', '2025-08-12 23:58:11', 85423342),
(153, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-12 23:58:20', '2025-08-12 23:58:20', 85423342),
(154, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:02:39', '2025-08-13 00:02:39', 85423342),
(155, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:04:07', '2025-08-13 00:04:07', 85423342),
(156, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:14:02', '2025-08-13 00:14:02', 85423342),
(157, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:18:22', '2025-08-13 00:18:22', 85423342),
(158, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:30:25', '2025-08-13 00:30:25', 85423342),
(159, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:30:42', '2025-08-13 00:30:42', 85423342),
(160, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:41:48', '2025-08-13 00:41:48', 85423342),
(161, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:49:55', '2025-08-13 00:49:55', 85423342),
(162, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:50:03', '2025-08-13 00:50:03', 85423342),
(163, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:50:11', '2025-08-13 00:50:11', 85423342),
(164, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:50:42', '2025-08-13 00:50:42', 85423342),
(165, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:58:21', '2025-08-13 00:58:21', 85423342),
(166, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:58:37', '2025-08-13 00:58:37', 85423342),
(167, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 00:59:37', '2025-08-13 00:59:37', 85423342),
(168, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:00:34', '2025-08-13 01:00:34', 85423342),
(169, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:00:59', '2025-08-13 01:00:59', 85423342),
(170, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:13:51', '2025-08-13 01:13:51', 85423342),
(171, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:14:52', '2025-08-13 01:14:52', 85423342),
(172, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:15:56', '2025-08-13 01:15:56', 85423342),
(173, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:17:08', '2025-08-13 01:17:08', 85423342),
(174, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:17:35', '2025-08-13 01:17:35', 85423342),
(175, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:17:50', '2025-08-13 01:17:50', 85423342),
(176, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:18:11', '2025-08-13 01:18:11', 85423342),
(177, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:18:15', '2025-08-13 01:18:15', 85423342),
(178, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:26:11', '2025-08-13 01:26:11', 85423342),
(179, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:28:43', '2025-08-13 01:28:43', 85423342),
(180, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:30:11', '2025-08-13 01:30:11', 85423342),
(181, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:37:58', '2025-08-13 01:37:58', 85423342),
(182, '105.159.200.103', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:39:58', '2025-08-13 01:39:58', 56558292),
(183, '105.159.200.103', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:40:32', '2025-08-13 01:40:32', 56558292),
(184, '105.159.200.103', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:40:42', '2025-08-13 01:40:42', 56558292),
(185, '105.159.200.103', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:41:03', '2025-08-13 01:41:03', 56558292),
(186, '105.159.200.103', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:41:06', '2025-08-13 01:41:06', 56558292),
(187, '105.159.200.103', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:41:09', '2025-08-13 01:41:09', 56558292),
(188, '192.168.137.1', '/packs', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:41:59', '2025-08-13 01:41:59', 85423342),
(189, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:42:37', '2025-08-13 01:42:37', 85423342),
(190, '105.159.200.103', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:42:39', '2025-08-13 01:42:39', 56558292),
(191, '105.159.200.103', '/packs', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:42:40', '2025-08-13 01:42:40', 56558292),
(192, '105.159.200.103', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:42:43', '2025-08-13 01:42:43', 56558292),
(193, '105.159.200.103', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:42:51', '2025-08-13 01:42:51', 56558292),
(194, '105.159.200.103', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:43:01', '2025-08-13 01:43:01', 56558292),
(195, '105.159.200.103', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:43:25', '2025-08-13 01:43:25', 56558292),
(196, '105.159.200.103', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:43:35', '2025-08-13 01:43:35', 56558292),
(197, '105.159.200.103', '/', 'Mozilla/5.0 (Linux; Android 11; moto g power (2022)) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:43:51', '2025-08-13 01:43:51', 56558292),
(198, '105.159.200.103', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:44:02', '2025-08-13 01:44:02', 56558292),
(199, '105.159.200.103', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:44:17', '2025-08-13 01:44:17', 56558292),
(200, '105.159.200.103', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:44:29', '2025-08-13 01:44:29', 56558292),
(201, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 01:45:21', '2025-08-13 01:45:21', 85423342),
(202, '105.159.200.103', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:49:05', '2025-08-13 01:49:05', 19133225),
(203, '105.159.200.103', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:49:45', '2025-08-13 01:49:45', 19133225),
(204, '105.159.200.103', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 01:49:49', '2025-08-13 01:49:49', 19133225),
(205, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 08:55:53', '2025-08-13 08:55:53', 85423342),
(206, '105.159.200.219', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 08:57:38', '2025-08-13 08:57:38', 56558292),
(207, '105.159.200.219', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 08:59:23', '2025-08-13 08:59:23', 56558292),
(208, '105.159.200.219', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 08:59:27', '2025-08-13 08:59:27', 56558292),
(209, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 08:59:38', '2025-08-13 08:59:38', 85423342),
(210, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 09:00:42', '2025-08-13 09:00:42', 85423342),
(211, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 09:01:11', '2025-08-13 09:01:11', 85423342),
(212, '105.159.200.219', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 09:01:20', '2025-08-13 09:01:20', 56558292),
(213, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 09:08:12', '2025-08-13 09:08:12', 85423342),
(214, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 09:08:45', '2025-08-13 09:08:45', 85423342),
(215, '192.168.137.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 09:09:56', '2025-08-13 09:09:56', 85423342),
(216, '192.168.137.1', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 09:10:00', '2025-08-13 09:10:00', 85423342),
(217, '192.168.137.1', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 09:10:04', '2025-08-13 09:10:04', 85423342),
(218, '192.168.137.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 09:10:08', '2025-08-13 09:10:08', 85423342),
(219, '105.159.200.219', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 09:12:32', '2025-08-13 09:12:32', 19133225),
(220, '105.159.200.219', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 09:12:37', '2025-08-13 09:12:37', 19133225),
(221, '105.74.67.100', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-13 10:21:02', '2025-08-13 10:21:02', 28183308);
INSERT INTO `visitors` (`id`, `ip_address`, `visited_url`, `user_agent`, `country`, `city`, `created_at`, `updated_at`, `client_id`) VALUES
(222, '105.74.67.100', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-13 10:22:46', '2025-08-13 10:22:46', 28183308),
(223, '105.74.67.100', '/temoignages.html', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Marrakesh', '2025-08-13 10:23:20', '2025-08-13 10:23:20', 28183308),
(224, '102.96.78.143', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Benslimane', '2025-08-13 10:27:52', '2025-08-13 10:27:52', 19133225),
(225, '102.96.78.143', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Benslimane', '2025-08-13 10:33:02', '2025-08-13 10:33:02', 19133225),
(226, '102.96.78.143', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Benslimane', '2025-08-13 10:33:06', '2025-08-13 10:33:06', 19133225),
(227, '196.115.152.254', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 14:16:02', '2025-08-13 14:16:02', 90851838),
(228, '192.168.1.3', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 13:35:39', '2025-08-13 13:35:39', 80000361),
(229, '105.159.132.201', '/services', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_6 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Mobile/15E148 Safari/604.1', 'Morocco', 'Casablanca', '2025-08-13 21:17:39', '2025-08-13 21:17:39', 86605091),
(230, '41.250.127.147', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 21:27:54', '2025-08-13 21:27:54', 56558292),
(231, '105.159.200.219', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-13 21:59:18', '2025-08-13 21:59:18', 56558292),
(232, '192.168.1.3', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 14:57:45', '2025-08-13 14:57:45', 80000361),
(233, '192.168.1.3', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 14:58:17', '2025-08-13 14:58:17', 80000361),
(234, '192.168.1.3', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 15:07:56', '2025-08-13 15:07:56', 80000361),
(235, '192.168.1.3', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 15:08:00', '2025-08-13 15:08:00', 80000361),
(236, '192.168.1.3', '/services', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 15:08:05', '2025-08-13 15:08:05', 80000361),
(237, '192.168.1.3', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-08-13 15:14:35', '2025-08-13 15:14:35', 80000361),
(238, '41.141.239.79', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-14 08:55:46', '2025-08-14 08:55:46', 56558292),
(239, '105.190.113.172', '/services', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_6 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Mobile/15E148 Safari/604.1', 'Morocco', 'Casablanca', '2025-08-14 12:35:03', '2025-08-14 12:35:03', 86605091),
(240, '160.179.39.132', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-14 15:38:28', '2025-08-14 15:38:28', 56558292),
(241, '160.179.39.132', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-08-14 15:40:08', '2025-08-14 15:40:08', 56558292),
(242, '127.0.0.1', '/about.html', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', NULL, NULL, '2025-09-14 01:39:24', '2025-09-14 01:39:24', 83297620),
(243, '105.155.92.246', '/pages/hjghj-29350', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-09-14 11:14:49', '2025-09-14 11:14:49', 24644068),
(244, '105.155.92.246', '/pages/hjghj-29350', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-09-14 11:27:27', '2025-09-14 11:27:27', 24644068),
(245, '105.155.92.246', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-09-14 11:27:37', '2025-09-14 11:27:37', 24644068),
(246, '105.155.92.246', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-09-14 11:27:43', '2025-09-14 11:27:43', 24644068),
(247, '197.144.2.143', '/products/%D8%A2%D9%84%D8%A9-%D8%AA%D9%82%D8%B7%D9%8A%D8%B9-%D8%A7%D9%84%D8%AE%D8%B6%D8%B1%D9%88%D8%A7%D8%AA-%D9%85%D8%AA%D8%B9%D8%AF%D8%AF%D8%A9-%D8%A7%D9%84%D9%88%D8%B8%D8%A7%D8%A6%D9%81-13595', 'Mozilla/5.0 (iPhone; CPU iPhone OS 15_8_4 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/15.6.7 Mobile/15E148 Safari/604.1', 'Morocco', 'Ksar El Kebir', '2025-09-17 19:12:16', '2025-09-17 19:12:16', 63622573),
(248, '66.249.64.160', '/products/%D8%A2%D9%84%D8%A9-%D8%AA%D9%82%D8%B7%D9%8A%D8%B9-%D8%A7%D9%84%D8%AE%D8%B6%D8%B1%D9%88%D8%A7%D8%AA-%D9%85%D8%AA%D8%B9%D8%AF%D8%AF%D8%A9-%D8%A7%D9%84%D9%88%D8%B8%D8%A7%D8%A6%D9%81-13595', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.7258.127 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-09-18 11:55:18', '2025-09-18 11:55:18', 13653282),
(249, '66.249.64.160', '/products/%D8%A2%D9%84%D8%A9-%D8%AA%D9%82%D8%B7%D9%8A%D8%B9-%D8%A7%D9%84%D8%AE%D8%B6%D8%B1%D9%88%D8%A7%D8%AA-%D9%85%D8%AA%D8%B9%D8%AF%D8%AF%D8%A9-%D8%A7%D9%84%D9%88%D8%B8%D8%A7%D8%A6%D9%81-13595', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/139.0.7258.127 Safari/537.36', 'United States', 'Mountain View', '2025-09-18 11:55:19', '2025-09-18 11:55:19', 13653282),
(250, '66.249.79.197', '/pages/faqs', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.7258.127 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-10-01 19:12:48', '2025-10-01 19:12:48', 40825294),
(251, '127.0.0.1', '/categories.html', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, NULL, '2025-10-01 21:58:00', '2025-10-01 21:58:00', 83297620),
(252, '127.0.0.1', '/categories', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, NULL, '2025-10-01 21:58:07', '2025-10-01 21:58:07', 83297620),
(253, '127.0.0.1', '/categories.html', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, NULL, '2025-10-01 22:08:31', '2025-10-01 22:08:31', 83297620),
(254, '127.0.0.1', '/categories.html', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, NULL, '2025-10-01 22:09:36', '2025-10-01 22:09:36', 83297620),
(255, '127.0.0.1', '/cart', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, NULL, '2025-10-01 22:09:41', '2025-10-01 22:09:41', 83297620),
(256, '127.0.0.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, NULL, '2025-10-01 22:13:15', '2025-10-01 22:13:15', 83297620),
(257, '127.0.0.1', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, NULL, '2025-10-01 21:22:15', '2025-10-01 21:22:15', 83297620),
(258, '127.0.0.1', '/index.html', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, NULL, '2025-10-01 23:12:09', '2025-10-01 23:12:09', 83297620),
(259, '127.0.0.1', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', NULL, NULL, '2025-11-17 01:06:38', '2025-11-17 01:06:38', 48624636),
(260, '105.155.89.131', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-18 15:58:11', '2025-11-18 15:58:11', 90877605),
(261, '94.103.93.19', '/', '\"Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36\"', 'Russia', 'Moscow', '2025-11-18 18:20:44', '2025-11-18 18:20:44', 59809312),
(262, '94.103.93.19', '/contact', '\"Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36\"', 'Russia', 'Moscow', '2025-11-18 18:20:57', '2025-11-18 18:20:57', 59809312),
(263, '105.77.207.116', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Méchouar de Casablanca', '2025-11-18 23:55:06', '2025-11-18 23:55:06', 90877605),
(264, '66.249.66.165', '/offers', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-11-19 09:53:13', '2025-11-19 09:53:13', 67537197),
(265, '80.85.245.5', '/', '\"Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36\"', 'The Netherlands', 'Amsterdam', '2025-11-19 10:24:29', '2025-11-19 10:24:29', 85646508),
(266, '80.85.245.5', '/contact', '\"Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36\"', 'The Netherlands', 'Amsterdam', '2025-11-19 10:24:39', '2025-11-19 10:24:39', 85646508),
(267, '80.85.245.5', '/contact', '\"Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36\"', 'The Netherlands', 'Amsterdam', '2025-11-19 10:24:49', '2025-11-19 10:24:49', 85646508),
(268, '17.241.227.113', '/products/%D8%B4%D8%A7%D9%85%D8%A8%D9%88-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B0%D9%8A', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-19 14:01:36', '2025-11-19 14:01:36', 41836525),
(269, '17.246.15.83', '/products/%D9%83%D8%B1%D9%8A%D9%85-%D8%A7%D9%84%D8%AA%D8%B1%D8%B7%D9%8A%D8%A8-%D8%A8%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-19 14:14:48', '2025-11-19 14:14:48', 49357801),
(270, '17.22.245.50', '/products/%D9%85%D9%82%D8%B4%D8%B1-%D8%A7%D9%84%D8%AC%D8%B3%D9%85-%D8%A8%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-19 16:09:06', '2025-11-19 16:09:06', 75230551),
(271, '105.77.207.116', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Méchouar de Casablanca', '2025-11-19 18:42:34', '2025-11-19 18:42:34', 90877605),
(272, '196.117.126.139', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-11-19 18:43:16', '2025-11-19 18:43:16', 17634316),
(273, '2a03:2880:31ff:70::', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Ireland', 'Clonee', '2025-11-19 18:43:50', '2025-11-19 18:43:50', 53759889),
(274, '2a03:2880:31ff:b::', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Ireland', 'Clonee', '2025-11-19 18:44:12', '2025-11-19 18:44:12', 53759889),
(275, '105.77.207.116', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Méchouar de Casablanca', '2025-11-19 18:46:50', '2025-11-19 18:46:50', 90877605),
(276, '41.250.109.49', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-11-19 19:04:15', '2025-11-19 19:04:15', 23584031),
(277, '41.250.109.49', '/products/%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D9%84%D9%84%D8%B7%D9%87%D9%8A', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-11-19 19:04:30', '2025-11-19 19:04:30', 23584031),
(278, '17.241.227.82', '/products/%D8%B3%D9%8A%D8%B1%D9%88%D9%85-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D9%84%D8%AA%D9%86%D8%B9%D9%8A%D9%85-%D8%A7%D9%84%D8%B4%D8%B9%D8%B1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-19 19:25:54', '2025-11-19 19:25:54', 96034233),
(279, '17.246.23.242', '/products/%D9%85%D8%A7%D8%B3%D9%83-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A-%D9%84%D9%84%D8%B4%D8%B9%D8%B1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-19 19:35:34', '2025-11-19 19:35:34', 29284985),
(280, '17.22.253.172', '/products/%D8%A7%D9%84%D8%B9%D8%B3%D9%84-%D8%A7%D9%84%D8%AD%D8%B1-%D8%A8%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-19 20:36:57', '2025-11-19 20:36:57', 93956083),
(281, '17.246.23.236', '/products/%D8%A8%D9%84%D8%B3%D9%85-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%A3%D8%B5%D9%84%D9%8A', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-19 21:53:12', '2025-11-19 21:53:12', 62482602),
(282, '17.246.15.118', '/products/%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D9%84%D9%84%D8%B7%D9%87%D9%8A', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-19 23:59:47', '2025-11-19 23:59:47', 76037902),
(283, '66.249.66.8', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-20 02:53:25', '2025-11-20 02:53:25', 67537197),
(284, '17.22.253.60', '/products/%D8%B5%D8%A7%D8%A8%D9%88%D9%86-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%B7%D8%A8%D9%8A%D8%B9%D9%8A-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-20 03:12:08', '2025-11-20 03:12:08', 69068411),
(285, '66.249.66.161', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-11-20 05:20:09', '2025-11-20 05:20:09', 67537197),
(286, '17.246.23.202', '/products/%D8%B9%D8%B7%D8%B1-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-20 05:30:47', '2025-11-20 05:30:47', 35819609),
(287, '102.96.123.156', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Douar Toulal', '2025-11-20 14:58:52', '2025-11-20 14:58:52', 23584031),
(288, '102.96.123.156', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Douar Toulal', '2025-11-20 15:39:01', '2025-11-20 15:39:01', 23584031),
(289, '17.246.23.195', '/products', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-20 16:34:01', '2025-11-20 16:34:01', 88489467),
(290, '66.249.66.167', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-11-20 20:29:28', '2025-11-20 20:29:28', 67537197),
(291, '64.140.131.78', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/113.0.0.0 Safari/537.36', 'United States', 'New York', '2025-11-20 21:26:22', '2025-11-20 21:26:22', 80473014),
(292, '27.115.124.70', '/', 'Mozilla/5.0 (Linux; U; Android 8.1.0; zh-cn; MI 8 Build/OPM1.171019.011) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/57.0.2987.108 Mobile Safari/537.36', 'China', 'Shanghai', '2025-11-20 23:11:27', '2025-11-20 23:11:27', 68214563),
(293, '27.115.124.38', '/products', 'Mozilla/5.0 (Linux; Android 11; CPH2185) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.101 Mobile Safari/537.36', 'China', 'Shanghai', '2025-11-20 23:11:42', '2025-11-20 23:11:42', 19003407),
(294, '123.6.49.18', '/contact', 'Mozilla/5.0 (Linux; Android 11; CPH2185) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.101 Mobile Safari/537.36', 'China', 'Zhengzhou', '2025-11-20 23:11:49', '2025-11-20 23:11:49', 76937683),
(295, '123.6.49.50', '/', 'Mozilla/5.0 (Linux; Android 10; HUAWEI P30 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/89.0.4389.105 Mobile Safari/537.36', 'China', 'Zhengzhou', '2025-11-20 23:11:51', '2025-11-20 23:11:51', 91382512),
(296, '17.246.15.64', '/products', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-21 02:47:44', '2025-11-21 02:47:44', 40544475),
(297, '17.241.219.71', '/products', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-21 06:12:05', '2025-11-21 06:12:05', 89501764),
(298, '161.115.234.144', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:135.0) Gecko/20100101 Firefox/135.0', 'United States', 'Los Angeles', '2025-11-21 10:42:53', '2025-11-21 10:42:53', 92867528),
(299, '66.249.66.2', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-21 18:53:35', '2025-11-21 18:53:35', 67537197),
(300, '66.249.66.165', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-11-21 18:59:43', '2025-11-21 18:59:43', 67537197),
(301, '66.249.66.166', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-11-21 19:29:19', '2025-11-21 19:29:19', 67537197),
(302, '66.249.66.196', '/products/%D9%85%D9%82%D8%B4%D8%B1-%D8%A7%D9%84%D8%AC%D8%B3%D9%85-%D8%A8%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-21 19:31:19', '2025-11-21 19:31:19', 67537197),
(303, '66.249.66.3', '/products/%D8%B9%D8%B7%D8%B1-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-21 19:58:36', '2025-11-21 19:58:36', 67537197),
(304, '66.249.66.1', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-21 20:43:02', '2025-11-21 20:43:02', 67537197),
(305, '160.176.152.126', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0.1 Mobile/15E148 Safari/604.1', 'Morocco', 'Fes', '2025-11-21 21:52:11', '2025-11-21 21:52:11', 79626965),
(306, '160.176.152.126', '/products', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0.1 Mobile/15E148 Safari/604.1', 'Morocco', 'Fes', '2025-11-21 21:52:18', '2025-11-21 21:52:18', 79626965),
(307, '160.176.152.126', '/products', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0.1 Mobile/15E148 Safari/604.1', 'Morocco', 'Fes', '2025-11-21 21:52:28', '2025-11-21 21:52:28', 79626965),
(308, '66.249.66.64', '/products/%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D9%84%D9%84%D8%B7%D9%87%D9%8A', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-11-21 22:30:42', '2025-11-21 22:30:42', 67537197),
(309, '66.249.66.196', '/cart', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-21 22:57:41', '2025-11-21 22:57:41', 67537197),
(310, '66.249.66.3', '/contact', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-21 23:57:39', '2025-11-21 23:57:39', 67537197),
(311, '105.77.204.176', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-22 00:55:37', '2025-11-22 00:55:37', 90877605),
(312, '105.77.204.176', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-22 00:55:45', '2025-11-22 00:55:45', 90877605),
(313, '105.156.49.33', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Fes', '2025-11-22 01:19:45', '2025-11-22 01:19:45', 21566929),
(314, '105.156.49.33', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Fes', '2025-11-22 01:19:56', '2025-11-22 01:19:56', 21566929),
(315, '66.249.66.2', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-22 06:45:55', '2025-11-22 06:45:55', 67537197),
(316, '66.249.66.7', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-22 09:51:15', '2025-11-22 09:51:15', 67537197),
(317, '66.249.66.65', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-11-22 10:50:02', '2025-11-22 10:50:02', 67537197),
(318, '66.249.66.1', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/141.0.7390.122 Safari/537.36', 'United States', 'Mountain View', '2025-11-22 10:50:03', '2025-11-22 10:50:03', 67537197),
(319, '105.156.49.33', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Fes', '2025-11-22 13:49:51', '2025-11-22 13:49:51', 21566929),
(320, '102.100.255.150', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-22 17:04:27', '2025-11-22 17:04:27', 58247167),
(321, '102.100.255.150', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-22 17:23:25', '2025-11-22 17:23:25', 58247167),
(322, '102.100.255.150', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-22 17:23:39', '2025-11-22 17:23:39', 58247167),
(323, '17.246.19.166', '/checkout', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-22 20:28:49', '2025-11-22 20:28:49', 65367917),
(324, '17.246.15.39', '/checkout', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-23 04:27:02', '2025-11-23 04:27:02', 44285085),
(325, '102.96.111.24', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Salé', '2025-11-23 10:25:08', '2025-11-23 10:25:08', 17634316),
(326, '17.241.227.89', '/checkout', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-23 13:55:55', '2025-11-23 13:55:55', 36993952),
(327, '17.241.227.230', '/checkout', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-23 19:00:50', '2025-11-23 19:00:50', 21689679),
(328, '17.246.19.118', '/checkout', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-24 00:55:08', '2025-11-24 00:55:08', 89470864),
(329, '66.249.78.8', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-24 14:41:27', '2025-11-24 14:41:27', 67537197),
(330, '2a03:2880:21ff:71::', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'United States', 'Forest City', '2025-11-24 23:21:37', '2025-11-24 23:21:37', 17674775),
(331, '2a03:2880:21ff:71::', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'United States', 'Forest City', '2025-11-24 23:21:58', '2025-11-24 23:21:58', 17674775),
(332, '66.249.66.1', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-25 11:33:27', '2025-11-25 11:33:27', 67537197),
(333, '66.249.66.44', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-25 14:43:35', '2025-11-25 14:43:35', 67537197),
(334, '66.249.66.160', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-11-25 23:47:32', '2025-11-25 23:47:32', 67537197),
(335, '66.249.66.160', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/141.0.7390.122 Safari/537.36', 'United States', 'Allentown', '2025-11-25 23:47:33', '2025-11-25 23:47:33', 67537197),
(336, '66.249.66.69', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-11-26 02:19:10', '2025-11-26 02:19:10', 67537197),
(337, '66.249.66.6', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-26 02:23:34', '2025-11-26 02:23:34', 67537197),
(338, '66.249.66.45', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-26 05:00:05', '2025-11-26 05:00:05', 67537197),
(339, '66.249.66.195', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-26 05:59:01', '2025-11-26 05:59:01', 67537197),
(340, '17.241.219.16', '/checkout', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-26 17:36:24', '2025-11-26 17:36:24', 96163563),
(341, '105.159.211.38', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-26 17:58:59', '2025-11-26 17:58:59', 90877605),
(342, '105.159.211.38', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-26 17:59:48', '2025-11-26 17:59:48', 90877605),
(343, '66.249.66.36', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-26 20:14:13', '2025-11-26 20:14:13', 67537197),
(344, '66.249.66.7', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-26 20:57:14', '2025-11-26 20:57:14', 67537197),
(345, '196.126.66.95', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2025-11-27 15:11:49', '2025-11-27 15:11:49', 23584031),
(346, '196.126.66.95', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2025-11-27 15:16:10', '2025-11-27 15:16:10', 23584031),
(347, '41.143.22.182', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-11-27 17:29:19', '2025-11-27 17:29:19', 23584031),
(348, '41.143.22.182', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-11-27 17:29:21', '2025-11-27 17:29:21', 23584031),
(349, '66.249.81.68', '/', 'Mozilla/5.0 (Linux; Android 11; moto g power (2022)) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Mobile Safari/537.36 Chrome-Lighthouse', 'United States', 'Mountain View', '2025-11-27 17:29:50', '2025-11-27 17:29:50', 28543575),
(350, '66.102.9.33', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36 Chrome-Lighthouse', 'United States', 'Mountain View', '2025-11-27 17:29:51', '2025-11-27 17:29:51', 76152266),
(351, '66.249.66.200', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-28 21:09:58', '2025-11-28 21:09:58', 67537197),
(352, '17.22.245.53', '/products/products.html', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-11-28 21:14:48', '2025-11-28 21:14:48', 24516798),
(353, '2a03:2880:31ff:43::', '/', 'Instagram 407.0.0.55.243 Android (35/15; 320dpi; 720x1640; Xiaomi/Redmi; 2409BRN2CY; lake; mt6768; fr_FR; 827398212)', 'Ireland', 'Clonee', '2025-11-28 22:49:21', '2025-11-28 22:49:21', 15754147),
(354, '2a03:2880:31ff:5d::', '/', 'Instagram 407.0.0.55.243 Android (35/15; 320dpi; 720x1640; Xiaomi/Redmi; 2409BRN2CY; lake; mt6768; fr_FR; 827398212)', 'Ireland', 'Clonee', '2025-11-28 22:49:44', '2025-11-28 22:49:44', 15754147),
(355, '66.249.66.7', '/products/%D9%85%D9%82%D8%B4%D8%B1-%D8%A7%D9%84%D8%AC%D8%B3%D9%85-%D8%A8%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-29 01:00:12', '2025-11-29 01:00:12', 67537197),
(356, '66.249.66.71', '/products/%D9%83%D8%B1%D9%8A%D9%85-%D8%A7%D9%84%D8%AA%D8%B1%D8%B7%D9%8A%D8%A8-%D8%A8%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-11-29 02:48:45', '2025-11-29 02:48:45', 67537197),
(357, '66.249.66.8', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-29 14:56:50', '2025-11-29 14:56:50', 67537197),
(358, '41.249.37.39', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36', 'Morocco', 'Rabat', '2025-11-29 20:23:21', '2025-11-29 20:23:21', 80324049),
(359, '160.166.57.211', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-11-29 20:32:26', '2025-11-29 20:32:26', 23584031),
(360, '160.166.57.211', '/products/%D8%B4%D8%A7%D9%85%D8%A8%D9%88-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B0%D9%8A', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-29 22:22:42', '2025-11-29 22:22:42', 90877605),
(361, '160.166.57.211', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-29 22:22:47', '2025-11-29 22:22:47', 90877605),
(362, '160.166.57.211', '/products/%D8%A8%D9%84%D8%B3%D9%85-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%A3%D8%B5%D9%84%D9%8A', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-29 22:23:06', '2025-11-29 22:23:06', 90877605),
(363, '160.166.57.211', '/products/%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%B7%D8%A8%D9%8A%D8%B9%D9%8A-%D8%A7%D9%84%D8%A3%D8%B5%D9%84%D9%8A-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A-46092', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-29 22:23:29', '2025-11-29 22:23:29', 90877605),
(364, '160.166.57.211', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-29 22:26:55', '2025-11-29 22:26:55', 90877605),
(365, '160.166.57.211', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-29 22:27:02', '2025-11-29 22:27:02', 90877605),
(366, '160.166.57.211', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-11-29 22:50:33', '2025-11-29 22:50:33', 90877605),
(367, '197.146.174.76', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-11-30 04:33:50', '2025-11-30 04:33:50', 84783933),
(368, '105.77.200.219', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Mohammedia', '2025-11-30 15:09:19', '2025-11-30 15:09:19', 90877605),
(369, '160.176.22.245', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-11-30 16:12:39', '2025-11-30 16:12:39', 23584031),
(370, '66.249.66.195', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-30 21:35:20', '2025-11-30 21:35:20', 67537197),
(371, '66.249.66.7', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/141.0.7390.122 Safari/537.36', 'United States', 'Mountain View', '2025-11-30 22:12:57', '2025-11-30 22:12:57', 67537197),
(372, '66.249.66.37', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-30 22:12:58', '2025-11-30 22:12:58', 67537197),
(373, '66.249.66.43', '/about', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-11-30 22:44:14', '2025-11-30 22:44:14', 67537197),
(374, '66.249.66.161', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-12-01 06:30:16', '2025-12-01 06:30:16', 67537197),
(375, '66.249.66.38', '/about', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-01 08:02:44', '2025-12-01 08:02:44', 67537197),
(376, '66.249.66.37', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-01 21:58:06', '2025-12-01 21:58:06', 67537197),
(377, '105.77.202.211', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Mohammedia', '2025-12-01 21:58:35', '2025-12-01 21:58:35', 90877605),
(378, '196.117.117.29', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-02 04:14:10', '2025-12-02 04:14:10', 59999620),
(379, '196.117.117.29', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-02 04:14:17', '2025-12-02 04:14:17', 59999620),
(380, '196.117.117.29', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-02 04:14:26', '2025-12-02 04:14:26', 59999620),
(381, '196.117.117.29', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-02 04:14:31', '2025-12-02 04:14:31', 59999620),
(382, '66.249.66.43', '/products/%D8%A2%D9%84%D8%A9-%D8%AA%D9%82%D8%B7%D9%8A%D8%B9-%D8%A7%D9%84%D8%AE%D8%B6%D8%B1%D9%88%D8%A7%D8%AA-%D9%85%D8%AA%D8%B9%D8%AF%D8%AF%D8%A9-%D8%A7%D9%84%D9%88%D8%B8%D8%A7%D8%A6%D9%81-13595', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/141.0.7390.122 Safari/537.36', 'United States', 'Mountain View', '2025-12-02 11:38:46', '2025-12-02 11:38:46', 67537197),
(383, '66.249.66.44', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-02 13:00:08', '2025-12-02 13:00:08', 67537197),
(384, '196.118.29.72', '/offers', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-02 13:22:07', '2025-12-02 13:22:07', 67562047),
(385, '41.249.79.110', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Tétouan', '2025-12-02 14:28:42', '2025-12-02 14:28:42', 64303451),
(386, '41.249.79.110', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Tétouan', '2025-12-02 14:28:52', '2025-12-02 14:28:52', 64303451),
(387, '66.249.66.195', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-02 20:11:31', '2025-12-02 20:11:31', 67537197),
(388, '66.249.66.37', '/offers', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-03 08:47:13', '2025-12-03 08:47:13', 67537197),
(389, '66.249.66.2', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-03 10:10:33', '2025-12-03 10:10:33', 67537197),
(390, '105.77.207.36', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'El Jadida', '2025-12-03 16:59:35', '2025-12-03 16:59:35', 90877605),
(391, '66.249.66.195', '/offers', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-03 18:17:46', '2025-12-03 18:17:46', 67537197),
(392, '66.249.66.2', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-04 11:02:56', '2025-12-04 11:02:56', 67537197),
(393, '66.249.66.2', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-04 19:39:44', '2025-12-04 19:39:44', 67537197),
(394, '66.249.66.44', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-04 22:43:12', '2025-12-04 22:43:12', 67537197),
(395, '66.249.66.64', '/products/%D9%83%D8%B1%D9%8A%D9%85-%D8%A7%D9%84%D8%AA%D8%B1%D8%B7%D9%8A%D8%A8-%D8%A8%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-12-04 22:58:15', '2025-12-04 22:58:15', 67537197),
(396, '66.249.66.43', '/register', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-05 03:01:19', '2025-12-05 03:01:19', 67537197),
(397, '66.249.66.69', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-12-05 03:32:36', '2025-12-05 03:32:36', 67537197);
INSERT INTO `visitors` (`id`, `ip_address`, `visited_url`, `user_agent`, `country`, `city`, `created_at`, `updated_at`, `client_id`) VALUES
(398, '66.249.66.66', '/products/%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%B7%D8%A8%D9%8A%D8%B9%D9%8A-%D8%A7%D9%84%D8%A3%D8%B5%D9%84%D9%8A-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A-46092', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-12-05 04:38:43', '2025-12-05 04:38:43', 67537197),
(399, '66.249.66.165', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-12-05 05:46:37', '2025-12-05 05:46:37', 67537197),
(400, '66.249.66.70', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-12-05 06:41:03', '2025-12-05 06:41:03', 67537197),
(401, '66.249.66.200', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-05 07:02:55', '2025-12-05 07:02:55', 67537197),
(402, '66.249.66.44', '/products/%D9%85%D8%A7%D8%B3%D9%83-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A-%D9%84%D9%84%D8%B4%D8%B9%D8%B1', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-05 07:17:15', '2025-12-05 07:17:15', 67537197),
(403, '66.249.66.202', '/register', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-05 08:26:33', '2025-12-05 08:26:33', 67537197),
(404, '112.22.170.200', '/', 'Mozilla/5.0 (Linux; Android 4.2.1; en-us; Nexus 5 Build/JOP40D) AppleWebKit/535.19 (KHTML, like Gecko) Chrome/18.0.1025.166 Mobile Safari/535.19', 'China', 'Nanjing', '2025-12-05 08:47:36', '2025-12-05 08:47:36', 63744903),
(405, '66.249.66.43', '/products/%D8%B3%D9%8A%D8%B1%D9%88%D9%85-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D9%84%D8%AA%D9%86%D8%B9%D9%8A%D9%85-%D8%A7%D9%84%D8%B4%D8%B9%D8%B1', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-05 11:18:53', '2025-12-05 11:18:53', 67537197),
(406, '66.249.66.44', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-05 17:40:58', '2025-12-05 17:40:58', 67537197),
(407, '66.249.66.197', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-05 17:50:07', '2025-12-05 17:50:07', 67537197),
(408, '160.178.245.172', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.7 Mobile/15E148 Safari/604.1', 'Morocco', 'Beni Mellal', '2025-12-05 18:12:11', '2025-12-05 18:12:11', 84800678),
(409, '160.178.245.172', '/products', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.7 Mobile/15E148 Safari/604.1', 'Morocco', 'Beni Mellal', '2025-12-05 18:12:18', '2025-12-05 18:12:18', 84800678),
(410, '160.178.245.172', '/products/%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%B7%D8%A8%D9%8A%D8%B9%D9%8A-%D8%A7%D9%84%D8%A3%D8%B5%D9%84%D9%8A-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A-46092', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.7 Mobile/15E148 Safari/604.1', 'Morocco', 'Beni Mellal', '2025-12-05 18:12:21', '2025-12-05 18:12:21', 84800678),
(411, '66.249.66.44', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-05 18:35:15', '2025-12-05 18:35:15', 67537197),
(412, '144.217.135.218', '/', 'Mozilla/5.0 (compatible; Dataprovider.com)', 'Canada', 'Beauharnois', '2025-12-05 19:05:43', '2025-12-05 19:05:43', 30327846),
(413, '168.119.101.18', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-06 14:09:25', '2025-12-06 14:09:25', 51375186),
(414, '165.232.100.96', '/checkout', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.7 Mobile/15E148 Safari/604.1', 'United Kingdom', 'Slough', '2025-12-06 14:58:12', '2025-12-06 14:58:12', 84800678),
(415, '2a03:2880:21ff:44::', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'United States', 'Forest City', '2025-12-06 16:40:22', '2025-12-06 16:40:22', 65026540),
(416, '2a03:2880:21ff:44::', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'United States', 'Forest City', '2025-12-06 16:40:33', '2025-12-06 16:40:33', 65026540),
(417, '160.176.133.147', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_3_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/22D82 Instagram 408.1.0.45.70 (iPhone13,2; iOS 18_3_2; en_US; en; scale=3.00; 1170x2532; IABMV/1; 833451024)', 'Morocco', 'Marrakesh', '2025-12-06 16:41:00', '2025-12-06 16:41:00', 34155811),
(418, '160.176.133.147', '/cart', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_3_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/22D82 Instagram 408.1.0.45.70 (iPhone13,2; iOS 18_3_2; en_US; en; scale=3.00; 1170x2532; IABMV/1; 833451024)', 'Morocco', 'Marrakesh', '2025-12-06 16:41:09', '2025-12-06 16:41:09', 34155811),
(419, '160.176.133.147', '/checkout', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_3_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/22D82 Instagram 408.1.0.45.70 (iPhone13,2; iOS 18_3_2; en_US; en; scale=3.00; 1170x2532; IABMV/1; 833451024)', 'Morocco', 'Marrakesh', '2025-12-06 16:41:12', '2025-12-06 16:41:12', 34155811),
(420, '160.176.133.147', '/checkout', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_3_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/22D82 Instagram 408.1.0.45.70 (iPhone13,2; iOS 18_3_2; en_US; en; scale=3.00; 1170x2532; IABMV/1; 833451024)', 'Morocco', 'Marrakesh', '2025-12-06 16:41:36', '2025-12-06 16:41:36', 34155811),
(421, '160.176.133.147', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_3_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/22D82 Instagram 408.1.0.45.70 (iPhone13,2; iOS 18_3_2; en_US; en; scale=3.00; 1170x2532; IABMV/1; 833451024)', 'Morocco', 'Marrakesh', '2025-12-06 16:41:40', '2025-12-06 16:41:40', 34155811),
(422, '160.176.133.147', '/products', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_3_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/22D82 Instagram 408.1.0.45.70 (iPhone13,2; iOS 18_3_2; en_US; en; scale=3.00; 1170x2532; IABMV/1; 833451024)', 'Morocco', 'Marrakesh', '2025-12-06 16:41:47', '2025-12-06 16:41:47', 34155811),
(423, '41.248.228.141', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-06 16:43:46', '2025-12-06 16:43:46', 90877605),
(424, '41.248.228.141', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-06 17:01:58', '2025-12-06 17:01:58', 90877605),
(425, '41.250.106.28', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-07 19:58:36', '2025-12-07 19:58:36', 23584031),
(426, '41.250.106.28', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-07 20:09:00', '2025-12-07 20:09:00', 23584031),
(427, '160.178.73.102', '/checkout', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.7 Mobile/15E148 Safari/604.1', 'Morocco', 'Beni Mellal', '2025-12-07 21:59:18', '2025-12-07 21:59:18', 84800678),
(428, '17.246.15.69', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-08 13:46:37', '2025-12-08 13:46:37', 39663203),
(429, '66.249.66.6', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-08 18:41:05', '2025-12-08 18:41:05', 67537197),
(430, '17.241.219.147', '/products/about.html', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-09 06:54:33', '2025-12-09 06:54:33', 92886227),
(431, '102.96.9.50', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Marrakesh', '2025-12-09 09:26:05', '2025-12-09 09:26:05', 23584031),
(432, '41.248.161.92', '/products/%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%B7%D8%A8%D9%8A%D8%B9%D9%8A-%D8%A7%D9%84%D8%A3%D8%B5%D9%84%D9%8A-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A-46092', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2025-12-09 17:49:33', '2025-12-09 17:49:33', 49576059),
(433, '66.249.66.204', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-09 21:38:15', '2025-12-09 21:38:15', 67537197),
(434, '66.249.66.36', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-09 22:36:15', '2025-12-09 22:36:15', 67537197),
(435, '66.249.66.36', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-09 22:38:07', '2025-12-09 22:38:07', 67537197),
(436, '66.249.66.7', '/register', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-11 00:47:11', '2025-12-11 00:47:11', 67537197),
(437, '196.69.43.220', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-11 14:55:04', '2025-12-11 14:55:04', 23584031),
(438, '102.96.248.211', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Douar Toulal', '2025-12-11 16:13:10', '2025-12-11 16:13:10', 23584031),
(439, '66.249.66.203', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-12 00:49:46', '2025-12-12 00:49:46', 67537197),
(440, '66.249.83.134', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36 (compatible; Google-Read-Aloud; +https://support.google.com/webmasters/answer/1061943)', 'United States', 'Allentown', '2025-12-12 17:14:56', '2025-12-12 17:14:56', 74174081),
(441, '105.79.22.192', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Tangier', '2025-12-12 17:15:00', '2025-12-12 17:15:00', 67826889),
(442, '105.79.22.192', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Tangier', '2025-12-12 17:15:06', '2025-12-12 17:15:06', 67826889),
(443, '105.79.22.192', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Tangier', '2025-12-12 17:15:18', '2025-12-12 17:15:18', 67826889),
(444, '41.188.106.22', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'Mauritania', 'Nouakchott', '2025-12-12 23:39:15', '2025-12-12 23:39:15', 86986170),
(445, '41.188.106.22', '/products', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'Mauritania', 'Nouakchott', '2025-12-12 23:40:04', '2025-12-12 23:40:04', 86986170),
(446, '41.188.106.22', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'Mauritania', 'Nouakchott', '2025-12-12 23:40:21', '2025-12-12 23:40:21', 86986170),
(447, '41.188.106.22', '/products', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'Mauritania', 'Nouakchott', '2025-12-12 23:40:27', '2025-12-12 23:40:27', 86986170),
(448, '66.249.77.10', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/141.0.7390.122 Safari/537.36', 'United States', 'Oskaloosa', '2025-12-13 00:06:00', '2025-12-13 00:06:00', 67537197),
(449, '66.249.77.9', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Oskaloosa', '2025-12-13 00:06:02', '2025-12-13 00:06:02', 67537197),
(450, '160.166.39.48', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2025-12-13 12:00:15', '2025-12-13 12:00:15', 23584031),
(451, '66.249.77.10', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Oskaloosa', '2025-12-13 12:11:29', '2025-12-13 12:11:29', 67537197),
(452, '196.69.15.76', '/products/%D8%A8%D9%84%D8%B3%D9%85-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%A3%D8%B5%D9%84%D9%8A', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-13 13:04:20', '2025-12-13 13:04:20', 23584031),
(453, '196.69.15.76', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-13 13:10:04', '2025-12-13 13:10:04', 23584031),
(454, '196.69.15.76', '/checkout', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-13 13:10:11', '2025-12-13 13:10:11', 23584031),
(455, '2a03:2880:ff:47::', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'United States', 'Prineville', '2025-12-13 16:38:55', '2025-12-13 16:38:55', 22691008),
(456, '2a03:2880:ff:5a::', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'United States', 'Prineville', '2025-12-13 16:39:19', '2025-12-13 16:39:19', 22691008),
(457, '196.69.15.76', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-13 16:51:53', '2025-12-13 16:51:53', 90877605),
(458, '196.69.15.76', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-13 18:40:22', '2025-12-13 18:40:22', 23584031),
(459, '41.250.123.217', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:17:10', '2025-12-14 14:17:10', 23584031),
(460, '41.250.123.217', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:18:40', '2025-12-14 14:18:40', 23584031),
(461, '41.250.123.217', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:39:08', '2025-12-14 14:39:08', 23584031),
(462, '41.250.123.217', '/products', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:39:18', '2025-12-14 14:39:18', 23584031),
(463, '41.250.123.217', '/products/%D8%B9%D8%B7%D8%B1-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:39:23', '2025-12-14 14:39:23', 23584031),
(464, '41.250.123.217', '/products/%D8%B9%D8%B7%D8%B1-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:39:25', '2025-12-14 14:39:25', 23584031),
(465, '41.250.123.217', '/products/%D8%B9%D8%B7%D8%B1-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:39:27', '2025-12-14 14:39:27', 23584031),
(466, '41.250.123.217', '/products/%D8%B9%D8%B7%D8%B1-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:39:28', '2025-12-14 14:39:28', 23584031),
(467, '41.250.123.217', '/products/%D8%B9%D8%B7%D8%B1-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:39:37', '2025-12-14 14:39:37', 23584031),
(468, '41.250.123.217', '/products/%D8%B9%D8%B7%D8%B1-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:39:46', '2025-12-14 14:39:46', 23584031),
(469, '41.250.123.217', '/products/%D8%B9%D8%B7%D8%B1-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:39:47', '2025-12-14 14:39:47', 23584031),
(470, '41.250.123.217', '/products/%D8%B9%D8%B7%D8%B1-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:39:48', '2025-12-14 14:39:48', 23584031),
(471, '41.250.123.217', '/products/%D8%B9%D8%B7%D8%B1-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:39:50', '2025-12-14 14:39:50', 23584031),
(472, '41.250.123.217', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 14:40:05', '2025-12-14 14:40:05', 23584031),
(473, '105.159.202.32', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 19:08:06', '2025-12-14 19:08:06', 23584031),
(474, '105.159.202.32', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-14 19:09:39', '2025-12-14 19:09:39', 23584031),
(475, '66.249.77.9', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Oskaloosa', '2025-12-15 09:16:49', '2025-12-15 09:16:49', 67537197),
(476, '162.55.103.91', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-15 12:07:40', '2025-12-15 12:07:40', 26147059),
(477, '91.98.176.87', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-15 13:56:13', '2025-12-15 13:56:13', 20172530),
(478, '167.235.93.252', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-15 14:04:56', '2025-12-15 14:04:56', 69179971),
(479, '91.98.176.87', '/products', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-15 14:20:16', '2025-12-15 14:20:16', 68305394),
(480, '46.4.198.155', '/contact', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-15 14:25:09', '2025-12-15 14:25:09', 24613677),
(481, '138.199.140.203', '/products', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-15 14:39:36', '2025-12-15 14:39:36', 65464108),
(482, '138.199.143.30', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-15 14:40:44', '2025-12-15 14:40:44', 94006128),
(483, '168.119.215.103', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-15 14:43:55', '2025-12-15 14:43:55', 70786158),
(484, '162.55.23.53', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-15 14:57:27', '2025-12-15 14:57:27', 12474205),
(485, '138.199.136.184', '/faqs', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-15 15:11:22', '2025-12-15 15:11:22', 17576142),
(486, '91.98.176.86', '/products', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-15 15:43:48', '2025-12-15 15:43:48', 40662602),
(487, '167.235.32.159', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-15 15:46:58', '2025-12-15 15:46:58', 62113646),
(488, '168.119.215.103', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'Germany', 'Falkenstein', '2025-12-15 18:14:51', '2025-12-15 18:14:51', 26282251),
(489, '105.76.188.100', '/products/%D8%A2%D9%84%D8%A9-%D8%AA%D9%82%D8%B7%D9%8A%D8%B9-%D8%A7%D9%84%D8%AE%D8%B6%D8%B1%D9%88%D8%A7%D8%AA-%D9%85%D8%AA%D8%B9%D8%AF%D8%AF%D8%A9-%D8%A7%D9%84%D9%88%D8%B8%D8%A7%D8%A6%D9%81-13595', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'Morocco', 'Safi', '2025-12-15 21:37:08', '2025-12-15 21:37:08', 85161831),
(490, '66.249.69.37', '/about', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-16 04:28:17', '2025-12-16 04:28:17', 67537197),
(491, '66.249.69.38', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-16 07:19:26', '2025-12-16 07:19:26', 67537197),
(492, '66.249.66.69', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-12-16 11:06:34', '2025-12-16 11:06:34', 67537197),
(493, '66.249.69.37', '/products/%D8%A2%D9%84%D8%A9-%D8%AA%D9%82%D8%B7%D9%8A%D8%B9-%D8%A7%D9%84%D8%AE%D8%B6%D8%B1%D9%88%D8%A7%D8%AA-%D9%85%D8%AA%D8%B9%D8%AF%D8%AF%D8%A9-%D8%A7%D9%84%D9%88%D8%B8%D8%A7%D8%A6%D9%81-13595', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/141.0.7390.122 Safari/537.36', 'United States', 'Mountain View', '2025-12-16 13:43:40', '2025-12-16 13:43:40', 67537197),
(494, '66.249.69.37', '/products/%D8%A2%D9%84%D8%A9-%D8%AA%D9%82%D8%B7%D9%8A%D8%B9-%D8%A7%D9%84%D8%AE%D8%B6%D8%B1%D9%88%D8%A7%D8%AA-%D9%85%D8%AA%D8%B9%D8%AF%D8%AF%D8%A9-%D8%A7%D9%84%D9%88%D8%B8%D8%A7%D8%A6%D9%81-13595', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-16 13:43:41', '2025-12-16 13:43:41', 67537197),
(495, '66.249.66.162', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-12-16 15:13:29', '2025-12-16 15:13:29', 67537197),
(496, '40.77.167.36', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'United States', 'Boydton', '2025-12-17 02:12:59', '2025-12-17 02:12:59', 35227610),
(497, '40.77.179.136', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/100.0.4896.127 Safari/537.36', 'United States', 'Quincy', '2025-12-17 02:28:50', '2025-12-17 02:28:50', 91667785),
(498, '105.71.133.66', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36', 'Morocco', 'Salé', '2025-12-17 15:28:10', '2025-12-17 15:28:10', 68542878),
(499, '105.71.133.66', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36', 'Morocco', 'Salé', '2025-12-17 15:28:40', '2025-12-17 15:28:40', 68542878),
(500, '202.8.43.219', '/', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'United States', 'Sterling', '2025-12-17 18:38:01', '2025-12-17 18:38:01', 40750374),
(501, '66.249.77.10', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Oskaloosa', '2025-12-18 03:28:54', '2025-12-18 03:28:54', 67537197),
(502, '17.22.245.138', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-18 06:10:38', '2025-12-18 06:10:38', 76936230),
(503, '17.241.227.68', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-18 10:26:19', '2025-12-18 10:26:19', 62131069),
(504, '66.249.69.99', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-18 14:09:55', '2025-12-18 14:09:55', 67537197),
(505, '66.249.69.100', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-19 07:35:33', '2025-12-19 07:35:33', 67537197),
(506, '2a03:2880:7ff:56::', '/products/%D8%A7%D9%86%D8%B5%D9%88%D9%85%D8%A8%D9%84-%D8%A8%D8%AD%D9%84%D8%A9-%D8%AC%D8%AF%D9%8A%D8%AF%D8%A9-85959', 'meta-externalagent/1.1 (+https://developers.facebook.com/docs/sharing/webmasters/crawler)', 'United States', 'Hillsboro', '2025-12-19 14:27:40', '2025-12-19 14:27:40', 81687886),
(507, '66.249.69.101', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-19 15:40:11', '2025-12-19 15:40:11', 67537197),
(508, '17.246.15.236', '/checkout', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-21 15:15:45', '2025-12-21 15:15:45', 21450509),
(509, '17.241.219.197', '/products/%D9%83%D8%B1%D9%8A%D9%85-%D8%A7%D9%84%D8%AA%D8%B1%D8%B7%D9%8A%D8%A8-%D8%A8%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-21 18:07:32', '2025-12-21 18:07:32', 82015914),
(510, '105.154.33.219', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-21 21:18:33', '2025-12-21 21:18:33', 23584031),
(511, '197.230.59.4', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.102 Safari/537.36 QuarkPC/4.4.0.495', 'Morocco', 'Casablanca', '2025-12-21 21:18:34', '2025-12-21 21:18:34', 44028183),
(512, '197.230.59.4', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.102 Safari/537.36s', 'Morocco', 'Casablanca', '2025-12-21 21:18:35', '2025-12-21 21:18:35', 31151394),
(513, '17.22.253.102', '/products/%D9%85%D8%A7%D8%B3%D9%83-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A-%D9%84%D9%84%D8%B4%D8%B9%D8%B1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-22 00:40:16', '2025-12-22 00:40:16', 41146871),
(514, '17.241.219.35', '/products/%D8%A8%D9%84%D8%B3%D9%85-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%A3%D8%B5%D9%84%D9%8A', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-22 04:15:24', '2025-12-22 04:15:24', 11559683),
(515, '17.22.237.171', '/products/%D8%B5%D8%A7%D8%A8%D9%88%D9%86-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%B7%D8%A8%D9%8A%D8%B9%D9%8A-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-22 07:02:17', '2025-12-22 07:02:17', 77093044),
(516, '66.249.69.100', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-22 09:43:56', '2025-12-22 09:43:56', 67537197),
(517, '17.241.75.216', '/products/%D8%B4%D8%A7%D9%85%D8%A8%D9%88-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B0%D9%8A', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-22 10:17:20', '2025-12-22 10:17:20', 80884196),
(518, '47.128.29.91', '/', 'Mozilla/5.0 (Linux; Android 5.0) AppleWebKit/537.36 (KHTML, like Gecko) Mobile Safari/537.36 (compatible; Bytespider; spider-feedback@bytedance.com)', 'Singapore', 'Singapore', '2025-12-22 16:46:26', '2025-12-22 16:46:26', 46881050),
(519, '47.128.28.245', '/', 'Mozilla/5.0 (Linux; Android 5.0) AppleWebKit/537.36 (KHTML, like Gecko) Mobile Safari/537.36 (compatible; Bytespider; spider-feedback@bytedance.com)', 'Singapore', 'Singapore', '2025-12-22 16:46:26', '2025-12-22 16:46:26', 59691609),
(520, '177.54.5.235', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'Brazil', 'Itajaí', '2025-12-22 16:46:28', '2025-12-22 16:46:28', 42313188),
(521, '142.173.115.59', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1', 'United States', 'Ashburn', '2025-12-22 16:46:34', '2025-12-22 16:46:34', 91885975),
(522, '8.218.182.118', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36', 'Hong Kong', 'Hong Kong', '2025-12-22 18:35:01', '2025-12-22 18:35:01', 94946065),
(523, '66.249.69.100', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-22 19:01:54', '2025-12-22 19:01:54', 67537197),
(524, '66.249.69.99', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-24 01:38:08', '2025-12-24 01:38:08', 67537197),
(525, '66.249.69.99', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/141.0.7390.122 Safari/537.36', 'United States', 'Mountain View', '2025-12-24 03:39:26', '2025-12-24 03:39:26', 67537197),
(526, '66.249.69.100', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-24 03:39:27', '2025-12-24 03:39:27', 67537197),
(527, '66.249.69.100', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-24 15:52:53', '2025-12-24 15:52:53', 67537197),
(528, '102.100.136.20', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Meknes', '2025-12-24 16:34:56', '2025-12-24 16:34:56', 23584031),
(529, '102.100.136.20', '/products', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Meknes', '2025-12-24 16:35:05', '2025-12-24 16:35:05', 23584031),
(530, '102.100.136.20', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Meknes', '2025-12-24 16:35:09', '2025-12-24 16:35:09', 23584031),
(531, '66.249.83.11', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36 (compatible; Google-Read-Aloud; +https://support.google.com/webmasters/answer/1061943)', 'United States', 'Mountain View', '2025-12-24 16:35:11', '2025-12-24 16:35:11', 12712558),
(532, '102.100.136.20', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2025-12-24 16:35:13', '2025-12-24 16:35:13', 23584031),
(533, '66.249.69.100', '/products/%D8%B3%D9%8A%D8%B1%D9%88%D9%85-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D9%84%D8%AA%D9%86%D8%B9%D9%8A%D9%85-%D8%A7%D9%84%D8%B4%D8%B9%D8%B1', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-24 20:07:07', '2025-12-24 20:07:07', 67537197),
(534, '69.160.160.60', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/92.0.4515.107 Safari/537.36', 'United States', 'Tucson', '2025-12-25 00:42:36', '2025-12-25 00:42:36', 49020686),
(535, '66.249.69.100', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-25 01:35:35', '2025-12-25 01:35:35', 67537197),
(536, '66.249.69.99', '/products/%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D9%84%D9%84%D8%B7%D9%87%D9%8A', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-25 08:23:50', '2025-12-25 08:23:50', 67537197),
(537, '105.77.207.210', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'El Jadida', '2025-12-25 09:09:03', '2025-12-25 09:09:03', 23584031),
(538, '197.230.59.4', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-25 09:09:06', '2025-12-25 09:09:06', 54182501),
(539, '66.249.69.100', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-25 10:53:11', '2025-12-25 10:53:11', 67537197),
(540, '17.22.253.179', '/products/%D8%B3%D9%8A%D8%B1%D9%88%D9%85-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D9%84%D8%AA%D9%86%D8%B9%D9%8A%D9%85-%D8%A7%D9%84%D8%B4%D8%B9%D8%B1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-25 11:00:36', '2025-12-25 11:00:36', 81650315),
(541, '17.22.253.56', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-25 11:42:55', '2025-12-25 11:42:55', 71456658),
(542, '2a03:2880:13ff:7::', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/143.0.7499.109 Safari/537.36', 'United States', 'Springfield', '2025-12-25 22:42:38', '2025-12-25 22:42:38', 19218486),
(543, '66.249.69.99', '/products/%D9%83%D8%B1%D9%8A%D9%85-%D8%A7%D9%84%D8%AA%D8%B1%D8%B7%D9%8A%D8%A8-%D8%A8%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-26 06:50:54', '2025-12-26 06:50:54', 67537197),
(544, '66.249.69.99', '/products/%D9%85%D9%82%D8%B4%D8%B1-%D8%A7%D9%84%D8%AC%D8%B3%D9%85-%D8%A8%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-26 10:33:12', '2025-12-26 10:33:12', 67537197),
(545, '31.31.187.77', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36', 'Yemen', 'Sanaa', '2025-12-26 13:30:58', '2025-12-26 13:30:58', 36296105),
(546, '31.31.187.77', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36', 'Yemen', 'Sanaa', '2025-12-26 13:31:02', '2025-12-26 13:31:02', 36296105),
(547, '31.31.187.77', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36', 'Yemen', 'Sanaa', '2025-12-26 13:32:07', '2025-12-26 13:32:07', 36296105),
(548, '31.31.187.77', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36', 'Yemen', 'Sanaa', '2025-12-26 13:32:10', '2025-12-26 13:32:10', 36296105),
(549, '31.31.187.77', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/29.0 Chrome/136.0.0.0 Mobile Safari/537.36', 'Yemen', 'Sanaa', '2025-12-26 13:32:25', '2025-12-26 13:32:25', 36296105),
(550, '105.154.92.232', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-26 21:40:54', '2025-12-26 21:40:54', 23584031),
(551, '17.241.227.243', '/checkout', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-26 21:55:32', '2025-12-26 21:55:32', 97845310),
(552, '17.246.23.245', '/checkout', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-27 06:40:02', '2025-12-27 06:40:02', 99710895),
(553, '66.249.69.99', '/contact', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-27 11:07:16', '2025-12-27 11:07:16', 67537197),
(554, '66.249.69.99', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-27 18:00:53', '2025-12-27 18:00:53', 67537197),
(555, '105.155.93.14', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-27 18:07:23', '2025-12-27 18:07:23', 23584031),
(556, '66.249.66.36', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/141.0.7390.122 Safari/537.36', 'United States', 'Mountain View', '2025-12-27 19:07:44', '2025-12-27 19:07:44', 67537197),
(557, '66.249.66.6', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-27 19:07:45', '2025-12-27 19:07:45', 67537197),
(558, '105.155.93.14', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-27 21:10:15', '2025-12-27 21:10:15', 90877605),
(559, '105.155.93.14', '/products', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-27 21:10:20', '2025-12-27 21:10:20', 90877605),
(560, '105.155.93.14', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2025-12-27 21:10:28', '2025-12-27 21:10:28', 90877605),
(561, '105.155.93.14', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2025-12-27 21:23:43', '2025-12-27 21:23:43', 23584031),
(562, '66.249.69.100', '/products/%D9%85%D8%A7%D8%B3%D9%83-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A-%D9%84%D9%84%D8%B4%D8%B9%D8%B1', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-28 04:49:43', '2025-12-28 04:49:43', 67537197),
(563, '66.249.69.100', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-28 06:14:20', '2025-12-28 06:14:20', 67537197),
(564, '17.22.245.47', '/checkout', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2025-12-28 14:50:18', '2025-12-28 14:50:18', 92311843),
(565, '66.249.69.99', '/products/%D8%B9%D8%B7%D8%B1-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-28 22:05:13', '2025-12-28 22:05:13', 67537197),
(566, '2a03:2880:11ff:4f::', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/143.0.7499.109 Safari/537.36', 'United States', 'Fort Worth', '2025-12-29 10:31:45', '2025-12-29 10:31:45', 22963525),
(567, '66.249.69.101', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-29 10:47:49', '2025-12-29 10:47:49', 67537197),
(568, '66.249.69.99', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/141.0.7390.122 Safari/537.36', 'United States', 'Mountain View', '2025-12-29 10:47:50', '2025-12-29 10:47:50', 67537197);
INSERT INTO `visitors` (`id`, `ip_address`, `visited_url`, `user_agent`, `country`, `city`, `created_at`, `updated_at`, `client_id`) VALUES
(569, '66.249.66.70', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-12-29 18:11:22', '2025-12-29 18:11:22', 67537197),
(570, '66.249.69.100', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-29 21:25:28', '2025-12-29 21:25:28', 67537197),
(571, '66.249.66.70', '/cart', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/141.0.7390.122 Safari/537.36', 'United States', 'Allentown', '2025-12-30 09:00:38', '2025-12-30 09:00:38', 67537197),
(572, '66.249.66.160', '/cart', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2025-12-30 09:00:38', '2025-12-30 09:00:38', 67537197),
(573, '66.249.66.36', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-31 16:58:13', '2025-12-31 16:58:13', 67537197),
(574, '66.249.66.69', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/141.0.7390.122 Safari/537.36', 'United States', 'Allentown', '2025-12-31 16:58:26', '2025-12-31 16:58:26', 67537197),
(575, '66.249.66.36', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2025-12-31 16:58:27', '2025-12-31 16:58:27', 67537197),
(576, '74.125.218.9', '/products', 'AdsBot-Google (+http://www.google.com/adsbot.html)', 'United States', 'Mountain View', '2025-12-31 19:49:25', '2025-12-31 19:49:25', 67537197),
(577, '41.251.153.209', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2026-01-01 21:24:12', '2026-01-01 21:24:12', 23584031),
(578, '41.251.153.209', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2026-01-01 21:24:12', '2026-01-01 21:24:12', 23584031),
(579, '197.230.59.4', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.102 Safari/537.36s', 'Morocco', 'Casablanca', '2026-01-01 21:24:19', '2026-01-01 21:24:19', 45510565),
(580, '197.230.59.4', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2026-01-01 21:24:19', '2026-01-01 21:24:19', 68290764),
(581, '197.230.59.4', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML like Gecko) Chrome/143.0.7499.102 Safari/537.36', 'Morocco', 'Casablanca', '2026-01-01 21:24:25', '2026-01-01 21:24:25', 36247453),
(582, '197.230.59.4', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2026-01-01 21:24:29', '2026-01-01 21:24:29', 10869186),
(583, '66.249.77.9', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Oskaloosa', '2026-01-02 02:49:07', '2026-01-02 02:49:07', 67537197),
(584, '66.249.77.10', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Oskaloosa', '2026-01-02 04:59:02', '2026-01-02 04:59:02', 67537197),
(585, '66.249.77.9', '/products/%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%B7%D8%A8%D9%8A%D8%B9%D9%8A-%D8%A7%D9%84%D8%A3%D8%B5%D9%84%D9%8A-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A-46092', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Oskaloosa', '2026-01-02 07:10:19', '2026-01-02 07:10:19', 67537197),
(586, '66.249.77.9', '/about', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Oskaloosa', '2026-01-02 09:22:42', '2026-01-02 09:22:42', 67537197),
(587, '196.126.16.244', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2026-01-02 09:38:36', '2026-01-02 09:38:36', 23584031),
(588, '40.77.167.61', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'United States', 'Boydton', '2026-01-02 11:38:19', '2026-01-02 11:38:19', 82566391),
(589, '40.77.179.122', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/100.0.4896.127 Safari/537.36', 'United States', 'Quincy', '2026-01-02 11:54:13', '2026-01-02 11:54:13', 79789457),
(590, '196.126.16.244', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2026-01-02 15:24:04', '2026-01-02 15:24:04', 23584031),
(591, '196.126.16.244', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2026-01-02 15:24:08', '2026-01-02 15:24:08', 23584031),
(592, '196.126.16.244', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2026-01-02 15:24:10', '2026-01-02 15:24:10', 23584031),
(593, '66.102.8.97', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36 (compatible; Google-Read-Aloud; +https://support.google.com/webmasters/answer/1061943)', 'United States', 'Mountain View', '2026-01-02 15:24:12', '2026-01-02 15:24:12', 18083259),
(594, '196.126.16.244', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2026-01-02 15:24:12', '2026-01-02 15:24:12', 23584031),
(595, '196.126.16.244', '/cart', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2026-01-02 15:24:15', '2026-01-02 15:24:15', 23584031),
(596, '196.126.16.244', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2026-01-02 15:24:17', '2026-01-02 15:24:17', 23584031),
(597, '196.126.16.244', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2026-01-02 15:24:18', '2026-01-02 15:24:18', 23584031),
(598, '196.126.16.244', '/cart', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2026-01-02 15:24:20', '2026-01-02 15:24:20', 23584031),
(599, '196.126.16.244', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2026-01-02 15:24:22', '2026-01-02 15:24:22', 23584031),
(600, '196.126.16.244', '/cart', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Rabat', '2026-01-02 15:44:38', '2026-01-02 15:44:38', 23584031),
(601, '66.249.77.9', '/about', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Oskaloosa', '2026-01-02 20:19:33', '2026-01-02 20:19:33', 67537197),
(602, '2a03:2880:18ff:70::', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.1 Mobile/15E148 Safari/604.1', 'United States', 'Springfield', '2026-01-02 21:58:20', '2026-01-02 21:58:20', 59183235),
(603, '2a03:2880:18ff:52::', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.1 Mobile/15E148 Safari/604.1', 'United States', 'Springfield', '2026-01-02 21:58:40', '2026-01-02 21:58:40', 59183235),
(604, '149.56.150.155', '/', 'Mozilla/5.0 (compatible; Dataprovider.com)', 'Canada', 'Montreal', '2026-01-05 04:19:02', '2026-01-05 04:19:02', 67403735),
(605, '212.163.32.97', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Spain', 'Madrid', '2026-01-05 22:58:35', '2026-01-05 22:58:35', 24655973),
(606, '66.249.77.10', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Oskaloosa', '2026-01-06 00:37:53', '2026-01-06 00:37:53', 67537197),
(607, '66.249.77.9', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Oskaloosa', '2026-01-06 00:47:06', '2026-01-06 00:47:06', 67537197),
(608, '105.77.204.50', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Mohammedia', '2026-01-06 02:52:31', '2026-01-06 02:52:31', 23584031),
(609, '102.96.27.68', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-06 15:28:21', '2026-01-06 15:28:21', 23584031),
(610, '105.67.0.215', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Agadir', '2026-01-06 23:08:22', '2026-01-06 23:08:22', 78163451),
(611, '105.67.0.215', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Agadir', '2026-01-06 23:08:30', '2026-01-06 23:08:30', 78163451),
(612, '105.67.0.215', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Mobile Safari/537.36', 'Morocco', 'Agadir', '2026-01-06 23:08:56', '2026-01-06 23:08:56', 78163451),
(613, '5.255.110.120', '/', '\"Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36\"', 'The Netherlands', 'Dronten', '2026-01-07 02:40:12', '2026-01-07 02:40:12', 90927983),
(614, '5.255.110.120', '/', '\"Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36\"', 'The Netherlands', 'Dronten', '2026-01-07 02:40:13', '2026-01-07 02:40:13', 90927983),
(615, '66.249.66.161', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.169 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2026-01-08 04:05:01', '2026-01-08 04:05:01', 67537197),
(616, '66.249.66.6', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.7390.122 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2026-01-08 04:05:21', '2026-01-08 04:05:21', 67537197),
(617, '17.246.19.233', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2026-01-08 13:25:11', '2026-01-08 13:25:11', 26305057),
(618, '17.246.15.132', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2026-01-08 16:23:10', '2026-01-08 16:23:10', 28332853),
(619, '66.249.77.9', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.169 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Oskaloosa', '2026-01-08 17:43:43', '2026-01-08 17:43:43', 67537197),
(620, '197.146.120.253', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Agadir', '2026-01-08 17:44:00', '2026-01-08 17:44:00', 20278819),
(621, '66.249.72.4', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.169 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Three Rivers', '2026-01-10 10:06:18', '2026-01-10 10:06:18', 67537197),
(622, '41.251.171.213', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2026-01-10 20:05:49', '2026-01-10 20:05:49', 90877605),
(623, '204.137.14.92', '/', '\"Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36\"', 'United States', 'Chicago', '2026-01-11 05:31:05', '2026-01-11 05:31:05', 94115914),
(624, '17.246.15.103', '/checkout', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2026-01-11 12:26:51', '2026-01-11 12:26:51', 64692513),
(625, '45.41.141.165', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/116.0.0.0 Safari/537.36', 'United States', 'Ashburn', '2026-01-11 14:58:13', '2026-01-11 14:58:13', 96213604),
(626, '52.87.156.238', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.5 Mobile/15E148 Safari/604.1', 'United States', 'Ashburn', '2026-01-12 02:41:58', '2026-01-12 02:41:58', 74038298),
(627, '54.87.10.253', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36', 'United States', 'Ashburn', '2026-01-12 02:42:01', '2026-01-12 02:42:01', 76582441),
(628, '66.249.66.69', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.169 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2026-01-13 06:25:58', '2026-01-13 06:25:58', 67537197),
(629, '66.249.66.162', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/143.0.7499.169 Safari/537.36', 'United States', 'Allentown', '2026-01-13 06:28:27', '2026-01-13 06:28:27', 67537197),
(630, '66.249.66.70', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.169 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2026-01-13 06:28:27', '2026-01-13 06:28:27', 67537197),
(631, '66.249.72.5', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.169 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Three Rivers', '2026-01-13 08:24:48', '2026-01-13 08:24:48', 67537197),
(632, '66.249.72.6', '/products/%D8%A2%D9%84%D8%A9-%D8%AA%D9%82%D8%B7%D9%8A%D8%B9-%D8%A7%D9%84%D8%AE%D8%B6%D8%B1%D9%88%D8%A7%D8%AA-%D9%85%D8%AA%D8%B9%D8%AF%D8%AF%D8%A9-%D8%A7%D9%84%D9%88%D8%B8%D8%A7%D8%A6%D9%81-13595', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.169 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Three Rivers', '2026-01-13 13:21:22', '2026-01-13 13:21:22', 67537197),
(633, '66.249.72.6', '/products/%D8%A2%D9%84%D8%A9-%D8%AA%D9%82%D8%B7%D9%8A%D8%B9-%D8%A7%D9%84%D8%AE%D8%B6%D8%B1%D9%88%D8%A7%D8%AA-%D9%85%D8%AA%D8%B9%D8%AF%D8%AF%D8%A9-%D8%A7%D9%84%D9%88%D8%B8%D8%A7%D8%A6%D9%81-13595', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/143.0.7499.169 Safari/537.36', 'United States', 'Three Rivers', '2026-01-13 13:21:22', '2026-01-13 13:21:22', 67537197),
(634, '102.100.184.129', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-13 15:55:48', '2026-01-13 15:55:48', 23584031),
(635, '207.46.13.18', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'United States', 'Quincy', '2026-01-14 08:03:51', '2026-01-14 08:03:51', 46835560),
(636, '40.77.177.4', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/136.0.0.0 Safari/537.36', 'United States', 'Quincy', '2026-01-14 08:19:48', '2026-01-14 08:19:48', 33684743),
(637, '105.77.204.151', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2026-01-14 14:45:32', '2026-01-14 14:45:32', 90877605),
(638, '105.77.204.151', '/products/%D8%B5%D8%A7%D8%A8%D9%88%D9%86-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%B7%D8%A8%D9%8A%D8%B9%D9%8A-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2026-01-14 14:45:49', '2026-01-14 14:45:49', 90877605),
(639, '105.77.204.219', '/products', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'Morocco', 'Casablanca', '2026-01-14 16:22:18', '2026-01-14 16:22:18', 90877605),
(640, '105.77.204.219', '/products/%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%B7%D8%A8%D9%8A%D8%B9%D9%8A-%D8%A7%D9%84%D8%A3%D8%B5%D9%84%D9%8A-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A-46092', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'Morocco', 'Casablanca', '2026-01-14 16:23:21', '2026-01-14 16:23:21', 90877605),
(641, '105.77.204.219', '/contact', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'Morocco', 'Casablanca', '2026-01-14 16:23:37', '2026-01-14 16:23:37', 90877605),
(642, '105.77.204.219', '/contact', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1', 'Morocco', 'Casablanca', '2026-01-14 16:24:03', '2026-01-14 16:24:03', 90877605),
(643, '102.100.159.250', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-15 10:13:51', '2026-01-15 10:13:51', 23584031),
(644, '102.100.159.250', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-15 14:55:57', '2026-01-15 14:55:57', 23584031),
(645, '102.100.159.250', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-15 14:56:05', '2026-01-15 14:56:05', 23584031),
(646, '102.100.159.250', '/products/%D8%B5%D8%A7%D8%A8%D9%88%D9%86-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D8%B7%D8%A8%D9%8A%D8%B9%D9%8A-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-15 14:56:15', '2026-01-15 14:56:15', 23584031),
(647, '102.100.159.250', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-15 16:27:39', '2026-01-15 16:27:39', 23584031),
(648, '160.166.18.115', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 26_0_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/143.0.7499.151 Mobile/15E148 Safari/604.1', 'Morocco', 'Casablanca', '2026-01-15 16:28:04', '2026-01-15 16:28:04', 98250336),
(649, '66.249.77.98', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.192 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2026-01-15 16:28:22', '2026-01-15 16:28:22', 67537197),
(650, '66.249.77.97', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/143.0.7499.192 Safari/537.36', 'United States', 'Mountain View', '2026-01-15 16:28:22', '2026-01-15 16:28:22', 67537197),
(651, '160.166.18.115', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 26_0_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/143.0.7499.151 Mobile/15E148 Safari/604.1', 'Morocco', 'Casablanca', '2026-01-15 16:28:39', '2026-01-15 16:28:39', 98250336),
(652, '105.158.86.139', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Marrakesh', '2026-01-15 16:46:14', '2026-01-15 16:46:14', 80305932),
(653, '102.100.159.250', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-15 16:55:45', '2026-01-15 16:55:45', 23584031),
(654, '105.158.86.139', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Marrakesh', '2026-01-15 17:01:03', '2026-01-15 17:01:03', 80305932),
(655, '102.100.159.250', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-15 17:05:43', '2026-01-15 17:05:43', 23584031),
(656, '102.100.159.250', '/faqs', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-15 17:05:49', '2026-01-15 17:05:49', 23584031),
(657, '102.100.159.250', '/about', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-15 17:05:53', '2026-01-15 17:05:53', 23584031),
(658, '102.100.159.250', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-15 17:06:01', '2026-01-15 17:06:01', 23584031),
(659, '66.102.8.98', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36 (compatible; Google-Read-Aloud; +https://support.google.com/webmasters/answer/1061943)', 'United States', 'Mountain View', '2026-01-15 17:06:03', '2026-01-15 17:06:03', 71512293),
(660, '102.100.159.250', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-15 17:06:07', '2026-01-15 17:06:07', 23584031),
(661, '142.250.32.6', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36 (compatible; Google-Read-Aloud; +https://support.google.com/webmasters/answer/1061943)', 'United States', 'Mountain View', '2026-01-15 17:06:09', '2026-01-15 17:06:09', 38950788),
(662, '102.100.159.250', '/contact', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Meknes', '2026-01-15 17:40:38', '2026-01-15 17:40:38', 23584031),
(663, '105.154.33.225', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2026-01-15 18:48:06', '2026-01-15 18:48:06', 23584031),
(664, '41.140.139.63', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Mobile Safari/537.36', 'Morocco', 'Aïn Taoujdat', '2026-01-15 22:20:30', '2026-01-15 22:20:30', 40529991),
(665, '41.140.139.63', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Mobile Safari/537.36', 'Morocco', 'Aïn Taoujdat', '2026-01-15 22:20:40', '2026-01-15 22:20:40', 40529991),
(666, '66.249.83.11', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36 (compatible; Google-Read-Aloud; +https://support.google.com/webmasters/answer/1061943)', 'United States', 'Mountain View', '2026-01-15 22:20:43', '2026-01-15 22:20:43', 20129557),
(667, '41.140.139.63', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Mobile Safari/537.36', 'Morocco', 'Aïn Taoujdat', '2026-01-15 22:20:48', '2026-01-15 22:20:48', 40529991),
(668, '41.140.139.63', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Mobile Safari/537.36', 'Morocco', 'Aïn Taoujdat', '2026-01-15 22:20:59', '2026-01-15 22:20:59', 40529991),
(669, '41.140.139.63', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Mobile Safari/537.36', 'Morocco', 'Aïn Taoujdat', '2026-01-15 22:21:05', '2026-01-15 22:21:05', 40529991),
(670, '66.102.8.96', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36 (compatible; Google-Read-Aloud; +https://support.google.com/webmasters/answer/1061943)', 'United States', 'Mountain View', '2026-01-15 22:21:07', '2026-01-15 22:21:07', 39934593),
(671, '41.140.139.63', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Mobile Safari/537.36', 'Morocco', 'Aïn Taoujdat', '2026-01-15 23:55:05', '2026-01-15 23:55:05', 40529991),
(672, '41.140.139.63', '/products', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Mobile Safari/537.36', 'Morocco', 'Aïn Taoujdat', '2026-01-15 23:55:21', '2026-01-15 23:55:21', 40529991),
(673, '66.249.77.101', '/checkout', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.192 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2026-01-16 23:32:45', '2026-01-16 23:32:45', 67537197),
(674, '202.8.43.219', '/', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'United States', 'Sterling', '2026-01-17 08:25:28', '2026-01-17 08:25:28', 23429864),
(675, '160.176.18.25', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2026-01-17 12:01:02', '2026-01-17 12:01:02', 90877605),
(676, '160.176.18.25', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', NULL, NULL, '2026-01-17 13:10:38', '2026-01-17 13:10:38', 94451656),
(677, '160.176.18.25', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:146.0) Gecko/20100101 Firefox/146.0', NULL, NULL, '2026-01-17 13:11:24', '2026-01-17 13:11:24', 37189998),
(678, '205.169.39.27', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/117.0.5938.132 Safari/537.36', NULL, NULL, '2026-01-17 13:12:26', '2026-01-17 13:12:26', 62696547),
(679, '205.169.39.151', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/79.0.3945.79 Safari/537.36', NULL, NULL, '2026-01-17 13:13:03', '2026-01-17 13:13:03', 22461867),
(680, '34.116.214.85', '/', 'Mozilla/5.0 (iPhone13,2; U; CPU iPhone OS 14_0 like Mac OS X) AppleWebKit/602.1.50 (KHTML, like Gecko) Version/10.0 Mobile/15E148 Safari/602.1', NULL, NULL, '2026-01-17 13:13:12', '2026-01-17 13:13:12', 24637218),
(681, '152.39.187.116', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/143.0.7499.151 Mobile/15E148 Safari/604.1', NULL, NULL, '2026-01-17 13:13:19', '2026-01-17 13:13:19', 83580564),
(682, '104.168.71.147', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/143.0.7499.151 Mobile/15E148 Safari/604.1', NULL, NULL, '2026-01-17 13:13:27', '2026-01-17 13:13:27', 89115314),
(683, '41.141.93.120', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2026-01-17 14:26:33', '2026-01-17 14:26:33', 94451656),
(684, '127.0.0.1', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', NULL, NULL, '2026-01-17 14:38:57', '2026-01-17 14:38:57', 1),
(685, '105.76.135.101', '/products/%D8%A2%D9%84%D8%A9-%D8%AA%D9%82%D8%B7%D9%8A%D8%B9-%D8%A7%D9%84%D8%AE%D8%B6%D8%B1%D9%88%D8%A7%D8%AA-%D9%85%D8%AA%D8%B9%D8%AF%D8%AF%D8%A9-%D8%A7%D9%84%D9%88%D8%B8%D8%A7%D8%A6%D9%81-13595', 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_7_12 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.6.1 Mobile/15E148 Safari/604.1', 'Morocco', 'Fes', '2026-01-18 12:10:46', '2026-01-18 12:10:46', 80049355),
(686, '66.249.77.101', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.192 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2026-01-19 00:05:58', '2026-01-19 00:05:58', 67537197),
(687, '66.249.77.102', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.192 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2026-01-19 09:49:04', '2026-01-19 09:49:04', 67537197),
(688, '17.241.227.112', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2026-01-19 10:42:42', '2026-01-19 10:42:42', 71134161),
(689, '17.22.245.39', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2026-01-19 11:20:17', '2026-01-19 11:20:17', 36285758),
(690, '66.249.66.203', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.192 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2026-01-20 01:33:50', '2026-01-20 01:33:50', 67537197),
(691, '66.249.66.161', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/143.0.7499.192 Safari/537.36', 'United States', 'Allentown', '2026-01-20 01:33:51', '2026-01-20 01:33:51', 67537197),
(692, '66.249.77.101', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.192 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2026-01-20 05:17:14', '2026-01-20 05:17:14', 67537197),
(693, '105.77.204.253', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2026-01-20 23:49:13', '2026-01-20 23:49:13', 23584031),
(694, '66.249.66.202', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.192 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2026-01-22 15:27:45', '2026-01-22 15:27:45', 67537197),
(695, '66.249.77.100', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.192 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2026-01-23 07:01:59', '2026-01-23 07:01:59', 67537197),
(696, '66.249.77.100', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.192 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2026-01-23 20:26:41', '2026-01-23 20:26:41', 67537197),
(697, '66.249.77.100', '/', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; Googlebot/2.1; +http://www.google.com/bot.html) Chrome/143.0.7499.192 Safari/537.36', 'United States', 'Mountain View', '2026-01-23 20:28:34', '2026-01-23 20:28:34', 67537197),
(698, '66.249.77.100', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.192 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Mountain View', '2026-01-23 20:28:37', '2026-01-23 20:28:37', 67537197),
(699, '2a01:4f9:3b:4155::2', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/104.0.5112.81 Safari/537.36', 'Finland', 'Helsinki', '2026-01-23 22:50:32', '2026-01-23 22:50:32', 38106379),
(700, '66.249.66.160', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.192 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Allentown', '2026-01-24 15:39:39', '2026-01-24 15:39:39', 67537197),
(701, '41.141.30.172', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:147.0) Gecko/20100101 Firefox/147.0', 'Morocco', 'Casablanca', '2026-01-24 19:30:51', '2026-01-24 19:30:51', 24676495),
(702, '41.141.30.172', '/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:147.0) Gecko/20100101 Firefox/147.0', 'Morocco', 'Casablanca', '2026-01-24 19:31:03', '2026-01-24 19:31:03', 24676495),
(703, '41.141.30.172', '/public/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:147.0) Gecko/20100101 Firefox/147.0', 'Morocco', 'Casablanca', '2026-01-24 19:31:19', '2026-01-24 19:31:19', 24676495),
(704, '41.141.30.172', '/public/', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:147.0) Gecko/20100101 Firefox/147.0', 'Morocco', 'Casablanca', '2026-01-24 19:31:24', '2026-01-24 19:31:24', 24676495),
(705, '17.22.237.200', '/products/%D8%B9%D8%B7%D8%B1-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86-%D8%A7%D9%84%D9%85%D8%BA%D8%B1%D8%A8%D9%8A', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2026-01-24 19:55:29', '2026-01-24 19:55:29', 73618196),
(706, '41.248.115.70', '/products/%D8%A2%D9%84%D8%A9-%D8%AA%D9%82%D8%B7%D9%8A%D8%B9-%D8%A7%D9%84%D8%AE%D8%B6%D8%B1%D9%88%D8%A7%D8%AA-%D9%85%D8%AA%D8%B9%D8%AF%D8%AF%D8%A9-%D8%A7%D9%84%D9%88%D8%B8%D8%A7%D8%A6%D9%81-13595', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Mobile Safari/537.36', 'Morocco', 'Fes', '2026-01-27 09:18:55', '2026-01-27 09:18:55', 68814795),
(707, '17.241.227.123', '/products', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2026-01-27 17:01:43', '2026-01-27 17:01:43', 26411459),
(708, '17.22.253.92', '/products/%D9%85%D9%82%D8%B4%D8%B1-%D8%A7%D9%84%D8%AC%D8%B3%D9%85-%D8%A8%D8%B2%D9%8A%D8%AA-%D8%A7%D9%84%D8%A3%D8%B1%D9%83%D8%A7%D9%86', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.4 Safari/605.1.15 (Applebot/0.1; +http://www.apple.com/go/applebot)', 'United States', 'Cupertino', '2026-01-28 01:34:16', '2026-01-28 01:34:16', 47991373),
(709, '66.249.72.4', '/products', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.192 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Three Rivers', '2026-01-28 15:19:55', '2026-01-28 15:19:55', 67537197),
(710, '84.40.216.199', '/about', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:147.0) Gecko/20100101 Firefox/147.0', 'Poland', 'Zielonki', '2026-01-28 15:49:13', '2026-01-28 15:49:13', 48259995),
(711, '66.249.72.4', '/', 'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.7499.192 Mobile Safari/537.36 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)', 'United States', 'Three Rivers', '2026-01-28 17:08:16', '2026-01-28 17:08:16', 67537197),
(712, '152.39.220.246', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/143.0.7499.151 Mobile/15E148 Safari/604.1', 'United States', 'New York', '2026-02-12 18:10:22', '2026-02-12 18:10:22', 59430722),
(713, '119.13.214.99', '/', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/143.0.7499.151 Mobile/15E148 Safari/604.1', 'United States', 'Detroit', '2026-02-12 18:10:25', '2026-02-12 18:10:25', 14498740),
(714, '105.159.200.190', '/', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'Morocco', 'Casablanca', '2026-02-12 18:12:05', '2026-02-12 18:12:05', 23617297),
(715, '105.159.200.190', '/', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Mobile Safari/537.36', 'Morocco', 'Casablanca', '2026-02-12 18:18:50', '2026-02-12 18:18:50', 23617297),
(716, '52.12.95.123', '/', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.7632.45 Safari/537.36', 'United States', 'Portland', '2026-02-12 20:46:19', '2026-02-12 20:46:19', 60678425);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_user_id_foreign` (`user_id`);

--
-- Index pour la table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`) USING HASH,
  ADD KEY `categories_parent_id_foreign` (`parent_id`);

--
-- Index pour la table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `conversations`
--
ALTER TABLE `conversations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `conversations_user_id_foreign` (`user_id`);

--
-- Index pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Index pour la table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `home_reviews`
--
ALTER TABLE `home_reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `home_reviews_review_id_foreign` (`review_id`);

--
-- Index pour la table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD KEY `media_user_id_foreign` (`user_id`);

--
-- Index pour la table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `messages_user_id_foreign` (`user_id`),
  ADD KEY `messages_conversation_id_foreign` (`conversation_id`),
  ADD KEY `messages_admin_id_foreign` (`admin_id`);

--
-- Index pour la table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `newsletters`
--
ALTER TABLE `newsletters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `newsletters_email_unique` (`email`);

--
-- Index pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Index pour la table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Index pour la table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`);

--
-- Index pour la table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pages_slug_unique` (`slug`);

--
-- Index pour la table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Index pour la table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Index pour la table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Index pour la table `product_colors`
--
ALTER TABLE `product_colors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_colors_product_id_foreign` (`product_id`);

--
-- Index pour la table `product_sizes`
--
ALTER TABLE `product_sizes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_sizes_product_id_foreign` (`product_id`);

--
-- Index pour la table `product_sub_images`
--
ALTER TABLE `product_sub_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_sub_images_product_id_foreign` (`product_id`);

--
-- Index pour la table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`),
  ADD KEY `reviews_product_id_foreign` (`product_id`);

--
-- Index pour la table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Index pour la table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `shippings`
--
ALTER TABLE `shippings`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `stores`
--
ALTER TABLE `stores`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Index pour la table `visitors`
--
ALTER TABLE `visitors`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT pour la table `conversations`
--
ALTER TABLE `conversations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `home_reviews`
--
ALTER TABLE `home_reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT pour la table `newsletters`
--
ALTER TABLE `newsletters`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT pour la table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pour la table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT pour la table `product_colors`
--
ALTER TABLE `product_colors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `product_sizes`
--
ALTER TABLE `product_sizes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `product_sub_images`
--
ALTER TABLE `product_sub_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `shippings`
--
ALTER TABLE `shippings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `stores`
--
ALTER TABLE `stores`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `visitors`
--
ALTER TABLE `visitors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=717;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `conversations`
--
ALTER TABLE `conversations`
  ADD CONSTRAINT `conversations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `home_reviews`
--
ALTER TABLE `home_reviews`
  ADD CONSTRAINT `home_reviews_review_id_foreign` FOREIGN KEY (`review_id`) REFERENCES `reviews` (`id`);

--
-- Contraintes pour la table `media`
--
ALTER TABLE `media`
  ADD CONSTRAINT `media_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `messages_conversation_id_foreign` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`),
  ADD CONSTRAINT `messages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `product_colors`
--
ALTER TABLE `product_colors`
  ADD CONSTRAINT `product_colors_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `product_sizes`
--
ALTER TABLE `product_sizes`
  ADD CONSTRAINT `product_sizes_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `product_sub_images`
--
ALTER TABLE `product_sub_images`
  ADD CONSTRAINT `product_sub_images_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
