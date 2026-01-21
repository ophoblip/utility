/*
 Navicat Premium Dump SQL

 Source Server         : utility_deploy
 Source Server Type    : MySQL
 Source Server Version : 100432 (10.4.32-MariaDB)
 Source Host           : localhost:3306
 Source Schema         : utility

 Target Server Type    : MySQL
 Target Server Version : 100432 (10.4.32-MariaDB)
 File Encoding         : 65001

 Date: 21/01/2026 04:57:05
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for cache
-- ----------------------------
DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache`  (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cache
-- ----------------------------

-- ----------------------------
-- Table structure for cache_locks
-- ----------------------------
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks`  (
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cache_locks
-- ----------------------------

-- ----------------------------
-- Table structure for failed_jobs
-- ----------------------------
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `failed_jobs_uuid_unique`(`uuid` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of failed_jobs
-- ----------------------------

-- ----------------------------
-- Table structure for job_batches
-- ----------------------------
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches`  (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `cancelled_at` int NULL DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of job_batches
-- ----------------------------

-- ----------------------------
-- Table structure for jobs
-- ----------------------------
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED NULL DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `jobs_queue_index`(`queue` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of jobs
-- ----------------------------

-- ----------------------------
-- Table structure for menu_links
-- ----------------------------
DROP TABLE IF EXISTS `menu_links`;
CREATE TABLE `menu_links`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `target` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '_self',
  `order` int NOT NULL DEFAULT 0,
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'header',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of menu_links
-- ----------------------------
INSERT INTO `menu_links` VALUES (1, 'Home', 'http://127.0.0.1:8000/', '_self', 0, 'header', 'fas fa-home', '2025-05-12 03:50:43', '2025-05-12 03:50:43');
INSERT INTO `menu_links` VALUES (2, 'Test', 'http://127.0.0.1:8000/', '_self', 0, 'header', NULL, '2025-05-12 04:43:52', '2025-05-12 04:44:18');

-- ----------------------------
-- Table structure for migrations
-- ----------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations`  (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of migrations
-- ----------------------------
INSERT INTO `migrations` VALUES (1, '0001_01_01_000000_create_users_table', 1);
INSERT INTO `migrations` VALUES (2, '0001_01_01_000001_create_cache_table', 1);
INSERT INTO `migrations` VALUES (3, '0001_01_01_000002_create_jobs_table', 1);
INSERT INTO `migrations` VALUES (4, '2025_04_20_202853_add_role_to_users_table', 1);
INSERT INTO `migrations` VALUES (5, '2025_04_21_121812_add_username_to_users_table', 1);
INSERT INTO `migrations` VALUES (6, '2025_04_22_093604_create_menu_links_table', 1);
INSERT INTO `migrations` VALUES (7, '2025_04_22_093801_create_settings_table', 1);
INSERT INTO `migrations` VALUES (8, '2025_04_26_163555_create_personal_access_tokens_table', 1);
INSERT INTO `migrations` VALUES (9, '2025_05_06_184924_add_icon_to_menu_links_table', 1);
INSERT INTO `migrations` VALUES (10, '2025_05_12_050000_create_statements_table', 1);
INSERT INTO `migrations` VALUES (11, '2025_05_12_055017_add_statement_date_to_statements_table', 1);
INSERT INTO `migrations` VALUES (12, '2025_05_12_064252_create_statement_items_table', 1);
INSERT INTO `migrations` VALUES (13, '2025_05_12_064343_update_statements_table_for_dynamic_generation', 1);
INSERT INTO `migrations` VALUES (14, '2025_05_12_064400_add_billing_details_to_users_table', 1);
INSERT INTO `migrations` VALUES (15, '2025_05_12_064532_add_billing_and_profile_details_to_users_table', 1);
INSERT INTO `migrations` VALUES (16, '2025_05_12_074159_make_file_path_nullable_on_statements_table', 1);
INSERT INTO `migrations` VALUES (17, '2025_05_12_074439_remove_file_path_and_original_name_from_statements_table', 1);
INSERT INTO `migrations` VALUES (18, '2025_05_12_083728_add_paid_at_to_statements_table', 2);

-- ----------------------------
-- Table structure for personal_access_tokens
-- ----------------------------
DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE `personal_access_tokens`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `personal_access_tokens_token_unique`(`token` ASC) USING BTREE,
  INDEX `personal_access_tokens_tokenable_type_tokenable_id_index`(`tokenable_type` ASC, `tokenable_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of personal_access_tokens
-- ----------------------------

-- ----------------------------
-- Table structure for settings
-- ----------------------------
DROP TABLE IF EXISTS `settings`;
CREATE TABLE `settings`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `settings_key_unique`(`key` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 73 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of settings
-- ----------------------------
INSERT INTO `settings` VALUES (1, 'hp_hero_headline', 'test', '2025-05-12 03:52:12', '2025-05-12 03:52:36');
INSERT INTO `settings` VALUES (2, 'hp_hero_subheadline', 'test', '2025-05-12 03:52:12', '2025-05-12 03:52:36');
INSERT INTO `settings` VALUES (3, 'hp_hero_button_text', 'Learn Moree', '2025-05-12 03:52:12', '2025-05-12 03:52:36');
INSERT INTO `settings` VALUES (4, 'hp_hero_button_url', 'https://dribbble.com/codezisoft1612', '2025-05-12 03:52:12', '2025-05-12 03:52:36');
INSERT INTO `settings` VALUES (5, 'hp_hero_image', 'homepage/hero/hero/29z5OiKYWfeLbrQeshDNuIYFmnZHiLBvr4EKKMHe.png', '2025-05-12 03:52:12', '2025-05-12 03:52:36');
INSERT INTO `settings` VALUES (6, 'hp_account_headline', 'Your Account at Your Fingertips', '2025-05-12 03:52:57', '2025-05-12 04:26:39');
INSERT INTO `settings` VALUES (7, 'hp_account_subtext', 'Sign in for the easiest way to pay your bill, manage your account, watch TV anywhere and more.', '2025-05-12 03:52:57', '2025-05-12 04:40:11');
INSERT INTO `settings` VALUES (8, 'hp_account_create_text', 'Create a Username', '2025-05-12 03:52:57', '2025-05-12 04:40:11');
INSERT INTO `settings` VALUES (9, 'hp_account_create_url', NULL, '2025-05-12 03:52:57', '2025-05-12 03:52:57');
INSERT INTO `settings` VALUES (10, 'hp_account_signin_text', 'Sign In', '2025-05-12 03:52:57', '2025-05-12 04:40:11');
INSERT INTO `settings` VALUES (11, 'hp_account_notcustomer_text', 'Not a Spectrum Customer?', '2025-05-12 03:52:57', '2025-05-12 04:40:11');
INSERT INTO `settings` VALUES (12, 'hp_account_getstarted_text', 'Get Started', '2025-05-12 03:52:57', '2025-05-12 04:40:11');
INSERT INTO `settings` VALUES (13, 'hp_account_getstarted_url', NULL, '2025-05-12 03:52:57', '2025-05-12 03:52:57');
INSERT INTO `settings` VALUES (14, 'hp_account_image', 'homepage/account/screenshot-2025-05-09-103235-1747045537.png', '2025-05-12 03:52:57', '2025-05-12 04:55:37');
INSERT INTO `settings` VALUES (15, 'site_logo', 'settings/logos/site_logo.png', '2025-05-12 03:53:56', '2025-05-12 04:25:19');
INSERT INTO `settings` VALUES (16, 'header_bg_color', '#FFFFFF', '2025-05-12 03:53:56', '2025-05-12 03:53:56');
INSERT INTO `settings` VALUES (17, 'hp_internet_headline', 'Reliably Fast Internet. Incredible Savings.', '2025-05-12 04:27:01', '2025-05-12 04:32:08');
INSERT INTO `settings` VALUES (18, 'hp_internet_subtext', 'Switch to Spectrum for the fastest, most reliable Internet. Add Spectrum Mobile® to enjoy seamless connectivity wherever you go.', '2025-05-12 04:27:01', '2025-05-12 04:33:19');
INSERT INTO `settings` VALUES (19, 'hp_internet_button_text', 'See My Dealss', '2025-05-12 04:27:01', '2025-05-12 04:33:26');
INSERT INTO `settings` VALUES (20, 'hp_internet_button_url', 'http://127.0.0.1:8000/', '2025-05-12 04:27:01', '2025-05-12 04:33:19');
INSERT INTO `settings` VALUES (21, 'hp_internet_disclaimer', NULL, '2025-05-12 04:27:01', '2025-05-12 04:27:01');
INSERT INTO `settings` VALUES (22, 'hp_internet_bg_image', 'homepage/internet/screenshot-2025-05-10-125733-1747044043.png', '2025-05-12 04:27:01', '2025-05-12 04:30:43');
INSERT INTO `settings` VALUES (23, 'pdf_important_news_title1', 'IMPORTANT NEWSs', '2025-05-13 03:46:03', '2025-05-13 03:46:10');
INSERT INTO `settings` VALUES (24, 'pdf_important_news_text1', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (25, 'pdf_important_news_title2', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (26, 'pdf_important_news_text2', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (27, 'pdf_unlimited_calling_title', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (28, 'pdf_unlimited_calling_text', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (29, 'pdf_return_address_warning_brand', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (30, 'pdf_return_address_warning_text', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (31, 'pdf_payment_recipient_name', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (32, 'pdf_autopay_url_link', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (33, 'pdf_autopay_url_text', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (34, 'pdf_online_billing_url_link', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (35, 'pdf_online_billing_url_text', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (36, 'pdf_paperless_url_link', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (37, 'pdf_paperless_url_text', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (38, 'pdf_phone_payment_number_tel', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (39, 'pdf_phone_payment_number_display', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (40, 'pdf_store_address_line1', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (41, 'pdf_store_address_line2', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (42, 'pdf_store_hours_display', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (43, 'pdf_store_locator_url_link', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (44, 'pdf_store_locator_url_text', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (45, 'pdf_support_url_billing_link', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (46, 'pdf_support_url_billing_text', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (47, 'pdf_support_phone_main', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (48, 'pdf_support_url_moving_link', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (49, 'pdf_support_url_moving_text', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (50, 'pdf_support_phone_moving', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (51, 'pdf_faq_billing_cycle', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (52, 'pdf_faq_insufficient_funds', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (53, 'pdf_faq_disagree_charge', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (54, 'pdf_faq_service_interruption', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (55, 'pdf_terms_url_link', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (56, 'pdf_terms_url_text', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (57, 'pdf_desc_taxes_fees', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (58, 'pdf_desc_terms_conditions', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (59, 'pdf_desc_insufficient_funds', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (60, 'pdf_legal_programming_changes', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (61, 'pdf_legal_recording_video', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (62, 'pdf_legal_spectrum_terms', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (63, 'pdf_legal_security_center', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (64, 'pdf_legal_billing_practices', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (65, 'pdf_legal_late_fee', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (66, 'pdf_legal_complaint_procedures', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (67, 'pdf_legal_closed_captioning', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (68, 'pdf_closed_caption_phone', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (69, 'pdf_closed_caption_email_addr', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (70, 'pdf_closed_caption_email_text', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (71, 'pdf_closed_caption_complaint_instructions_para1', '', '2025-05-13 03:46:03', '2025-05-13 03:46:03');
INSERT INTO `settings` VALUES (72, 'security_code_placeholder', 'XXXX', '2025-05-13 03:46:03', '2025-05-13 03:46:03');

-- ----------------------------
-- Table structure for statement_items
-- ----------------------------
DROP TABLE IF EXISTS `statement_items`;
CREATE TABLE `statement_items`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `statement_id` bigint UNSIGNED NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int NOT NULL DEFAULT 1,
  `unit_price` decimal(10, 2) NOT NULL,
  `amount` decimal(10, 2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `statement_items_statement_id_foreign`(`statement_id` ASC) USING BTREE,
  CONSTRAINT `statement_items_statement_id_foreign` FOREIGN KEY (`statement_id`) REFERENCES `statements` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of statement_items
-- ----------------------------
INSERT INTO `statement_items` VALUES (2, 2, 'test', 1, 50.00, 50.00, '2025-05-13 01:16:03', '2025-05-13 01:16:03');
INSERT INTO `statement_items` VALUES (3, 3, 'Internet', 1, 65.00, 65.00, '2025-06-17 21:49:24', '2025-06-17 21:49:24');
INSERT INTO `statement_items` VALUES (4, 3, 'Streaming Plus Package', 1, 15.00, 15.00, '2025-06-17 21:49:24', '2025-06-17 21:49:24');

-- ----------------------------
-- Table structure for statements
-- ----------------------------
DROP TABLE IF EXISTS `statements`;
CREATE TABLE `statements`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `statement_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `statement_date` date NULL DEFAULT NULL,
  `due_date` date NULL DEFAULT NULL,
  `total_amount` decimal(10, 2) NOT NULL DEFAULT 0.00,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'issued',
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `statements_statement_number_unique`(`statement_number` ASC) USING BTREE,
  INDEX `statements_user_id_foreign`(`user_id` ASC) USING BTREE,
  CONSTRAINT `statements_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of statements
-- ----------------------------
INSERT INTO `statements` VALUES (2, 3, 'STMT-20250507-FKJU', '2025-05-07', '2025-05-27', 50.00, 'issued', NULL, '2025-05-13 01:16:03', '2025-05-13 01:16:03');
INSERT INTO `statements` VALUES (3, 12, 'STMT-20250602-W2GI', '2025-06-02', '2025-07-01', 80.00, 'issued', NULL, '2025-06-17 21:49:24', '2025-06-17 21:49:24');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `first_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `secondary_first_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `secondary_last_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `city` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `state` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `zip_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `phone_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `account_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `service_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `users_email_unique`(`email` ASC) USING BTREE,
  UNIQUE INDEX `users_username_unique`(`username` ASC) USING BTREE,
  UNIQUE INDEX `users_account_number_unique`(`account_number` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (1, 'Test', 'User', NULL, NULL, 'testuser', 'test@example.com', 'user', '2025-05-12 02:31:18', '$2y$12$VyG3FlNCipztxzqmak1NcuoRLZvBYz2HwyECbumJ68JcgckZry3uW', '5982 Lonnie Inlet Suite 553', 'Norrisberg', 'LA', '70950', '(731) 906-5467', 'ACC9874218', 'Internet Only', 'CYX8CNsS6A', '2025-05-12 02:31:18', '2025-05-12 02:31:18');
INSERT INTO `users` VALUES (2, 'Admin', 'User', 'Ted', 'Spinka', 'adminuser', 'admin@example.com', 'admin', '2025-05-12 02:31:19', '$2y$12$ua4vMRyWQDQTEigaHES7JeHqIqmA.KGXsIJ9YS1mmjFCx3mn4bT1G', '1349 Clement Stream Apt. 061', 'Sashahaven', 'NJ', '98520', '+1-341-768-0514', 'ACC9223340', 'Full Package', 'vBUkna9xbCX4v5PHoyhGmPQmVEs7wMH6upTgk9odrQ8yyvrCfiIex1OYc3Un', '2025-05-12 02:31:19', '2025-05-12 02:31:19');
INSERT INTO `users` VALUES (3, 'Ova', 'Stanton', 'Phyllis', 'Waters', 'ovastanton192', 'tillman.houston@example.com', 'user', '2025-05-12 02:31:19', '$2y$12$/IEJiYmNgWM0DG2X3HnQ6.AvV9wnrNJQHcJt8q7ZWM5mdxlJPqKh2', '2279 Toy Grove Apt. 107', 'Jamarcusview', 'WA', '92390-8411', '+1 (352) 517-4574', 'ACC6071581', 'Full Package', 'LAFvQBjigNsRtQClCbVhfhz5bmuggz4KlY3UkH1TJJ7jBsUgpDo0QLeBPsTq', '2025-05-12 02:31:19', '2025-05-12 02:36:06');
INSERT INTO `users` VALUES (4, 'Herminia', 'Welch', 'Tina', 'Ebert', 'herminiawelch466', 'shanahan.dulce@example.net', 'user', '2025-05-12 02:31:19', '$2y$12$oJqoELYc481fXk.IjoFY8OGB.AkMtaV7c7011sbx7pMy7gFPRDKbS', '265 Hermann Skyway Apt. 965', 'Lowestad', 'GA', '37723', '+1-408-884-9245', 'ACC5882826', 'Full Package', 'gJUwmY5oPc', '2025-05-12 02:31:19', '2025-05-12 02:31:19');
INSERT INTO `users` VALUES (5, 'Thomas', 'Greenholt', 'Sonya', 'Sawayn', 'thomasgreenholt839', 'wbrakus@example.net', 'user', '2025-05-12 02:31:19', '$2y$12$oJqoELYc481fXk.IjoFY8OGB.AkMtaV7c7011sbx7pMy7gFPRDKbS', '513 Schaden Port', 'West Layne', 'WI', '53238-7905', '(779) 823-0719', 'ACC4459740', 'Internet + TV', '2YP7X2Xd5o', '2025-05-12 02:31:19', '2025-05-12 02:31:19');
INSERT INTO `users` VALUES (6, 'Brain', 'Kessler', NULL, NULL, 'brainkessler939', 'lisette.nolan@example.com', 'user', '2025-05-12 02:31:19', '$2y$12$oJqoELYc481fXk.IjoFY8OGB.AkMtaV7c7011sbx7pMy7gFPRDKbS', '2926 McClure Parks', 'Daynafort', 'MO', '45278-3335', '1-585-463-9909', 'ACC3654948', 'Full Package', 'lImqaAhgBa', '2025-05-12 02:31:19', '2025-05-12 02:31:19');
INSERT INTO `users` VALUES (7, 'Lola', 'Koelpin', 'Gust', 'Zulauf', 'lolakoelpin916', 'pgreenfelder@example.net', 'user', '2025-05-12 02:31:19', '$2y$12$oJqoELYc481fXk.IjoFY8OGB.AkMtaV7c7011sbx7pMy7gFPRDKbS', '88799 Alfredo Route', 'Gorczanyfort', 'TX', '66741', '(478) 377-7519', 'ACC0843756', 'Internet Only', '3AWnX2f49xEasZIzNEFQLP5ED3uxUPoHMUk0IhgHXAMXKnAZRTE1EUkNfxP5', '2025-05-12 02:31:19', '2025-05-12 02:31:19');
INSERT INTO `users` VALUES (10, 'Admin1', 'User1', 'Ted1', 'Spinka1', 'adminuser1', 'gehlotravindra@gmail.com', 'admin', '2025-05-12 02:31:19', '$2y$10$yUqgbzoUQ4a9kMZG7m8hWuT.YiSKIm7jXtUasvWEnE8OfFgS1Y9qG', '1349 Clement Stream Apt. 061', 'Sashahaven', 'NJ', '98520', '+1-341-768-0514', 'ACC9223341', 'Full Package', 'vBUkna9xbCX4v5PHoyhGmPQmVEs7wMH6upTgk9odrQ8yyvrCfiIex1OYc3Un', '2025-05-12 02:31:19', '2025-05-12 02:31:19');
INSERT INTO `users` VALUES (11, 'The', 'User', NULL, NULL, 'theuser', 'the@user.com', 'admin', '2025-06-17 06:29:13', '$2y$12$iMP0UUtQCNjisHIkOEIj0ewJkpeLXvtnym9ZsbgHapfewnXIgSDpO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-17 06:29:13', '2025-06-17 06:29:13');
INSERT INTO `users` VALUES (12, 'Dale', 'Earnhardt', NULL, NULL, 'dale@earn.com', 'dale@earn.com', 'user', '2025-06-17 21:48:09', '$2y$12$SsPq4gfhoVMjkiRNDxBKlebX/dK6NETB6dTvPuSKGLKXIbC3T/NVe', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-17 21:48:09', '2025-06-17 21:48:09');
INSERT INTO `users` VALUES (13, 'TempAdmin', 'Temp', NULL, NULL, 'TempAdmin', 'tempadmin@admin.com', 'admin', '2025-06-18 04:04:53', '$2y$12$6e0pj8lrzdZ4C7dc6HtKA.uOjnJ.pc6CS9Ip6BBPovJx0lgD6AzxW', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-18 04:04:53', '2025-06-18 04:04:53');

SET FOREIGN_KEY_CHECKS = 1;
