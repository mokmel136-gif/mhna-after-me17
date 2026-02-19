-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 19 فبراير 2026 الساعة 19:30
-- إصدار الخادم: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mahna_db`
--

-- --------------------------------------------------------

--
-- بنية الجدول `ai_chat_sessions`
--

CREATE TABLE `ai_chat_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `session_status` varchar(191) NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `ai_chat_sessions`
--

INSERT INTO `ai_chat_sessions` (`id`, `customer_id`, `session_status`, `created_at`, `updated_at`) VALUES
(1, 1, 'active', NULL, NULL);

-- --------------------------------------------------------

--
-- بنية الجدول `ai_messages`
--

CREATE TABLE `ai_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ai_session_id` bigint(20) UNSIGNED NOT NULL,
  `role` enum('user','assistant') NOT NULL,
  `content` text NOT NULL,
  `detected_intent` varchar(191) DEFAULT NULL,
  `entity_type` varchar(191) DEFAULT NULL,
  `suggested_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`suggested_ids`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `ai_messages`
--

INSERT INTO `ai_messages` (`id`, `ai_session_id`, `role`, `content`, `detected_intent`, `entity_type`, `suggested_ids`, `created_at`, `updated_at`) VALUES
(1, 1, 'user', 'مرحباً، كيف يمكنك مساعدتي؟', NULL, NULL, NULL, NULL, NULL),
(2, 1, 'user', 'اريد سباك', NULL, NULL, NULL, '2026-02-10 18:36:22', '2026-02-10 18:36:22'),
(3, 1, 'user', 'hello', NULL, NULL, NULL, '2026-02-10 18:36:31', '2026-02-10 18:36:31'),
(4, 1, 'user', 'hello', NULL, NULL, NULL, '2026-02-10 18:36:32', '2026-02-10 18:36:32'),
(5, 1, 'user', 'hello', NULL, NULL, NULL, '2026-02-10 18:37:21', '2026-02-10 18:37:21'),
(6, 1, 'user', 'hello', NULL, NULL, NULL, '2026-02-10 18:37:21', '2026-02-10 18:37:21'),
(7, 1, 'user', 'اريد سباك', NULL, NULL, NULL, '2026-02-10 18:41:58', '2026-02-10 18:41:58'),
(8, 1, 'user', 'hi', NULL, NULL, NULL, '2026-02-10 19:17:02', '2026-02-10 19:17:02'),
(9, 1, 'user', 'مرحب', NULL, NULL, NULL, '2026-02-10 19:20:44', '2026-02-10 19:20:44'),
(10, 1, 'user', 'سس', NULL, NULL, NULL, '2026-02-10 19:21:29', '2026-02-10 19:21:29'),
(11, 1, 'user', 'ss', NULL, NULL, NULL, '2026-02-10 19:26:36', '2026-02-10 19:26:36'),
(12, 1, 'user', 'مرحبا', NULL, NULL, NULL, '2026-02-10 19:26:44', '2026-02-10 19:26:44'),
(13, 1, 'user', 'سس', NULL, NULL, NULL, '2026-02-10 19:28:36', '2026-02-10 19:28:36'),
(14, 1, 'user', 'سس', NULL, NULL, NULL, '2026-02-10 19:35:03', '2026-02-10 19:35:03'),
(15, 1, 'assistant', 'أهلاً وسهلاً! ما هو السؤال؟ هل لديك مشكلة في سباكة، كهرباء، تكييف، أجهزة منزلية، نجارة أو ألومنيوم؟', 'ollama-mehna-bot', NULL, NULL, '2026-02-10 19:35:20', '2026-02-10 19:35:20'),
(16, 1, 'user', 'اريد سباك', NULL, NULL, NULL, '2026-02-11 19:54:25', '2026-02-11 19:54:25'),
(17, 1, 'assistant', 'أهلاً وسهلاً! محمد سعيد332 هو أفضل سباك في التطبيق، سوف نرسل له لك. ما هو نوع المشكلة التي تواجهك؟', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 19:54:48', '2026-02-11 19:54:48'),
(18, 1, 'user', 'معي الحنفي يهرب ماء', NULL, NULL, NULL, '2026-02-11 20:07:33', '2026-02-11 20:07:33'),
(19, 1, 'user', 'اشتي سباك', NULL, NULL, NULL, '2026-02-11 20:08:29', '2026-02-11 20:08:29'),
(20, 1, 'assistant', 'أهلاً يا أخي! مشكلة السباكة، نعم نعم! محمد سعيد332 هو أفضل الفنيين المتاحين في تطبيق (مهنة) في اليمن. سوف نرسل له رسالة فوراً ليتصل بك ويعمل على حل مشكلتك. الله يهدينا!', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:08:44', '2026-02-11 20:08:44'),
(21, 1, 'user', 'الحنفي خارب', NULL, NULL, NULL, '2026-02-11 20:09:33', '2026-02-11 20:09:33'),
(22, 1, 'assistant', 'أهلاً يا أخي! ما هو مشكلتك مع الحنفي الخارب؟ هل هو ماء أو هواء؟ نصحني أن افصل القاطع أولاً ثم أغلق المحبس لتفادي أي تلفات. محمد سعيد332، سباكة، هو من أفضل الفنيين المتاحين في التطبيق. سأبلغه عليك فوراً.', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:09:49', '2026-02-11 20:09:49'),
(23, 1, 'user', 'معي العنفي خارب', NULL, NULL, NULL, '2026-02-11 20:12:29', '2026-02-11 20:12:29'),
(24, 1, 'assistant', 'أهلاً وسهلاً! ما هو نوع الخدمة التي تحتاجها؟ هل هو سباك أو كهربائي؟ \n\nلقد وجدنا محمد سعيد332، أحد أفضل السباكين في اليمن. رقم التواصل له هو 77700000044. يمكنك الاتصال به مباشرة لطلب الخدمة.', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:12:45', '2026-02-11 20:12:45'),
(25, 1, 'user', 'ماهي عاصمة السعودية', NULL, NULL, NULL, '2026-02-11 20:13:30', '2026-02-11 20:13:30'),
(26, 1, 'assistant', 'أهلاً وسهلاً! ما هو السؤال؟ لا توجد أي فنيين في التطبيق مرتبط بالسعودية، فهو تطبيق متخصص في خدمات المهنية مثل سباكة، كهرباء، تكييف، أجهزة منزلية، نجارة، ألومنيوم، دش. إذا كنت بحاجة إلى خدمة أو فني في اليمن، فسألني مرة أخرى!', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:13:47', '2026-02-11 20:13:47'),
(27, 1, 'user', 'انت ايش عملك', NULL, NULL, NULL, '2026-02-11 20:17:22', '2026-02-11 20:17:22'),
(28, 1, 'assistant', 'عذراً، الخادم المحلي (Ollama) غير متصل. تأكد من تشغيله أولاً.', 'exception', NULL, NULL, '2026-02-11 20:17:42', '2026-02-11 20:17:42'),
(29, 1, 'user', 'اشتي سباك', NULL, NULL, NULL, '2026-02-11 20:17:54', '2026-02-11 20:17:54'),
(30, 1, 'assistant', 'أهلاً يا سيدي! محمد سعيد هو أفضل فنيين في السباكة، رقم هاتفه 77700000044. يلبي طلبك في أسرع وقت ممكن!', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:18:03', '2026-02-11 20:18:03'),
(31, 1, 'user', 'كهرباء', NULL, NULL, NULL, '2026-02-11 20:18:17', '2026-02-11 20:18:17'),
(32, 1, 'assistant', 'أهلاً يا سيدي! لقد قمت بتحديد مشكلة الكهرباء. من المهم أن نزود القاطع والمنطق اللازم. ننصحك بالاتصال بمحمد سعيد332 (سباكة) على رقم الهاتف 77700000044. الله يخيرك!', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:18:30', '2026-02-11 20:18:30'),
(33, 1, 'user', 'من انت', NULL, NULL, NULL, '2026-02-11 20:18:52', '2026-02-11 20:18:52'),
(34, 1, 'assistant', 'أهلاً وسهلاً! أنا مساعد تطبيق مهنة، هنا لخدمتك. رقم الهاتف الأفضل محمد سعيد 332 (سباكة): 77700000044. ما هو المطلوب؟', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:19:01', '2026-02-11 20:19:01'),
(35, 1, 'user', 'ماهي عاصمة اليمن', NULL, NULL, NULL, '2026-02-11 20:19:25', '2026-02-11 20:19:25'),
(36, 1, 'assistant', 'أهلاً يامن! عاصمتنا هي صنعاء، يا رجل! محمد سعيد332 (سباكة) هو أفضل فنيين في تطبيق (مهنة)، رقم هاتفه 77700000044.', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:19:34', '2026-02-11 20:19:34'),
(37, 1, 'user', 'اشتي تاجر', NULL, NULL, NULL, '2026-02-11 20:19:47', '2026-02-11 20:19:47'),
(38, 1, 'assistant', 'أهلاً وسهلاً! محمد سعيد هو أفضل سباك فينا، رقم هاتفه 77700000044. يلبي طلبك!', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:19:53', '2026-02-11 20:19:53'),
(39, 1, 'user', 'اشتي تاجر من عندك', NULL, NULL, NULL, '2026-02-11 20:20:09', '2026-02-11 20:20:09'),
(40, 1, 'assistant', 'أهلاً وسهلاً! محمد سعيد332 هو أفضل فنيين لسباكة، رقم هاتفه 77700000044.', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:20:15', '2026-02-11 20:20:15'),
(41, 1, 'user', 'مرحبا', NULL, NULL, NULL, '2026-02-11 20:26:39', '2026-02-11 20:26:39'),
(42, 1, 'assistant', 'مرحباً يمني! كيف يمكن لنا أن نُساعدك اليوم؟', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:26:52', '2026-02-11 20:26:52'),
(43, 1, 'user', 'اشتي تاجر', NULL, NULL, NULL, '2026-02-11 20:27:03', '2026-02-11 20:27:03'),
(44, 1, 'assistant', 'أهلاً وسهلاً! ما هو مشكلتك يا تاجر؟', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:27:08', '2026-02-11 20:27:08'),
(45, 1, 'user', 'انا اشتي تاجر من عندكم', NULL, NULL, NULL, '2026-02-11 20:27:19', '2026-02-11 20:27:19'),
(46, 1, 'assistant', 'أهلاً وسهلاً بيك! نورتنا في مهنة. ما هو المطلوب؟ هل لديك مشكلة مع سباك أو كهرباء أو التكييف أو الأجهزة المنزلية أو النجارة أو الألومنيوم أو الدش؟ نحن هنا ل помощك.', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:27:31', '2026-02-11 20:27:31'),
(47, 1, 'user', 'اشتي سباك', NULL, NULL, NULL, '2026-02-11 20:27:44', '2026-02-11 20:27:44'),
(48, 1, 'assistant', 'أهلاً وسهلاً! ما هو مشكلتكم في السباكة؟ هل لديكم مشكلة في أنبوب الماء أو تركيب المضخة؟ ننصحك أولاً بأfclose القاطع والتحقق من الفتحات المائية، ثم يمكننا أن نرسل محمد سعيد332 (سباك 332) إليه لإصلاح المشكلة. رقم الاتصال له هو 77700000044.', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:28:01', '2026-02-11 20:28:01'),
(49, 1, 'user', 'اشتي قطع غيار', NULL, NULL, NULL, '2026-02-11 20:28:29', '2026-02-11 20:28:29'),
(50, 1, 'assistant', 'أهلا وسهلاً يا أخي! كفاكم شكاً فينا، نحن هنا لتنمية مهنة ونصائحك. إذا كنت بحاجة إلى قطع غيار من أي نوع، يمكننا أن نزودك بهم. ما هو النوع من القطع الغيار التي تحتاج إليها؟ هل هي لسباكة، كهرباء، تكييف، أجهزة منزلية، نجارة أو ألومنيوم؟', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:28:46', '2026-02-11 20:28:46'),
(51, 1, 'user', 'قطع غيار كهرباء', NULL, NULL, NULL, '2026-02-11 20:30:18', '2026-02-11 20:30:18'),
(52, 1, 'assistant', 'خادم الذكاء الاصطناعي غير متصل.', 'exception', NULL, NULL, '2026-02-11 20:30:38', '2026-02-11 20:30:38'),
(53, 1, 'user', 'مله كيف', NULL, NULL, NULL, '2026-02-11 20:31:00', '2026-02-11 20:31:00'),
(54, 1, 'assistant', 'أهلاً وسهلاً! مله كيف؟\n\n(Translation: Ah, welcome! What\'s the problem?)', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:31:05', '2026-02-11 20:31:05'),
(55, 1, 'user', 'تعرف تعز', NULL, NULL, NULL, '2026-02-11 20:31:35', '2026-02-11 20:31:35'),
(56, 1, 'assistant', 'أهلاً وسهلاً! ما هو تعز؟ \n\n(Translation: Ah, welcome! What is the problem?)', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:31:40', '2026-02-11 20:31:40'),
(57, 1, 'user', 'اشتي سباك', NULL, NULL, NULL, '2026-02-11 20:31:49', '2026-02-11 20:31:49'),
(58, 1, 'assistant', 'أهلاً وسهلاً! إيشكا سباك؟ هو مشكلتك مع السباك؟\n\nأنا راح أنصحك بفصيل القاطع أولاً، ثم نرى ما هو المطلوب بعدين. محمد سعيد 332 هو واحد من أفضل الفنيين في سباكة، يمكنك الاتصال به على الرقم 77700000044.', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:32:05', '2026-02-11 20:32:05'),
(59, 1, 'user', 'ماهي عاصمة مصر', NULL, NULL, NULL, '2026-02-11 20:32:25', '2026-02-11 20:32:25'),
(60, 1, 'assistant', 'أهلاً وسهلاً! عاصمة مصر هى القاهرة، يا رجل!', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:32:30', '2026-02-11 20:32:30'),
(61, 1, 'user', 'ماهيا اعراض الكلى', NULL, NULL, NULL, '2026-02-11 20:32:59', '2026-02-11 20:32:59'),
(62, 1, 'assistant', 'خادم الذكاء الاصطناعي غير متصل.', 'exception', NULL, NULL, '2026-02-11 20:33:19', '2026-02-11 20:33:19'),
(63, 1, 'user', 'واو', NULL, NULL, NULL, '2026-02-11 20:36:50', '2026-02-11 20:36:50'),
(64, 1, 'assistant', 'أهلا وسهلا! ما هو مشكلتك؟ هل لديك مشكلة في سباكة أو كهرباء أو تكييف أو أجهزة منزلية أو نجارة أو ألومنيوم أو دش؟', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:37:03', '2026-02-11 20:37:03'),
(65, 1, 'user', 'اشتى تاجر', NULL, NULL, NULL, '2026-02-11 20:37:19', '2026-02-11 20:37:19'),
(66, 1, 'assistant', 'أهلاً وسهلاً! مساعد تطبيق مهنة هنا. ما هو مشكلتك؟ هل لديك مشكلة في سباكة أو كهرباء أو التكييف أو الأجهزة المنزلية أو النجارة أو الألومنيوم أو الدش؟', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:37:33', '2026-02-11 20:37:33'),
(67, 1, 'user', 'معي اللنبه ماتشتغل', NULL, NULL, NULL, '2026-02-11 20:38:01', '2026-02-11 20:38:01'),
(68, 1, 'assistant', 'أهلاً وسهلاً! مساعد تطبيق مهنة هنا. ما هو المشكلة التي تواجهك؟ هل هي في سباكة، كهرباء، فنيين، صيانة، أو متاجر؟ \n\nتأكد أني سوف أستخدم اللهجة اليمنية البيضاء المهذبة في إجابتي.', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:38:18', '2026-02-11 20:38:18'),
(69, 1, 'user', 'اشتي كهرباء', NULL, NULL, NULL, '2026-02-11 20:39:10', '2026-02-11 20:39:10'),
(70, 1, 'assistant', 'أهلاً وسهلاً! مساعد تطبيق مهنة هنا. ما هو مشكلتك مع الكهرباء؟ هل لديك مشكلة في التهويدي أو الفلترات أو أي شيء آخر؟ \n\nنصيحة احترازية: قبل أن نبدأ في حل المشكلة، من فضلك افصل القاطع والمرحاض لمنع أي تلف إضافي.', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:39:29', '2026-02-11 20:39:29'),
(71, 1, 'user', 'اشتي سباك', NULL, NULL, NULL, '2026-02-11 20:39:44', '2026-02-11 20:39:44'),
(72, 1, 'assistant', 'أهلاً وسهلاً! أنا مساعد تطبيق مهنة. ما هو مشكلتك مع السباكة؟ هل لديك مشكلة في تركيب أو صيانة نظام سباكة في منزلك؟ \n\nنصيحة احترازية: افصل القاطع إذا كنت تعاني من تسرب ماء أو ارتفاع درجات الحرارة.\n\nأنا سأقترح لكم فنيين مقترحين، محمد سعيد 332 (سباكة) هو واحد منهم. رقم هاتفهم 77700000044. هل تريد أن أتصل بهم؟', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:40:13', '2026-02-11 20:40:13'),
(73, 1, 'user', 'ارريد متاجر', NULL, NULL, NULL, '2026-02-11 20:40:23', '2026-02-11 20:40:23'),
(74, 1, 'user', 'مرحبا', NULL, NULL, NULL, '2026-02-11 20:53:41', '2026-02-11 20:53:41'),
(75, 1, 'user', 'اشتي سباك', NULL, NULL, NULL, '2026-02-11 20:54:25', '2026-02-11 20:54:25'),
(76, 1, 'user', 'مرحبا', NULL, NULL, NULL, '2026-02-11 20:56:47', '2026-02-11 20:56:47'),
(77, 1, 'assistant', 'مرحباً! ما هو المطلوب؟ هل لديك مشكلة في السباكة، الكهرباء، التكييف، الأجهزة المنزلية، النجارة، الألومنيوم، الدش؟', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:57:05', '2026-02-11 20:57:05'),
(78, 1, 'user', 'اشتي تاجر قريب لي', NULL, NULL, NULL, '2026-02-11 20:57:19', '2026-02-11 20:57:19'),
(79, 1, 'assistant', 'أهلاً وسهلاً! ما هو المشكلة التي تواجهك؟ هل هي في سباكة، كهرباء، تكييف، أجهزة منزلية، نجارة أو ألومنيوم؟', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:57:27', '2026-02-11 20:57:27'),
(80, 1, 'user', 'اشتي قطع غيار', NULL, NULL, NULL, '2026-02-11 20:57:38', '2026-02-11 20:57:38'),
(81, 1, 'assistant', 'أهلاً وسهلاً! تشخيص المشكلة هو أنك تحتاج قطع غيار. في هذه الحالة، نوصي بكفاءة محمد سعيد، أحد فنييننا الأقوياء في سباكة. يمكنك أنت أن تطلب خدماته من خلال التطبيق. هنا ما عليك فعله:\n\n1. خذ الخطوة الأولى: اختر الخدمات > اختر الفني > اطلب.\n2. في النافذة التالية، سوف ترى قائمة بالخدمات التي يقدمها محمد سعيد', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:57:58', '2026-02-11 20:57:58'),
(82, 1, 'user', 'معي اللنبة خارب', NULL, NULL, NULL, '2026-02-11 20:58:46', '2026-02-11 20:58:46'),
(83, 1, 'assistant', 'أهلاً وسهلاً! ما مشكلتك؟\n\n(If the user reports a light bulb issue, for example)\n\nاللنبة خارب، هادئاً! يوجد حل بسيط. افصل القاطع أولاً، ثم أغلق المحبس. بعد ذلك، يمكنك إعادة فتح المحبس ووضع اللنبة مرة أخرى.\n\n(If the user reports a plumbing issue, for example)\n\nالحنفية مشكلتك؟ لا تقلق، لدينا حل. افصل الماء أولاً، ثم أغلق', 'ollama-mehna-bot', NULL, NULL, '2026-02-11 20:59:08', '2026-02-11 20:59:08'),
(84, 1, 'user', 'hi', NULL, NULL, NULL, '2026-02-18 21:34:52', '2026-02-18 21:34:52'),
(85, 1, 'user', 'هلا', NULL, NULL, NULL, '2026-02-18 21:35:00', '2026-02-18 21:35:00'),
(86, 1, 'user', 'ووو', NULL, NULL, NULL, '2026-02-18 21:35:12', '2026-02-18 21:35:12'),
(87, 1, 'user', 'هلا', NULL, NULL, NULL, '2026-02-18 21:37:19', '2026-02-18 21:37:19');

-- --------------------------------------------------------

--
-- بنية الجدول `app_settings`
--

CREATE TABLE `app_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `android_version` varchar(191) NOT NULL DEFAULT '1.0.0',
  `ios_version` varchar(191) NOT NULL DEFAULT '1.0.0',
  `android_update_mandatory` tinyint(1) NOT NULL DEFAULT 0,
  `ios_update_mandatory` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `ai_assistant_enabled` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `app_settings`
--

INSERT INTO `app_settings` (`id`, `android_version`, `ios_version`, `android_update_mandatory`, `ios_update_mandatory`, `created_at`, `updated_at`, `ai_assistant_enabled`) VALUES
(1, '1.0.0', '1.0.0', 0, 0, '2026-02-17 13:32:24', '2026-02-17 16:21:27', 1);

-- --------------------------------------------------------

--
-- بنية الجدول `cache`
--

CREATE TABLE `cache` (
  `key` varchar(191) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(191) NOT NULL,
  `owner` varchar(191) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `chatbot_knowledge`
--

CREATE TABLE `chatbot_knowledge` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question` text NOT NULL,
  `answer` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `chatbot_knowledge`
--

INSERT INTO `chatbot_knowledge` (`id`, `question`, `answer`, `created_at`, `updated_at`) VALUES
(1, 'ماهي خدماتكم', 'لدينا خدمات صيانات  منزليه متنوعة', '2026-02-18 18:34:15', '2026-02-18 18:34:15');

-- --------------------------------------------------------

--
-- بنية الجدول `chat_sessions`
--

CREATE TABLE `chat_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `provider_id` bigint(20) UNSIGNED NOT NULL,
  `status` enum('active','closed') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `complaints`
--

CREATE TABLE `complaints` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('complaint','suggestion') NOT NULL DEFAULT 'complaint',
  `subject` varchar(191) NOT NULL,
  `message` text NOT NULL,
  `status` enum('pending','processing','resolved','ignored') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(191) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(191) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `locations`
--

CREATE TABLE `locations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `governorate` varchar(191) NOT NULL,
  `district` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `locations`
--

INSERT INTO `locations` (`id`, `governorate`, `district`, `created_at`, `updated_at`) VALUES
(1, 'تعز', 'القاهرة', '2026-02-10 17:58:04', '2026-02-10 17:58:04'),
(3, 'Sanaa', 'Center', '2026-02-11 14:36:15', '2026-02-11 14:36:15'),
(4, 'Taiz', 'Al-Qaherah', '2026-02-11 15:02:21', '2026-02-11 15:02:21'),
(7, 'صنعاء', 'السبعين 2', '2026-02-11 15:06:47', '2026-02-11 19:51:35'),
(8, 'Test Gov', 'Test Dist', '2026-02-11 15:41:04', '2026-02-11 15:41:04'),
(9, 'عدن', 'لحج', '2026-02-18 23:56:55', '2026-02-18 23:56:55');

-- --------------------------------------------------------

--
-- بنية الجدول `maintenance_requests`
--

CREATE TABLE `maintenance_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `provider_id` bigint(20) UNSIGNED NOT NULL,
  `service_id` bigint(20) UNSIGNED NOT NULL,
  `problem_description` text NOT NULL,
  `attachment_image` varchar(191) DEFAULT NULL,
  `status` enum('pending','accepted','rejected','completed','cancelled') NOT NULL DEFAULT 'pending',
  `scheduled_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `main_categories`
--

CREATE TABLE `main_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `image` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `main_categories`
--

INSERT INTO `main_categories` (`id`, `name`, `image`, `created_at`, `updated_at`) VALUES
(1, 'سباكة', 'plumbing.jpg', '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(2, 'كهرباء', 'electricity.jpg', '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(3, 'صيانة الأجهزة', 'appliances.jpg', '2026-02-17 22:46:43', '2026-02-17 22:46:43');

-- --------------------------------------------------------

--
-- بنية الجدول `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(191) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_02_10_191734_create_locations_table', 1),
(5, '2026_02_10_191746_create_user_passwords_table', 1),
(6, '2026_02_10_191939_create_service_providers_table', 1),
(7, '2026_02_10_192007_create_sellers_table', 1),
(8, '2026_02_10_192016_create_services_table', 1),
(9, '2026_02_10_192117_create_products_table', 1),
(10, '2026_02_10_192149_create_orders_table', 1),
(11, '2026_02_10_192210_create_order_items_table', 1),
(12, '2026_02_10_192423_create_maintenance_requests_table', 1),
(13, '2026_02_10_192758_create_chat_sessions_table', 1),
(14, '2026_02_10_192820_create_notifications_table', 1),
(15, '2026_02_10_193846_create_ai_chat_sessions_table', 1),
(16, '2026_02_10_193900_create_ai_messages_table', 1),
(17, '2026_02_10_193923_create_ai_knowledge_base_table', 1),
(18, '2026_02_11_203500_add_price_cols_to_services_and_providers', 2),
(19, '2026_02_11_204200_replace_profession_with_service_id', 3),
(20, '2026_02_11_175906_add_address_description_to_users_table', 4),
(21, '2026_02_11_211500_drop_coordinates_from_locations', 5),
(22, '2026_02_11_213700_add_shop_image_to_sellers_table', 6),
(23, '2026_02_11_201336_make_phone_nullable_in_users_table', 7),
(24, '2026_02_11_230447_add_indexes_for_chatbot_performance', 8),
(25, '2026_02_12_011839_create_reviews_table', 9),
(26, '2026_02_17_181500_add_details_to_orders_table', 10),
(27, '2026_02_17_182000_rename_buyer_id_to_user_id_in_orders_table', 10),
(28, '2026_02_17_185240_add_images_to_products_table', 11),
(29, '2026_02_17_190300_add_fcm_and_user_tokens_to_users_table', 12),
(30, '2026_02_17_191300_create_complaints_table', 13),
(31, '2026_02_17_192000_remove_order_id_from_complaints_table', 14),
(32, '2026_02_17_193000_add_status_timestamps_to_orders_table', 15),
(33, '2026_02_17_193200_create_app_settings_table', 16),
(34, '2026_02_17_194200_add_order_and_maintenance_ids_to_notifications_table', 17),
(35, '2026_02_17_213700_create_product_images_table', 18),
(36, '2026_02_17_213800_remove_image_columns_from_products_table', 18),
(37, '2026_02_17_214100_restructure_services_hierarchy', 19),
(38, '2026_02_17_215300_create_chatbot_knowledge_table', 20),
(39, '2026_02_17_220500_add_ai_status_to_app_settings', 21),
(40, '2026_02_17_201629_add_is_active_to_users_table', 22),
(41, '2026_02_17_203429_restructure_services_to_three_tier_hierarchy', 23),
(42, '2026_02_17_204753_simplify_main_categories_table', 24),
(43, '2026_02_18_202518_add_approval_status_to_users_table', 25),
(44, '2026_02_18_213847_drop_ai_knowledge_base_table', 26),
(45, '2026_02_19_010000_create_personal_access_tokens_table', 27),
(46, '2026_02_19_020502_add_shop_image_to_sellers_table', 28),
(47, '2026_02_19_053700_fix_sellers_table_structure', 29),
(48, '2026_02_19_143057_add_contact_fields_to_sellers_table', 30);

-- --------------------------------------------------------

--
-- بنية الجدول `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `maintenance_request_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(191) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `notifiable_type` varchar(191) DEFAULT NULL,
  `notifiable_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `buyer_type` varchar(191) NOT NULL DEFAULT 'user',
  `total_price` decimal(10,2) NOT NULL,
  `status` enum('pending','processing','completed','cancelled') NOT NULL DEFAULT 'pending',
  `pending_at` timestamp NULL DEFAULT NULL,
  `processing_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `location` varchar(191) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `seller_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `order_details`
--

CREATE TABLE `order_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(191) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 29, 'auth_token', '81df715a53085c273a9a8fe110745777bdfc512dcf5c4286f62d7714b32410be', '[\"*\"]', NULL, NULL, '2026-02-18 22:15:28', '2026-02-18 22:15:28'),
(5, 'App\\Models\\User', 30, 'auth_token', '8c35338ce914af9ee860c572b81cf917a0a82ea0abc1610b05ecd10f9e024c2f', '[\"*\"]', '2026-02-18 23:30:59', NULL, '2026-02-18 23:30:54', '2026-02-18 23:30:59'),
(7, 'App\\Models\\User', 31, 'auth_token', '8b75408506f870de7964bd479fbcc276b82cd97b80108a7ab7a0cc1fa158d8e9', '[\"*\"]', '2026-02-18 23:50:10', NULL, '2026-02-18 23:48:23', '2026-02-18 23:50:10'),
(8, 'App\\Models\\User', 32, 'auth_token', '5f1aed043de19b7e383524c29f07caadbf3bcdb49a19cdeca17dad3450be31cd', '[\"*\"]', NULL, NULL, '2026-02-18 23:51:58', '2026-02-18 23:51:58'),
(9, 'App\\Models\\User', 33, 'auth_token', '24645a5a43c89784b42e3f1c9b4d2334d820a9ac398b48bcc878192cc97e7aa1', '[\"*\"]', '2026-02-19 10:26:09', NULL, '2026-02-19 10:21:46', '2026-02-19 10:26:09'),
(10, 'App\\Models\\User', 34, 'auth_token', '5f340ceb9f416401096b3d38e23099eaa40aae06efd3993e667a788b04b23614', '[\"*\"]', NULL, NULL, '2026-02-19 10:36:58', '2026-02-19 10:36:58'),
(11, 'App\\Models\\User', 35, 'auth_token', 'c7f6c9c98379f19768a029af38aaee2e2b1eaf43b5a4b978d09003c1fc14d2a6', '[\"*\"]', NULL, NULL, '2026-02-19 10:38:32', '2026-02-19 10:38:32'),
(12, 'App\\Models\\User', 36, 'auth_token', '9298e9518d9a64a2127124099c05834d8df3d413507667d9eafc109b60ff12c5', '[\"*\"]', '2026-02-19 12:17:44', NULL, '2026-02-19 10:57:21', '2026-02-19 12:17:44');

-- --------------------------------------------------------

--
-- بنية الجدول `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `seller_id` bigint(20) UNSIGNED NOT NULL,
  `product_name` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `product_images`
--

CREATE TABLE `product_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `image_path` varchar(191) NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rater_id` bigint(20) UNSIGNED NOT NULL,
  `rated_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `maintenance_request_id` bigint(20) UNSIGNED DEFAULT NULL,
  `rating` int(11) NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- بنية الجدول `sellers`
--

CREATE TABLE `sellers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `shop_name` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `location` varchar(191) DEFAULT NULL,
  `shop_description` text DEFAULT NULL,
  `shop_image` varchar(191) DEFAULT NULL,
  `commercial_register` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `sellers`
--

INSERT INTO `sellers` (`id`, `user_id`, `shop_name`, `email`, `phone`, `location`, `shop_description`, `shop_image`, `commercial_register`, `created_at`, `updated_at`) VALUES
(1, 7, 'متجر تجريبي', NULL, NULL, NULL, 'وصف المتجر', NULL, NULL, NULL, NULL),
(2, 10, 'علي التاجر Shop', NULL, NULL, NULL, 'متجر جديد', NULL, NULL, NULL, NULL),
(3, 21, 'My Shop with Image', NULL, NULL, NULL, 'Description', 'shops/L9nVye18a0ooYlHaOHAOE8YMsWYXEBPT2PNrJ3qV.txt', '123456789', NULL, NULL),
(4, 22, 'العوادي', NULL, NULL, NULL, 'اتبتب', 'shops/MxQYMHovLiD1oonHeCzTDRcRsP1RaYXt5MrNnTor.png', '6778897', NULL, NULL),
(7, 36, 'موا', 'mo2020@gmail.com', '737410147', 'صنعاء', 'لاااا', 'sellers/e1kvi0ZAZXcoG1uEBIfLh0F192SRqC99lR54cFPC.jpg', NULL, '2026-02-19 11:07:56', '2026-02-19 12:02:14');

-- --------------------------------------------------------

--
-- بنية الجدول `services`
--

CREATE TABLE `services` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `main_category_id` bigint(20) UNSIGNED NOT NULL,
  `sub_category_id` bigint(20) UNSIGNED NOT NULL,
  `service_provider_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `services`
--

INSERT INTO `services` (`id`, `main_category_id`, `sub_category_id`, `service_provider_id`, `title`, `description`, `price`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 8, 'صيانة وتثبيت كراسي الحمام (Toilets)', 'تركيب وتثبيت كراسي الحمام بجميع أنواعها مع ضمان عدم التسريب', 2000.00, '2026-02-17 22:46:43', '2026-02-18 00:51:18'),
(2, 1, 1, 12, 'إصلاح تسريبات الشاور والدش', 'كشف وإصلاح تسريبات المياه في كبائن الشاور والحمامات', 1500.00, '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(3, 1, 1, 12, 'تركيب وتغيير المغاسل (Sinks)', 'فك وتثبيت مغاسل المطبخ والحمامات مع تمديد الليات', 1200.00, '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(4, 1, 2, 12, 'تركيب فلاتر مياه منزلية', 'تركيب أنظمة تحلية المياه وفلاتر الشرب بمراحل مختلفة', 2500.00, '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(6, 2, 3, 12, 'تغيير المفاتيح الكهربائية والأفياش', 'تغيير المفاتيح التالفة وتركيب أفياش كهربائية جديدة', 500.00, '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(7, 2, 4, 12, 'إصلاح القواطع الرئيسية', 'فحص اللوحات الرئيسية وتبديل القواطع المتعطلة لضمان استقرار التيار', 4500.00, '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(8, 2, 4, 12, 'تمديد أسلاك كهربائية جديدة', 'تمديد وتأسيس نقاط كهرباء جديدة في الغرف', 6000.00, '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(9, 3, 5, 12, 'صيانة الثلاجات', 'تعبئة فريون الثلاجات وفحص الكمبروسر والترموستات', 3500.00, '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(10, 3, 5, 12, 'صيانة مكيفات (سبليت/شباك)', 'تنظيف وصيانة شاملة للمكيفات وتعبئة الغاز', 4000.00, '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(11, 3, 6, 12, 'صيانة غسالات ملابس', 'إصلاح أعطال التصريف والمحركات في الغسالات العادية والاتوماتيك', 2800.00, '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(12, 3, 6, 12, 'صيانة وإصلاح الأفران', 'تنظيف عيون الغاز وإصلاح حساسات الأفران والاشعال الذاتي', 2200.00, '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(13, 3, 7, 12, 'صيانة التلفزيونات والشاشات', 'إصلاح أعطال الصورة والصوت واللوحات الرئيسية للشاشات', 5000.00, '2026-02-17 22:46:43', '2026-02-17 22:46:43');

-- --------------------------------------------------------

--
-- بنية الجدول `service_providers`
--

CREATE TABLE `service_providers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `main_category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `experience_years` int(11) NOT NULL DEFAULT 0,
  `work_license` varchar(191) DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1,
  `rating_average` decimal(3,2) NOT NULL DEFAULT 0.00,
  `price_range` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `service_providers`
--

INSERT INTO `service_providers` (`id`, `user_id`, `main_category_id`, `bio`, `experience_years`, `work_license`, `is_available`, `rating_average`, `price_range`, `created_at`, `updated_at`) VALUES
(2, 6, NULL, 'مزود خدمة تجريبي', 5, NULL, 1, 0.00, NULL, '2026-02-11 13:48:47', '2026-02-11 13:48:47'),
(6, 13, NULL, 'Expert cleaner', 3, NULL, 1, 4.50, '80 USD (My Price)', '2026-02-11 14:36:15', '2026-02-11 14:36:15'),
(7, 14, 2, 'Master Plumber', 10, NULL, 1, 5.00, '150', '2026-02-11 14:42:39', '2026-02-11 14:42:39'),
(8, 15, 3, 'the best', 5, NULL, 1, 0.00, '2000', '2026-02-11 14:49:38', '2026-02-11 14:49:38'),
(13, 27, 1, 'لتالننلل', 1, NULL, 1, 0.00, NULL, '2026-02-18 16:17:52', '2026-02-18 16:17:52'),
(11, 22, NULL, NULL, 0, NULL, 1, 0.00, NULL, '2026-02-11 21:57:22', '2026-02-11 21:57:22'),
(12, 26, NULL, 'فني متخصص في الصيانة المنزلية والكهرباء', 5, NULL, 1, 0.00, NULL, '2026-02-17 22:29:19', '2026-02-17 22:29:19');

-- --------------------------------------------------------

--
-- بنية الجدول `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(191) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('5mupcxwIYPSQgIQIXlkHKaTSxa3j7J60zeu8CX9s', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNUh4V2M3UTdybjUySjM3ZFpaSzIzeHJFcUViam9CRkZhSHBRVmF1eSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9haSI7czo1OiJyb3V0ZSI7czoxNDoiYWRtaW4uYWkuaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1771450456),
('85nMhbvEkD5bdAJD24udMbA34TvX1riP5wcpBwrU', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiSWJycDQ3eDhSWGZ1M21jT1JrS0V1YXRZaWpsdkt4YU5tMkt6YVZhZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czoxMToiYWRtaW4ubG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1771459070),
('v7X17So6RDi85rCrMuZ2BLdoLrvLSYA0w6LsAGks', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiTGtKR2ZjOFlDWkdEazZMYmV2WVdUaEtseE5SQUpIV2NQNG9QdmJqNSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1771459296);

-- --------------------------------------------------------

--
-- بنية الجدول `sub_categories`
--

CREATE TABLE `sub_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `main_category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `sub_categories`
--

INSERT INTO `sub_categories` (`id`, `main_category_id`, `name`, `created_at`, `updated_at`) VALUES
(1, 1, 'صيانة وتحسين الحمامات', '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(2, 1, 'فلاتر ومعالجة المياه', '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(3, 2, 'إضاءة وتجهيزات كهربائية', '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(4, 2, 'تأسيس وصيانة القواطع', '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(5, 3, 'أجهزة التبريد والتكييف', '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(6, 3, 'الأجهزة المنزلية الكبيرة', '2026-02-17 22:46:43', '2026-02-17 22:46:43'),
(7, 3, 'الإلكترونيات والترفيه', '2026-02-17 22:46:43', '2026-02-17 22:46:43');

-- --------------------------------------------------------

--
-- بنية الجدول `users`
--

CREATE TABLE `users` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `user_type` tinyint(4) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `approval_status` varchar(191) NOT NULL DEFAULT 'approved',
  `rejection_reason` text DEFAULT NULL,
  `fcm_token` text DEFAULT NULL,
  `user_token` text DEFAULT NULL,
  `location_id` bigint(20) UNSIGNED NOT NULL,
  `address_description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `phone`, `user_type`, `is_active`, `approval_status`, `rejection_reason`, `fcm_token`, `user_token`, `location_id`, `address_description`, `created_at`, `updated_at`) VALUES
(1, 'مدير النظام', 'admin@mahna.com', '777000000', 9, 1, 'approved', NULL, NULL, NULL, 1, NULL, NULL, NULL),
(2, 'أحمد العميل', 'customer@test.com', '3435443438', 0, 1, 'approved', NULL, NULL, NULL, 1, NULL, NULL, NULL),
(15, 'محمد سعيد332', 'hg@mahna.com', '77700000044', 1, 1, 'approved', NULL, NULL, NULL, 1, NULL, NULL, NULL),
(14, 'New Plumber', 'plumber1770831759@test.com', '774570334', 1, 1, 'approved', NULL, NULL, NULL, 3, NULL, NULL, NULL),
(6, 'Provider Test 1770828526', 'provider1770828526@example.com', '771441679', 2, 1, 'approved', NULL, NULL, NULL, 1, NULL, NULL, NULL),
(13, 'Cleaner Provider', 'cleaner1770831375@test.com', '775787834', 1, 1, 'approved', NULL, NULL, NULL, 3, NULL, NULL, NULL),
(8, 'أحمد العميل', 'customer1770828685@test.com', '776266907', 0, 1, 'approved', NULL, NULL, NULL, 1, NULL, NULL, NULL),
(21, '1Test Vendor', 'vendor_img_1770835264@test.com', '773851984', 2, 1, 'approved', NULL, NULL, NULL, 8, 'Test Address', NULL, '2026-02-17 14:28:25'),
(22, 'محمد سعي23', 'mo5n@mahna.com', '7766585', 1, 1, 'approved', NULL, NULL, NULL, 2, 'شاعر صخر', NULL, NULL),
(23, 'معاذ', 'moh@gmail.com', '77499933', 0, 1, 'approved', NULL, NULL, NULL, 7, 'الحي السياسي', NULL, NULL),
(24, 'شهاب', 'mmn@mahna.com', '774458555', 0, 1, 'approved', NULL, NULL, NULL, 2, 'شملان', NULL, NULL),
(25, 'شهاب', 'mmn2@mahna.com', '7565945566', 0, 1, 'approved', NULL, NULL, NULL, 7, 'شملاان', '2026-02-12 17:38:18', '2026-02-12 17:38:18'),
(26, 'محمد الفني', 'provider@test.com', '777222222', 1, 1, 'approved', NULL, NULL, NULL, 1, NULL, '2026-02-17 22:29:18', '2026-02-17 22:29:18'),
(27, 'شهاب', 'a28950159@gmail.com', '112585', 1, 1, 'approved', NULL, NULL, NULL, 7, 'عغعف', '2026-02-18 16:17:52', '2026-02-18 16:17:52'),
(36, 'معاذ', 'mo2020@gmail.com', '737410147', 0, 1, 'approved', NULL, NULL, NULL, 7, 'شارع شخر', '2026-02-19 10:57:21', '2026-02-19 10:57:58');

-- --------------------------------------------------------

--
-- بنية الجدول `user_passwords`
--

CREATE TABLE `user_passwords` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `password_hash` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- إرجاع أو استيراد بيانات الجدول `user_passwords`
--

INSERT INTO `user_passwords` (`id`, `user_id`, `password_hash`, `created_at`, `updated_at`) VALUES
(1, 1, '$2y$12$jdhH18JwMVfaHLBrCm.DYeYvCOSCWHYCUddetF8GmwQhbLsSHC1U6', '2026-02-10 17:58:04', '2026-02-10 17:58:04'),
(2, 2, '$2y$12$j7B08Bn/fUt8rOmZMGGQZe1pN/0Tuo6wdZbDRIcXbGKiRWZgMPeSa', '2026-02-10 17:58:04', '2026-02-10 17:58:04'),
(3, 3, '$2y$12$MNOtvhlCbcvViMRN.icRReC28H8WPzJosSJ4XYf/2TWZIQPVomrX2', '2026-02-10 18:13:37', '2026-02-10 18:13:37'),
(4, 4, '$2y$12$YwLV6jE28NjhA8pID9j9DuY9x/Ru6FQb0XHl00zxV0clUTZuP4WyS', '2026-02-10 20:21:22', '2026-02-10 20:21:22'),
(5, 5, '$2y$12$3AkaCo.mjFV4ceER9y4zPuD2xFkgVqh8AujCiQlU7r9qV3Qz/VlVS', '2026-02-11 13:44:25', '2026-02-11 13:44:25'),
(6, 6, '$2y$12$0oVun1a9PbxBEZiXHTh0X.h/CCH4qBwp03.emM0VSZPZlvYw6v8ju', '2026-02-11 13:48:47', '2026-02-11 13:48:47'),
(7, 7, '$2y$12$ec0nvz2eBKoFNFzZQtobb.WMv9AE/M33V5J1n4kBYLAhlcpbZkL..', '2026-02-11 13:48:47', '2026-02-11 13:48:47'),
(8, 8, '$2y$12$ATKaS0AWCNEtiquD.o/IPO1GE.OkJDy9S3DwIPMMuLHpDOC8jLNqC', '2026-02-11 13:51:26', '2026-02-11 13:51:26'),
(9, 9, '$2y$12$K4WVoiPLj/bWgPRWhcdY5ewegAvng9WMTx7jW070o9qJLxuWEia4S', '2026-02-11 13:51:26', '2026-02-11 13:51:26'),
(10, 10, '$2y$12$O5VEqnUC5grVod8y9/mR2.orvsXjMJtk9MQzdlmmhXd4OKgYT/0VK', '2026-02-11 13:51:26', '2026-02-11 13:51:26'),
(11, 11, '$2y$12$z/SKPLMrMFj2gj4A8tLCMO4tSMvZ0Xqxj5namC4kwVpjA0Lx4suHO', '2026-02-11 13:52:36', '2026-02-11 13:52:36'),
(12, 12, '$2y$12$O4qnuBjAdaYqeYUecj1N4ecFHzOV5RvsJtcRQ12v/iAn8kO56it0W', '2026-02-11 14:18:41', '2026-02-11 14:18:41'),
(13, 13, '$2y$12$1lYS2PTrzZFMFTp1GYkaHOO4mVThm28Yrb4tbQ6u434IKdaKSjCzi', '2026-02-11 14:36:15', '2026-02-11 14:36:15'),
(14, 15, '$2y$12$dDtBAwTZOt.szSTDTHUiS.dQj0jFubaSHHmjr8SkQ.VHJe1Kt0E82', '2026-02-11 14:49:38', '2026-02-11 14:49:38'),
(15, 16, '$2y$12$5PNHeFr9Y29jTq5uOnGIp.kLC4pMq.BFpjE.dv13cDbswk.D15kPm', '2026-02-11 14:50:41', '2026-02-11 14:50:41'),
(16, 20, '$2y$12$cTBegTDnRbO2qMyMJYq4gu2CfqEznsf7f3OiMBEZt6dkpFVDp4056', '2026-02-11 15:08:23', '2026-02-11 15:08:23'),
(17, 22, '$2y$12$GlkufbIAxoa8QV7A0LaQo.QBCEqmTu0rEZTtPwKCzK8eWc/6uT2im', '2026-02-11 16:56:31', '2026-02-11 16:56:31'),
(18, 23, '$2y$12$Yj.8w.r.AX.TdQb8pH9xBebWRmhoqmAXRtB/Q.kNe2hi1vUqLPsQO', '2026-02-12 17:26:53', '2026-02-12 17:26:53'),
(19, 24, '$2y$12$yjXQecQye.cDDZXT2Us/ju8hz0SWnUCesTeDezDV9bUsSai6TLGge', '2026-02-12 17:35:09', '2026-02-12 17:35:09'),
(20, 25, '$2y$12$THDoeJSF7WeUBXKFrDoJ0OoFloIOvAflb6t5q9s/PQ2ndBDhILlMC', '2026-02-12 17:38:18', '2026-02-12 17:38:18'),
(21, 26, '$2y$12$AetlEnRGhPBFodWB5H2eYukFfBd0435wAwKQRpdM5TYiQbnMD83Ea', '2026-02-17 22:29:19', '2026-02-17 22:29:19'),
(22, 27, '$2y$12$hZU5x.bnoWE7zicgLUL1aejWh2F1OWOSS0vhBgfz33B2IxYG95Ryy', '2026-02-18 16:17:52', '2026-02-18 16:17:52'),
(23, 28, '$2y$12$tpz8dy4vxU5b7XqsEcoSaOrLtXLc32IVb2qTTy3EUePjJY4ks7N.G', '2026-02-18 22:10:06', '2026-02-18 22:10:06'),
(24, 29, '$2y$12$FTIlWd6ubMA3PULJAfgUTOIZ.HUd.fl8O7NrRJh3M0AIEjFfteKjm', '2026-02-18 22:15:28', '2026-02-18 22:15:28'),
(25, 30, '$2y$12$aN6EL7ZyqQpMiO52DGo9Sej9N6TojYXmyHk.OOd9yCh4rc62JCUOO', '2026-02-18 22:25:32', '2026-02-18 22:25:32'),
(26, 31, '$2y$12$82CD5ooWJKbttuVbWaNavOmEcBnfq6qmLuWhfWFZwn1FvqaNZFw7C', '2026-02-18 23:46:15', '2026-02-18 23:46:15'),
(27, 32, '$2y$12$CJ4/e9SI/F7ZVkmaIfjf0eisQUPcU8OZJ.TAYGh3acOaZT4SrFOre', '2026-02-18 23:51:58', '2026-02-18 23:51:58'),
(28, 33, '$2y$12$1Tirvqszdknur9btE9w97umxJbkQ9TXDl5xk78yDP9uwOfL22e6Jy', '2026-02-19 10:21:46', '2026-02-19 10:21:46'),
(29, 34, '$2y$12$MHszOcrTGTBm08WE/n781Ov9q7i.5CEmCzNOsEYncGWKoEpWqfrl.', '2026-02-19 10:36:58', '2026-02-19 10:36:58'),
(30, 35, '$2y$12$Oxlo8IvNahJd59xI01cChuoRNxh6F2GGRF/EWU8bSYpFMkXOLvbj2', '2026-02-19 10:38:32', '2026-02-19 10:38:32'),
(31, 36, '$2y$12$V7IUoNO3LYL.ujQUgZP.BugGogPbF35QJCG9ww5oNZkwNL/4zHfPG', '2026-02-19 10:57:21', '2026-02-19 10:57:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ai_chat_sessions`
--
ALTER TABLE `ai_chat_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ai_chat_sessions_customer_id_index` (`customer_id`),
  ADD KEY `ai_chat_sessions_session_status_index` (`session_status`);

--
-- Indexes for table `ai_messages`
--
ALTER TABLE `ai_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ai_messages_ai_session_id_index` (`ai_session_id`);

--
-- Indexes for table `app_settings`
--
ALTER TABLE `app_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `chatbot_knowledge`
--
ALTER TABLE `chatbot_knowledge`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `chat_sessions`
--
ALTER TABLE `chat_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `chat_sessions_customer_id_foreign` (`customer_id`),
  ADD KEY `chat_sessions_provider_id_foreign` (`provider_id`);

--
-- Indexes for table `complaints`
--
ALTER TABLE `complaints`
  ADD PRIMARY KEY (`id`),
  ADD KEY `complaints_user_id_foreign` (`user_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `maintenance_requests`
--
ALTER TABLE `maintenance_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `maintenance_requests_customer_id_foreign` (`customer_id`),
  ADD KEY `maintenance_requests_provider_id_foreign` (`provider_id`),
  ADD KEY `maintenance_requests_service_id_foreign` (`service_id`);

--
-- Indexes for table `main_categories`
--
ALTER TABLE `main_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `services_service_name_index` (`name`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`),
  ADD KEY `notifications_order_id_foreign` (`order_id`),
  ADD KEY `notifications_maintenance_request_id_foreign` (`maintenance_request_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_seller_id_foreign` (`seller_id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_details_order_id_foreign` (`order_id`),
  ADD KEY `order_details_product_id_foreign` (`product_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_seller_id_foreign` (`seller_id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_images_product_id_foreign` (`product_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_rater_id_foreign` (`rater_id`),
  ADD KEY `reviews_order_id_foreign` (`order_id`),
  ADD KEY `reviews_maintenance_request_id_foreign` (`maintenance_request_id`),
  ADD KEY `reviews_rated_id_rating_index` (`rated_id`,`rating`);

--
-- Indexes for table `sellers`
--
ALTER TABLE `sellers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sellers_user_id_unique` (`user_id`),
  ADD KEY `sellers_user_id_foreign` (`user_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `services_main_category_id_foreign` (`main_category_id`),
  ADD KEY `services_sub_category_id_foreign` (`sub_category_id`),
  ADD KEY `services_service_provider_id_foreign` (`service_provider_id`);

--
-- Indexes for table `service_providers`
--
ALTER TABLE `service_providers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `service_providers_user_id_foreign` (`user_id`),
  ADD KEY `service_providers_rating_average_index` (`rating_average`),
  ADD KEY `service_providers_service_id_index` (`main_category_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `sub_categories`
--
ALTER TABLE `sub_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sub_categories_main_category_id_foreign` (`main_category_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_phone_unique` (`phone`),
  ADD KEY `users_location_id_foreign` (`location_id`),
  ADD KEY `users_full_name_index` (`full_name`),
  ADD KEY `users_phone_index` (`phone`);

--
-- Indexes for table `user_passwords`
--
ALTER TABLE `user_passwords`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_passwords_user_id_unique` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ai_chat_sessions`
--
ALTER TABLE `ai_chat_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ai_messages`
--
ALTER TABLE `ai_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT for table `app_settings`
--
ALTER TABLE `app_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `chatbot_knowledge`
--
ALTER TABLE `chatbot_knowledge`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `chat_sessions`
--
ALTER TABLE `chat_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `complaints`
--
ALTER TABLE `complaints`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `maintenance_requests`
--
ALTER TABLE `maintenance_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `main_categories`
--
ALTER TABLE `main_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sellers`
--
ALTER TABLE `sellers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `service_providers`
--
ALTER TABLE `service_providers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `sub_categories`
--
ALTER TABLE `sub_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `user_passwords`
--
ALTER TABLE `user_passwords`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
