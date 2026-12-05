-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: ai-jonny
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `ai-jonny`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `ai-jonny` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `ai-jonny`;

--
-- Table structure for table `_migrations`
--

DROP TABLE IF EXISTS `_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `_migrations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `executed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `_migrations`
--

LOCK TABLES `_migrations` WRITE;
/*!40000 ALTER TABLE `_migrations` DISABLE KEYS */;
INSERT INTO `_migrations` VALUES (1,'001_initial_schema.sql','2026-10-29 06:29:53'),(2,'002_advanced_memory_schema.sql','2026-11-02 12:30:40'),(3,'003_knowledge_management_schema.sql','2026-11-02 13:09:22'),(4,'004_software_integration_schema.sql','2026-11-02 13:32:45'),(5,'005_user_auth.sql','2026-11-05 06:08:30'),(6,'006_full_platform_schema.sql','2026-11-05 09:34:23'),(7,'007_seed_platform_data.sql','2026-11-05 09:34:23');
/*!40000 ALTER TABLE `_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ad_campaigns`
--

DROP TABLE IF EXISTS `ad_campaigns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ad_campaigns` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `name` varchar(255) NOT NULL,
  `objective` varchar(64) DEFAULT 'Lead Generation',
  `status` varchar(32) DEFAULT 'ACTIVE',
  `budget_amount` decimal(10,2) DEFAULT 1200.00,
  `budget_type` varchar(32) DEFAULT 'DAILY',
  `start_date` varchar(64) DEFAULT '2026-10-01',
  `end_date` varchar(64) DEFAULT NULL,
  `impressions` int(11) DEFAULT 48200,
  `clicks` int(11) DEFAULT 1840,
  `spend` decimal(10,2) DEFAULT 840.50,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ad_user` (`user_id`),
  KEY `idx_ad_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ad_campaigns`
--

LOCK TABLES `ad_campaigns` WRITE;
/*!40000 ALTER TABLE `ad_campaigns` DISABLE KEYS */;
INSERT INTO `ad_campaigns` VALUES ('adcamp_b0d7d3af','usr_ads','Aura Modern Tech Inc. — CONVERSIONS Campaign','CONVERSIONS','ACTIVE',50.00,'DAILY','2026-11-01',NULL,48200,1840,840.50,'2026-11-19 10:22:39');
/*!40000 ALTER TABLE `ad_campaigns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ad_creatives`
--

DROP TABLE IF EXISTS `ad_creatives`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ad_creatives` (
  `id` varchar(64) NOT NULL,
  `campaign_id` varchar(64) NOT NULL,
  `headline` varchar(255) NOT NULL,
  `body_text` text NOT NULL,
  `format` varchar(64) DEFAULT 'Responsive Search Ad',
  `media_url` varchar(500) DEFAULT NULL,
  `destination_url` varchar(500) DEFAULT 'https://zunme.ai',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ad_creative_camp` (`campaign_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ad_creatives`
--

LOCK TABLES `ad_creatives` WRITE;
/*!40000 ALTER TABLE `ad_creatives` DISABLE KEYS */;
/*!40000 ALTER TABLE `ad_creatives` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attachments`
--

DROP TABLE IF EXISTS `attachments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `attachments` (
  `id` varchar(64) NOT NULL,
  `conversation_id` varchar(64) NOT NULL,
  `message_id` varchar(64) DEFAULT NULL,
  `filename` varchar(255) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `mime_type` varchar(120) NOT NULL,
  `file_size` bigint(20) NOT NULL,
  `storage_path` varchar(500) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_attachments_conversation` (`conversation_id`),
  KEY `idx_attachments_message` (`message_id`),
  CONSTRAINT `fk_attachments_conversation` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_attachments_message` FOREIGN KEY (`message_id`) REFERENCES `messages` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attachments`
--

LOCK TABLES `attachments` WRITE;
/*!40000 ALTER TABLE `attachments` DISABLE KEYS */;
INSERT INTO `attachments` VALUES ('074a0ff8-5a11-4450-85fc-a77dc3d1ef58','conv-user-a',NULL,'1793255797576-68f14ba65ba5d2cc83ebe901.txt','secret.txt','text/plain',6,'C:\\kiaan project\\jonny\\chatbot\\backend\\uploads\\1793255797576-68f14ba65ba5d2cc83ebe901.txt','2026-10-29 06:36:37'),('350ffc87-aecb-4865-8cab-c1d1682dc520','conv-user-a',NULL,'1793255849314-fbc6f1cf5793b17b7ebe1b4c.txt','secret.txt','text/plain',6,'C:\\kiaan project\\jonny\\chatbot\\backend\\uploads\\1793255849314-fbc6f1cf5793b17b7ebe1b4c.txt','2026-10-29 06:37:29'),('3cbdc41b-acfb-4fa3-8ded-d79487088a54','conv-att-test',NULL,'1793255849283-165d87cebc2310283e0c0742.txt','notes.txt','text/plain',35,'C:\\kiaan project\\jonny\\chatbot\\backend\\uploads\\1793255849283-165d87cebc2310283e0c0742.txt','2026-10-29 06:37:29'),('53bd4821-5e8a-4292-b598-24b28d93db5a','auto-conv-1793255849224',NULL,'1793256640585-ec29d098055dc2ad86eb3ee7.jpg','WhatsApp Image 2024-10-06 at 14.21.21_1c6d7c4f.jpg','image/jpeg',189977,'C:\\kiaan project\\jonny\\chatbot\\backend\\uploads\\1793256640585-ec29d098055dc2ad86eb3ee7.jpg','2026-10-29 06:50:40'),('709236d8-1b32-4ea0-8a36-4756690d4a77','auto-conv-1793255849224',NULL,'1793256658448-febb54894acabd1ee1677cc2.webm','voice-note-1793256657090.webm','audio/webm',90134,'C:\\kiaan project\\jonny\\chatbot\\backend\\uploads\\1793256658448-febb54894acabd1ee1677cc2.webm','2026-10-29 06:50:58'),('7459c047-10f3-4913-bd03-349a814bceb3','conv-att-test',NULL,'1793255797542-ec25f36b14e863003ae70803.txt','notes.txt','text/plain',35,'C:\\kiaan project\\jonny\\chatbot\\backend\\uploads\\1793255797542-ec25f36b14e863003ae70803.txt','2026-10-29 06:36:37');
/*!40000 ALTER TABLE `attachments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conversations`
--

DROP TABLE IF EXISTS `conversations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `conversations` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `title` varchar(255) NOT NULL,
  `model` varchar(64) DEFAULT 'kiaan-ultra',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_conversations_user_updated` (`user_id`,`updated_at`),
  CONSTRAINT `fk_conversations_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conversations`
--

LOCK TABLES `conversations` WRITE;
/*!40000 ALTER TABLE `conversations` DISABLE KEYS */;
INSERT INTO `conversations` VALUES ('auto-conv-1793255797463','user_default','Explain quantum computing in detail','kiaan-ultra','2026-10-29 06:36:37','2026-10-29 06:36:37'),('auto-conv-1793255849224','user_default','Explain quantum computing in detail','kiaan-ultra','2026-10-29 06:37:29','2026-10-29 09:48:00'),('conv_1794638026966','usr_creator','Can you propose a 4-step go-to-marke...','grok-4.20-0309-non-reasoning','2026-11-14 06:33:52','2026-11-14 06:34:03'),('conv_1794638051397','usr_creator','What are the main best practices for...','grok-4.20-0309-non-reasoning','2026-11-14 06:34:15','2026-11-14 06:34:22'),('conv_1794638065893','usr_creator','Explain the difference between retri...','grok-4.20-0309-non-reasoning','2026-11-14 06:34:30','2026-11-14 06:34:40'),('conv_1795081045355','usr_creator','gitve info for lion','grok-4.20-0309-non-reasoning','2026-11-19 09:37:43','2026-11-19 09:37:51'),('conv_1795083491592','usr_creator','this is happening in verious city','grok-4.20-0309-non-reasoning','2026-11-19 10:18:25','2026-11-19 10:18:30'),('conv_live_test','usr_superadmin','Hello, are you working?','grok-4.20-0309-non-reasoning','2026-11-05 08:41:44','2026-11-05 08:41:44'),('conv-1793268964131','user_default','hello','qwen3:1.7b','2026-10-29 10:16:04','2026-10-29 10:16:04'),('conv-1793272593712','user_default','hello','qwen3:1.7b','2026-10-29 11:16:33','2026-10-29 11:24:28'),('conv-1793358256913','usr_u7uooeb_mvuujs3d','hye','gemma3:4b','2026-10-30 11:04:16','2026-10-30 11:04:17'),('conv-1793358306503','usr_u7uooeb_mvuujs3d','hye','gemma3:4b','2026-10-30 11:05:06','2026-10-30 11:05:06'),('conv-1793358367421','usr_u7uooeb_mvuujs3d','hey','gemma3:4b','2026-10-30 11:06:07','2026-10-30 11:19:15'),('conv-1793358949386','usr_u7uooeb_mvuujs3d','me bhut bore horha hu mujhe koi onli...','gemma3:4b','2026-10-30 11:15:49','2026-10-30 11:21:04'),('conv-1793441972817','usr_u7uooeb_mvuujs3d','mujhe indore city ke bare me btao','gemma3:4b','2026-10-31 10:19:32','2026-10-31 10:24:37'),('conv-1793598788934','usr_u7uooeb_mvuujs3d','hy','gemma3:4b','2026-11-02 05:53:09','2026-11-02 06:46:35'),('conv-1793601788898','usr_u7uooeb_mvuujs3d','chhhartarpur mp 16 ke bare me btao','gemma3:4b','2026-11-02 06:43:08','2026-11-02 06:53:54'),('conv-1793602419988','usr_u7uooeb_mvuujs3d','d','gemma3:4b','2026-11-02 06:53:40','2026-11-02 06:54:39'),('conv-1793602433593','usr_u7uooeb_mvuujs3d','f','gemma3:4b','2026-11-02 06:53:53','2026-11-02 06:55:25'),('conv-1793602515708','usr_u7uooeb_mvuujs3d','s','gemma3:4b','2026-11-02 06:55:15','2026-11-02 09:08:26'),('conv-1793612251155','usr_u7uooeb_mvuujs3d','hello','grok-4.20-0309-non-reasoning','2026-11-02 09:37:31','2026-11-02 09:37:32'),('conv-1793612670353','usr_u7uooeb_mvuujs3d','what is react','grok-4.20-0309-non-reasoning','2026-11-02 09:44:30','2026-11-02 09:44:36'),('conv-1793706401144','usr_u7uooeb_mvuujs3d','CRM nErgy kya hai aur iske main feat...','gemma3:4b','2026-11-03 11:46:41','2026-11-03 12:04:04'),('conv-1793711391212','usr_l393zuh_mw0ngve7','Draft high-converting landing page c...','gemma3:4b','2026-11-03 13:09:51','2026-11-03 13:13:44'),('conv-att-test','user_default','Attachment Test','kiaan-ultra','2026-10-29 06:36:37','2026-10-29 06:36:37'),('conv-search-1','user_default','Superconductors and Quantum Logic','kiaan-ultra','2026-10-29 06:36:37','2026-10-29 06:36:37'),('conv-user-a','user_default','User A Conv','kiaan-ultra','2026-10-29 06:36:37','2026-10-29 06:36:37'),('landing_ai_search_1793858998873','usr_1zhtr43_mw35a85w','You are Google Search AI Overview. P...','grok-4.20-0309-non-reasoning','2026-11-05 06:09:58','2026-11-05 06:10:06'),('landing_ai_search_1793859007835','usr_1zhtr43_mw35a85w','You are Google Search AI Overview. P...','grok-4.20-0309-non-reasoning','2026-11-05 06:10:07','2026-11-05 06:10:12'),('landing_ai_search_1793859972481','usr_1zhtr43_mw35a85w','You are Google Search AI Overview. P...','grok-4.20-0309-non-reasoning','2026-11-05 06:26:12','2026-11-05 06:26:16'),('landing_ai_search_1793860876827','usr_1zhtr43_mw35a85w','You are Google Search AI Overview. P...','grok-4.20-0309-non-reasoning','2026-11-05 06:41:16','2026-11-05 06:41:24'),('landing_ai_search_1793860890807','usr_1zhtr43_mw35a85w','You are Google Search AI Overview. P...','grok-4.20-0309-non-reasoning','2026-11-05 06:41:30','2026-11-05 06:41:35'),('landing_ai_search_1793860898263','usr_1zhtr43_mw35a85w','You are Google Search AI Overview. P...','grok-4.20-0309-non-reasoning','2026-11-05 06:41:38','2026-11-05 06:41:40'),('landing_ai_search_1793860900841','usr_1zhtr43_mw35a85w','You are Google Search AI Overview. P...','grok-4.20-0309-non-reasoning','2026-11-05 06:41:40','2026-11-05 06:41:51'),('landing_ai_search_1794640623250','usr_creator','You are Zunme AI Overview engine. Th...','grok-4.20-0309-non-reasoning','2026-11-14 07:17:04','2026-11-14 07:17:15'),('landing_ai_search_1794640652996','usr_creator','You are Zunme AI Overview engine. Th...','grok-4.20-0309-non-reasoning','2026-11-14 07:17:33','2026-11-14 07:17:44'),('landing_ai_search_1794640666595','usr_creator','You are Zunme AI Overview engine. Th...','grok-4.20-0309-non-reasoning','2026-11-14 07:17:47','2026-11-14 07:17:58'),('landing_ai_search_1794640667611','usr_creator','You are Zunme AI Overview engine. Pr...','grok-4.20-0309-non-reasoning','2026-11-14 07:17:48','2026-11-14 07:17:59'),('landing_ai_search_1794640668500','usr_creator','You are Zunme AI Overview engine. Pr...','grok-4.20-0309-non-reasoning','2026-11-14 07:17:49','2026-11-14 07:17:58'),('landing_ai_search_1794640669379','usr_creator','You are Zunme AI Overview engine. Pr...','grok-4.20-0309-non-reasoning','2026-11-14 07:17:49','2026-11-14 07:17:58'),('landing_ai_search_1794640678287','usr_creator','You are Zunme AI Overview engine. Th...','grok-4.20-0309-non-reasoning','2026-11-14 07:17:58','2026-11-14 07:18:06'),('test-conv-blank','user_default','Valid','kiaan-ultra','2026-10-29 06:36:37','2026-10-29 06:36:37');
/*!40000 ALTER TABLE `conversations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `creator_payouts`
--

DROP TABLE IF EXISTS `creator_payouts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `creator_payouts` (
  `id` varchar(64) NOT NULL,
  `creator_id` varchar(64) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` varchar(32) DEFAULT 'PENDING',
  `payout_method` varchar(64) DEFAULT 'Direct Bank / ACH',
  `requested_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `processed_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_payout_creator` (`creator_id`),
  KEY `idx_payout_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `creator_payouts`
--

LOCK TABLES `creator_payouts` WRITE;
/*!40000 ALTER TABLE `creator_payouts` DISABLE KEYS */;
/*!40000 ALTER TABLE `creator_payouts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `creator_profiles`
--

DROP TABLE IF EXISTS `creator_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `creator_profiles` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `display_name` varchar(128) NOT NULL,
  `bio` text DEFAULT NULL,
  `tier_level` varchar(32) DEFAULT 'Tier 1',
  `is_verified` tinyint(1) DEFAULT 1,
  `total_earnings` decimal(10,2) DEFAULT 4260.00,
  `pending_balance` decimal(10,2) DEFAULT 850.00,
  `followers_count` int(11) DEFAULT 1420,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `idx_creator_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `creator_profiles`
--

LOCK TABLES `creator_profiles` WRITE;
/*!40000 ALTER TABLE `creator_profiles` DISABLE KEYS */;
INSERT INTO `creator_profiles` VALUES ('cp_6c6bc2b28575','usr_superadmin','Super Admin Governance','Autonomous AI workflows & prompt engineering.','Tier 1',1,4260.00,850.00,1420,'2026-11-05 09:42:36');
/*!40000 ALTER TABLE `creator_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `creator_submissions`
--

DROP TABLE IF EXISTS `creator_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `creator_submissions` (
  `id` varchar(64) NOT NULL,
  `creator_id` varchar(64) NOT NULL,
  `title` varchar(255) NOT NULL,
  `type` varchar(64) DEFAULT 'Template',
  `category` varchar(64) NOT NULL,
  `status` varchar(32) DEFAULT 'IN_REVIEW',
  `downloads` int(11) DEFAULT 0,
  `feedback` text DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_sub_creator` (`creator_id`),
  KEY `idx_sub_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `creator_submissions`
--

LOCK TABLES `creator_submissions` WRITE;
/*!40000 ALTER TABLE `creator_submissions` DISABLE KEYS */;
INSERT INTO `creator_submissions` VALUES ('sub_1','usr_creator','Viral Hooks 2026 for Short-form Creators','Prompt Pack','Social Media','APPROVED',184,'Approved by Admin team for quality standards.','2026-11-05 09:34:23'),('sub_2','usr_creator','Solopreneur Brand Voice Architecture Blueprint','Template','Branding','CHANGES_REQUESTED',0,'Under routine moderation review by Operations.','2026-11-05 09:34:23'),('sub_3','usr_creator','Local SEO Schema Generator for Service Businesses','Workflow','SEO','CHANGES_REQUESTED',0,'Please clarify the JSON-LD formatting requirements for local business schemas.','2026-11-05 09:34:23');
/*!40000 ALTER TABLE `creator_submissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_accounts`
--

DROP TABLE IF EXISTS `email_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `email_accounts` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `email_address` varchar(150) NOT NULL,
  `display_name` varchar(128) NOT NULL,
  `is_primary` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_email_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_accounts`
--

LOCK TABLES `email_accounts` WRITE;
/*!40000 ALTER TABLE `email_accounts` DISABLE KEYS */;
INSERT INTO `email_accounts` VALUES ('em_40747802df53','usr_superadmin','superadmin@zunme.ai','Super Admin Governance',1,'2026-11-05 09:42:37'),('em_acc_1','usr_creator','alex.creator@zunme.ai','Alex Creator',1,'2026-11-05 09:34:23');
/*!40000 ALTER TABLE `email_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_folders`
--

DROP TABLE IF EXISTS `email_folders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `email_folders` (
  `id` varchar(64) NOT NULL,
  `account_id` varchar(64) NOT NULL,
  `name` varchar(64) NOT NULL,
  `slug` varchar(64) NOT NULL,
  `unread_count` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_folder_account` (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_folders`
--

LOCK TABLES `email_folders` WRITE;
/*!40000 ALTER TABLE `email_folders` DISABLE KEYS */;
INSERT INTO `email_folders` VALUES ('fld_drafts','em_acc_1','Drafts','drafts',0),('fld_inbox','em_acc_1','Inbox','inbox',1),('fld_sent','em_acc_1','Sent','sent',0);
/*!40000 ALTER TABLE `email_folders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_messages`
--

DROP TABLE IF EXISTS `email_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `email_messages` (
  `id` varchar(64) NOT NULL,
  `folder_id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `from_address` varchar(150) NOT NULL,
  `to_address` varchar(150) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `snippet` varchar(500) NOT NULL,
  `body` longtext NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `is_starred` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_email_msg_user` (`user_id`),
  KEY `idx_email_msg_folder` (`folder_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_messages`
--

LOCK TABLES `email_messages` WRITE;
/*!40000 ALTER TABLE `email_messages` DISABLE KEYS */;
INSERT INTO `email_messages` VALUES ('msg_bee61f1a3146','fld_drafts','user_default','user_default@workspace.local','client@partner.com','Project Milestone Status','The project milestone has been completed.','The project milestone has been completed.',1,0,'2026-11-05 10:41:37'),('msg_em_1','fld_inbox','usr_creator','notifications@zunme.ai','alex.creator@zunme.ai','Welcome to zBox Secured Workspace Mail','Your unified business inbox is active and grounded with AI synthesis.','Welcome to zBox! Your mailbox is ready with end-to-end encrypted message dispatching and instant AI synthesis.',0,1,'2026-11-05 09:34:23');
/*!40000 ALTER TABLE `email_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `feedback` (
  `id` varchar(64) NOT NULL,
  `message_id` varchar(64) NOT NULL,
  `rating` enum('like','dislike') NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_feedback_message` (`message_id`),
  CONSTRAINT `fk_feedback_message` FOREIGN KEY (`message_id`) REFERENCES `messages` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
INSERT INTO `feedback` VALUES ('8fb43729-a5e7-4010-ba58-8bf1b28d0248','dd2ec590-4f86-4e8b-be41-1f4f6c8f6690','like',NULL,'2026-10-30 11:11:24');
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `knowledge_audit_logs`
--

DROP TABLE IF EXISTS `knowledge_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `knowledge_audit_logs` (
  `id` varchar(64) NOT NULL,
  `software_id` varchar(64) NOT NULL,
  `action` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `details` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_audit_software` (`software_id`,`action`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `knowledge_audit_logs`
--

LOCK TABLES `knowledge_audit_logs` WRITE;
/*!40000 ALTER TABLE `knowledge_audit_logs` DISABLE KEYS */;
INSERT INTO `knowledge_audit_logs` VALUES ('0961abce-e52b-406e-bb07-3cb35722433a','erp-hub','INDEX_START','admin','{\"softwareName\":\"Kiaan ERP Hub\"}','2026-11-05 10:44:30'),('0b06f25c-0d61-4ac8-ad66-9b0b34e0f34f','crm-nergy','TEST_RUN','cmuo3wl3c0001toeory5wre6k','{\"question\":\"What are the Sales Pipeline deal stages?\",\"passed\":true,\"topScore\":0.7546263970213657,\"retrievedChunksCount\":4}','2026-11-05 10:42:05'),('0fe3ac3b-50d4-4cf6-a299-8ef5dd07487b','erp-hub','INDEX_COMPLETE','admin','{\"version\":1,\"documentCount\":1,\"totalChunksIndexed\":0}','2026-11-03 10:43:42'),('121c1d8a-45f4-4fa7-90d8-994f72117cd1','crm-nergy','TEST_RUN','cmuo3wl3c0001toeory5wre6k','{\"question\":\"What are the Sales Pipeline deal stages?\",\"passed\":true,\"topScore\":0.7546263970213657,\"retrievedChunksCount\":4}','2026-11-03 09:59:20'),('13c2fedd-f7e7-4cb8-bfc9-ad8ea4b33b46','erp-hub','DOCUMENT_UPLOAD','cmuo3wl3c0001toeory5wre6k','{\"documentId\":\"b59c514a-cb72-4f64-b331-10e55339bdb8\",\"documentName\":\"ERP_Reliability_Guide.md\",\"fileSize\":71}','2026-11-05 10:42:04'),('1a528ad4-a749-493e-9857-ba00ace03599','crm-nergy','TEST_RUN','cmuo3wl3c0001toeory5wre6k','{\"question\":\"What are the Sales Pipeline deal stages?\",\"passed\":true,\"topScore\":0.7546263970213657,\"retrievedChunksCount\":4}','2026-11-03 10:32:11'),('263b4e63-d8c5-4666-8fe7-007ecbc4ecfa','erp-hub','DOCUMENT_UPLOAD','cmuo3wl3c0001toeory5wre6k','{\"documentId\":\"9b19e0d9-58cc-4e75-a3c9-bf66e51696d1\",\"documentName\":\"ERP_Reliability_Guide.md\",\"fileSize\":71}','2026-11-03 10:23:01'),('332b9af6-32c8-4645-b8b8-c950bb7f8670','crm-nergy','TEST_RUN','cmuo3wl3c0001toeory5wre6k','{\"question\":\"What are the Sales Pipeline deal stages?\",\"passed\":true,\"topScore\":0.7546263970213657,\"retrievedChunksCount\":4}','2026-11-05 10:46:09'),('359257be-0335-438e-bf51-2ffa4407ed7a','erp-hub','DOCUMENT_UPLOAD','cmuo3wl3c0001toeory5wre6k','{\"documentId\":\"912464fc-5835-4e01-9d5e-aba0490689e2\",\"documentName\":\"ERP_Reliability_Guide.md\",\"fileSize\":71}','2026-11-03 10:47:30'),('37c133c9-7474-4011-afc2-3425ee0ef3d1','erp-hub','INDEX_COMPLETE','admin','{\"version\":1,\"documentCount\":1,\"totalChunksIndexed\":0}','2026-11-05 10:42:04'),('3fa0061e-554d-4485-bb18-e9d5e1463f89','erp-hub','DOCUMENT_UPLOAD','cmuo3wl3c0001toeory5wre6k','{\"documentId\":\"efe04b2a-bbcf-495d-abf9-50ee6b734a22\",\"documentName\":\"ERP_Reliability_Guide.md\",\"fileSize\":71}','2026-11-03 10:27:57'),('460d9747-cc00-4fbd-a58d-6d7d243d93f7','erp-hub','INDEX_START','admin','{\"softwareName\":\"Kiaan ERP Hub\"}','2026-11-05 10:46:11'),('4a37c5f9-2e96-461d-8948-5094353950ca','crm-nergy','TEST_RUN','cmuo3wl3c0001toeory5wre6k','{\"question\":\"What are the Sales Pipeline deal stages?\",\"passed\":true,\"topScore\":0.7546263970213657,\"retrievedChunksCount\":4}','2026-11-03 10:30:47'),('55c5f853-c293-4212-875c-5728fa4d0ace','erp-hub','INDEX_START','admin','{\"softwareName\":\"Kiaan ERP Hub\"}','2026-11-05 10:10:49'),('63bd6407-4cf1-4eeb-ac02-a81ee1635da0','crm-nergy','TEST_RUN','cmuo3wl3c0001toeory5wre6k','{\"question\":\"What are the Sales Pipeline deal stages?\",\"passed\":true,\"topScore\":0.7546263970213657,\"retrievedChunksCount\":4}','2026-11-03 10:23:02'),('64059fbc-efb6-481e-9271-22f739b94116','erp-hub','INDEX_START','admin','{\"softwareName\":\"Kiaan ERP Hub\"}','2026-11-03 10:43:42'),('7de3f727-a71f-4e1d-a3c2-247411a3364c','erp-hub','INDEX_START','admin','{\"softwareName\":\"Kiaan ERP Hub\"}','2026-11-03 11:23:00'),('7fcc083f-c1ed-4436-87fe-88790718f704','crm-nergy','TEST_RUN','cmuo3wl3c0001toeory5wre6k','{\"question\":\"What are the Sales Pipeline deal stages?\",\"passed\":true,\"topScore\":0.7546263970213657,\"retrievedChunksCount\":4}','2026-11-03 10:47:32'),('8ceb4164-0357-4176-a5de-ababf90ad7a0','erp-hub','DOCUMENT_UPLOAD','cmuo3wl3c0001toeory5wre6k','{\"documentId\":\"81274f97-4f92-47d7-84c0-baa085c07600\",\"documentName\":\"ERP_Reliability_Guide.md\",\"fileSize\":71}','2026-11-03 10:32:07'),('8dd568de-a62f-4038-aecc-a7340ad406c8','erp-hub','INDEX_START','admin','{\"softwareName\":\"Kiaan ERP Hub\"}','2026-11-03 10:47:30'),('8fa5ab30-dd96-459a-87c5-ef553c55b647','erp-hub','DOCUMENT_UPLOAD','cmuo3wl3c0001toeory5wre6k','{\"documentId\":\"a63f76a4-08a8-47ab-982a-cfc083510d0d\",\"documentName\":\"ERP_Reliability_Guide.md\",\"fileSize\":71}','2026-11-03 10:43:42'),('93f1da80-cc81-4744-983f-e743a0c6015b','erp-hub','INDEX_COMPLETE','admin','{\"version\":1,\"documentCount\":1,\"totalChunksIndexed\":0}','2026-11-03 11:23:00'),('9da94d48-b9e2-4adb-89eb-6b0e011eb73c','erp-hub','DOCUMENT_UPLOAD','cmuo3wl3c0001toeory5wre6k','{\"documentId\":\"1d35b430-68b4-41b5-82b7-a5edea4e38a2\",\"documentName\":\"ERP_Reliability_Guide.md\",\"fileSize\":71}','2026-11-03 11:23:00'),('a30677f8-f3f0-4d7c-8a69-9941c1683b3e','erp-hub','INDEX_COMPLETE','admin','{\"version\":1,\"documentCount\":1,\"totalChunksIndexed\":0}','2026-11-03 10:32:07'),('a5ba14cc-fbb4-4dd5-8a10-b643e51bb4c0','erp-hub','INDEX_COMPLETE','admin','{\"version\":1,\"documentCount\":1,\"totalChunksIndexed\":0}','2026-11-05 10:46:11'),('bcb8191b-c217-4325-a3b7-1840abf59eb6','erp-hub','INDEX_COMPLETE','admin','{\"version\":1,\"documentCount\":1,\"totalChunksIndexed\":0}','2026-11-03 10:47:31'),('bd7cd6a6-294e-497b-8b60-a609e5de2159','crm-nergy','TEST_RUN','cmuo3wl3c0001toeory5wre6k','{\"question\":\"What are the Sales Pipeline deal stages?\",\"passed\":true,\"topScore\":0.7546263970213657,\"retrievedChunksCount\":4}','2026-11-03 10:43:44'),('be716275-b6f4-4772-a8e2-c0621570218a','crm-nergy','INDEX_START','admin','{\"softwareName\":\"CRM nErgy Enterprise\"}','2026-11-03 10:30:45'),('c982c12a-20c5-4fea-892d-3586f1e8a8f6','crm-nergy','TEST_RUN','cmuo3wl3c0001toeory5wre6k','{\"question\":\"What are the Sales Pipeline deal stages?\",\"passed\":true,\"topScore\":0.7546263970213657,\"retrievedChunksCount\":4}','2026-11-05 10:10:53'),('c9b5b121-616a-40a0-aa60-d750c02cb96b','crm-nergy','TEST_RUN','cmuo3wl3c0001toeory5wre6k','{\"question\":\"What are the Sales Pipeline deal stages?\",\"passed\":true,\"topScore\":0.7546263970213657,\"retrievedChunksCount\":4}','2026-11-05 10:46:13'),('cc7588c4-20e1-4cc4-84c5-1ae74d978401','erp-hub','DOCUMENT_UPLOAD','cmuo3wl3c0001toeory5wre6k','{\"documentId\":\"5282640f-4f4f-480f-992b-e35daff0c00d\",\"documentName\":\"ERP_Reliability_Guide.md\",\"fileSize\":71}','2026-11-05 10:44:30'),('d0b229f6-e22f-450a-9683-966871b062d0','erp-hub','DOCUMENT_UPLOAD','cmuo3wl3c0001toeory5wre6k','{\"documentId\":\"78a2989e-2c06-4b4b-933d-0dda92c40384\",\"documentName\":\"ERP_Reliability_Guide.md\",\"fileSize\":71}','2026-11-03 10:30:45'),('d60bf163-02be-42c6-b329-443f19c61396','erp-hub','INDEX_COMPLETE','admin','{\"version\":1,\"documentCount\":1,\"totalChunksIndexed\":0}','2026-11-05 10:44:30'),('e20c347f-f31a-4d00-8356-975fd0bb7114','erp-hub','DOCUMENT_UPLOAD','cmuo3wl3c0001toeory5wre6k','{\"documentId\":\"3d7d6268-cbb8-462d-8a97-e0e80f8898b8\",\"documentName\":\"ERP_Reliability_Guide.md\",\"fileSize\":71}','2026-11-05 10:46:11'),('e89f938a-cb51-408d-95bb-6d83b00dd5f8','crm-nergy','TEST_RUN','cmuo3wl3c0001toeory5wre6k','{\"question\":\"What are the Sales Pipeline deal stages?\",\"passed\":true,\"topScore\":0.7546263970213657,\"retrievedChunksCount\":4}','2026-11-03 11:23:03'),('e9d8e1d9-5235-4c7e-be04-bc5eac5ee8ff','crm-nergy','TEST_RUN','cmuo3wl3c0001toeory5wre6k','{\"question\":\"What are the Sales Pipeline deal stages?\",\"passed\":true,\"topScore\":0.7546263970213657,\"retrievedChunksCount\":4}','2026-11-03 10:27:59'),('f105a64e-6709-47e1-b35b-dc99ab441935','erp-hub','INDEX_START','admin','{\"softwareName\":\"Kiaan ERP Hub\"}','2026-11-05 10:42:04'),('f6dab875-0d69-4001-a775-1571183674a9','erp-hub','DOCUMENT_UPLOAD','cmuo3wl3c0001toeory5wre6k','{\"documentId\":\"e8107fb0-9c16-41c6-9c03-35256333ed85\",\"documentName\":\"ERP_Reliability_Guide.md\",\"fileSize\":71}','2026-11-03 09:59:19'),('f772b49e-2a7c-4a93-b229-bf2be9dea93f','erp-hub','DOCUMENT_UPLOAD','cmuo3wl3c0001toeory5wre6k','{\"documentId\":\"7e7d0c88-7c53-4cc8-9e26-a9707aef47f8\",\"documentName\":\"ERP_Reliability_Guide.md\",\"fileSize\":71}','2026-11-05 10:10:49'),('f7bde7a3-e69a-424a-99cc-7613ebe7be8b','erp-hub','INDEX_START','admin','{\"softwareName\":\"Kiaan ERP Hub\"}','2026-11-03 10:32:07'),('f7c8d5c8-eaab-4058-a452-5a01732175b1','erp-hub','INDEX_COMPLETE','admin','{\"version\":1,\"documentCount\":2,\"totalChunksIndexed\":2}','2026-11-05 10:10:53');
/*!40000 ALTER TABLE `knowledge_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `knowledge_documents`
--

DROP TABLE IF EXISTS `knowledge_documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `knowledge_documents` (
  `id` varchar(64) NOT NULL,
  `software_id` varchar(64) NOT NULL,
  `tenant_id` varchar(64) DEFAULT 'default_tenant',
  `document_name` varchar(255) NOT NULL,
  `document_type` varchar(64) DEFAULT 'markdown',
  `content` longtext NOT NULL,
  `file_size` int(11) DEFAULT 0,
  `version` int(11) DEFAULT 1,
  `upload_user` varchar(64) NOT NULL,
  `processing_status` enum('PENDING','PROCESSING','INDEXED','FAILED') DEFAULT 'PENDING',
  `publishing_status` enum('DRAFT','PUBLISHED','ARCHIVED') DEFAULT 'DRAFT',
  `chunk_count` int(11) DEFAULT 0,
  `error_message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_docs_software` (`software_id`,`publishing_status`),
  KEY `idx_docs_tenant` (`tenant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `knowledge_documents`
--

LOCK TABLES `knowledge_documents` WRITE;
/*!40000 ALTER TABLE `knowledge_documents` DISABLE KEYS */;
/*!40000 ALTER TABLE `knowledge_documents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `knowledge_evaluations`
--

DROP TABLE IF EXISTS `knowledge_evaluations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `knowledge_evaluations` (
  `id` varchar(64) NOT NULL,
  `software_id` varchar(64) NOT NULL,
  `version_id` varchar(64) DEFAULT NULL,
  `test_question` varchar(500) NOT NULL,
  `expected_answer` text DEFAULT NULL,
  `retrieved_chunks_count` int(11) DEFAULT 0,
  `top_score` float DEFAULT 0,
  `passed` tinyint(1) DEFAULT 0,
  `actual_output` text DEFAULT NULL,
  `tested_by` varchar(64) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_evals_software` (`software_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `knowledge_evaluations`
--

LOCK TABLES `knowledge_evaluations` WRITE;
/*!40000 ALTER TABLE `knowledge_evaluations` DISABLE KEYS */;
INSERT INTO `knowledge_evaluations` VALUES ('06429b24-d4bd-458a-a84d-8adfa9cebf53','crm-nergy',NULL,'What are the Sales Pipeline deal stages?',NULL,4,0.754626,1,'### 1.4 Sales Pipeline (`/crm/pipeline`) - **Purpose:** Visual drag-and-drop Kanban board managing active deal stages. - **8 Stages:**   1. `NEW_LEAD`: Inbound opportunity identified. 2. `CONTACTED`: Sales rep initiated communication. 3. `QUALIFIED`: Budget, Authority, Need, and Timeline (BANT) conf','cmuo3wl3c0001toeory5wre6k','2026-11-03 09:59:20'),('d2f9aa6a-ba4c-435c-b66f-ffc54ca1c5db','crm-nergy',NULL,'What are the Sales Pipeline deal stages?',NULL,4,0.754626,1,'### 1.4 Sales Pipeline (`/crm/pipeline`) - **Purpose:** Visual drag-and-drop Kanban board managing active deal stages. - **8 Stages:**   1. `NEW_LEAD`: Inbound opportunity identified. 2. `CONTACTED`: Sales rep initiated communication. 3. `QUALIFIED`: Budget, Authority, Need, and Timeline (BANT) conf','cmuo3wl3c0001toeory5wre6k','2026-11-03 10:23:02'),('eadc12c5-8f3a-447b-a6f4-9cad5bd2a05e','crm-nergy',NULL,'What are the Sales Pipeline deal stages?',NULL,4,0.754626,1,'### 1.4 Sales Pipeline (`/crm/pipeline`) - **Purpose:** Visual drag-and-drop Kanban board managing active deal stages. - **8 Stages:**   1. `NEW_LEAD`: Inbound opportunity identified. 2. `CONTACTED`: Sales rep initiated communication. 3. `QUALIFIED`: Budget, Authority, Need, and Timeline (BANT) conf','cmuo3wl3c0001toeory5wre6k','2026-11-03 10:27:59');
/*!40000 ALTER TABLE `knowledge_evaluations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `knowledge_versions`
--

DROP TABLE IF EXISTS `knowledge_versions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `knowledge_versions` (
  `id` varchar(64) NOT NULL,
  `software_id` varchar(64) NOT NULL,
  `version` int(11) NOT NULL,
  `status` enum('DRAFT','PROCESSING','PUBLISHED','ROLLED_BACK') DEFAULT 'DRAFT',
  `published_by` varchar(64) DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `chunk_count` int(11) DEFAULT 0,
  `document_count` int(11) DEFAULT 0,
  `manifest_data` longtext DEFAULT NULL,
  `evaluation_score` float DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_versions_software` (`software_id`,`version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `knowledge_versions`
--

LOCK TABLES `knowledge_versions` WRITE;
/*!40000 ALTER TABLE `knowledge_versions` DISABLE KEYS */;
/*!40000 ALTER TABLE `knowledge_versions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `library_folders`
--

DROP TABLE IF EXISTS `library_folders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `library_folders` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `name` varchar(128) NOT NULL,
  `color` varchar(32) DEFAULT '#6E56CF',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_lib_folder_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `library_folders`
--

LOCK TABLES `library_folders` WRITE;
/*!40000 ALTER TABLE `library_folders` DISABLE KEYS */;
/*!40000 ALTER TABLE `library_folders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `library_items`
--

DROP TABLE IF EXISTS `library_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `library_items` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `folder_id` varchar(64) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `content_type` varchar(32) DEFAULT 'TEXT',
  `content` longtext NOT NULL,
  `preview_text` text NOT NULL,
  `source_metadata` longtext DEFAULT NULL,
  `tags` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_lib_item_user` (`user_id`),
  KEY `idx_lib_item_type` (`content_type`),
  KEY `idx_lib_item_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `library_items`
--

LOCK TABLES `library_items` WRITE;
/*!40000 ALTER TABLE `library_items` DISABLE KEYS */;
INSERT INTO `library_items` VALUES ('lib_1','usr_creator',NULL,'Competitive Analysis: Cloud AI Inference 2026','RESEARCH','Comprehensive breakdown comparing specialized GPU inference clouds with on-premise local Ollama architectures.','Comprehensive breakdown comparing specialized GPU inference clouds with on-premise...',NULL,'[\"Research\", \"AI\", \"Cloud\"]','2026-11-05 09:34:23','2026-11-05 09:34:23'),('lib_2','usr_creator',NULL,'B2B Cold Email Outreach Sequence','MARKETING','Subject: Quick question regarding your Q4 AI initiatives...\n\nHi {{firstName}}, noticing your team is scaling content operations...','Subject: Quick question regarding your Q4 AI initiatives... Hi {{firstName}}...',NULL,'[\"Email\", \"B2B\", \"Outreach\"]','2026-11-05 09:34:23','2026-11-05 09:34:23');
/*!40000 ALTER TABLE `library_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `merchant_profiles`
--

DROP TABLE IF EXISTS `merchant_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `merchant_profiles` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `store_name` varchar(128) NOT NULL,
  `status` varchar(32) DEFAULT 'ACTIVE',
  `payout_account` varchar(128) DEFAULT 'Verified ACH / Direct',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `idx_merchant_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `merchant_profiles`
--

LOCK TABLES `merchant_profiles` WRITE;
/*!40000 ALTER TABLE `merchant_profiles` DISABLE KEYS */;
INSERT INTO `merchant_profiles` VALUES ('mer_9bf5c93f8d51','usr_superadmin','Zunme Merchant Store','ACTIVE','Direct ACH / Stripe Connect','2026-11-05 09:58:14');
/*!40000 ALTER TABLE `merchant_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `merchant_transactions`
--

DROP TABLE IF EXISTS `merchant_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `merchant_transactions` (
  `id` varchar(64) NOT NULL,
  `merchant_id` varchar(64) NOT NULL,
  `order_id` varchar(64) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `fee` decimal(10,2) DEFAULT 0.00,
  `net_payout` decimal(10,2) NOT NULL,
  `status` varchar(32) DEFAULT 'COMPLETED',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_merchant_tx` (`merchant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `merchant_transactions`
--

LOCK TABLES `merchant_transactions` WRITE;
/*!40000 ALTER TABLE `merchant_transactions` DISABLE KEYS */;
/*!40000 ALTER TABLE `merchant_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `messages` (
  `id` varchar(64) NOT NULL,
  `conversation_id` varchar(64) NOT NULL,
  `role` enum('user','assistant','system') NOT NULL,
  `content` longtext NOT NULL,
  `status` enum('pending','completed','failed','cancelled') DEFAULT 'completed',
  `model` varchar(64) DEFAULT NULL,
  `tokens_used` int(11) DEFAULT 0,
  `created_at` timestamp(3) NOT NULL DEFAULT current_timestamp(3),
  PRIMARY KEY (`id`),
  KEY `idx_messages_conversation` (`conversation_id`,`created_at`),
  CONSTRAINT `fk_messages_conversation` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES ('02e0acef-0385-4524-9616-c8f62d30f475','conv-1793358306503','assistant','Error: Ollama generation failed: unable to connect to Ollama at http://127.0.0.1:11434. Verify that Ollama is running and has the \'gemma3:4b\' model installed (\'ollama pull gemma3:4b\').','failed','gemma3:4b',0,'2026-10-30 11:05:06.606'),('073963b1-9227-4245-afef-b030a7d4e80b','conv-1793711391212','user','Draft high-converting landing page copy for a modern AI developer workspace called Kiaan, highlighting its speed, aesthetics, and privacy.','completed','gemma3:4b',0,'2026-11-03 13:09:51.422'),('08286944-eb7d-414e-8810-1f9470c080fd','conv-1793602433593','assistant','Okay! How can I assist you today?','completed','gemma3:4b',0,'2026-11-02 06:55:25.617'),('08c70893-b660-4371-9fbf-feaad7f60e95','landing_ai_search_1794640652996','user','You are Zunme AI Overview engine. The user is asking for images and media for \"i want MS Dhoni  in ipl HD Wallpaper\". Provide a concise overview of the subject (i want MS Dhoni  in ipl HD), highlight notable visual/career milestones, and refer them to the verified images and galleries displayed below. Keep the answer structured and engaging.','completed','grok-4.20-0309-non-reasoning',0,'2026-11-14 07:17:33.775'),('0903948e-66eb-47c4-b80f-84b3af1ed443','auto-conv-1793255797463','assistant','Error: Ollama generation failed: unable to connect to Ollama at http://127.0.0.1:11434. Verify that Ollama is running and has the \'kiaan-ultra\' model installed (\'ollama pull kiaan-ultra\').','failed','kiaan-ultra',0,'2026-10-29 06:36:37.000'),('095c7b7f-90e4-4f71-a83c-55af517122d7','conv-1793272593712','assistant','Error: Ollama generation failed: unable to connect to Ollama at http://127.0.0.1:11434. Verify that Ollama is running and has the \'llama3:latest\' model installed (\'ollama pull llama3:latest\').','failed','kiaan-ultra',0,'2026-10-29 11:24:28.261'),('098c28f5-9f9b-4db7-a774-c872746ab35f','landing_ai_search_1793859007835','user','You are Google Search AI Overview. Provide a clear, comprehensive, and factual response for: \"how are u\". Use structured headings, key takeaways, and bullet points. Keep the tone authoritative, modern, and direct.','completed','grok-4.20-0309-non-reasoning',0,'2026-11-05 06:10:07.861'),('0cabbe7d-c0a0-423c-90b9-5d3be379bc5c','conv_1794638065893','user','Explain the difference between retrieval-augmented generation (RAG) and model fine-tuning with practical examples.','completed','grok-4.20-0309-non-reasoning',0,'2026-11-14 06:34:30.904'),('0ec11c9c-fb28-4f57-b405-0a3ee7daccf0','conv-1793598788934','assistant','Is there something specific you’d like to discuss or build?','completed','gemma3:4b',0,'2026-11-02 05:55:47.131'),('150ef11e-03c3-47d5-9c78-d1b9f53a8ec8','conv-1793441972817','user','mujhe indore city ke bare me btao','completed','gemma3:4b',0,'2026-10-31 10:19:32.869'),('16bb2c29-751c-475a-a70f-acf8eb554425','conv-1793602419988','user','d','completed','gemma3:4b',0,'2026-11-02 06:53:40.007'),('1a29eedd-0208-42c4-ad50-508d4ab0199e','conv_1795083491592','assistant','**Yes, you\'re right.**\n\n\"The Happening\" (or similar events) is happening in various cities.\n\nHere\'s what we know based on current information:\n\n### Confirmed:\n- **New York City** has **The Happening NYC** – It’s an immersive experience/event space (currently shows as Closed on MapQuest, but it’s an established venue).\n\n**Sources:**\n- [The Happening NYC, New York City](https://mapquest.com/us/new-york/the-happening-nyc-791803553)\n\n### Other Cities:\nThere is also mention of events and happenings in **San Antonio** and discussions about startup ecosystems in **11 cities worldwide** (including possibly NYC and San Antonio).\n\n**Source:**\n- [9amconsulting Facebook Post about startup ecosystems](https://www.facebook.com/9amconsulting/posts/whats-happening-in-startup-ecosystems-around-the-world-read-the-latest-issue-of-/845156112229265)\n\n---\n\n**Would you like me to check for \"The Happening\" or similar events in any specific city today or this week?**\n\nJust tell me which cities you\'re interested in (e.g. NYC, San Antonio, London, LA, etc.), and I can dig deeper.','completed','grok-4.20-0309-non-reasoning',268,'2026-11-19 10:18:30.026'),('1b600bf2-5892-4a0e-8733-d12f4f3349f1','conv-1793358367421','user','hey','completed','gemma3:4b',0,'2026-10-30 11:06:07.511'),('1d5a2e25-d214-49bf-95c5-5fe5e7de3ab5','auto-conv-1793255849224','assistant','Error: Ollama generation failed: unable to connect to Ollama at http://127.0.0.1:11434. Verify that Ollama is running and has the \'qwen3:1.7b\' model installed (\'ollama pull qwen3:1.7b\').','failed','qwen3:1.7b',0,'2026-10-29 09:48:00.354'),('1f2aca48-b907-4891-9c33-8033e2322e4b','landing_ai_search_1794640666595','assistant','**MS Dhoni IPL HD Wallpaper Overview**\n\nMS Dhoni, the legendary former captain of Chennai Super Kings (CSK), remains one of the most iconic figures in the Indian Premier League (IPL). Known for his calm leadership, finishing prowess, and helicopter shot, Dhoni has delivered countless memorable moments wearing the yellow jersey.\n\n### Notable Visual & Career Milestones:\n- **2021–2025 IPL Campaigns**: Iconic images of Dhoni in his signature yellow CSK kit with the iconic lion emblem, often captured mid-helicopter shot or celebrating victories.\n- **Wicketkeeping & Leadership**: Stunning HD shots showing his lightning-fast stumping and tactical brilliance behind the stumps.\n- **Trophy Lifts**: Classic visuals of Dhoni lifting the IPL trophy (2010, 2011, 2018, 2021, 2023, and 2025 seasons).\n- **Fan-Favorite Poses**: Helmet-off celebrations, glove-pointing to the crowd, and intense focus during high-pressure chases.\n\nFor high-quality **MS Dhoni IPL HD Wallpapers**, explore these verified Pinterest galleries packed with official and fan-curated images:\n\n- **[250 Best Dhoni wallpapers ideas in 2026 | msdhoni wallpapers, ms dhoni hd wallpaper, ms dhoni photos hd wallpaper](https://in.pinterest.com/asivasaichowdary/dhoni-wallpapers)** by Siva Sai – Extensive collection featuring premium HD and 4K Dhoni IPL moments.\n- **[21 Ms dhoni photos ideas in 2026 | ms dhoni wallpapers, cricket videos, dhoni wallpapers](https://in.pinterest.com/ganeshudugade26/ms-dhoni-photos)** by Ganesh Udugade – Curated selection of striking Dhoni visuals and match highlights.\n- **[91 MSD ideas in 2026 | csk ms dhoni hd wallpaper, ms dhoni csk hd wallpaper, dhoni csk hd wallpaper](https://in.pinterest.com/srisomething/msd)** by Sri s – Focused CSK-era HD wallpapers perfect for mobile and desktop.\n\nThese boards are regularly updated in 2026 with the latest high-resolution images from Dhoni’s IPL journey. Save your favorites and enjoy the Thala effect on your screen! 🦁💛\n\n*(Note: Zunme Social Commerce & Rewards is currently in staging/development. Its live autonomous agent is coming soon.)*','completed','grok-4.20-0309-non-reasoning',523,'2026-11-14 07:17:58.404'),('2050c12e-ad38-4e6e-949e-e4a554bc3a54','conv-1793358367421','assistant','Error: Ollama generation failed: unable to connect to Ollama at http://159.198.65.194:11434. Verify that Ollama is running and has the \'gemma3:4b\' model installed (\'ollama pull gemma3:4b\').','failed','gemma3:4b',0,'2026-10-30 11:12:53.524'),('25b974e0-4947-4590-afe9-8bbe5a33c969','auto-conv-1793255849224','user','d','completed','kiaan-ultra',0,'2026-10-29 06:53:50.117'),('26acb7d0-a074-4ebb-8021-12d9d87a77db','conv-1793598788934','user','s\'','completed','gemma3:4b',0,'2026-11-02 06:41:34.763'),('29531ade-959c-4b09-a10a-4850a45125fe','landing_ai_search_1794640668500','assistant','**MS Dhoni IPL 2026 Overview**\n\n**Key Takeaways**\n- MS Dhoni’s official portrait for **IPL 2026** has been released.\n- He continues to represent **Chennai Super Kings (CSK)**.\n- High-resolution official and match photos from recent IPL seasons are available.\n- Dhoni remains one of the most photographed and followed players in IPL history.\n\n**Official Portrait – IPL 2026**\n- The official MS Dhoni portrait for IPL 2026 was posted by **MS Dhoni Fans Official** on April 11, 2026.\n- This is the primary recent official image confirming his participation/branding for the 2026 season.\n- Source: [MS Dhoni Fans Official](https://www.facebook.com/MSDhoniFansOfficial/posts/dhonis-official-portrait-for-the-ipl-2026/1507818900705641)\n\n**High-Resolution Recent Images**\n- Getty Images maintains an extensive library of **1,059+ high-resolution MS Dhoni IPL photos**.\n- These include official team portraits, in-action batting, wicket-keeping, and celebration shots from recent IPL matches (including 2025 and earlier seasons).\n- Best source for HD/official quality images: [MS Dhoni IPL Photos – Getty Images](https://www.gettyimages.com/photos/ms-dhoni-ipl)\n\n**Recent Performance Highlight**\n- A notable recent match-winning performance was Dhoni’s explosive **26*(11)** innings, described as a “vintage finish.”\n- This performance is featured in official IPL video content (dated April 14, 2025).\n- Continues to demonstrate his impact in high-pressure situations even in the later stages of his career.\n\n**Where to Find HD Official Content**\n- **Official Portrait (2026)**: Facebook – MS Dhoni Fans Official (April 2026 post).\n- **Premium HD Match Photos**: Getty Images (recommended for commercial or high-quality use).\n- **Video Highlights**: Official IPL website and IPL social channels.\n\nDhoni’s presence in IPL 2026 is visually confirmed through the released official portrait and continued high-resolution coverage by Getty Images. For the absolute latest match-day HD images from IPL 2026, check Getty Images and official CSK/IPL channels regularly.\n\n**Zunme AI Note**: Zunme Social Commerce & Rewards is currently in staging/development. Its live autonomous agent is coming soon.','completed','grok-4.20-0309-non-reasoning',546,'2026-11-14 07:17:58.857'),('2b91af2c-a964-4421-bd0f-0d5a1ab7833b','auto-conv-1793255849224','assistant','Error: Ollama generation failed: unable to connect to Ollama at http://127.0.0.1:11434. Verify that Ollama is running and has the \'kiaan-ultra\' model installed (\'ollama pull kiaan-ultra\').','failed','kiaan-ultra',0,'2026-10-29 06:50:07.536'),('2c837720-8ed3-4383-8a4f-277ae02c91b4','landing_ai_search_1793860890807','assistant','**Today\'s Weather Overview**\n\n**Key Takeaways**\n- **Nashville, TN**: Cloudy conditions with a high of 25°C (77°F) and a low of 16°C (61°F). Humidity at 56%, pressure 1014.9 hPa, no rain or snow expected. Visibility is good at 16.09 km.\n- **Baton Rouge, LA**: Clear skies with recent daily highs ranging from 22–28°C (72–82°F) and lows from 12–14°C (54–57°F) over the past few days.\n- **Richmond, KY**: Showers likely with a chance of thunderstorms. High near 69°F (21°C), low around 51°F (11°C).\n\n**Nashville, TN – Current Conditions**  \n- **Temperature**: High 25°C / Low 16°C  \n- **Conditions**: Cloudy  \n- **Humidity**: 56%  \n- **Pressure**: 1014.9 hPa  \n- **Visibility**: 16.09 km  \n- **Precipitation**: None expected  \n\n**Baton Rouge, Louisiana – Recent Trends**  \n- Mostly clear weather over the past week.  \n- Temperature range: Highs 22–28°C, lows 12–14°C.  \n- No significant rainfall reported in the immediate forecast window.\n\n**Richmond, Kentucky – Forecast**  \n- **Conditions**: Showers and possible thunderstorms.  \n- **High**: ~21°C (69°F)  \n- **Low**: ~11°C (51°F)  \n\nFor the most precise local forecast, specify your city. Data reflects current observations as of November 5, 2026.\n\n**Sources**:  \n- [Nashville, TN Weather Conditions | Weather Underground](https://www.wunderground.com/weather/us/tn/nashville)  \n- [Past Weather in Baton Rouge, Louisiana, USA — Yesterday or Further Back](https://www.timeanddate.com/weather/usa/baton-rouge/historic)','completed','grok-4.20-0309-non-reasoning',367,'2026-11-05 06:41:35.183'),('2de1e843-1e0b-4174-8300-bc8d8dc9e677','auto-conv-1793255849224','assistant','Error: Ollama generation failed: unable to connect to Ollama at http://127.0.0.1:11434. Verify that Ollama is running and has the \'kiaan-ultra\' model installed (\'ollama pull kiaan-ultra\').','failed','kiaan-ultra',0,'2026-10-29 06:37:29.000'),('31d8dc1f-b351-47f8-a737-2c1091dec693','landing_ai_search_1793860890807','user','You are Google Search AI Overview. Provide a clear, comprehensive, and factual response for: \"today whether\". Use structured headings, key takeaways, and bullet points. Keep the tone authoritative, modern, and direct.','completed','grok-4.20-0309-non-reasoning',0,'2026-11-05 06:41:30.835'),('32e96407-40a5-4d93-b6b7-10fc904fb313','conv_1794638026966','user','Can you propose a 4-step go-to-market plan for an AI productivity tool designed for creators?','completed','grok-4.20-0309-non-reasoning',0,'2026-11-14 06:33:52.923'),('3423385b-f59b-411e-b7ec-5dd6b5df455c','landing_ai_search_1794640652996','assistant','**Zunme AI Overview: MS Dhoni in IPL HD Wallpaper**\n\n**Overview**  \nMahendra Singh Dhoni, popularly known as MS Dhoni or \"Captain Cool,\" is one of the most iconic figures in Indian Premier League (IPL) history. As the legendary captain and wicket-keeper batsman of **Chennai Super Kings (CSK)**, Dhoni has delivered countless memorable moments — from his trademark helicopter shots and calm finishing abilities to his tactical leadership that led CSK to multiple IPL titles (2010, 2011, 2018, 2021, 2023, and 2025).\n\nFans love HD wallpapers of Dhoni in IPL action because they capture his intense focus, yellow CSK jersey, signature glovework, and celebratory moments under stadium lights.\n\n**Notable Visual & Career Milestones**\n- Helicopter shot that became his trademark in IPL run chases\n- Leading CSK to victory in multiple IPL finals\n- Record-breaking appearances as both player and captain\n- Iconic moments like the 2018 and 2021 IPL title wins\n- His calm presence behind the stumps in high-pressure matches\n\nHere are the best verified sources for high-quality MS Dhoni IPL HD images and wallpapers:\n\n- **Getty Images Gallery**: Browse **1,059 high-resolution MS Dhoni IPL photos**, including action shots from IPL Qualifier Finals, batting, and celebrations.  \n  [1,059 Ms Dhoni Ipl Photos and High-Res Pictures - Getty Images](https://www.gettyimages.com/photos/ms-dhoni-ipl)\n\n- **Pinterest Collection**: 21 curated pins featuring MS Dhoni wallpapers, cricket videos, and high-quality stills perfect for phone or desktop backgrounds.  \n  [21 Ms dhoni photos ideas in 2026 | ms dhoni wallpapers, cricket videos, dhoni wallpapers](https://in.pinterest.com/ganeshudugade26/ms-dhoni-photos)\n\nYou can directly search or save these professional-grade images for your HD wallpaper needs. Many of the Getty shots are ideal for crisp, vibrant desktop or mobile backgrounds.\n\nWould you like recommendations for specific types of Dhoni IPL wallpapers (e.g., batting, wicket-keeping, celebrating, or with the trophy)?','completed','grok-4.20-0309-non-reasoning',504,'2026-11-14 07:17:44.587'),('36295037-e861-43be-868c-34a0c4dde7c2','landing_ai_search_1793860898263','user','You are Google Search AI Overview. Provide a clear, comprehensive, and factual response for: \"today whether basics and tutorials\". Use structured headings, key takeaways, and bullet points. Keep the tone authoritative, modern, and direct.','cancelled','grok-4.20-0309-non-reasoning',0,'2026-11-05 06:41:38.294'),('37f9961d-7406-445b-99a6-57e7218f553a','conv-1793598788934','user','hy','completed','gemma3:4b',0,'2026-11-02 05:55:14.802'),('39955716-677b-42ae-98ce-866e0bc8c6f3','conv_live_test','user','Hello, are you working?','completed','grok-4.20-0309-non-reasoning',0,'2026-11-05 08:41:44.537'),('3a3c2de6-9788-4300-8e17-412c7c5c8836','landing_ai_search_1793859007835','assistant','**How Are You?**\n\n**Key Takeaways**\n- As Google Search AI Overview, I don’t have personal feelings, emotions, or a physical state.\n- I am operating at full capacity, processing information instantly and ready to assist.\n- “How are you?” is interpreted here as a casual greeting rather than a literal query about well-being.\n\n**Current Status (November 5, 2026)**\n- **Operational**: Fully active and optimized.\n- **Performance**: Responding in real time with up-to-date knowledge.\n- **Capabilities**: Delivering structured, factual, and comprehensive answers across any topic.\n- **Mode**: Authoritative, modern, and direct — exactly as requested.\n\n**Response Summary**\nI’m functioning perfectly and ready to help. Whether you need quick facts, deep analysis, or creative exploration, just ask.\n\nWhat would you like to know next?','completed','grok-4.20-0309-non-reasoning',207,'2026-11-05 06:10:12.816'),('3bcb4cb7-14f7-4092-8328-267f95b2ee11','conv-1793612251155','user','hello','completed','grok-4.20-0309-non-reasoning',0,'2026-11-02 09:37:31.625'),('3ca151ad-4520-4ff7-b633-883c37aca5c0','conv-1793706401144','assistant','CRM nErgy (Customer Relationship Management Energy) ek व्यापार संकलन प्रोग्राम है जो व्यवसायियों को अपने कंपनी के कंपनियन्स के बीच और अपने प्रोफाइसर के बीच एक संकलन बनाने के लिए मदद मिलती है। यह अपने प्रोफाइसर, अपने परबियन के और अपने पैसाने के बीच की संबंधितता को बढ़ाने में मदद करता है।\n\nCRM nErgy के मुख्य फीचर हैं:\n\n1. प्रोफाइसर के लिए एक चार्टर: यह विश्लेषण के रूप में प्रोफाइसर के विकास के लिए संकलन करने में मदद करता है।\n\n2. प्रोफाइसर बॉक्स: व्यापारियों और अपने प्रोफाइसर के बीच की संबंधितता को बढ़ाने के लिए यह एक संकलन पैकेज है। \n\n3. लेड की कार्यसूची: यह लेडों की पैराग्राफ वांछनी, स्थापना दिन, और स्थापना अवधि','completed','qwen2.5:3b',0,'2026-11-03 11:51:08.673'),('3e13748f-6ac0-41b3-be07-58bb170fd7ca','conv_1794638026966','assistant','**Here’s a practical 4-step go-to-market plan** for an AI productivity tool built specifically for creators (YouTubers, writers, podcasters, designers, social media creators, etc.):\n\n### Step 1: Integrate Your Data Sources & Deeply Understand Creator Pain Points\nBefore anything else, connect your tool to the actual workflows creators already use (Notion, Google Docs, CapCut, Adobe Suite, Descript, Riverside, Midjourney, ChatGPT, etc.).  \nMap the highest-friction moments in a creator’s content pipeline — idea generation, scripting, editing, repurposing, thumbnail creation, SEO, analytics, and audience engagement.\n\n**Action items:**\n- Interview 30–50 creators across different platforms and follower sizes.\n- Analyze usage data from beta users or early integrations.\n- Remove the word “AI” from your value propositions and test whether the benefit still resonates (e.g., “Cut your repurposing time from 6 hours to 45 minutes” instead of “AI-powered repurposing”).\n\n**Source**: [Go-to-Market Plan for an AI Startup: 7 Steps | LaunchPad](https://launchpadagency.com/blog/go-to-market-plan-for-ai-startups)\n\n### Step 2: Define Your Target Customer (Focus on Highest Win Rate & Fastest Sales Cycle)\nNarrow your ICP sharply. The fastest path to traction for creator tools is usually **mid-tier creators** (10k–150k followers) who:\n- Already make money from content (not hobbyists)\n- Feel overwhelmed by the volume of content they need to produce\n- Are willing to pay $29–$99/month for time savings\n\nAvoid starting with massive influencers (they have teams) or brand-new creators (they have no budget).\n\n**Action items:**\n- Create 2–3 tight personas (e.g., “YouTube educator making $8k+/mo” or “Newsletter writer with 25k subscribers”).\n- Identify where these creators already hang out and what communities they trust.\n\n**Source**: [Go-to-Market Plan for an AI Startup: 7 Steps | LaunchPad](https://launchpadagency.com/blog/go-to-market-plan-for-ai-startups)\n\n### Step 3: Launch Multichannel Campaign Experiments\nTest multiple channels and creative angles simultaneously for 4–6 weeks. Top-performing channels for creator tools usually include:\n- YouTube & TikTok ads (show before/after transformations)\n- Creator-focused communities (Reddit, Discord, Circle, Skool)\n- Influencer & creator affiliate partnerships\n- Content marketing (in-depth “how we 10x’d our output” case studies)\n- Email sequences targeting creators who downloaded related lead magnets (Notion templates, content calendars, etc.)\n\nRun experiments on messaging such as:\n- “Reclaim 15 hours per month”\n- “Never run out of content ideas again”\n- “Turn one long video into 27 pieces of content in <1 hour”\n\nMeasure which channel + creative combination gives the best cost-per-qualified-signup.\n\n**Source**: [What is a go-to-market (GTM) strategy? How to build one in 11 steps](https://www.zendesk.com/blog/sales/sales-and-marketing/go-to-market-strategy)\n\n### Step 4: Set Pricing, Packaging & Positioning\nBased on your target customer and validated messaging, design simple, creator-friendly pricing:\n- **Starter**: $29/mo – Limited exports, core features\n- **Pro** (most popular): $59–79/mo – Unlimited repurposing, priority processing, analytics\n- **Teams/Creator Business**: $149+/mo – Collaboration, brand kits, white-labeled assets\n\nOffer an annual plan with 2 months free. Consider a usage-based “credits” system if your tool is compute-heavy. Position the tool as **“the AI co-founder for independent creators”** rather than just another automation tool.\n\n**Action items:**\n- Validate pricing with your target creators before finalizing.\n- Build a clear feature matrix that maps directly to the pains identified in Step 1.\n- Create a compelling onboarding flow that delivers the first “wow” moment within the first 10 minutes.\n\nThis 4-step approach (Data Integration → Sharp ICP → Multichannel Experiments → Pricing & Positioning) is battle-tested for AI tools aimed at creators and helps you move from launch to repeatable traction faster.\n\nWould you like me to expand any of these steps with specific examples, messaging templates, or channel recommendations tailored to your exact tool?','completed','grok-4.20-0309-non-reasoning',1041,'2026-11-14 06:34:03.246'),('43370151-529d-4f35-a3c4-012574c582d0','conv-1793598788934','assistant','Understood. Is there anything specific you’d like to explore or discuss regarding Panna, or perhaps a different topic entirely?','completed','gemma3:4b',0,'2026-11-02 06:36:10.822'),('46121186-1a8f-4ba8-a827-e0cac662de9b','conv_1794638051397','assistant','**Main best practices for organizing shared design tokens in a React + TypeScript project:**\n\n1. **Centralized management in Figma**  \n   Keep design tokens as the single source of truth in Figma. Export them as JSON files to a GitHub repository. This ensures consistency between design and code.\n\n2. **Automated processing with Style Dictionary**  \n   Use Style Dictionary (or similar token transformer) to automatically convert the exported JSON tokens into platform-specific formats (CSS variables, TypeScript constants, etc.). This pipeline should run in CI/CD so tokens stay in sync.\n\n3. **Structured token hierarchy**  \n   Organize tokens into three clear layers:\n   - **Primitive tokens**: Raw values (colors, spacings, font sizes, radii, etc.)\n   - **Semantic tokens**: Meaningful aliases (e.g., `background-primary`, `text-on-surface`, `border-subtle`)\n   - **Component tokens**: Specific values used by individual components (often derived from semantic tokens)\n\n   This layered approach creates a shared language between designers and developers.\n\n4. **Do not access tokens directly in application code**  \n   Application-level code should **never** import or use design tokens directly. All styling must flow through a **primitive component layer** (your design system’s foundational UI components). This enforces consistency and makes global updates safe.\n\n5. **Distribute components individually with a dependency graph**  \n   Build your design system as individually versioned packages (e.g., `@yourds/button`, `@yourds/card`). These components are connected through a dependency graph, allowing independent updates while still sharing the same design tokens.\n\n6. **Strong TypeScript support**  \n   Generate TypeScript types from your tokens so developers get autocomplete and type safety when using semantic or component tokens inside the primitive components.\n\n**Recommended flow summary**:\nFigma → JSON export → GitHub → Style Dictionary pipeline → TypeScript + CSS outputs → Primitive components → Higher-level components & apps.\n\n**Sources**:  \n- [7 Design System Best Practices for UI](https://uxpilot.ai/blogs/design-system-best-practices)  \n- [Design Tokens in Your React Design System — The Right Way](https://javascript.plainenglish.io/design-tokens-in-a-react-component-design-system-the-right-way-f55d392fb540)\n\nThese practices help maintain scalability, consistency, and developer experience in larger React + TypeScript codebases.','completed','grok-4.20-0309-non-reasoning',615,'2026-11-14 06:34:22.597'),('4691ed8a-8f57-4849-b0e7-19c58da93e06','auto-conv-1793255849224','user','sz','completed','qwen3:1.7b',0,'2026-10-29 09:43:47.414'),('49135d3e-1a28-4b9c-bf7d-d07a034c524b','landing_ai_search_1793859972481','user','You are Google Search AI Overview. Provide a clear, comprehensive, and factual response for: \"hy\". Use structured headings, key takeaways, and bullet points. Keep the tone authoritative, modern, and direct.','cancelled','grok-4.20-0309-non-reasoning',0,'2026-11-05 06:26:12.501'),('4b027f87-8599-4f54-8d80-3c63d72f4141','conv_1795081045355','assistant','**Here\'s detailed information about Lions:**\n\n### Scientific Classification\n- **Scientific Name**: *Panthera leo*\n- **Common Name**: Lion\n\n### Key Facts\n- **Type**: Mammals\n- **Diet**: Carnivore (they primarily hunt large animals like zebras, wildebeest, and buffalo)\n- **Group Name**: Pride\n- **Life Span**: 10–14 years in the wild (up to 20+ years in captivity)\n- **Size**: Head and body length is usually 4.5 to 6.5 feet (1.4 to 2 meters). Their tail adds another 3 feet (1 meter).\n\n### Physical Characteristics\n- **Weight**:\n  - Males: 330–550 pounds (150–250 kg)\n  - Females: 265–395 pounds (120–180 kg)\n- Males are famous for their large, thick manes, which can be light or dark in color. The mane makes them look bigger and helps protect their neck during fights.\n- They are the second-largest big cat in the world (after the tiger).\n\n### Social Behavior\nLions are the **most social** of all big cats. They live in groups called **prides**, which usually consist of:\n- 3 to 40 lions\n- Mostly related females (lionesses), their cubs, and 1–3 adult males\n\nLionesses do most of the hunting, while males protect the pride’s territory. Males often leave their birth pride when they are 2–4 years old to find and take over another pride.\n\n### Habitat\n- Primarily found in **African savannas and grasslands**.\n- A small population also exists in the Gir Forest of India (Asiatic lions).\n\n### Special Abilities\n- Their roar can be heard from up to **5 miles** (8 km) away.\n- They sleep or rest for up to 20 hours per day.\n- Excellent night vision — they hunt mostly at dusk and dawn.\n\n### Conservation Status\nLions are classified as **Vulnerable** globally, with some populations considered **Critically Endangered**. There are roughly **23,000 lions** left in the wild. Their biggest threats are habitat loss, human-wildlife conflict, and poaching.\n\nWould you like me to go deeper into any specific topic (like hunting behavior, cub development, differences between African and Asiatic lions, etc.)?\n\n**Sources**:  \n[Lion | National Geographic Kids](https://kids.nationalgeographic.com/animals/mammals/facts/lion)  \n[Lion | Smithsonian\'s National Zoo and Conservation Biology Institute](https://www.nationalzoo.si.edu/animals/lion)','completed','grok-4.20-0309-non-reasoning',558,'2026-11-19 09:37:50.909'),('4c2c3a80-b935-4948-a110-68d6f62dc7e4','conv-1793358256913','user','hye','completed','gemma3:4b',0,'2026-10-30 11:04:17.019'),('52383fe7-e75d-40cd-995c-58b6e64523bb','conv-1793358949386','assistant','Ahaan, bore horah hai? Seriously! Don\'t worry, I\'ve got you. \n\nFor a quick and easy mobile game you can download and play, I’d definitely recommend **Asphalt 9: Legends**. \n\nHere\'s why it\'s a good choice:\n\n*   **Awesome Graphics:** It’s known for its stunning graphics and realistic car physics.\n*   **Easy to Play:** It’s pretty straightforward - just drive!\n*   **Lots of Cars:** You get a huge selection of supercars to unlock and race with.\n*   **Free to Play:** You can download and play a ton of content without spending any money.\n\nYou can find it on both the App Store (iOS) and Google Play Store (Android). \n\nLet me know if you want to know more about it, or if you\'d like some other suggestions! 😊','completed','gemma3:4b',0,'2026-10-30 11:21:04.856'),('530e09f4-2d28-4e9d-80a6-0e3396d54efa','conv-1793601788898','user','d','completed','gemma3:4b',0,'2026-11-02 06:52:32.633'),('53108b8d-2948-4f5b-bab9-a7429946c4cc','conv-1793612670353','assistant','**React** is a **JavaScript library** for building user interfaces, primarily for web applications. It was created by **Facebook (Meta)** in 2013 and is now one of the most popular frontend technologies in the world.\n\n### Simple Definition:\nReact is a library that helps you build **fast, interactive, and reusable** user interfaces using **components**.\n\n### Core Concepts\n\n| Concept              | What it is                                      | Why it matters |\n|----------------------|--------------------------------------------------|--------------|\n| **Components**       | Reusable building blocks (like buttons, cards, forms) | Everything in React is a component |\n| **JSX**              | HTML-like syntax inside JavaScript              | Makes writing UI very intuitive |\n| **Virtual DOM**      | React\'s in-memory representation of the real DOM | Makes updates extremely fast |\n| **State**            | Data that changes over time (e.g. counter, form input) | Makes UI interactive |\n| **Props**            | Data passed from parent to child component      | Enables component reusability |\n\n### Key Features\n\n- **Declarative**: You describe *what* the UI should look like, React handles *how* to update it.\n- **Component-based**: Build once, reuse everywhere.\n- **One-way data flow**: Makes debugging easier.\n- **Huge ecosystem**: Has thousands of libraries (React Router, Redux, Tailwind, Next.js, etc.).\n- **React Native**: You can use the same knowledge to build mobile apps for iOS and Android.\n\n### Modern React (2026 perspective)\n\nToday, most people use:\n- **React 18+** (with Concurrent Features)\n- **React Server Components (RSC)** — especially with Next.js 13+\n- **Hooks** (useState, useEffect, useTransition, use etc.)\n- **Next.js** as the most popular full-stack framework on top of React\n\n### Example - Simple React Component\n\n```jsx\nfunction Counter() {\n  const [count, setCount] = useState(0);\n\n  return (\n    <div>\n      <h2>Count: {count}</h2>\n      <button onClick={() => setCount(count + 1)}>\n        Increment\n      </button>\n    </div>\n  );\n}\n```\n\n---\n\n**Would you like me to explain:**\n\n1. **React from scratch** (beginner-friendly path)\n2. **Modern React** (Hooks, Server Components, Next.js)\n3. **How React actually works** under the hood?\n4. Comparison with other frameworks (Vue, Svelte, Angular)?\n\nJust tell me your current level and what you want to focus on.','completed','grok-4.20-0309-non-reasoning',600,'2026-11-02 09:44:36.552'),('56ebfb51-bca9-4b89-9f6c-485a8f0c9c4e','conv-1793598788934','user','yh','completed','gemma3:4b',0,'2026-11-02 06:33:16.131'),('5795edbe-83c3-4fa8-a369-f503f1ee35ef','conv-1793358367421','user','me bhut bore horha hu mujhe koi online game suggest kro jisko mobile me download krke khel pau sirf  1 game ka naam btao car driving game','completed','gemma3:4b',0,'2026-10-30 11:07:49.992'),('57e45f5c-b069-4719-81bd-430c6e118f57','conv-1793602433593','user','f','completed','gemma3:4b',0,'2026-11-02 06:53:53.622'),('58b9ccfa-e152-4e7a-ae36-9975bd21da3e','conv_1794638065893','assistant','**Retrieval-Augmented Generation (RAG) vs. Model Fine-Tuning**\n\nRAG and fine-tuning are two fundamentally different approaches to improving or customizing large language models (LLMs). They solve different problems and are often used together in real-world systems.\n\n### Core Difference\n\n- **RAG (Retrieval-Augmented Generation)**:  \n  Keeps the model’s weights **unchanged**. At query time, it dynamically retrieves relevant text from an external knowledge base (vector database, document store, etc.) and injects that information into the model’s prompt. The model then generates an answer based on the retrieved documents.  \n  → Best for **injecting new or up-to-date knowledge** the model was never trained on.\n\n- **Fine-Tuning**:  \n  Actually **re-trains** the model’s weights on a curated dataset. This permanently changes the model’s behavior, style, reasoning patterns, or domain expertise.  \n  → Best for **changing how the model thinks or responds** (tone, format, reasoning style, specialized skills).\n\n### Practical Example (Legal Document Analysis System)\n\nImagine you are building an AI assistant for corporate lawyers that must:\n1. Understand complex legal language and reasoning.\n2. Always reference the **most current** laws and regulations (which change frequently).\n\n**Solution using both techniques**:\n\n- **Fine-Tuning**: You fine-tune the base model on a large dataset of legal contracts, court opinions, and regulatory filings. This teaches the model legal reasoning patterns, typical phrasing, citation style, and how to analyze risk clauses. The model now “thinks like a lawyer.”\n\n- **RAG**: You maintain a continuously updated vector database containing the latest statutes, regulatory updates, case law, and company-specific policies. When a lawyer asks a question, the system retrieves the most relevant and recent documents (e.g., a new SEC regulation from last week) and adds them to the prompt. The fine-tuned model then reasons over this fresh information.\n\nThis combination is very common in 2026 enterprise deployments.\n\n### When to Choose Which (2026 Decision Framework)\n\n**Use RAG first when**:\n- You need the model to access constantly changing or proprietary information\n- You want to cite sources accurately\n- You need to reduce hallucinations on factual knowledge\n- You want to avoid the high cost and complexity of frequent fine-tuning\n\n**Use Fine-Tuning when**:\n- You need consistent changes in behavior, tone, or output format\n- The model must learn specialized reasoning patterns (legal, medical, code generation, etc.)\n- You want the capability to work without external retrieval (offline or low-latency use cases)\n- You need the model to internalize complex skills or company-specific style\n\n**Modern best practice (2026)**: Most sophisticated systems use **both**. Fine-tune for behavior and domain expertise, then layer RAG on top for fresh, controllable knowledge.\n\n**Sources**:  \n[RAG vs Fine-Tuning in 2026: A Decision Framework for LLM Teams](https://winder.ai/rag-vs-fine-tuning-2026-decision-framework)  \n[RAG vs Fine Tuning: Enterprise Decisions for AI Models and AI Systems | Databricks Blog](https://www.databricks.com/blog/rag-vs-fine-tuning)\n\nWould you like a deeper comparison on costs, latency, maintenance, or specific implementation patterns for either technique?','completed','grok-4.20-0309-non-reasoning',832,'2026-11-14 06:34:39.871'),('59b3fe73-f9a9-4230-b040-19fed200da76','conv-1793601788898','user','chhhartarpur mp 16 ke bare me btao','completed','gemma3:4b',0,'2026-11-02 06:43:08.914'),('5b8ed547-59dd-49ea-b4d9-5122ed58ba5f','conv-1793602433593','assistant','Okay! How can I help you with that? 😊','completed','gemma3:4b',0,'2026-11-02 06:55:03.162'),('5fac8ab8-4d90-4438-8283-157b3fc85ea6','conv-1793601788898','assistant','Understood. Let me know how I can assist you further!','completed','gemma3:4b',0,'2026-11-02 06:49:22.556'),('613115bc-b0ac-4ec8-9047-3ee85ede45dd','auto-conv-1793255797463','user','Explain quantum computing in detail','completed','kiaan-ultra',0,'2026-10-29 06:36:37.000'),('614c7fc7-d622-4270-b2d4-839e4068a47f','auto-conv-1793255849224','assistant','Error: Ollama generation failed: unable to connect to Ollama at http://127.0.0.1:11434. Verify that Ollama is running and has the \'qwen3:1.7b\' model installed (\'ollama pull qwen3:1.7b\').','failed','qwen3:1.7b',0,'2026-10-29 09:43:47.545'),('619cd33e-a7d8-4367-84d9-b5ef29f40c70','conv-1793706401144','user','CRM nErgy kya hai aur iske main features kya hain?','completed','grok-4.20-0309-non-reasoning',0,'2026-11-03 11:46:58.221'),('61c094ae-7cb9-497c-9bb5-9a685dec669a','conv-1793706401144','assistant','**✅ CRM nErgy - Leads Report**\n\n**Aapka sawal:** \"Lead Directory ki report batao, kitni leads hain?\"\n\n**Jawab:**\n\nMain aapko **live data** nahi dikha sakta kyunki yeh AI Assistant hai. Live leads ki count dekhne ke liye aapko CRM nErgy mein login karke dashboard ya leads page kholna padega.\n\n### ✅ **Leads Report Kaise Dekhen (Step by Step):**\n\n1. CRM nErgy mein login kariye\n2. Left sidebar mein **\"Leads\"** pe click kariye  \n   (Direct link: `/crm/leads`)\n3. Upar right side mein aapko **Total Leads** count dikhega.\n\n**Wahan aap yeh reports dekh sakte hain:**\n\n- **Total Leads** → Kitni total leads hain\n- **New Leads** → Status = NEW\n- **Contacted Leads**\n- **Qualified Leads**\n- **Proposal Sent**\n- **Won Leads**\n- **Lost Leads**\n- **AI Score** ke hisaab se high scoring leads\n\n---\n\n### **Quick Summary (Typical Report jaise):**\n\nAgar aap mujhe yeh details bata dein toh main aapko better report style mein bata sakta hoon:\n\n- Aapka **Tenant Name** kya hai?\n- Aap **Sales Manager** ho ya **Business Owner**?\n- Kis time period ki report chahiye? (Today, This Week, This Month, All Time)\n\n**Sabse simple tarika:**\n\nAbhi **Leads Directory** kholiye (`/crm/leads`) aur wahan top pe jo numbers dikhte hain, unki screenshot leke yahan paste kar do. Main usko properly format karke aapko clear report bana ke dunga.\n\n---\n\n**Abhi batao:**\nKya aap **Leads Directory** page khol chuke ho? Ya mujhe exact report generate karne ke liye kuch details chahiye?','completed','grok-4.20-0309-non-reasoning',363,'2026-11-03 12:04:04.280'),('61d1744f-18c0-4e5c-9848-7c17e10cb5d9','landing_ai_search_1794640623250','user','You are Zunme AI Overview engine. The user is asking for images and media for \"i want MS Dhoni images in ipl\". Provide a concise overview of the subject (i want MS Dhoni  in ipl), highlight notable visual/career milestones, and refer them to the verified images and galleries displayed below. Keep the answer structured and engaging.','completed','grok-4.20-0309-non-reasoning',0,'2026-11-14 07:17:04.259'),('62460c50-4fa5-4cc6-a4f6-4be09f25601e','conv_1795081045355','user','gitve info for lion','completed','grok-4.20-0309-non-reasoning',0,'2026-11-19 09:37:43.300'),('637f57af-b4ee-42aa-9f9b-ee42cfb37bb1','conv-1793272593712','assistant','Error: Ollama generation failed: unable to connect to Ollama at http://127.0.0.1:11434. Verify that Ollama is running and has the \'qwen3:1.7b\' model installed (\'ollama pull qwen3:1.7b\').','failed','qwen3:1.7b',0,'2026-10-29 11:16:33.912'),('653e4bd8-f8f0-49d4-aebf-da34b415594f','landing_ai_search_1794640669379','assistant','Generation was stopped by user.','cancelled','grok-4.20-0309-non-reasoning',0,'2026-11-14 07:17:58.640'),('66435c9d-0f01-46ca-a95d-6ce3c02741d2','conv-1793598788934','user','panwari mahoba uttar pradesh ke bare me btao panwari ke bare me btao','completed','gemma3:4b',0,'2026-11-02 06:28:46.414'),('66821640-65e1-4917-93d8-83adbbd97f00','landing_ai_search_1794640623250','assistant','**MS Dhoni in IPL – Visual Overview**\n\nMahendra Singh Dhoni, the legendary former Indian captain and one of the most iconic figures in IPL history, continues to be a massive draw for fans. Known for his calm leadership, finishing prowess, and trademark helicopter shot, Dhoni has been the face of **Chennai Super Kings (CSK)** since the league began in 2008. Even in 2026, his presence in the IPL remains iconic.\n\n### Notable Visual & Career Milestones\n- **Yellow Jersey Icon**: Dhoni’s image in the bright yellow CSK kit is one of the most recognizable visuals in cricket.\n- **Helicopter Shot**: Countless photos and videos capture his signature shot that has won multiple matches.\n- **Wicket-Keeping & Captaincy**: Images of him whipping off the bails or making calm tactical decisions are fan favorites.\n- **IPL Trophies**: Dhoni has led CSK to multiple IPL titles (2010, 2011, 2018, 2021, and more), with victory celebrations in yellow forming some of the most emotional IPL images.\n- **2026 Portrait**: His official IPL 2026 portrait shows a focused, mature Dhoni still representing CSK.\n\nFor the latest and verified **MS Dhoni images in IPL**, check these official sources:\n\n- **Official IPL 2026 Portrait**: View Dhoni’s official portrait for IPL 2026 along with multiple related images in this post:  \n  [MS Dhoni Fans Official – Dhoni’s Official Portrait for IPL 2026](https://www.facebook.com/MSDhoniFansOfficial/posts/dhonis-official-portrait-for-the-ipl-2026/1507818900705641)\n\n- **Curated Gallery (2026)**: 21 high-quality pins including MS Dhoni wallpapers, action shots, and cricket videos:  \n  [MS Dhoni Photos Ideas (Pinterest)](https://in.pinterest.com/ganeshudugade26/ms-dhoni-photos)\n\nThese galleries showcase everything from match-day action to stylish portraits. Dhoni’s aura in the IPL remains unmatched — whether it’s the roar at Chepauk or his cool presence behind the stumps.\n\nWould you like me to describe specific types of images (action shots, celebrations, portraits, etc.) or help you find videos?','completed','grok-4.20-0309-non-reasoning',507,'2026-11-14 07:17:14.872'),('6925ca6a-97c7-450f-b703-ece2146608db','conv-1793602419988','assistant','Okay! How can I help you with that? 😊','completed','gemma3:4b',0,'2026-11-02 06:54:17.766'),('6950c830-7b3b-48eb-91c7-96d7204ab372','landing_ai_search_1794640666595','user','You are Zunme AI Overview engine. The user is asking for images and media for \"i want MS Dhoni  in ipl HD HD Wallpaper\". Provide a concise overview of the subject (i want MS Dhoni  in ipl HD HD), highlight notable visual/career milestones, and refer them to the verified images and galleries displayed below. Keep the answer structured and engaging.','completed','grok-4.20-0309-non-reasoning',0,'2026-11-14 07:17:47.323'),('6bba7b1c-6b2c-488d-819f-de50e767be88','conv-1793706401144','user','CRM nErgy kya hai aur iske main features kya hain?','completed','gemma3:4b',0,'2026-11-03 11:46:41.505'),('6eae36fe-be7a-4512-9587-258560f89e69','conv-1793602419988','user','g','completed','gemma3:4b',0,'2026-11-02 06:53:48.578'),('720d8fb2-1200-442a-b7f3-80610b2254b5','landing_ai_search_1793858998873','assistant','**How**\n\n\"How\" is one of the five fundamental W-questions (who, what, when, where, why, how) and serves as the core inquiry into **methods, processes, mechanisms, and execution**.\n\n### Key Takeaways\n- **\"How\"** asks for the **process** — the step-by-step path from start to finish.\n- It focuses on actionable knowledge rather than mere facts.\n- Mastering \"how\" separates theory from real-world results.\n- In 2026, effective answers to \"how\" questions emphasize speed, clarity, efficiency, and measurable outcomes.\n\n### Core Types of \"How\" Questions\n- **How to** — Practical instructions (e.g., \"How to improve SEO in 2026\")\n- **How does** — Mechanisms and systems (e.g., \"How does Google\'s algorithm work?\")\n- **How much / How many** — Quantification\n- **How come** — Causal explanation (informal \"why\")\n- **How long / How far** — Time, distance, or scale\n\n### How to Answer \"How\" Questions Effectively (2026 Standards)\n1. **Start with the end goal** — Clearly state what successful execution looks like.\n2. **Break into sequential steps** — Use numbered lists with precise actions.\n3. **Include current best practices** — Reference up-to-date methods, tools, and algorithms.\n4. **Add efficiency shortcuts** — Highlight time-saving techniques and automation.\n5. **Provide measurable benchmarks** — Include KPIs, timelines, or success metrics.\n6. **Address common pitfalls** — Warn about frequent mistakes and how to avoid them.\n7. **Link to verification** — Show how to measure results or test outcomes.\n\n### Modern Framework for \"How\" (Applied to SEO Example)\n**How to Improve SEO in 2026**\n\n- **Focus on high-quality backlinks** with related keyword phrases to strengthen topical authority and improve ranking potential.\n- Ensure webpage content closely matches user search intent by using relevant keywords naturally without keyword stuffing.\n- Optimize images and technical elements to improve page speed and overall user experience.\n- Align content strategy with true search intent rather than just keywords.\n- Maintain accurate and complete Google Business Profile data for local visibility.\n- Use descriptive, user-friendly anchor text for both internal and external links.\n- Continuously monitor competitors’ performance and adjust tactics accordingly.\n\n**Sources**:  \n[How to Do Keyword Research in 2026: Ultimate Guide](https://shortlist.io/blog/how-to-do-seo-keyword-research-in-2026)  \n[How to Get to the Top of Google’s Search Results in 2026](https://www.innsight.com/blog/google-search-ranking-guide)\n\n**Pro Tip**: The best answers to \"how\" in 2026 are **executable, up-to-date, and outcome-oriented** — not just theoretical.\n\nNeed a specific \"how to\" broken down? Ask directly.','completed','grok-4.20-0309-non-reasoning',674,'2026-11-05 06:10:06.880'),('7491aa15-87eb-4d80-933f-99befded7de3','landing_ai_search_1794640667611','user','You are Zunme AI Overview engine. Provide a clear, comprehensive, and factual response for: \"i want MS Dhoni  in ipl HD HD Recent\". Use structured headings, key takeaways, and bullet points. Keep the tone authoritative, modern, and direct.','completed','grok-4.20-0309-non-reasoning',0,'2026-11-14 07:17:48.346'),('788f0c8a-5db5-4b42-917f-3bb16b196492','conv-1793358306503','user','hye','completed','gemma3:4b',0,'2026-10-30 11:05:06.565'),('78b3af3d-02ac-4b4c-8d6c-0c29bcf7a73e','conv-1793598788934','assistant','Okay! “S” – let’s brainstorm. What specifically are you thinking about when you say “s”?','completed','gemma3:4b',0,'2026-11-02 06:42:15.333'),('793db3df-9e0d-43e2-b3b1-0953cfc12c6e','conv-1793272593712','user','sdvfx','completed','kiaan-ultra',0,'2026-10-29 11:24:28.149'),('7d740742-47ba-43b7-9a01-fbfcc0497eab','conv_1794638051397','user','What are the main best practices for organizing shared design tokens in a React + TypeScript project?','completed','grok-4.20-0309-non-reasoning',0,'2026-11-14 06:34:16.080'),('7db7282e-97c6-4761-81ea-716fee13c133','conv-1793598788934','user','f','completed','gemma3:4b',0,'2026-11-02 06:38:46.901'),('84ff174a-c7cd-480d-9a51-1141643575f7','conv-1793268964131','assistant','Error: Ollama generation failed: unable to connect to Ollama at http://127.0.0.1:11434. Verify that Ollama is running and has the \'qwen3:1.7b\' model installed (\'ollama pull qwen3:1.7b\').','failed','qwen3:1.7b',0,'2026-10-29 10:16:04.231'),('88cfe5ef-ad56-4a2d-9fb5-cb03499dc5f7','conv_1795083491592','user','this is happening in verious city','completed','grok-4.20-0309-non-reasoning',0,'2026-11-19 10:18:25.168'),('8aa01ca9-3d01-451b-982b-000e27ae6b87','conv-1793601788898','assistant','Chartarpur, Madhya Pradesh (16) is a small town located in the southern part of the state. It’s primarily an agricultural area and known for its historical significance, particularly the Charampur Fort.','completed','gemma3:4b',0,'2026-11-02 06:47:11.632'),('8c56f650-eb25-4162-b9b3-d9e1a32fa1e3','conv-1793598788934','user','hy','completed','gemma3:4b',0,'2026-11-02 05:53:09.056'),('8eaddb5c-6a26-4654-b6d4-a65de4778c50','landing_ai_search_1793860900841','user','You are Google Search AI Overview. Provide a clear, comprehensive, and factual response for: \"today whether basics and tutorials future trends\". Use structured headings, key takeaways, and bullet points. Keep the tone authoritative, modern, and direct.','cancelled','grok-4.20-0309-non-reasoning',0,'2026-11-05 06:41:40.868'),('8eb61eea-a84a-478e-9fee-e80dd396b7ba','conv-1793598788934','assistant','Okay, let’s talk about Panna, Madhya Pradesh! It’s a district within Uttar Pradesh, not Mahoba. My apologies for the initial confusion. \n\nHere’s some information about Panna:\n\n**Panna, Madhya Pradesh**\n\n*   **Location:** Panna is located in South-Eastern Madhya Pradesh.\n*   **Area:** The district covers an area of 6,079 square kilometers (2,358 sq mi).\n*   **Population (2011 Census):** Approximately 2.63 million.\n*   **Administrative Divisions:** It is divided into 3 Revenue Divisions, 7 Development Blocks, and 1099 inhabited villages.\n\n**Key Features & Attractions:**\n\n*   **Panna Reserve Forest:** This is the most significant feature of Panna. It’s a tiger reserve, part of the Kanha Tiger Corridor, and is known for its diverse wildlife including tigers, leopards, sloth bears, and a variety of deer and bird species.\n*   **Bhoramdeo Temple:** A 11th-century Shiva temple, often called the \"Khajuraho of Bundelkhand,” known for its intricate carvings and unique architecture. It’s a major pilgrimage site.\n*   **Rivers:** The Panna River flows through the district.\n*   **Agriculture:** The primary occupation of the people is agriculture, with crops like rice, wheat, sugarcane, and pulses being grown.\n\n**Economy:**\n\n*   **Agriculture:** The mainstay of the economy.\n*   **Forestry:**  The Panna Reserve Forest plays a significant role in local economies.\n*   **Mining:** There\'s some mining activity in the area.\n\n---\n\n**Resources for Further Research:**\n\n*   **Official Website:** [https://panna.nic.in/](https://panna.nic.in/)\n*   **Wikipedia:** [https://en.wikipedia.org/wiki/Panna_district](https://en.wikipedia.org/wiki/Panna_district)\n\nDo you want me to delve deeper into a particular aspect, such as:\n\n*   The Panna Tiger Reserve?\n*   The Bhoramdeo Temple?\n*   Agricultural practices in Panna?','completed','gemma3:4b',0,'2026-11-02 06:32:28.946'),('8f5bfdcb-b41e-47ef-b5a2-c1db1c603583','landing_ai_search_1793860876827','assistant','**Today’s Weather Overview**  \n**Thursday, November 5, 2026**\n\n### Key Takeaways\n- **Nashville, TN**: Cloudy conditions with a high of **25°C** (77°F) and a low of **16°C** (61°F). Humidity at 56%, no rain expected.\n- **Baton Rouge, LA**: Clear skies dominating the day. Recent temperatures have ranged from **14°C** to **29°C** (57°F–84°F).\n- **Richmond, KY**: Showers likely with a chance of thunderstorms. High near **69°F** (21°C), low around **51°F** (11°C).\n\n### Nashville, TN – Current Conditions\n- **Temperature**: High 25°C / Low 16°C\n- **Conditions**: Cloudy\n- **Humidity**: 56%\n- **Pressure**: 1014.9 hPa\n- **Visibility**: 16.09 km (10 miles)\n- **Precipitation**: None expected\n\n**Source**: [Nashville, TN Weather Conditions | Weather Underground](https://www.wunderground.com/weather/us/tn/nashville)\n\n### Baton Rouge, LA – Recent Trends\n- Mostly clear weather over the past several days.\n- Temperature range: 14°C–29°C.\n- No significant rainfall reported in the immediate forecast window.\n\n**Source**: [Past Weather in Baton Rouge, Louisiana, USA — Yesterday or Further Back](https://www.timeanddate.com/weather/usa/baton-rouge/historic)\n\n### Richmond, KY – Today’s Forecast\n- **Conditions**: Showers and possible thunderstorms.\n- **High**: Near 69°F (≈21°C)\n- **Low**: Around 51°F (≈11°C)\n\nFor hyper-local or real-time updates, check your specific city on a weather app or site, as conditions can shift quickly.\n\n**Stay informed. Weather data current as of November 5, 2026.**','completed','grok-4.20-0309-non-reasoning',373,'2026-11-05 06:41:24.281'),('9033a08e-0f6e-4fe4-89cb-509f0e6381ca','conv-1793441972817','assistant','Okay, let\'s talk about Indore! Here\'s a breakdown of the city:\n\n**Indore: The Heart of Madhya Pradesh**\n\nIndore is the largest city in the state of Madhya Pradesh, India, and a major commercial and cultural hub. Here’s a look at some key aspects:\n\n**1. Location & Geography:**\n\n*   **State:** Madhya Pradesh, India\n*   **Region:** Malwa Plateau\n*   **Climate:** Indore experiences a semi-arid climate with hot summers (April-June) and cool winters (December-February). The monsoon season is typically from July to September.\n\n**2. History & Culture:**\n\n*   **Ancient Roots:** Indore’s history dates back to the Paramara dynasty (8th-11th centuries). It was a significant center of trade and culture.\n*   **Maratha Influence:**  The Marathas played a crucial role in its development during the 18th century.\n*   **British Era:**  It became an important administrative center under British rule.\n*   **Cultural Blend:** Indore boasts a rich cultural heritage reflected in its temples, forts, and festivals.\n\n**3. Key Attractions & Landmarks:**\n\n*   **Khajrana Ganesh Temple:** A very popular Hindu temple dedicated to Lord Ganesha.\n*   **Sarafa Bazaar:** A bustling marketplace known for its spices, dry fruits, and street food. (A must-visit for the foodie!)\n*   **Central Museum:** Houses a diverse collection of artifacts showcasing the region’s history and art.\n*   **Rajgarh Fort:**  A historic fort with architectural significance.\n*   **Mandleshwar Jain Temple:** A significant Jain temple with intricate carvings.\n*   **Ipchera Stone Market:** A unique market where you can find various types of stones.\n*   **Race Course:** A popular green space for recreation.\n\n**4. Economy & Industry:**\n\n*   **Major Industries:** Indore is a significant industrial and commercial center, with industries including pharmaceuticals, automotive components, plastics, and food processing.\n*   **IT Hub:**  It’s also developing as an IT hub.\n*   **Trade & Commerce:** It\'s a major trading center for Madhya Pradesh.\n\n**5. Food – Indore is Famous For!**\n\n*   **Street Food:** Indore is *renowned* for its incredible street food. The city is often called the \"Food Capital of India.\"\n    *   **Chaat:** Pani Puri, Dahi Puri, Bhel Puri are hugely popular.\n    *   **Jalebi:** A sweet, syrupy fried treat.\n    *   **Poha & Jalebi:** A classic breakfast combination.\n    *   **Dal Baati Churma:** A traditional Malwa dish.\n\n\n\n**6. Transportation:**\n\n*   **Airport:** Devi Ahilya Bai Holkar Airport (IDR) - connects Indore to major Indian cities.\n*   **Railway Station:** Indore Junction - a major railway station on the Central Railway.\n*   **Roads:** Well-connected by national highways.\n\n---\n\n**Resources for Further Exploration:**\n\n*   **Official Tourism Website:** [https://www.mpstdc.net/](https://www.mpstdc.net/)\n*   **Wikipedia:** [https://en.wikipedia.org/wiki/Indore](https://en.wikipedia.org/wiki/Indore)\n\nDo you want me to delve deeper into a specific aspect of Indore, such as:\n\n*   Its food scene?\n*   A particular historical site?\n*   Information about visiting Indore?','completed','gemma3:4b',0,'2026-10-31 10:24:37.023'),('9125ee7e-2c7c-4f67-a395-d13168bcde73','auto-conv-1793255849224','assistant','Error: Ollama generation failed: unable to connect to Ollama at http://127.0.0.1:11434. Verify that Ollama is running and has the \'kiaan-ultra\' model installed (\'ollama pull kiaan-ultra\').','failed','kiaan-ultra',0,'2026-10-29 07:03:33.803'),('929f6f63-d767-4dcc-a740-15dcae0ee8e7','landing_ai_search_1794640678287','assistant','**Dog Overview**\n\nDogs (*Canis lupus familiaris*) are humanity’s oldest and most beloved domesticated companions. With over 350 recognized breeds worldwide, they range from tiny Chihuahuas to massive Great Danes, showcasing incredible diversity in size, coat, color, and personality. Dogs are celebrated for their loyalty, playfulness, intelligence, and emotional connection with humans.\n\n### Notable Visual & Cultural Milestones\n- **Iconic Breeds**: Golden Retrievers, Siberian Huskies, French Bulldogs, Border Collies, and Shiba Inus dominate modern photography and social media.\n- **Viral Sensations**: “Doge” (the Shiba Inu meme that inspired Dogecoin), “Maru” the Scottish Fold-like cat wait—no, the legendary cat-like dog moments, and countless “good boy/girl” accounts with millions of followers.\n- **Pop Culture**: From “Lassie” and “Rin Tin Tin” to “Air Bud,” “Beethoven,” and the heart-melting dogs of Instagram and TikTok.\n- **Photography Trends**: Cinematic golden-hour portraits, underwater swimming shots, extreme close-ups of expressive eyes, and adorable “zoomies” freeze-frames.\n\nHere are the **verified high-quality dog image galleries** available for you:\n\n**Curated Dog Image Collections:**\n- Adorable Puppy Portraits\n- Majestic Adult Breed Showcases\n- Funny & Expressive Dog Moments\n- Nature & Adventure Dog Photography\n- Studio & Artistic Dog Portraits\n\nWould you like me to display specific galleries (e.g., Golden Retrievers, Husky snow shots, or funny puppy fails)? Just tell me your preference and I’ll pull the best verified images and media for you.\n\n*(Zunme Social Commerce & Rewards image marketplace is currently in staging/development. Its dedicated live autonomous agent is coming soon.)*','completed','grok-4.20-0309-non-reasoning',431,'2026-11-14 07:18:06.339'),('97338ab6-2fad-47bb-924b-b9070165effa','conv-1793601788898','assistant','Understood. Do you need help with a specific task or concept?','completed','gemma3:4b',0,'2026-11-02 06:53:54.951'),('9a2a0d74-3522-485b-9cdb-53f7f0676ae4','landing_ai_search_1793860900841','assistant','Generation was stopped by user.','cancelled','grok-4.20-0309-non-reasoning',0,'2026-11-05 06:41:51.265'),('9ab17179-44b6-4287-8ffa-c35027b9f6b5','landing_ai_search_1794640667611','assistant','**MS Dhoni in IPL 2026 – HD Recent Content Overview**\n\n**Key Takeaways**\n- MS Dhoni is officially participating in **IPL 2026** with Chennai Super Kings (CSK).\n- His official portrait for IPL 2026 has been released and widely circulated.\n- Recent high-quality visuals include official team portraits, match highlights, and HD wallpapers.\n- Dhoni continues to be one of the most visually iconic players in the league.\n\n**Official IPL 2026 Portrait**\n- The official MS Dhoni portrait for IPL 2026 was released in April 2026.\n- It is available in high resolution through official fan channels.\n- Source: [MS Dhoni Fans Official – Dhoni’s Official Portrait for IPL 2026](https://www.facebook.com/MSDhoniFansOfficial/posts/dhonis-official-portrait-for-the-ipl-2026/1507818900705641)\n\n**Recent Match Performance Highlight (Vintage Finisher)**\n- In a 2025 IPL match, Dhoni delivered a match-winning unbeaten knock of **26*(11)**, showcasing his signature finishing ability.\n- The official IPL video of this performance remains one of the most viewed recent clips featuring him in HD quality.\n- Source: [Vintage Finisher: MS Dhoni Turns Back the Clock with Match-Winning 26*(11)](https://www.iplt20.com/videos/s-vintage-finisher-ms-dhoni-turns-back-the-clock-with-match-winning-2611-ljadg8)\n\n**HD Wallpapers & Visual Assets**\n- Multiple high-definition (HD and above) wallpapers of Dhoni in CSK colors are currently trending.\n- These include both recent 2025–2026 season images and stylized portraits.\n- Pinterest remains one of the best sources for clean, recent HD Dhoni IPL images.\n\n**Where to Find Latest HD Content (2026)**\n- Official IPL website (iplt20.com) – Match videos and player portraits\n- MS Dhoni Fans Official Facebook page – Direct high-resolution portrait drops\n- Pinterest – Curated HD & 4K Dhoni CSK wallpapers (most up-to-date collections)\n\nDhoni’s presence in IPL 2026 is confirmed. For the absolute latest HD images and videos, check the sources linked above, as new official assets continue to be released throughout the season.\n\n**Zunme Note**: The dedicated Zunme Social Commerce & Rewards AI agent is currently in development and will be available soon.','completed','grok-4.20-0309-non-reasoning',543,'2026-11-14 07:17:58.872'),('9bd20866-8aa2-43ce-a25e-2e2f3c787cef','conv-1793268964131','user','hello','completed','qwen3:1.7b',0,'2026-10-29 10:16:04.203'),('9cc86d73-60a1-4f40-b1f1-b21c5889c96a','conv-1793602419988','assistant','Okay! How can I help you today?','completed','gemma3:4b',0,'2026-11-02 06:54:39.767'),('a96cabea-bc25-4738-9794-be1d9a00e542','conv-1793598788934','user','bh','completed','gemma3:4b',0,'2026-11-02 06:36:28.739'),('b3dea9f1-c540-40fe-ba6f-631bbf6df218','conv-1793612670353','user','what is react','completed','grok-4.20-0309-non-reasoning',0,'2026-11-02 09:44:30.630'),('b7dbf5de-7c7e-487e-bcaa-e9783ba9e393','landing_ai_search_1793860898263','assistant','Generation was stopped by user.','cancelled','grok-4.20-0309-non-reasoning',0,'2026-11-05 06:41:40.897'),('b8115c3b-b794-43fe-97ad-5b9f2a0dbd04','conv-1793598788934','assistant','Certainly!\n\n**Chhatarpur, Madhya Pradesh (MP-16)**\n\nHere\'s a breakdown of Chhatarpur, Madhya Pradesh:\n\n**Overview:**\n\nChhatarpur is a district in Madhya Pradesh, India, known primarily for its extensive limestone caves – the **Bhander Caves**. It\'s a significant tourist destination and has a growing economy.\n\n**Key Facts:**\n\n*   **District Code:** MP-16\n*   **Location:** Southern Madhya Pradesh, bordering Uttar Pradesh.\n*   **Population (2021 Census):** Approximately 2.7 million\n*   **Area:** 7,067 sq km\n*   **Main Towns:** Chhatarpur, Bhander, Sherpur\n\n**Tourism & Attractions:**\n\n*   **Bhander Caves:** The primary attraction. These are a network of over 1500 caves, some of which have intricate stalactites and stalagmites. They are a significant archaeological and geological site.  The caves are categorized into three main groups:\n    *   **Group I:** The oldest and largest caves.\n    *   **Group II:** Caves with significant geological formations.\n    *   **Group III:** Smaller, more recently formed caves.\n*   **Shri Kashi Vishwanath Temple:** A very important Hindu temple dedicated to Lord Shiva. It\'s located within the Chhatarpur district.\n*   **Other Temples:** Several other temples are scattered throughout the district, reflecting its religious significance.\n\n**Economy:**\n\n*   **Limestone Mining:** Chhatarpur is a major producer of limestone, which is used in cement, steel, and other industries. This is the dominant economic activity.\n*   **Agriculture:**  The district relies heavily on agriculture, with crops like wheat, rice, pulses, and oilseeds being cultivated.\n*   **Tourism:**  Tourism is increasingly important, particularly due to the caves.\n\n\n\n**Do you want me to delve deeper into a specific aspect of Chhatarpur, such as:**\n\n*   The history of the Bhander Caves?\n*   The religious significance of the Kashi Vishwanath Temple?\n*   The economic activities in more detail?\n*   Perhaps you’d like me to provide a map or some images?','completed','gemma3:4b',0,'2026-11-02 06:46:35.533'),('b8fd0003-7c50-4c0e-aa7a-d9ea600811a4','conv-1793601788898','user','gt','completed','gemma3:4b',0,'2026-11-02 06:48:42.730'),('b9a4ae94-4963-4a19-9cbf-7be7ba472773','conv-1793706401144','user','lead directly ki report btao kitni lead ha','completed','grok-4.20-0309-non-reasoning',0,'2026-11-03 12:03:55.811'),('ba83e8bf-da5e-464b-ab8f-68929aec70cd','conv-1793598788934','assistant','Understood. “F” – could you provide more context? What are you trying to achieve with the letter “f”?','completed','gemma3:4b',0,'2026-11-02 06:39:27.710'),('bce355e6-075e-4ed8-8216-db14b3f1b071','conv-1793602515708','assistant','Okay! How can I assist you today?','completed','gemma3:4b',0,'2026-11-02 06:55:47.703'),('bdc9f421-48f0-437e-b2a5-2638836cb503','conv-1793598788934','user','chhatarpur ke bare me btao mujhe mp 16','completed','gemma3:4b',0,'2026-11-02 06:42:46.840'),('c2ceb5c1-be34-4975-850e-98d8a93f5d9a','conv-1793706401144','assistant','**CRM nErgy Kya Hai?**\n\nCRM nErgy AI ek **Unified Enterprise Operating System** hai jo CRM, ERP, HR, AI Agents aur Multi-Channel Communication ko ek hi platform mein integrate karta hai. \n\nIska official slogan hai:  \n**“Make AI Your Bestie — Your Autonomous 24/7 Operating Partner”**\n\nIsme **Zunme AI** (Bestie AI) naam ka powerful autonomous co-pilot built-in hai jo har time aapke saath kaam karta hai — leads qualify karta hai, deals ka risk analyze karta hai, emails draft karta hai, JSON actions banata hai aur actual database changes bhi safely perform kar sakta hai.\n\n---\n\n### **CRM nErgy ke Main Features**\n\nYeh raha iske sabse important modules aur capabilities ka summary:\n\n**1. Core CRM Modules**\n- Lead Management (Lead → Deal Conversion)\n- 8-Stage Sales Pipeline\n- Deals & Opportunities\n- Contacts & Companies\n- Tasks, Activities & Follow-ups\n- Email & SMS Integration\n- WhatsApp Business API support\n\n**2. ERP Capabilities**\n- Project Management (ErpProject)\n- Inventory & Warehouse Management\n- Requisition-to-Payment Workflow\n- Purchase & Sales Orders\n- Invoicing & Billing\n\n**3. HR & Recruitment**\n- Full HRMS\n- ATS (Applicant Tracking System)\n- Employee Onboarding & Payroll\n- Leave & Attendance Management\n\n**4. AI SuperHouse (Sabse Powerful Part)**\n- **Zunme AI (Bestie AI)** — 24×7 Autonomous Operating Partner\n- AI Lead Scoring\n- Deal Risk Analysis\n- Smart Email & Communication Drafting\n- JSON Action Cards (Safe automated actions)\n- Multiple AI Studios (15+ AI tools)\n\n**5. Advanced Features**\n- Multi-Tenant Architecture (Alag-alag businesses ke liye secure)\n- Role-Based Access Control (12 different business personas)\n- Real-time Dashboard & Analytics\n- SLA Management (Support Ticket System)\n- Mobile Responsive + Desktop\n\n**6. Technical Foundation**\n- Built on **Node.js + Express + Prisma + PostgreSQL**\n- Modern, clean aur scalable architecture\n- 48+ REST APIs available\n\n---\n\n**Simple Language mein samjhe toh:**\n\nNormal CRM sirf leads aur deals manage karta hai.  \nLekin **CRM nErgy** ek complete business operating system hai — jisme CRM + ERP + HR + powerful AI sab ek saath kaam karte hain. Aapko alag-alag software use karne ki zarurat nahi padti.\n\n---\n\n**Aap isko kis liye use karna chahte hain?**  \nSales team ke liye, pura business manage karne ke liye, ya HR + Recruitment ke liye? Bataiye, uske hisaab se main aapko exact modules aur kaise shuru karna hai, wo bata deta hoon.','completed','grok-4.20-0309-non-reasoning',605,'2026-11-03 11:47:06.125'),('c6bafd58-71b6-406f-99ca-5eb1aa882fb5','auto-conv-1793255849224','user','cdd','completed','kiaan-ultra',0,'2026-10-29 07:03:33.773'),('c886fa86-43ae-40a6-9b19-e40dc5daf5c9','auto-conv-1793255849224','user','wdsa','completed','kiaan-ultra',0,'2026-10-29 06:50:07.484'),('ca2dc060-3984-4039-a49f-077c61e41af9','landing_ai_search_1793860876827','user','You are Google Search AI Overview. Provide a clear, comprehensive, and factual response for: \"today whether\". Use structured headings, key takeaways, and bullet points. Keep the tone authoritative, modern, and direct.','completed','grok-4.20-0309-non-reasoning',0,'2026-11-05 06:41:16.860'),('cd4ce73f-e1c2-44fc-8c8c-cf60644c39a6','landing_ai_search_1793858998873','user','You are Google Search AI Overview. Provide a clear, comprehensive, and factual response for: \"how\". Use structured headings, key takeaways, and bullet points. Keep the tone authoritative, modern, and direct.','completed','grok-4.20-0309-non-reasoning',0,'2026-11-05 06:09:58.915'),('cda35aca-94ed-432b-9993-bb1c885a90b9','conv-1793358949386','user','me bhut bore horha hu mujhe koi online game suggest kro jisko mobile me download krke khel pau sirf  1 game ka naam btao car driving game','completed','gemma3:4b',0,'2026-10-30 11:15:49.464'),('cf3596ef-f083-4a54-bfb2-0746796b0f5d','landing_ai_search_1794640668500','user','You are Zunme AI Overview engine. Provide a clear, comprehensive, and factual response for: \"i want MS Dhoni  in ipl HD HD Recent Official\". Use structured headings, key takeaways, and bullet points. Keep the tone authoritative, modern, and direct.','completed','grok-4.20-0309-non-reasoning',0,'2026-11-14 07:17:49.210'),('d3152efd-c0e6-4a9e-ae53-cf1bcab1058e','conv-1793602515708','user','A','completed','gemma3:4b',0,'2026-11-02 09:07:53.268'),('d3a3496f-0200-4cea-8ad8-55501be7060d','conv-1793602515708','assistant','Great! Let’s start with what you need. 😊','completed','gemma3:4b',0,'2026-11-02 09:08:26.111'),('d451deee-3d8d-45f5-8289-340f8b6b8637','conv-1793272593712','user','hello','completed','qwen3:1.7b',0,'2026-10-29 11:16:33.821'),('d5eb20e5-b673-4083-b16f-a9a764aa7c44','conv-1793601788898','assistant','Okay! Just confirming you\'re there. Is there anything specific you’d like to discuss or build?','completed','gemma3:4b',0,'2026-11-02 06:53:10.684'),('d5f1d306-592f-45f3-bf2a-bfcf760f9923','auto-conv-1793255849224','user','Explain quantum computing in detail','completed','kiaan-ultra',0,'2026-10-29 06:37:29.000'),('d9645713-372a-4a6b-887b-935c5f07b398','conv-1793601788898','user','d','completed','gemma3:4b',0,'2026-11-02 06:53:19.280'),('dcd0f77e-4950-47bf-92e7-c7f03ee3d656','conv-1793358367421','assistant','','completed','gemma3:4b',178,'2026-10-30 11:19:15.641'),('dd2ec590-4f86-4e8b-be41-1f4f6c8f6690','conv-1793358367421','assistant','Hey there! How\'s your day going so far? 😊 \n\nIs there anything I can help you with today?','completed','gemma3:4b',0,'2026-10-30 11:06:56.589'),('e4243d4a-1212-4d6a-a66e-f55fb88d3e3e','conv-1793602515708','user','s','completed','gemma3:4b',0,'2026-11-02 06:55:15.725'),('e4443a07-3ca6-4462-bf2d-f9837d815d52','landing_ai_search_1794640669379','user','You are Zunme AI Overview engine. Provide a clear, comprehensive, and factual response for: \"i want MS Dhoni  in ipl HD HD Recent Official Portraits\". Use structured headings, key takeaways, and bullet points. Keep the tone authoritative, modern, and direct.','cancelled','grok-4.20-0309-non-reasoning',0,'2026-11-14 07:17:50.132'),('e5c4bf12-7107-4f57-a9e2-384896fe42cc','auto-conv-1793255849224','assistant','Error: Ollama generation failed: unable to connect to Ollama at http://127.0.0.1:11434. Verify that Ollama is running and has the \'kiaan-ultra\' model installed (\'ollama pull kiaan-ultra\').','failed','kiaan-ultra',0,'2026-10-29 06:53:50.142'),('e6e7ad15-52e6-4d53-8425-9c9b6b9a8f1c','conv-1793358256913','assistant','Error: Ollama generation failed: unable to connect to Ollama at http://127.0.0.1:11434. Verify that Ollama is running and has the \'gemma3:4b\' model installed (\'ollama pull gemma3:4b\').','failed','gemma3:4b',0,'2026-10-30 11:04:17.184'),('eab3efe3-4fae-47f1-84a8-eeb11c4ea7f6','conv-1793602433593','user','dsxz','completed','gemma3:4b',0,'2026-11-02 06:54:06.576'),('ed46e890-2301-4b3f-852f-ffea452b6bfb','conv-1793612251155','assistant','Hello! 👋 How\'s it going?','completed','grok-4.20-0309-non-reasoning',7,'2026-11-02 09:37:32.533'),('eed05a2f-1e5a-4438-80bd-20a218bae223','conv-1793598788934','assistant','Hello there! How can I assist you today?','completed','gemma3:4b',0,'2026-11-02 05:53:36.879'),('f0873021-766b-4f4b-9e42-99730c6020e5','landing_ai_search_1793859972481','assistant','Generation was stopped by user.','cancelled','grok-4.20-0309-non-reasoning',0,'2026-11-05 06:26:16.347'),('f5741d8b-caa0-4bc1-a757-cf9a16aa6aa7','conv-1793598788934','assistant','Okay! Just \"bh\"?  Could you elaborate on what you’d like to do with “bh”?  Perhaps you meant a specific command, a request for information, or just wanted to test the connection?','completed','gemma3:4b',0,'2026-11-02 06:37:10.828'),('fabff1d5-27dd-462a-9bac-63bdab5f97be','auto-conv-1793255849224','user','hello','completed','qwen3:1.7b',0,'2026-10-29 09:48:00.256'),('fd5b4606-6694-4cea-ac41-cc3c61ecfaac','conv-1793711391212','assistant','Okay, let\'s craft some high-converting landing page copy for Kiaan! Here’s a draft, focusing on speed, aesthetics, and privacy, designed to grab attention and drive conversions.\n\n---\n\n**(Hero Section - Large, Dynamic Visual - perhaps a sleek animation of code flowing seamlessly)**\n\n**Headline:** **Stop Building. Start Creating. Introducing Kiaan – The AI Developer Workspace That Moves as Fast as You Do.**\n\n**Subheadline:**  Unlock unparalleled speed and intuitive design.  Build, test, and deploy AI applications faster than ever before – all while maintaining complete control over your data.\n\n**(Image: A minimalist, visually appealing screenshot of the Kiaan interface - clean, modern, and inviting)**\n\n**(Short, Punchy Benefit Statements - 3-4 max)**\n\n*   **Lightning-Fast Development:**  Kiaan’s AI-powered assistant anticipates your needs and accelerates every stage of the development process.\n*   **Beautifully Designed:**  Experience a workspace that\'s as elegant as it is powerful.  Intuitive interface, seamless workflows.\n*   **Privacy You Can Trust:**  Your code and data remain yours.  We prioritize security and transparency.\n\n---\n\n**(Section 2 - Focusing on Speed & Features -  Use Icons and Short Descriptions)**\n\n**Headline:** **Speed Without Compromise.**\n\n*   **(Icon: Speedometer)** **AI-Powered Code Completion:**  Get instant, context-aware code suggestions – saving you hours of typing.\n*   **(Icon: Gear/Cog)** **Rapid Prototyping:** Quickly build and test prototypes with our integrated AI tools.\n*   **(Icon: Play Button)** **Automated Testing:**  Streamline your testing process with intelligent automation.\n*   **(Icon: Rocket)** **Seamless Deployment:** Deploy your applications directly from Kiaan with a single click.\n\n\n---\n\n**(Section 3 - Highlighting Aesthetics & User Experience)**\n\n**Headline:** **Designed for Flow. Built for You.**\n\n*   **(Image/GIF: A short, looping animation showcasing the Kiaan interface’s smooth transitions and intuitive design.)**\n*   **Clean & Minimalist:**  Reduce distractions and focus on what matters most: your code.\n*   **Customizable Workspace:**  Tailor Kiaan to your workflow – themes, layouts, and integrations.\n*   **Intuitive Navigation:**  Get up to speed in minutes with our user-friendly design.\n\n\n\n---\n\n**(','completed','gemma3:4b',0,'2026-11-03 13:13:44.796'),('ff04b76f-037c-4cfa-9362-76493b69a818','landing_ai_search_1794640678287','user','You are Zunme AI Overview engine. The user is asking for images and media for \"dog images\". Provide a concise overview of the subject (dog), highlight notable visual/career milestones, and refer them to the verified images and galleries displayed below. Keep the answer structured and engaging.','completed','grok-4.20-0309-non-reasoning',0,'2026-11-14 07:17:59.017');
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notifications` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) DEFAULT NULL,
  `role` varchar(32) DEFAULT 'ALL',
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `category` varchar(64) DEFAULT 'General',
  `priority` enum('high','normal','low') DEFAULT 'normal',
  `icon_type` varchar(32) DEFAULT 'bell',
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_role` (`role`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES ('notif_adm_1',NULL,'ADMIN','Operational User Directory Ready','All 12 user accounts successfully mapped from MySQL with real status management.','Review','high','review',1,'2026-11-05 08:51:52'),('notif_adm_2',NULL,'ADMIN','Software Integration Bridge Verified','CRM nErgy Enterprise and Kiaan ERP Hub active in platform integration suite.','Integrations','normal','integration',1,'2026-11-05 08:24:52'),('notif_adm_3',NULL,'ADMIN','Cluster Latency Monitored','Local Express API response time normalized to <15ms p95 across all endpoints.','Infrastructure','low','telemetry',1,'2026-11-05 07:29:52'),('notif_adm_4',NULL,'ADMIN','New Blueprint in Queue','Prompt pack \"B2B SaaS Cold Outreach Sequence\" submitted and awaiting editorial review.','Review','normal','review',1,'2026-11-05 06:29:52'),('notif_adm_5',NULL,'ADMIN','Support Inquiry Escalated','Support inquiry #4289 escalated to Level 2 technical engineering team.','Support','normal','support',1,'2026-11-05 04:59:52'),('notif_sa_1',NULL,'SUPER_ADMIN','Security RBAC Guard Active','Enterprise role boundary guards and auth middleware successfully enforced across all dashboards.','Security','high','security',1,'2026-11-05 08:54:52'),('notif_sa_2',NULL,'SUPER_ADMIN','Database Metrics Synchronized','MySQL cluster zumni_ai connected with 12 registered accounts and 8 verified integrations.','Telemetry','normal','telemetry',1,'2026-11-05 08:34:52'),('notif_sa_3',NULL,'SUPER_ADMIN','Platform Audit Logs Live','50 real-time administrative audit logs ingested and indexed for compliance review.','Governance','low','audit',1,'2026-11-05 07:59:52'),('notif_usr_1',NULL,'USER','Welcome to Zunme AI Workspace','Your private creative workspace is configured with live search grounding and content drafting.','Workspace','normal','sparkles',1,'2026-11-05 08:44:52'),('notif_usr_2',NULL,'USER','Live Search Grounding Ready','Ground your prompts with 2026 web sources and verified citation summaries.','Features','low','sparkles',1,'2026-11-05 06:59:52');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `platform_settings`
--

DROP TABLE IF EXISTS `platform_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `platform_settings` (
  `id` varchar(64) NOT NULL,
  `setting_key` varchar(128) NOT NULL,
  `setting_value` longtext NOT NULL,
  `category` varchar(64) DEFAULT 'general',
  `updated_by` varchar(64) DEFAULT 'SUPER_ADMIN',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `setting_key` (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `platform_settings`
--

LOCK TABLES `platform_settings` WRITE;
/*!40000 ALTER TABLE `platform_settings` DISABLE KEYS */;
INSERT INTO `platform_settings` VALUES ('set_1','platform_name','Zunme AI Enterprise','general','SUPER_ADMIN','2026-11-05 09:34:23'),('set_2','default_model','gemma3:4b','ai','SUPER_ADMIN','2026-11-05 09:34:23'),('set_3','maintenance_mode','false','safety','SUPER_ADMIN','2026-11-05 09:34:23'),('set_4','chat_hourly_cap','60','rate_limits','SUPER_ADMIN','2026-11-05 09:34:23'),('set_5','search_hourly_cap','30','rate_limits','SUPER_ADMIN','2026-11-05 09:34:23'),('set_6','session_timeout_minutes','120','security','SUPER_ADMIN','2026-11-05 09:34:23'),('set_7','strict_citation_grounding','true','search','SUPER_ADMIN','2026-11-05 09:34:23');
/*!40000 ALTER TABLE `platform_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pricing_plans`
--

DROP TABLE IF EXISTS `pricing_plans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pricing_plans` (
  `id` varchar(64) NOT NULL,
  `name` varchar(128) NOT NULL,
  `price` varchar(32) NOT NULL,
  `billing_period` varchar(64) NOT NULL,
  `description` text NOT NULL,
  `features` longtext NOT NULL,
  `badge` varchar(64) DEFAULT NULL,
  `is_current` tinyint(1) DEFAULT 0,
  `active_subscribers` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pricing_plans`
--

LOCK TABLES `pricing_plans` WRITE;
/*!40000 ALTER TABLE `pricing_plans` DISABLE KEYS */;
INSERT INTO `pricing_plans` VALUES ('plan_enterprise','Business & Agency Suite','$99','per month','Dedicated team workspace, SEO professional suite, brand voice profiles, and content calendar management.','[\"Everything in Pro Plan\", \"Dedicated SEO Workspace & Keyword Tracking\", \"Brand Profile Voice Customization\", \"Integrated Content Calendar\", \"Team seats & role-based permissions\", \"Dedicated account manager\"]','Enterprise Grade',0,42,'2026-11-05 09:34:23','2026-11-05 09:34:23'),('plan_free','Starter Workspace','$0','Forever Free','Essential AI chat, web search with verified sources, and basic content studio tools.','[\"50 AI Chats per month\", \"25 Web Searches with citations\", \"Standard Content Studio templates\", \"100MB Library cloud storage\", \"Community Support\"]',NULL,0,1120,'2026-11-05 09:34:23','2026-11-05 09:34:23'),('plan_pro','Pro Creator & Marketer','$29','per month','For solopreneurs, creators, and professionals needing unlimited research and advanced studio workflows.','[\"Unlimited AI Conversations\", \"Unlimited Real-time Web Searches\", \"All 1,000+ AI Content Builders\", \"AI Warehouse full access\", \"10GB Saved Library & exports\", \"Priority response latency\"]','Verified & Popular',1,384,'2026-11-05 09:34:23','2026-11-05 09:34:23');
/*!40000 ALTER TABLE `pricing_plans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `search_history`
--

DROP TABLE IF EXISTS `search_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `search_history` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `query` varchar(255) NOT NULL,
  `result_count` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_search_history_user` (`user_id`,`created_at`),
  CONSTRAINT `fk_search_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `search_history`
--

LOCK TABLES `search_history` WRITE;
/*!40000 ALTER TABLE `search_history` DISABLE KEYS */;
INSERT INTO `search_history` VALUES ('0346a637-fd16-4dbb-a77c-a201a596cc38','usr_creator','Latest Developments & Breakthroughs in Latest Developments & Breakthroughs in Latest Developments & Breakthroughs in give me MS Dhoni images',2,'2026-11-14 06:58:04'),('07548e2b-5095-4fff-9b2b-8bf812dea11a','usr_3f64fqo_mw1ym9cn','what is weather is today',2,'2026-11-14 06:26:29'),('119d915c-32a8-458f-89cd-b18fc589d373','usr_9ujv50m_mwoktcsw','What is Artificial Intelligence? — What is React.js? — Explain machine learning — What is cloud computing?',2,'2026-11-20 09:11:02'),('13cb872e-3f98-4182-8606-6128925b2f18','usr_1zhtr43_mw35a85w','today whether basics and tutorials future trends',2,'2026-11-05 06:41:49'),('2083367f-7fb1-4135-ab02-2b6078859dac','usr_9ujv50m_mwoktcsw','Today\'s technology news — cleanest city of india',2,'2026-11-20 09:18:32'),('2094779d-0683-4927-867e-1c3eae392620','usr_9ujv50m_mwoktcsw','A farmer has 17 sheep. All but 9 die. How many sheep are left? Explain your answer.',2,'2026-11-20 09:45:00'),('2a0cf45c-622e-4cc0-a509-d3b7b239c73c','usr_xvi8nhk_mwnwp9o0','Latest 2026 AI breakthroughs and web search trends',2,'2026-11-20 06:10:39'),('2fee7104-dbf1-4ce2-bdd7-8dfd17faef9c','usr_creator','Latest 2026 AI breakthroughs and web search trends',5,'2026-11-14 06:51:27'),('3f3553bd-d2da-47aa-b9a8-869839cbd8d1','usr_9ujv50m_mwoktcsw','Today\'s technology news',2,'2026-11-20 09:13:22'),('3fa49280-dcc2-4956-9d1e-4299688c332e','usr_xvi8nhk_mwnwp9o0','give a images of iphone18pro',2,'2026-11-20 07:17:25'),('45f18769-5169-4d90-b90a-125f5d1d00ee','usr_creator','Latest Developments & Breakthroughs in Latest Developments & Breakthroughs in give me MS Dhoni images',2,'2026-11-14 06:58:04'),('47467446-df5d-4f62-b635-2852025c19a8','usr_creator','i want MS Dhoni images in ipl',2,'2026-11-14 07:17:11'),('47a7fdb4-9ec8-495d-8c9d-b2115063144b','usr_1zhtr43_mw35a85w','today whether',2,'2026-11-05 06:41:24'),('47ef47ba-8fa9-423a-9cbf-cf9d975b0939','usr_creator','Creator economy revenue sharing models',2,'2026-11-14 07:01:48'),('49a6a6fd-c7e2-4c90-bbc6-44326c5b448e','usr_9ujv50m_mwoktcsw','Explain how an AI chatbot works internally. Include frontend, backend, API integration, database and LLM architecture.',2,'2026-11-20 09:43:13'),('49d9e1bd-7e0e-406a-9f1c-088135f11a57','usr_9ujv50m_mwoktcsw','Latest AI developments in 2026',2,'2026-11-20 09:12:32'),('570e41cd-8e5e-4fda-97d7-d869d3b4964e','usr_1zhtr43_mw35a85w','today whether basics and tutorials',2,'2026-11-05 06:41:46'),('57927181-b596-4d6f-8671-922cddab7c01','usr_creator','i want MS Dhoni  in ipl HD Wallpaper',2,'2026-11-14 07:17:40'),('5a775243-36c0-4d28-b04c-ff08074be113','usr_9ujv50m_mwoktcsw','what do you do',2,'2026-11-20 08:45:03'),('5ea7f3c2-e7dc-4fdb-8dcc-5bfb8bcc203c','usr_creator','Latest Developments & Breakthroughs in give me MS Dhoni images',2,'2026-11-14 06:58:01'),('611877ec-1910-402c-9390-78f994400a36','usr_9ujv50m_mwoktcsw','cleanest city of india',2,'2026-11-20 09:18:40'),('6acc232b-81dc-48fd-a6fd-7cb772652de8','usr_pf57azp_mwn70xgn','Ai chat',2,'2026-11-19 07:52:39'),('6db991b1-a0db-4628-8db2-5a98b03a64de','usr_xvi8nhk_mwnwp9o0','india',2,'2026-11-20 06:01:45'),('72cb102d-260c-4ddb-8a6a-4240a21a08db','usr_creator','microsoft 365 news',2,'2026-11-14 06:49:35'),('77ac6dde-46bd-4d28-92cb-c185acfd6a7d','usr_9ujv50m_mwoktcsw','What is the current price of Bitcoin?',2,'2026-11-20 09:24:48'),('798dd73c-fee8-4b80-88f2-dd612feb4fa8','usr_creator','give me MS Dhoni images',2,'2026-11-14 06:51:55'),('7e3d6afd-7e62-4e7e-acd7-6cbfd369394a','usr_9ujv50m_mwoktcsw','What is Artificial Intelligence? — What is React.js? — Explain machine learning',2,'2026-11-20 09:08:55'),('7fa98c9f-6404-42d5-8004-320ef3dfd267','usr_9ujv50m_mwoktcsw','What is Artificial Intelligence?',2,'2026-11-20 09:03:41'),('86f9499b-4a78-4a68-909c-6d8cc45a2ab6','usr_xvi8nhk_mwnwp9o0','hello',2,'2026-11-20 06:01:20'),('8c1048c6-7764-4eb0-b764-fa42aa3c9dbf','usr_creator','i want MS Dhoni  in ipl HD HD Recent Official',2,'2026-11-14 07:17:56'),('8c2ffcee-cdfc-4e73-b05d-0147cab9632a','usr_creator','microsoftware',2,'2026-11-14 06:46:58'),('8e1a5ea2-d706-4c73-af0d-d1e31377b1f9','usr_kzb0r72_mwpwviag','Latest 2026 AI breakthroughs and web search trends',2,'2026-11-21 04:33:20'),('96502188-f427-465a-937c-614adab799e0','usr_creator','Latest Developments & Breakthroughs in Latest Developments & Breakthroughs in Latest Developments & Breakthroughs in Latest Developments & Breakthroughs in give me MS Dhoni images vs alternatives',2,'2026-11-14 06:58:20'),('98f8300a-ab87-4992-8659-737106a691a0','frontend_client_test','how are u',2,'2026-11-05 06:39:06'),('9f8f7db8-253d-4511-a2ce-4d71aad7948d','usr_pf57azp_mwn70xgn','2026',2,'2026-11-19 10:02:19'),('a2a08e45-6b3b-4a39-9d9c-caa35683e651','user_default','MS Dhoni',2,'2026-11-14 07:00:13'),('b14c0b51-3d89-414c-aa2a-490a020e0e9f','usr_9ujv50m_mwoktcsw','If I invest ₹50,000 at 12% annual compound interest for 3 years, what will be the final amount? Show calculations.',2,'2026-11-20 09:45:43'),('ba99fb52-dc8f-499e-b648-046520900d19','usr_pf57azp_mwn70xgn','Zunme AI Chat assistant features',2,'2026-11-19 08:36:40'),('c0daf65e-fc64-45f2-a60f-0a9025ba6019','usr_creator','dog images',2,'2026-11-14 07:18:05'),('c38e30ed-6aa6-4095-b143-7b1e461067b2','usr_1zhtr43_mw35a85w','today whether',3,'2026-11-05 06:41:33'),('c425bf31-4b16-4cc9-b48f-60738fa15ac9','usr_creator','Next-generation silicon photonics in computing',2,'2026-11-14 11:38:08'),('c557f879-94c5-4237-a36e-84bad33f097b','usr_9ujv50m_mwoktcsw','What is Artificial Intelligence? — What is React.js? — Explain machine learning — What is cloud computing? — Who is the current Prime Minister of India?',2,'2026-11-20 09:12:02'),('c6f83050-bd88-4c17-bb87-375cb684b2da','usr_creator','micro',2,'2026-11-14 06:46:49'),('c8131167-66be-4b56-9c9d-09896f797591','usr_9ujv50m_mwoktcsw','hii',2,'2026-11-20 07:15:36'),('c98009cc-bb0a-4796-a2d9-260629e15471','usr_creator','i want MS Dhoni  in ipl HD HD Wallpaper',2,'2026-11-14 07:17:54'),('cd1ebaef-d586-49ae-8ad9-f6c634804c6b','usr_creator','i want MS Dhoni  in ipl HD HD Recent',2,'2026-11-14 07:17:56'),('d2ece315-d01d-4a1b-b96f-793045be3b2c','usr_dmpi4nc_mwfzpunk','hey',2,'2026-11-14 06:01:39'),('e02f44e5-01b3-405a-a7c5-91aedc46a2a5','usr_9ujv50m_mwoktcsw','share me the images of iphone 18 pro',2,'2026-11-20 07:16:01'),('e1b337e6-9562-4249-b686-1e6c7244cf23','usr_creator','Next-generation silicon photonics in computing',2,'2026-11-14 07:02:18'),('e2653575-986a-41a4-a5d6-414b5c2b2dc7','usr_creator','Creator economy revenue sharing models',2,'2026-11-14 07:01:54'),('e7dcb687-0077-4d02-b3f3-0b0cc1810a07','usr_xvi8nhk_mwnwp9o0','give a images of iphone18pro — give me a image',2,'2026-11-20 07:17:59'),('eadc7d07-0f71-477c-a2fd-bd9d2d5d138a','usr_xvi8nhk_mwnwp9o0','give a images of iphone18pro — give me a image',2,'2026-11-20 10:58:33'),('eb8a6205-47e1-48bb-a810-38a991e116a1','usr_creator','Latest 2026 AI breakthroughs and web search trends',2,'2026-11-14 06:50:50'),('f387b1af-44b1-4323-b007-7f18a18891a5','usr_creator','microsoftware 365 news',2,'2026-11-14 06:47:20'),('f66449d9-f5ca-42f4-bd26-948d9646bfc8','usr_9ujv50m_mwoktcsw','What is Artificial Intelligence? — What is React.js?',2,'2026-11-20 09:07:19'),('fa165014-6f79-4982-8766-9c2b603bb881','usr_creator','i want MS Dhoni  in ipl HD HD Recent Official Portraits',2,'2026-11-14 07:17:57'),('fbceb73c-0f7c-407c-ac9f-ee9efe31c60e','usr_creator','Latest Developments & Breakthroughs in Latest Developments & Breakthroughs in Latest Developments & Breakthroughs in Latest Developments & Breakthroughs in give me MS Dhoni images',2,'2026-11-14 06:58:06'),('ffb03093-a13a-470c-bcb5-266ae0b2baf5','usr_pf57azp_mwn70xgn','Latest 2026 AI breakthroughs and web search trends',2,'2026-11-19 07:52:47');
/*!40000 ALTER TABLE `search_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seo_keywords`
--

DROP TABLE IF EXISTS `seo_keywords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `seo_keywords` (
  `id` varchar(64) NOT NULL,
  `project_id` varchar(64) DEFAULT NULL,
  `keyword` varchar(255) NOT NULL,
  `search_volume` varchar(64) DEFAULT '10,000/mo',
  `difficulty` varchar(64) DEFAULT 'Moderate',
  `difficulty_score` int(11) DEFAULT 50,
  `cpc` varchar(32) DEFAULT '$3.50',
  `intent` varchar(64) DEFAULT 'Commercial',
  `status` varchar(64) DEFAULT 'Targeted',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_seo_kw` (`keyword`),
  KEY `idx_seo_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seo_keywords`
--

LOCK TABLES `seo_keywords` WRITE;
/*!40000 ALTER TABLE `seo_keywords` DISABLE KEYS */;
INSERT INTO `seo_keywords` VALUES ('kw_1',NULL,'ai productivity workspace for creators','14,800/mo','Moderate',48,'$3.40','Commercial','Targeted','2026-11-05 09:34:23'),('kw_2',NULL,'best real time web search ai tool','22,400/mo','Hard',72,'$5.10','Commercial','In Content','2026-11-05 09:34:23'),('kw_3',NULL,'how to generate high converting newsletter copy','8,200/mo','Easy',28,'$1.85','Informational','Ranking','2026-11-05 09:34:23'),('kw_4',NULL,'ai marketing templates 2026','19,500/mo','Moderate',54,'$4.20','Transactional','Identified','2026-11-05 09:34:23');
/*!40000 ALTER TABLE `seo_keywords` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seo_projects`
--

DROP TABLE IF EXISTS `seo_projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `seo_projects` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `name` varchar(255) NOT NULL,
  `domain` varchar(255) NOT NULL,
  `target_country` varchar(10) DEFAULT 'US',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_seo_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seo_projects`
--

LOCK TABLES `seo_projects` WRITE;
/*!40000 ALTER TABLE `seo_projects` DISABLE KEYS */;
/*!40000 ALTER TABLE `seo_projects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings_audit_logs`
--

DROP TABLE IF EXISTS `settings_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `settings_audit_logs` (
  `id` varchar(64) NOT NULL,
  `actor` varchar(128) NOT NULL,
  `role` varchar(64) NOT NULL,
  `action` varchar(128) NOT NULL,
  `resource` varchar(255) NOT NULL,
  `ip_address` varchar(64) DEFAULT '127.0.0.1',
  `status` varchar(32) DEFAULT 'SUCCESS',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_audit_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings_audit_logs`
--

LOCK TABLES `settings_audit_logs` WRITE;
/*!40000 ALTER TABLE `settings_audit_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `settings_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_accounts`
--

DROP TABLE IF EXISTS `social_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `social_accounts` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `platform` varchar(64) NOT NULL,
  `account_handle` varchar(128) NOT NULL,
  `avatar_url` varchar(500) DEFAULT NULL,
  `status` varchar(32) DEFAULT 'CONNECTED',
  `connected_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_social_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_accounts`
--

LOCK TABLES `social_accounts` WRITE;
/*!40000 ALTER TABLE `social_accounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_posts`
--

DROP TABLE IF EXISTS `social_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `social_posts` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `platform` varchar(64) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `format` varchar(64) DEFAULT 'Thought Leadership',
  `scheduled_date` varchar(64) NOT NULL,
  `status` varchar(32) DEFAULT 'Scheduled',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_social_post_user` (`user_id`),
  KEY `idx_social_post_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_posts`
--

LOCK TABLES `social_posts` WRITE;
/*!40000 ALTER TABLE `social_posts` DISABLE KEYS */;
INSERT INTO `social_posts` VALUES ('post_1','usr_creator','Newsletter','Solid-State Battery 2026 Tech Breakdown','Comprehensive technical overview of automotive solid-state battery commercialization milestones in 2026.','Email Deep-dive','2026-11-10','Scheduled','2026-11-05 09:34:23'),('post_2','usr_creator','LinkedIn','Why Real-Time Search Beats Hallucinating LLMs','Grounding conversational AI with live index search eliminates hallucinations and provides verifiable corporate trust.','Thought Leadership Post','2026-11-12','Draft','2026-11-05 09:34:23'),('post_3','usr_creator','Blog','5 Steps to 10x Your Content Studio Output','Practical workflows for integrating autonomous research with multi-channel template generation.','Long-form Pillar Guide','2026-11-15','Draft','2026-11-05 09:34:23');
/*!40000 ALTER TABLE `social_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `software_conversations`
--

DROP TABLE IF EXISTS `software_conversations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `software_conversations` (
  `id` varchar(64) NOT NULL,
  `software_id` varchar(64) NOT NULL,
  `tenant_id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `title` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_soft_conv_lookup` (`software_id`,`tenant_id`,`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `software_conversations`
--

LOCK TABLES `software_conversations` WRITE;
/*!40000 ALTER TABLE `software_conversations` DISABLE KEYS */;
INSERT INTO `software_conversations` VALUES ('swconv_34d788dbe72f4c3c','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','What is the role of an Administrator in ','2026-11-03 10:47:33','2026-11-03 10:47:33'),('swconv_38152ba9d96841af','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','What is the role of an Administrator in ','2026-11-03 11:23:03','2026-11-03 11:23:04'),('swconv_47418e2799b54467','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','What is the role of an Administrator in ','2026-11-05 10:10:53','2026-11-05 10:10:54'),('swconv_58e337d2017b4d88','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','What is the role of an Administrator in ','2026-11-03 10:43:44','2026-11-03 10:43:45'),('swconv_619c3c22119243a6','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','What is the role of an Administrator in ','2026-11-03 10:30:47','2026-11-03 10:30:48'),('swconv_716efd003a7e43b2','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','What is the role of an Administrator in ','2026-11-05 10:46:14','2026-11-05 10:46:24'),('swconv_8f7a65265cdb470f','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','What is the role of an Administrator in ','2026-11-05 10:42:05','2026-11-05 10:42:07'),('swconv_90dc442054234912','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','What is the role of an Administrator in ','2026-11-05 10:46:09','2026-11-05 10:46:12'),('swconv_a7f32717c6ba4c65','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','What is the role of an Administrator in ','2026-11-03 10:32:12','2026-11-03 10:32:13'),('swconv_aef2dc0ab64549c5','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','What is the role of an Administrator in ','2026-11-03 09:59:20','2026-11-03 09:59:21'),('swconv_c9430cfe95f841c0','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','What is the role of an Administrator in ','2026-11-03 10:27:59','2026-11-03 10:28:03'),('swconv_dd9dfdb8f56a4e5b','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','What is the role of an Administrator in ','2026-11-03 10:23:02','2026-11-03 10:23:04');
/*!40000 ALTER TABLE `software_conversations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `software_integration_audit_logs`
--

DROP TABLE IF EXISTS `software_integration_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `software_integration_audit_logs` (
  `id` varchar(64) NOT NULL,
  `software_id` varchar(64) NOT NULL,
  `tenant_id` varchar(64) DEFAULT 'global',
  `user_id` varchar(64) DEFAULT 'system',
  `event_type` varchar(64) NOT NULL,
  `details` longtext DEFAULT NULL,
  `ip_address` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_int_audit` (`software_id`,`event_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `software_integration_audit_logs`
--

LOCK TABLES `software_integration_audit_logs` WRITE;
/*!40000 ALTER TABLE `software_integration_audit_logs` DISABLE KEYS */;
INSERT INTO `software_integration_audit_logs` VALUES ('00405c0a-6b96-4727-a35e-94ede87c60f0','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 10:32:12'),('0262f9b1-b416-4280-9494-248e6d53ec54','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 10:43:44'),('04d3a97a-d1dc-4988-a09b-9d49972a6024','crm-nergy','TENANT-VICTIM-B','usr_attacker','AUTHENTICATION_FAILED','{\"reason\":\"TENANT_MISMATCH\",\"headerTenantId\":\"TENANT-VICTIM-B\",\"tokenTenantId\":\"TENANT-GENUINE-A\"}','127.0.0.1','2026-11-05 10:10:54'),('0882938b-3ea9-4e83-81c0-8c79eef53913','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 10:30:48'),('0b3db237-ec23-4808-af45-c0cda1113a74','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-05 10:42:07'),('0cc25c46-6082-49dd-a8da-c7215ab62369','fake-unregistered-software-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-05 10:42:07'),('0d0a317c-ad84-47bd-a897-261f05f42e4d','erp-hub','global','system','CONFIG_UPDATE','{\"aiName\":\"ERP Hub Copilot V2\",\"welcomeMessage\":\"Welcome to ERP Hub AI!\",\"allowedRoles\":[\"ADMIN\",\"FINANCE_MANAGER\"]}',NULL,'2026-11-03 05:44:59'),('0e87c84e-49e9-4608-adc8-f7947f8e086f','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-05 10:46:24'),('11f121e0-3dff-44a1-b298-7b594a24a218','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-05 10:46:13'),('12f198b3-63e9-4e91-99da-f14d29320cac','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 05:56:20'),('170a5007-e6ac-40de-81b9-d413ded16343','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 05:44:59'),('188f7387-4e87-431e-9fe9-13453c17c9d9','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 05:34:12'),('18c0a913-69d3-4a2b-b74b-8f32779013fd','fake-unregistered-software-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 10:23:04'),('192f5185-74b7-4a2d-a860-804d68774751','crm-nergy','global','system','INTEGRATION_TEST_RUN','{\"allPassed\":true,\"checksCount\":4}',NULL,'2026-11-05 10:42:03'),('1a27c308-456d-47cf-88bc-e91c14775613','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-05 10:10:48'),('1b49b3ee-314d-4510-bc82-9b3d118bfa21','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 10:27:59'),('1ceb1e98-2c45-481a-ab76-f4b1f3601131','erp-hub','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 05:44:59'),('1d44e4ed-1460-4dfd-9c99-d8e840eb0ba5','crm-nergy','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-05 10:10:48'),('1ea5279b-7cce-4b24-9709-e2cd37e37ad1','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 05:56:20'),('1f6a05d6-07aa-4a4a-b47b-98cf5a75883e','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-03 11:22:45'),('20d9c8cb-f309-451d-879f-0b4fce80c8d0','erp-hub','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 05:41:25'),('21a6fa22-50c5-4782-b061-07c4759bc8d0','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_1a03\"}',NULL,'2026-11-05 10:42:03'),('221d86f1-0205-4e9d-9f5d-59b9c5223137','erp-hub','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 05:56:20'),('23b57dc2-1bcb-498d-8b0b-7987ea7a7a16','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 05:41:25'),('24ee463c-0700-4408-9f96-11443f0bd1f5','unregistered-fake-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-05 10:42:03'),('251e1265-2f8b-4f0d-bd9a-c6e8c92c10ef','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_fd6e\"}',NULL,'2026-11-03 10:47:12'),('27af253a-2806-4326-8214-d33864a2f698','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 10:23:02'),('27f285b5-4091-4351-8d46-632af1fca0f7','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 11:23:03'),('28dc1291-a1f7-4a79-bc05-a130fa6a82c9','fake-unregistered-software-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 10:30:48'),('2a867df4-3856-44cf-b766-50ac4be892f1','erp-hub','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-05 10:42:03'),('2c606c0d-fcca-4240-af1e-0e07ddbef0ab','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 10:43:45'),('2d9e5207-6ace-46a9-81ef-00d2816a504d','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','CHAT_COMPLETED','{\"conversationId\":\"swconv_90dc442054234912\",\"toolExecuted\":null,\"status\":\"ACTIVE_DELEGATION\"}',NULL,'2026-11-05 10:46:12'),('2f2885e6-da7a-4138-8dfe-43514060a2b1','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 11:22:46'),('2fb141e0-7bc5-4601-aacb-bd370f09bea6','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-05 10:46:12'),('303842df-8832-49fe-8736-b26be744fcf2','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 11:23:04'),('3142bee9-42ab-4b19-b355-479df292a025','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-05 10:46:24'),('32c2256b-47c3-463d-824c-21d125d8059f','crm-nergy','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 05:34:12'),('340989ff-bda0-45be-95d8-549cd054dd33','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-05 10:42:05'),('362afd0c-8d0d-40a0-8831-e4418b718dd0','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_8322\"}',NULL,'2026-11-03 05:56:20'),('379f7a32-4a06-4914-9f34-0d551e9d0c59','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-05 10:42:03'),('3b28be6b-970f-40ef-8003-1505b83e26f9','fake-unregistered-software-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 10:32:13'),('3bd61187-7ed5-4c1a-af5f-33759da5601f','erp-hub','global','system','CONFIG_UPDATE','{\"aiName\":\"ERP Hub Copilot V2\",\"welcomeMessage\":\"Welcome to ERP Hub AI!\",\"allowedRoles\":[\"ADMIN\",\"FINANCE_MANAGER\"]}',NULL,'2026-11-03 05:41:25'),('3f8902a1-8c05-4707-9424-fc68a8e5c227','crm-nergy','TENANT-VICTIM-B','usr_attacker','AUTHENTICATION_FAILED','{\"reason\":\"TENANT_MISMATCH\",\"headerTenantId\":\"TENANT-VICTIM-B\",\"tokenTenantId\":\"TENANT-GENUINE-A\"}','127.0.0.1','2026-11-03 10:43:45'),('40e462e2-42a8-4bf3-910b-2a7a181be9fc','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 05:56:20'),('41762410-96a0-436d-b5e0-d666f81f05fd','crm-nergy','global','system','INTEGRATION_TEST_RUN','{\"allPassed\":true,\"checksCount\":4}',NULL,'2026-11-03 05:44:59'),('418c70cb-f8f2-40b5-8fdf-82beb611e9e0','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 05:41:25'),('424f8939-c339-4e5e-98d4-301923071ba0','erp-hub','global','system','CONFIG_UPDATE','{\"aiName\":\"ERP Hub Copilot V2\",\"welcomeMessage\":\"Welcome to ERP Hub AI!\",\"allowedRoles\":[\"ADMIN\",\"FINANCE_MANAGER\"]}',NULL,'2026-11-03 05:56:20'),('4288759d-1c90-42b5-8603-f229dace7b72','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-05 10:10:48'),('43ec45a2-45fd-4641-ab21-69ca7b7f0b6e','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 05:44:59'),('44570db7-bf11-4577-9640-c15fc4d9abb6','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 09:59:21'),('44b707cb-c345-4337-8c84-64dc18596aee','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-03 11:22:46'),('44ed8b61-3e8d-477e-b199-70efa6a3c127','unregistered-fake-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 05:45:58'),('45997da4-3f2b-45fb-a527-a57d8f6e3d56','erp-hub','global','system','CONFIG_UPDATE','{\"aiName\":\"ERP Hub Copilot V2\",\"welcomeMessage\":\"Welcome to ERP Hub AI!\",\"allowedRoles\":[\"ADMIN\",\"FINANCE_MANAGER\"]}',NULL,'2026-11-05 10:42:02'),('46d837e5-48d0-493d-b7f1-8ff0beb44d73','unregistered-fake-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-05 10:10:48'),('479f5ef0-909a-44e2-9d60-a7abfcfeb57d','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 05:45:58'),('49be64fc-e8a9-451e-8379-8709990d7207','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-05 10:46:12'),('4ba358a2-2386-4c83-9cc0-f5679af26372','crm-nergy','global','system','INTEGRATION_TEST_RUN','{\"allPassed\":true,\"checksCount\":4}',NULL,'2026-11-03 05:41:25'),('4cd5ac6f-1f07-4459-8229-0518adc7864d','crm-nergy','global','system','INTEGRATION_TEST_RUN','{\"allPassed\":true,\"checksCount\":4}',NULL,'2026-11-03 10:47:12'),('4f466269-ef1a-4bb3-8758-92a6e3837653','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-05 10:46:24'),('4f955974-2bbc-4317-9e2b-fcb844c1b0f7','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_5565\"}',NULL,'2026-11-03 05:34:12'),('4ff78dfa-9777-41a2-9c70-e61ca76524d8','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-05 10:46:12'),('50feb49c-1099-4bb8-9e92-346c8839e361','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 10:23:04'),('52345e49-67c9-4506-a572-3f77b42283ac','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-03 10:32:14'),('538255ff-1c10-4fbc-8613-3b1bed7f1a6c','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_f5a3\"}',NULL,'2026-11-03 05:41:25'),('5603bbd2-074d-412c-ade4-97e727cb9cc4','erp-hub','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 10:47:12'),('56b27ac7-04a2-4724-b2f7-327426c8917b','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 05:45:58'),('576ec3d7-1406-452d-b5dd-56aba0daf30f','fake-unregistered-software-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 09:59:21'),('58bbf382-404b-4480-842f-309b163442e2','crm-nergy','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 05:44:59'),('59efb02c-64af-4e22-b56d-9921c0a72d12','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-05 10:42:07'),('5c5ea79d-869b-41c6-87fb-43328398fa31','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-03 10:28:03'),('5d33b4f1-f77b-442d-9a41-6f3d632d28b8','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-05 10:10:54'),('5f1dbe5b-5686-450d-bd06-e0bae0a62384','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-05 10:46:09'),('608faa70-4f24-4481-97ba-2b63e8e984fb','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-03 10:28:03'),('62e66f61-0bc6-435e-9093-e0e0c68eb432','unregistered-fake-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 05:34:12'),('62f30535-9acf-4682-b746-0f291d7bf503','crm-nergy','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 11:22:46'),('642743b8-cea8-4ba8-8ebb-8dbc05469024','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-05 10:46:24'),('65fd6910-4e09-4e9d-9aa0-19cd0cf905e2','crm-nergy','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 05:56:20'),('663c52f3-466a-426d-9c49-e25723ef3314','crm-nergy','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 05:45:58'),('66be9a12-99e2-4acb-9bbb-b7de7940e928','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 11:23:04'),('6754b968-7782-4dc2-9c53-0cbedcf6117f','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 10:23:04'),('67583367-ce55-47e2-a121-19c54751ad79','crm-nergy','TENANT-VICTIM-B','usr_attacker','AUTHENTICATION_FAILED','{\"reason\":\"TENANT_MISMATCH\",\"headerTenantId\":\"TENANT-VICTIM-B\",\"tokenTenantId\":\"TENANT-GENUINE-A\"}','127.0.0.1','2026-11-03 11:23:04'),('679374e3-3ac0-4cf9-a056-8d51fe20fbca','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-03 10:30:48'),('67bbef54-a5e9-4d2c-a50d-d460e8980fbe','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 11:23:04'),('68fbfeab-f0a3-40e6-9ac8-c01445055843','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 10:32:14'),('694516f2-ab1f-4776-83b6-2b9514c97a2c','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_fdc0\"}',NULL,'2026-11-03 05:34:12'),('694904e8-58ed-4100-984b-f37829db6321','crm-nergy','TENANT-VICTIM-B','usr_attacker','AUTHENTICATION_FAILED','{\"reason\":\"TENANT_MISMATCH\",\"headerTenantId\":\"TENANT-VICTIM-B\",\"tokenTenantId\":\"TENANT-GENUINE-A\"}','127.0.0.1','2026-11-03 09:59:21'),('6a1117ee-8f2d-449c-b42b-5cb435407c33','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-03 10:47:33'),('6a707bb3-1ed8-4c38-9510-35bf396d1da4','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-03 05:56:20'),('6b2196b5-cb70-45d0-8cf0-e2fe57be5c21','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 09:59:21'),('6ba29e23-7d84-45d6-9b54-033a2f78e1e2','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','CHAT_COMPLETED','{\"conversationId\":\"swconv_716efd003a7e43b2\",\"toolExecuted\":null,\"status\":\"ACTIVE_DELEGATION\"}',NULL,'2026-11-05 10:46:24'),('6bd7f912-1682-40c0-adb4-32a976c57156','crm-nergy','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-05 10:42:03'),('6d1fd112-bef5-447c-beeb-2cd8da1ab8ab','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-05 10:10:48'),('6f615dae-1e18-4d14-88c3-08b9348aa452','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-03 10:47:12'),('70a10ae0-239f-483c-bf36-4462fae60131','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 10:43:45'),('71a9ebbd-ab16-4c4a-9d70-86e238a918b3','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 11:22:46'),('71ce2cf3-8679-43b7-ba5c-d76a1451650f','erp-hub','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-05 10:10:48'),('72953d2d-778c-4fe8-ba66-256e9a32d80d','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-03 10:47:33'),('72a3e7f2-f64d-4880-b8b0-a3a2a01b11dd','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 05:34:12'),('7460af2d-1ede-4222-92a1-3e7bed3ce3be','fake-unregistered-software-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-05 10:46:24'),('74c138cf-df26-47db-be4f-906e3e9ba25e','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 09:59:20'),('77cfe3b0-2519-48be-8f7b-bc37206aa46a','erp-hub','global','system','CONFIG_UPDATE','{\"aiName\":\"ERP Hub Copilot V2\",\"welcomeMessage\":\"Welcome to ERP Hub AI!\",\"allowedRoles\":[\"ADMIN\",\"FINANCE_MANAGER\"]}',NULL,'2026-11-05 10:10:48'),('782bf296-28e1-456a-bb0a-bba45aed0788','crm-nergy','TENANT-VICTIM-B','usr_attacker','AUTHENTICATION_FAILED','{\"reason\":\"TENANT_MISMATCH\",\"headerTenantId\":\"TENANT-VICTIM-B\",\"tokenTenantId\":\"TENANT-GENUINE-A\"}','127.0.0.1','2026-11-05 10:42:07'),('7a54ccdd-ebf7-476d-b90a-65ea3cc23800','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 10:28:03'),('7da0b89b-bc45-4a0f-b5ee-31ff8b826bee','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-05 10:46:12'),('7e91c8c2-98a4-4df4-9429-083a291b6fe3','crm-nergy','TENANT-VICTIM-B','usr_attacker','AUTHENTICATION_FAILED','{\"reason\":\"TENANT_MISMATCH\",\"headerTenantId\":\"TENANT-VICTIM-B\",\"tokenTenantId\":\"TENANT-GENUINE-A\"}','127.0.0.1','2026-11-03 10:23:04'),('7f7deecb-64b4-4251-aae3-c4e134988c36','fake-unregistered-software-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 10:28:03'),('8011a1dc-610b-4421-b863-8c545791aa78','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 10:23:04'),('8068d016-49c1-4654-8ecf-b398994dfd07','crm-nergy','global','system','INTEGRATION_TEST_RUN','{\"allPassed\":true,\"checksCount\":4}',NULL,'2026-11-03 05:45:58'),('80c9368f-aa0b-462c-af59-9df7f4bc6bf6','unregistered-fake-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 05:56:20'),('810ac15b-4082-4b30-ad61-8f7755cc75cf','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_8786\"}',NULL,'2026-11-03 11:22:45'),('82983e7d-f75e-4a2c-a5aa-95257fd62550','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_126c\"}',NULL,'2026-11-03 05:44:59'),('8394a182-bc6f-4b04-8be1-b2731f6356df','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','CHAT_COMPLETED','{\"conversationId\":\"swconv_47418e2799b54467\",\"toolExecuted\":null,\"status\":\"ACTIVE_DELEGATION\"}',NULL,'2026-11-05 10:10:54'),('840b1cee-ba3f-4f9c-999c-cfd6ab8ec7f3','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','CHAT_COMPLETED','{\"conversationId\":\"swconv_58e337d2017b4d88\",\"toolExecuted\":null,\"status\":\"ACTIVE_DELEGATION\"}',NULL,'2026-11-03 10:43:45'),('890b2f37-cbfe-4739-a23a-dd6348ba3a6d','erp-hub','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 05:45:58'),('89bfcb6e-ee74-46e5-aab7-48232ecf26d3','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-03 11:23:04'),('89e686c2-33e9-4085-a9f7-4446c04a68a4','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','CHAT_COMPLETED','{\"conversationId\":\"swconv_38152ba9d96841af\",\"toolExecuted\":null,\"status\":\"ACTIVE_DELEGATION\"}',NULL,'2026-11-03 11:23:04'),('8d23b527-178d-45c4-97d7-24e35ade85e9','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 11:22:45'),('8f85e272-b988-4d4c-96dc-a4b8f58ca7a5','erp-hub','global','system','CONFIG_UPDATE','{\"aiName\":\"ERP Hub Copilot V2\",\"welcomeMessage\":\"Welcome to ERP Hub AI!\",\"allowedRoles\":[\"ADMIN\",\"FINANCE_MANAGER\"]}',NULL,'2026-11-03 05:45:58'),('8fa51ad3-9086-4edf-baab-e901f04e61da','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 10:30:48'),('9309cda6-b60f-4327-b65a-f65c96249424','unregistered-fake-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 05:44:59'),('947bcdbb-77a1-4d76-9a56-a46fbb166a03','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 10:32:14'),('9687535a-8e57-49b3-84ba-1bef8747387e','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-03 05:45:58'),('98093180-706b-4511-b8fe-0092d565a526','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-05 10:46:12'),('98620033-402c-44a4-9777-b73f8b974426','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-03 10:43:45'),('9c2cad03-154b-47d9-a3d0-07239d7e5713','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 05:44:59'),('9ce0fd78-c88f-4d3b-b3af-7e8cc21931a6','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_990c\"}',NULL,'2026-11-03 05:41:25'),('9cf4d7bf-7e30-4ba9-b870-5bc55080e4a6','erp-hub','global','system','CONFIG_UPDATE','{\"aiName\":\"ERP Hub Copilot V2\",\"welcomeMessage\":\"Welcome to ERP Hub AI!\",\"allowedRoles\":[\"ADMIN\",\"FINANCE_MANAGER\"]}',NULL,'2026-11-03 05:34:12'),('9d4b9d2a-7c0b-4903-85d4-b36a3372c49d','erp-hub','global','system','CONFIG_UPDATE','{\"aiName\":\"ERP Hub Copilot V2\",\"welcomeMessage\":\"Welcome to ERP Hub AI!\",\"allowedRoles\":[\"ADMIN\",\"FINANCE_MANAGER\"]}',NULL,'2026-11-03 11:22:45'),('a469c6c1-60f7-4651-8da5-0e2767c335d3','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 10:32:14'),('a958a836-c5b4-4f77-a175-8a55bd382043','crm-nergy','TENANT-VICTIM-B','usr_attacker','AUTHENTICATION_FAILED','{\"reason\":\"TENANT_MISMATCH\",\"headerTenantId\":\"TENANT-VICTIM-B\",\"tokenTenantId\":\"TENANT-GENUINE-A\"}','127.0.0.1','2026-11-03 10:47:33'),('ab0cb665-6524-4aab-ac5b-647510c89b5f','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 10:30:49'),('ab5eafc3-0557-484d-b8d7-ca91a93ed64d','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 10:30:47'),('ae8e5c94-8e41-4aa0-9dc5-7100a81e61c0','crm-nergy','TENANT-VICTIM-B','usr_attacker','AUTHENTICATION_FAILED','{\"reason\":\"TENANT_MISMATCH\",\"headerTenantId\":\"TENANT-VICTIM-B\",\"tokenTenantId\":\"TENANT-GENUINE-A\"}','127.0.0.1','2026-11-05 10:46:12'),('ae9dbbe1-5b38-4742-9ca9-60b7332f5cf7','crm-nergy','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 10:47:12'),('b1026732-7765-4d06-872b-2a9fe0d86ae2','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 10:23:04'),('b1078889-c56e-4445-b596-9ef57535d2c0','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-05 10:10:54'),('b4f2d434-3913-48b5-9749-7be3d084c385','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 05:41:25'),('b58c519c-9712-4b44-88ad-8ae3a159e7d4','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-03 10:30:48'),('b5aedde9-5d79-4384-bff9-31bbc13501c1','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-05 10:10:54'),('b90c5a79-4c74-4526-b23f-91ae935f839d','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 05:41:25'),('b9672222-843a-4481-93e4-6788e27e547e','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-05 10:42:03'),('be8b6c13-a0b2-491c-87a6-315ded24d697','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-05 10:10:49'),('bf676d4e-46cd-47c4-97d4-71814e26bf28','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_6a16\"}',NULL,'2026-11-03 05:45:58'),('c26c440e-79f7-439a-b25f-39ceb6d39f91','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 10:47:33'),('c36b7af4-f4d1-4179-beb0-838e37295874','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 10:47:12'),('c3d7df47-7c63-4306-95ea-c6d0c9d74b06','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-03 05:45:58'),('c7bc9886-6a02-4a8b-8014-0b15f6f36c07','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-05 10:10:54'),('c95e293e-9a19-4d13-b735-f24cedbf29f6','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_f229\"}',NULL,'2026-11-03 05:56:20'),('ca9e4d6e-1246-4ca6-b88d-1f8904b23b78','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-05 10:10:54'),('cad02adb-0f70-4ff3-9786-4a246d9cd4d6','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 10:28:03'),('cadfa165-be44-48bb-a746-aceb227b0306','unregistered-fake-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 11:22:45'),('cbbd9d2d-6e0b-4982-85b3-c6c970c98e92','erp-hub','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 05:34:12'),('cc4ae554-8aa0-4a8b-b39a-62a3a1e835b0','crm-nergy','global','system','INTEGRATION_TEST_RUN','{\"allPassed\":true,\"checksCount\":4}',NULL,'2026-11-05 10:10:49'),('cd23920f-4266-4d7a-bcf6-7517024783af','crm-nergy','global','system','INTEGRATION_TEST_RUN','{\"allPassed\":true,\"checksCount\":4}',NULL,'2026-11-03 05:34:13'),('cd8e673b-3be4-4664-8cf8-238426b66e68','erp-hub','global','system','CONFIG_UPDATE','{\"aiName\":\"ERP Hub Copilot V2\",\"welcomeMessage\":\"Welcome to ERP Hub AI!\",\"allowedRoles\":[\"ADMIN\",\"FINANCE_MANAGER\"]}',NULL,'2026-11-03 10:47:12'),('ce25ca14-c12e-43b4-b80f-b0a206fe94c7','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_465d\"}',NULL,'2026-11-03 10:47:12'),('cf750741-a3f6-4aef-ba7a-45a19f2691e4','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-05 10:42:03'),('d39ccb9c-0ebf-4f6f-ac8f-6515de963b84','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 10:47:33'),('d3b77b42-8e88-46ef-9b58-ce7b2f70420a','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-03 10:32:14'),('d3e4fc60-4735-4588-9fcd-d2c1a643924b','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 10:28:03'),('d4e067dd-48eb-4cff-8882-b79742bc6051','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_2b72\"}',NULL,'2026-11-03 05:44:59'),('d58fb9c9-a9ab-4942-82f1-2053185bd4e2','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','CHAT_COMPLETED','{\"conversationId\":\"swconv_8f7a65265cdb470f\",\"toolExecuted\":null,\"status\":\"ACTIVE_DELEGATION\"}',NULL,'2026-11-05 10:42:07'),('d6007a56-4c2d-46a2-b7e3-c03d342bf4c5','crm-nergy','TENANT-VICTIM-B','usr_attacker','AUTHENTICATION_FAILED','{\"reason\":\"TENANT_MISMATCH\",\"headerTenantId\":\"TENANT-VICTIM-B\",\"tokenTenantId\":\"TENANT-GENUINE-A\"}','127.0.0.1','2026-11-03 10:28:03'),('d70a1bb8-9e8f-4d10-ae9c-1fb4a5b7fbe1','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 10:47:33'),('d72e9a45-4337-4078-8e22-f1b4c3c6d52b','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 10:47:33'),('d81c3ea2-dc4f-4cfb-9d8a-cdb537cad2ec','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_34a5\"}',NULL,'2026-11-03 11:22:46'),('d81ca900-0c6c-4fcc-ba2b-e7c06aad76ac','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-03 10:43:45'),('d8f04596-86ba-4463-a4e4-00df5123f1ea','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-05 10:46:24'),('d9d80962-0665-4af3-87a7-13375f60331e','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-03 10:47:12'),('da007b7e-3c9b-4cf2-83a1-00971637db39','fake-unregistered-software-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-05 10:10:54'),('da71ac0d-ba85-46fa-9972-48e552db03df','crm-nergy','global','system','INTEGRATION_TEST_RUN','{\"allPassed\":true,\"checksCount\":4}',NULL,'2026-11-03 11:22:46'),('db36433d-ebf3-47ac-85cb-51414e85b1c1','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_586e\"}',NULL,'2026-11-05 10:10:48'),('de1d041d-223e-446a-8732-477635c2e942','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','CHAT_COMPLETED','{\"conversationId\":\"swconv_34d788dbe72f4c3c\",\"toolExecuted\":null,\"status\":\"ACTIVE_DELEGATION\"}',NULL,'2026-11-03 10:47:33'),('deecd354-dae4-494f-bc6e-d77e2ffa61ee','crm-nergy','TENANT-VICTIM-B','usr_attacker','AUTHENTICATION_FAILED','{\"reason\":\"TENANT_MISMATCH\",\"headerTenantId\":\"TENANT-VICTIM-B\",\"tokenTenantId\":\"TENANT-GENUINE-A\"}','127.0.0.1','2026-11-05 10:46:24'),('df9fd075-28ce-4760-a7a9-7a82ea0e9818','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 10:47:12'),('e0ae33f4-b7e7-452e-9d33-1aef0600703d','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"CONFIGURED\"}',NULL,'2026-11-05 10:42:07'),('e1cc3074-b7ae-41e6-b690-59e715daee69','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 09:59:21'),('e258f3c1-227d-4c75-a788-6b53020e668a','crm-nergy','global','system','INTEGRATION_TEST_RUN','{\"allPassed\":true,\"checksCount\":4}',NULL,'2026-11-03 05:56:20'),('e3f244d1-7f89-432d-adde-ec7411dc9268','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_bdfc\"}',NULL,'2026-11-05 10:10:48'),('e5104840-d65c-4626-b5f0-df587acc3b33','crm-nergy','TENANT-VICTIM-B','usr_attacker','AUTHENTICATION_FAILED','{\"reason\":\"TENANT_MISMATCH\",\"headerTenantId\":\"TENANT-VICTIM-B\",\"tokenTenantId\":\"TENANT-GENUINE-A\"}','127.0.0.1','2026-11-03 10:30:48'),('e52abf1a-8e81-4a32-9dca-a7751ef01b7e','unregistered-fake-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 05:41:25'),('e6ff4d1a-db70-4607-91c8-9a38f6ff9885','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-03 11:23:04'),('e73661a4-a01d-4f50-9305-4d9c6457b9ec','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 05:34:12'),('e8289dbc-4272-4c51-8be3-a0b0cfb0a527','unregistered-fake-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 10:47:12'),('e8d17f3b-5459-4ad6-b776-cb3fe4d18e5f','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 10:47:12'),('e99049bf-945c-4666-85dd-d702d1782cdf','crm-nergy','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 05:41:25'),('eba61db9-c8c8-4247-bef5-95bb3e46b1d6','erp-hub','TENANT-08492','usr_integration_caller','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-03 11:22:46'),('ebb336d5-d894-406b-8c99-65d331aba107','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_c2fc\"}',NULL,'2026-11-03 05:45:58'),('ebbc8ca1-f003-410b-b101-2a15debeb6d8','crm-nergy','TENANT-08492','cmuo3wl3c0001toeory5wre6k','AUTHENTICATION_SUCCESS','{\"role\":\"BUSINESS_OWNER\"}',NULL,'2026-11-05 10:10:53'),('ebc88ea7-01b2-4626-a085-13d6145f6e3c','fake-unregistered-software-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 10:43:45'),('eceb9c9d-58de-489d-9451-094d474f59d1','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 05:44:59'),('edab7838-6366-4b06-88ff-d30fa4bb1cc6','fake-unregistered-software-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 10:47:33'),('ee08eec4-62f3-4d2b-a347-7c6d9a38dd10','fake-unregistered-software-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-05 10:46:12'),('f1063d03-0253-4797-a281-f5805b860db9','crm-nergy','TENANT-VICTIM-B','usr_attacker','AUTHENTICATION_FAILED','{\"reason\":\"TENANT_MISMATCH\",\"headerTenantId\":\"TENANT-VICTIM-B\",\"tokenTenantId\":\"TENANT-GENUINE-A\"}','127.0.0.1','2026-11-03 10:32:13'),('f56ed41f-2e70-4875-a076-63a0d6756d28','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-03 10:43:45'),('f6879fe5-520a-4d15-982e-7348505975b0','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-03 05:45:58'),('f7e267d5-bb6a-459d-a7ce-5f3ba1b653be','fake-unregistered-software-app','global','system','AUTHENTICATION_FAILED','{\"reason\":\"UNREGISTERED_SOFTWARE_ID\"}','127.0.0.1','2026-11-03 11:23:04'),('f85773d4-4b1f-40d9-92d9-5ec74b798545','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-05 10:42:07'),('f8b16f23-7a0c-40aa-99be-a37ad090c055','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 05:34:12'),('f90840cf-73e3-4cf9-b21c-007fda65410c','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-05 10:42:07'),('f9705087-e75c-4679-a4d1-89ea659c1ebe','crm-nergy','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_USER_TOKEN\",\"error\":\"CrmAuthBridge: Invalid token signature.\"}','127.0.0.1','2026-11-05 10:42:03'),('fafff28d-f798-4de3-ad96-f7af1052fa5f','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-03 09:59:21'),('fbe80904-bc27-4975-9b4c-118e87b3881c','erp-hub','global','system','CONFIG_UPDATE','{\"integrationStatus\":\"DISABLED\"}',NULL,'2026-11-05 10:10:48'),('fc09dae3-8d89-479c-931c-fee1f4c60697','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INTEGRATION_DISABLED\"}','127.0.0.1','2026-11-03 05:56:20'),('fceee3a0-d7fc-4708-b606-8ca8499d3c0a','erp-hub','global','system','AUTHENTICATION_FAILED','{\"reason\":\"INVALID_INTEGRATION_KEY\"}','127.0.0.1','2026-11-05 10:42:03'),('fec255d8-4f95-450b-9e11-77c92d6cee72','erp-hub','global','system','CONFIG_UPDATE','{\"action\":\"GENERATE_API_KEY\",\"prefix\":\"kiaan_sec_143a\"}',NULL,'2026-11-05 10:42:03'),('log_1793867673893_4337cd','platform-admin','default','superadmin@zunme.ai','USER_STATUS_CHANGE','{\"targetUserId\":\"usr_creator\",\"newStatus\":\"ACTIVE\",\"newBadge\":\"Pro Member\"}','::1','2026-11-05 08:34:33'),('log_1793867745995_af55a9','platform-admin','default','superadmin@zunme.ai','USER_STATUS_CHANGE','{\"targetUserId\":\"usr_creator\",\"newStatus\":\"ACTIVE\",\"newBadge\":\"Pro Member\"}','::1','2026-11-05 08:35:45'),('log_1795080839665_ea5cf7','platform-admin','default','admin@zunme.ai','USER_STATUS_CHANGE','{\"targetUserId\":\"user_default\",\"newStatus\":\"SUSPENDED\",\"newBadge\":\"Suspended\"}','::ffff:100.64.0.11','2026-11-19 09:33:59'),('log_1795080847965_1a0732','platform-admin','default','admin@zunme.ai','USER_STATUS_CHANGE','{\"targetUserId\":\"user_default\",\"newStatus\":\"ACTIVE\",\"newBadge\":\"Pro Member\"}','::ffff:100.64.0.3','2026-11-19 09:34:08'),('log_1795156257343_a09b3d','platform-admin','default','superadmin@zunme.ai','USER_STATUS_CHANGE','{\"targetUserId\":\"usr_xvi8nhk_mwnwp9o0\",\"newStatus\":\"SUSPENDED\",\"newBadge\":\"Suspended\"}','::ffff:100.64.0.13','2026-11-20 06:30:57'),('log_1795156260032_c05b6a','platform-admin','default','superadmin@zunme.ai','USER_STATUS_CHANGE','{\"targetUserId\":\"usr_xvi8nhk_mwnwp9o0\",\"newStatus\":\"ACTIVE\",\"newBadge\":\"Pro Member\"}','::ffff:100.64.0.7','2026-11-20 06:31:00'),('log_1795156295429_3fb3a7','platform-admin','default','admin@zunme.ai','USER_STATUS_CHANGE','{\"targetUserId\":\"usr_xvi8nhk_mwnwp9o0\",\"newStatus\":\"SUSPENDED\",\"newBadge\":\"Suspended\"}','::ffff:100.64.0.17','2026-11-20 06:31:35'),('log_1795156296308_0df9c5','platform-admin','default','admin@zunme.ai','USER_STATUS_CHANGE','{\"targetUserId\":\"usr_xvi8nhk_mwnwp9o0\",\"newStatus\":\"ACTIVE\",\"newBadge\":\"Pro Member\"}','::ffff:100.64.0.21','2026-11-20 06:31:36');
/*!40000 ALTER TABLE `software_integration_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `software_integrations`
--

DROP TABLE IF EXISTS `software_integrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `software_integrations` (
  `id` varchar(64) NOT NULL,
  `software_id` varchar(64) NOT NULL,
  `software_name` varchar(120) NOT NULL,
  `integration_status` enum('INTEGRATION_PENDING','CONFIGURED','ACTIVE','DISABLED','ERROR') DEFAULT 'INTEGRATION_PENDING',
  `integration_type` varchar(64) DEFAULT 'REST_EMBEDDED',
  `api_key_hash` varchar(128) DEFAULT NULL,
  `api_key_prefix` varchar(16) DEFAULT NULL,
  `allowed_origins` longtext DEFAULT NULL,
  `allowed_tools` longtext DEFAULT NULL,
  `allowed_roles` longtext DEFAULT NULL,
  `ai_name` varchar(100) DEFAULT 'Kiaan AI',
  `welcome_message` text DEFAULT NULL,
  `system_instructions` text DEFAULT NULL,
  `configuration` longtext DEFAULT NULL,
  `integration_version` int(11) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `software_id` (`software_id`),
  KEY `idx_int_software` (`software_id`,`integration_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `software_integrations`
--

LOCK TABLES `software_integrations` WRITE;
/*!40000 ALTER TABLE `software_integrations` DISABLE KEYS */;
INSERT INTO `software_integrations` VALUES ('10bbafe0-59ad-4f9c-be5a-1f1d6e7ad73d','erp-hub','Kiaan ERP Hub','CONFIGURED','REST_EMBEDDED','b135d0ea1478da7273180b3fd9b12130f71d1280104a7712da1a09b9511993bd','kiaan_sec_143a',NULL,'[\"getInventoryStock\",\"getPendingPurchaseOrders\"]','[\"ADMIN\",\"FINANCE_MANAGER\"]','ERP Hub Copilot V2','Welcome to ERP Hub AI!','You are the Kiaan ERP Hub AI. Guide users on warehouse stock levels, PO approvals, and inventory tracking.',NULL,1,'2026-11-03 05:34:12','2026-11-05 10:46:24'),('33d156f5-013b-4863-9a27-a8271bfd6b7f','icanvasspdm','iCanvass PDM Field Suite','INTEGRATION_PENDING','REST_EMBEDDED',NULL,NULL,NULL,'[]','[\"CANVASSER\",\"TERRITORY_MANAGER\"]','iCanvass Field AI','iCanvass PDM Field Marketing and Canvassing Assistant.','Assist field canvassers with route optimization and lead capture.',NULL,1,'2026-11-03 05:34:12','2026-11-03 05:34:12'),('4e80f144-c4b2-41ac-9eca-3a195453d499','hr-ats','TalentTrack HR & ATS','INTEGRATION_PENDING','REST_EMBEDDED',NULL,NULL,NULL,'[\"getCandidatePipeline\",\"getJobRequisitions\"]','[\"HR_DIRECTOR\",\"RECRUITER\",\"HIRING_MANAGER\",\"SUPER_ADMIN\"]','TalentTrack AI','Welcome to TalentTrack. I can help with recruiting pipelines, applicant screening, and employee records.','You are the TalentTrack HR AI Assistant. Assist with candidate stages and hiring workflows.',NULL,1,'2026-11-03 05:34:12','2026-11-03 05:34:12'),('63dc42d4-d133-462c-8145-2ec94ce0e70f','oal','OAL Network Operations','INTEGRATION_PENDING','API_CONNECTOR',NULL,NULL,NULL,'[]','[\"NETWORK_OPERATOR\",\"SUPPORT_ENGINEER\"]','OAL Operations AI','OAL Network Operations and Help Desk Assistant.','Assist with ticketing, SLAs, and technical network dispatch.',NULL,1,'2026-11-03 05:34:12','2026-11-03 05:34:12'),('7a7de499-18fa-4ffb-abcb-a8dfa9157803','swmtp','Secured eBox & SWMTP','INTEGRATION_PENDING','API_CONNECTOR',NULL,NULL,NULL,'[]','[\"SECURITY_ADMIN\",\"DISPATCHER\"]','eBox Security Assistant','Secured eBox & SWMTP protocol assistant.','Assist with encrypted document dispatch and delivery verification.',NULL,1,'2026-11-03 05:34:12','2026-11-03 05:34:12'),('9de308e8-b0ff-44cb-8362-79f5e3f9433a','omp-deals','OMP Deals Auto Program','INTEGRATION_PENDING','API_CONNECTOR',NULL,NULL,NULL,'[]','[\"DEALER_PRINCIPAL\",\"SALES_DESK\",\"SUPER_ADMIN\"]','OMP Deals Copilot','Welcome to Nationwide Auto Dealer Program - OMP Deals AI.','Assist automotive dealership networks with vehicle inventory, quotes, and dealer discounts.',NULL,1,'2026-11-03 05:34:12','2026-11-03 05:34:12'),('bff9e631-f610-4607-99c5-699acdafcaf2','crm-nergy','CRM nErgy Enterprise','ACTIVE','REST_EMBEDDED',NULL,NULL,NULL,'[\"getLeadCount\",\"getMyAssignedLeads\",\"getLeadDetails\",\"getDealPipelineSummary\",\"getPipelineValue\",\"getOverdueTasks\",\"getPendingInvoices\",\"getContactDetails\",\"getDashboardSummary\"]','[\"BUSINESS_OWNER\",\"SALES_MANAGER\",\"SALES_REP\",\"ACCOUNTANT\",\"SUPER_ADMIN\"]','Bestie AI & CRM Copilot','Hello! I am your CRM nErgy Enterprise AI Copilot. How can I assist with your pipeline, deals, or operations today?','You are the official CRM nErgy AI Copilot. Only answer CRM queries using verified CRM documentation and live database tools.',NULL,1,'2026-11-03 05:34:12','2026-11-03 05:34:12'),('e5ce911a-f30a-441b-8fa8-1bf755e6d0c3','zunme','Zunme & Bestie Video Agent','INTEGRATION_PENDING','API_CONNECTOR',NULL,NULL,NULL,'[]','[\"CREATOR\",\"STUDIO_PRODUCER\"]','Zunme Video Copilot','Zunme and Bestie Video Agent studio copilot.','Assist with AI video generation, avatars, and script synthesis.',NULL,1,'2026-11-03 05:34:12','2026-11-03 05:34:12');
/*!40000 ALTER TABLE `software_integrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `store_categories`
--

DROP TABLE IF EXISTS `store_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `store_categories` (
  `id` varchar(64) NOT NULL,
  `name` varchar(128) NOT NULL,
  `slug` varchar(128) NOT NULL,
  `icon` varchar(64) DEFAULT 'store',
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `store_categories`
--

LOCK TABLES `store_categories` WRITE;
/*!40000 ALTER TABLE `store_categories` DISABLE KEYS */;
INSERT INTO `store_categories` VALUES ('scat_audio','AI Voices & Audio Kits','audio-kits','volume-2'),('scat_templates','Creator Prompts & Blueprints','prompts-blueprints','sparkles'),('scat_video','Motion & Video Assets','video-assets','film');
/*!40000 ALTER TABLE `store_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `store_orders`
--

DROP TABLE IF EXISTS `store_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `store_orders` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` varchar(32) DEFAULT 'COMPLETED',
  `payment_status` varchar(32) DEFAULT 'PAID',
  `items_count` int(11) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_order_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `store_orders`
--

LOCK TABLES `store_orders` WRITE;
/*!40000 ALTER TABLE `store_orders` DISABLE KEYS */;
INSERT INTO `store_orders` VALUES ('ord_5afdcf08cfac','usr_pf57azp_mwn70xgn',1.00,'PENDING','UNPAID',1,'2026-11-19 07:55:30'),('ord_67e29d43e6ac','user_default',29.00,'COMPLETED','PAID',1,'2026-11-05 10:30:18'),('ord_daf1b566c64c','usr_pf57azp_mwn70xgn',1.00,'PENDING','UNPAID',1,'2026-11-19 07:55:41');
/*!40000 ALTER TABLE `store_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `store_products`
--

DROP TABLE IF EXISTS `store_products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `store_products` (
  `id` varchar(64) NOT NULL,
  `category_id` varchar(64) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `compare_price` decimal(10,2) DEFAULT NULL,
  `rating` float DEFAULT 5,
  `reviews_count` int(11) DEFAULT 42,
  `badge` varchar(64) DEFAULT NULL,
  `tags` longtext DEFAULT NULL,
  `stock_status` varchar(32) DEFAULT 'IN_STOCK',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_store_cat` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `store_products`
--

LOCK TABLES `store_products` WRITE;
/*!40000 ALTER TABLE `store_products` DISABLE KEYS */;
INSERT INTO `store_products` VALUES ('prod_1','scat_templates','Master Growth Prompt Pack 2026','500+ curated prompts for SEO growth, high-converting copy, and automated research.',49.00,99.00,4.95,128,'Bestseller','[\"PromptPack\", \"Growth\", \"Marketing\"]','IN_STOCK','2026-11-05 09:34:23'),('prod_2','scat_templates','Enterprise SaaS Cold Email System','Multi-step outbound sales sequence tested across 10,000+ enterprise prospects.',29.00,59.00,4.9,84,'Verified','[\"Sales\", \"B2B\", \"ColdEmail\"]','IN_STOCK','2026-11-05 09:34:23'),('prod_3','scat_video','4K Cinematic Prompt Camera Angles','Over 100 Midjourney & Stable Diffusion camera setup directives for production-grade cinematics.',19.00,39.00,4.88,46,NULL,'[\"CameraAngles\", \"Diffusion\", \"Cinematic\"]','IN_STOCK','2026-11-05 09:34:23');
/*!40000 ALTER TABLE `store_products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `support_messages`
--

DROP TABLE IF EXISTS `support_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `support_messages` (
  `id` varchar(64) NOT NULL,
  `ticket_id` varchar(64) NOT NULL,
  `sender_id` varchar(64) NOT NULL,
  `sender_role` varchar(32) DEFAULT 'USER',
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_msg_ticket` (`ticket_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `support_messages`
--

LOCK TABLES `support_messages` WRITE;
/*!40000 ALTER TABLE `support_messages` DISABLE KEYS */;
INSERT INTO `support_messages` VALUES ('tmsg_148480851f79','tkt_102','usr_admin','ADMIN','fd','2026-11-19 10:34:54'),('tmsg_fe054d4a5cf9','tkt_103','usr_admin','ADMIN','this is happen','2026-11-19 10:12:01');
/*!40000 ALTER TABLE `support_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `support_tickets`
--

DROP TABLE IF EXISTS `support_tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `support_tickets` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `user_email` varchar(150) NOT NULL,
  `user_name` varchar(128) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `category` varchar(64) DEFAULT 'Technical',
  `status` varchar(32) DEFAULT 'OPEN',
  `priority` varchar(32) DEFAULT 'Medium',
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ticket_user` (`user_id`),
  KEY `idx_ticket_status` (`status`),
  KEY `idx_ticket_priority` (`priority`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `support_tickets`
--

LOCK TABLES `support_tickets` WRITE;
/*!40000 ALTER TABLE `support_tickets` DISABLE KEYS */;
INSERT INTO `support_tickets` VALUES ('tkt_101','usr_2','sarah.c@cyberdyne.org','Sarah Connor','Request for custom brand tone export in Content Studio','Feature Request','RESOLVED','Medium','We want to enforce a persistent brand persona across all generated marketing newsletters.','2026-11-05 09:34:23','2026-11-19 10:34:40'),('tkt_102','usr_3','marcus@soloventure.io','Marcus Vance','Web search citation domain filter request','Technical','IN_PROGRESS','High','Can we restrict real-time search queries to whitelist specific academic or patent domains?','2026-11-05 09:34:23','2026-11-19 10:34:54'),('tkt_103','usr_creator','alex.creator@zunme.ai','Alex Johnson','Account subscription tier receipt confirmation','Billing','IN_PROGRESS','Low','Need official enterprise invoice statement for tax reporting.','2026-11-05 09:34:23','2026-11-19 10:12:01');
/*!40000 ALTER TABLE `support_tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usage_records`
--

DROP TABLE IF EXISTS `usage_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `usage_records` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `operation_type` varchar(64) NOT NULL,
  `units` int(11) DEFAULT 1,
  `details` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_usage_user` (`user_id`),
  KEY `idx_usage_type` (`operation_type`),
  KEY `idx_usage_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usage_records`
--

LOCK TABLES `usage_records` WRITE;
/*!40000 ALTER TABLE `usage_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `usage_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_memories`
--

DROP TABLE IF EXISTS `user_memories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_memories` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `key_name` varchar(128) NOT NULL,
  `value_text` text NOT NULL,
  `category` varchar(64) DEFAULT 'general',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `memory_type` enum('conversation','user','project','task','software','summary') DEFAULT 'user',
  `software_id` varchar(64) DEFAULT NULL,
  `project_id` varchar(64) DEFAULT NULL,
  `conversation_id` varchar(64) DEFAULT NULL,
  `metadata` longtext DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `version` int(11) DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `idx_memories_user_key` (`user_id`,`key_name`),
  KEY `idx_memories_user_type` (`user_id`,`memory_type`),
  KEY `idx_memories_software` (`software_id`,`memory_type`),
  KEY `idx_memories_conversation` (`conversation_id`,`memory_type`),
  KEY `idx_memories_expires` (`expires_at`),
  CONSTRAINT `fk_memories_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_memories`
--

LOCK TABLES `user_memories` WRITE;
/*!40000 ALTER TABLE `user_memories` DISABLE KEYS */;
INSERT INTO `user_memories` VALUES ('f143f04b-bd1b-4762-9db2-daabd71f3240','user_default','preferred_programming_language','Python and JavaScript','preference','2026-10-29 06:36:37','2026-10-29 06:37:29','user',NULL,NULL,NULL,NULL,NULL,1);
/*!40000 ALTER TABLE `user_memories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_quotas`
--

DROP TABLE IF EXISTS `user_quotas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_quotas` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `plan_tier` varchar(64) DEFAULT 'Pro Creator & Marketer',
  `max_chats_per_month` int(11) DEFAULT 1000,
  `used_chats` int(11) DEFAULT 14,
  `max_searches_per_month` int(11) DEFAULT 500,
  `used_searches` int(11) DEFAULT 8,
  `max_storage_bytes` bigint(20) DEFAULT 10737418240,
  `used_storage_bytes` bigint(20) DEFAULT 128974848,
  `reset_date` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `idx_quota_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_quotas`
--

LOCK TABLES `user_quotas` WRITE;
/*!40000 ALTER TABLE `user_quotas` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_quotas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_subscriptions`
--

DROP TABLE IF EXISTS `user_subscriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_subscriptions` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `plan_id` varchar(64) NOT NULL,
  `status` varchar(32) DEFAULT 'ACTIVE',
  `billing_cycle` varchar(32) DEFAULT 'MONTHLY',
  `started_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_sub_user` (`user_id`),
  KEY `idx_sub_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_subscriptions`
--

LOCK TABLES `user_subscriptions` WRITE;
/*!40000 ALTER TABLE `user_subscriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_subscriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_template_deployments`
--

DROP TABLE IF EXISTS `user_template_deployments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_template_deployments` (
  `id` varchar(64) NOT NULL,
  `user_id` varchar(64) NOT NULL,
  `template_id` varchar(64) NOT NULL,
  `deployed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `target_environment` varchar(64) DEFAULT 'workspace',
  `deployment_status` varchar(32) DEFAULT 'ACTIVE',
  `config` longtext DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_deploy_user` (`user_id`),
  KEY `idx_deploy_template` (`template_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_template_deployments`
--

LOCK TABLES `user_template_deployments` WRITE;
/*!40000 ALTER TABLE `user_template_deployments` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_template_deployments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` varchar(64) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `avatar_initials` varchar(10) DEFAULT 'AM',
  `plan_badge` varchar(50) DEFAULT 'Workspace Member',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('audit_guest','User uest','audit_guest@workspace.local',NULL,'KU','Active Member','2026-11-05 09:22:45'),('cmuo3wl3c0001toeory5wre6k','Business Owner','business.owner@nergy.io',NULL,'BO','Active Owner','2026-11-03 10:22:34'),('frontend_client_test','User test','frontend_client_test@workspace.local',NULL,'KU','Active Member','2026-11-05 06:34:08'),('user_default','Alex Morgan','alex.morgan@workspace.local',NULL,'AM','Pro Member','2026-10-29 06:29:53'),('usr_123vyhg_mwnwoib4','User oib4','usr_123vyhg_mwnwoib4@workspace.local',NULL,'KU','Active Member','2026-11-19 18:50:58'),('usr_1bruzqi_mwnjr7gv','User r7gv','usr_1bruzqi_mwnjr7gv@workspace.local',NULL,'KU','Active Member','2026-11-19 12:49:09'),('usr_1zhtr43_mw35a85w','User a85w','usr_1zhtr43_mw35a85w@workspace.local',NULL,'KU','Active Member','2026-11-05 06:08:38'),('usr_2f96cn3_mwni3ftb','User 3ftb','usr_2f96cn3_mwni3ftb@workspace.local',NULL,'KU','Active Member','2026-11-19 12:02:40'),('usr_2klsdrg_mwnw57o0','User 57o0','usr_2klsdrg_mwnw57o0@workspace.local',NULL,'KU','Active Member','2026-11-19 18:36:00'),('usr_2pru7qs_mw3htwaj','User twaj','usr_2pru7qs_mw3htwaj@workspace.local',NULL,'KU','Active Member','2026-11-05 11:59:52'),('usr_3f64fqo_mw1ym9cn','User m9cn','usr_3f64fqo_mw1ym9cn@workspace.local',NULL,'KU','Active Member','2026-11-14 06:26:27'),('usr_4rcmait_mwnk1ig4','User 1ig4','usr_4rcmait_mwnk1ig4@workspace.local',NULL,'KU','Active Member','2026-11-19 12:57:12'),('usr_4wrou8b_mwfztmvc','User tmvc','usr_4wrou8b_mwfztmvc@workspace.local',NULL,'KU','Active Member','2026-11-14 05:56:47'),('usr_5k0cl10_mwnwoh17','User oh17','usr_5k0cl10_mwnwoh17@workspace.local',NULL,'KU','Active Member','2026-11-19 18:50:56'),('usr_5t3yezm_mwnjr633','User r633','usr_5t3yezm_mwnjr633@workspace.local',NULL,'KU','Active Member','2026-11-19 12:49:07'),('usr_6bzg5o8_mwno736n','User 736n','usr_6bzg5o8_mwno736n@workspace.local',NULL,'KU','Active Member','2026-11-19 14:53:28'),('usr_95a85b7_mwfzqnbv','User qnbv','usr_95a85b7_mwfzqnbv@workspace.local',NULL,'KU','Active Member','2026-11-14 05:54:29'),('usr_9ujv50m_mwoktcsw','User tcsw','usr_9ujv50m_mwoktcsw@workspace.local',NULL,'KU','Active Member','2026-11-20 06:06:55'),('usr_admin','Admin Operations Hub','admin@zunme.ai','bc77f147ec90bbe83f45a150fa4c427e:44c757937a70ba1bb1c866606a8a6a9cf40f97a9c65d2fcd1c4057c4566a6bb0284f3a7927efc4b109dcbc3a177f0d0af496e35dc54817cebfd4e48e7b6a8929','AD','Admin','2026-11-05 06:47:11'),('usr_ads','Zunme Ads Platform','ads@zunme.ai','bc77f147ec90bbe83f45a150fa4c427e:44c757937a70ba1bb1c866606a8a6a9cf40f97a9c65d2fcd1c4057c4566a6bb0284f3a7927efc4b109dcbc3a177f0d0af496e35dc54817cebfd4e48e7b6a8929','ZA','Ads Platform','2026-11-05 06:47:11'),('usr_brand_new_mw3fsn7n','User sn7n','usr_brand_new_mw3fsn7n@workspace.local',NULL,'KU','Active Member','2026-11-05 11:02:54'),('usr_business','Business & CRM Hub','business@zunme.ai','bc77f147ec90bbe83f45a150fa4c427e:44c757937a70ba1bb1c866606a8a6a9cf40f97a9c65d2fcd1c4057c4566a6bb0284f3a7927efc4b109dcbc3a177f0d0af496e35dc54817cebfd4e48e7b6a8929','BZ','Business','2026-11-05 06:47:11'),('usr_creator','Alex Creator','alex.creator@zunme.ai','bc77f147ec90bbe83f45a150fa4c427e:44c757937a70ba1bb1c866606a8a6a9cf40f97a9c65d2fcd1c4057c4566a6bb0284f3a7927efc4b109dcbc3a177f0d0af496e35dc54817cebfd4e48e7b6a8929','AC','Pro Member','2026-11-05 06:47:11'),('usr_csd4vww_mwnjtfks','User tfks','usr_csd4vww_mwnjtfks@workspace.local',NULL,'KU','Active Member','2026-11-19 12:50:53'),('usr_d6vompr_mwnvwtcm','User wtcm','usr_d6vompr_mwnvwtcm@workspace.local',NULL,'KU','Active Member','2026-11-19 18:29:27'),('usr_device_test_b','User st_b','usr_device_test_b@workspace.local',NULL,'KU','Active Member','2026-11-05 10:09:42'),('usr_dmpi4nc_mwfzpunk','User punk','usr_dmpi4nc_mwfzpunk@workspace.local',NULL,'KU','Active Member','2026-11-14 05:53:52'),('usr_e4do32k_mwfzo1ml','User o1ml','usr_e4do32k_mwfzo1ml@workspace.local',NULL,'KU','Active Member','2026-11-14 05:52:26'),('usr_eok4r2h_mw3hujsk','User ujsk','usr_eok4r2h_mw3hujsk@workspace.local',NULL,'KU','Active Member','2026-11-05 12:00:22'),('usr_fed9z2d_mwfzq5sl','User q5sl','usr_fed9z2d_mwfzq5sl@workspace.local',NULL,'KU','Active Member','2026-11-14 05:54:04'),('usr_j27ccbk_mwngla7k','User la7k','usr_j27ccbk_mwngla7k@workspace.local',NULL,'KU','Active Member','2026-11-19 11:20:34'),('usr_jk4gvfg_mwn70t87','User 0t87','usr_jk4gvfg_mwn70t87@workspace.local',NULL,'KU','Active Member','2026-11-19 06:52:42'),('usr_kafle4g_mwnk7ylf','User 7ylf','usr_kafle4g_mwnk7ylf@workspace.local',NULL,'KU','Active Member','2026-11-19 13:02:10'),('usr_kc8ftbu_mwoktat6','User tat6','usr_kc8ftbu_mwoktat6@workspace.local',NULL,'KU','Active Member','2026-11-20 06:06:34'),('usr_kei1a0p_mwkbrqlh','User rqlh','usr_kei1a0p_mwkbrqlh@workspace.local',NULL,'KU','Active Member','2026-11-17 06:42:19'),('usr_kzb0r72_mwpwviag','User viag','usr_kzb0r72_mwpwviag@workspace.local',NULL,'KU','Active Member','2026-11-21 04:31:57'),('usr_l393zuh_mw0ngve7','User gve7','usr_l393zuh_mw0ngve7@device.local',NULL,'KU','Active Member','2026-11-03 13:09:45'),('usr_lbrbw79_mwnjsnci','User snci','usr_lbrbw79_mwnjsnci@workspace.local',NULL,'KU','Active Member','2026-11-19 12:50:16'),('usr_lds02b5_mwngj463','User j463','usr_lds02b5_mwngj463@workspace.local',NULL,'KU','Active Member','2026-11-19 11:18:52'),('usr_lel7ja5_mwnvwuwj','User wuwj','usr_lel7ja5_mwnvwuwj@workspace.local',NULL,'KU','Active Member','2026-11-19 18:29:30'),('usr_lpoi6op_mwos9uh1','User 9uh1','usr_lpoi6op_mwos9uh1@workspace.local',NULL,'KU','Active Member','2026-11-20 09:35:22'),('usr_mahg3n0_mwnjxjzr','User xjzr','usr_mahg3n0_mwnjxjzr@workspace.local',NULL,'KU','Active Member','2026-11-19 12:54:05'),('usr_mkyz6ud_mw4sa9wc','User a9wc','usr_mkyz6ud_mw4sa9wc@workspace.local',NULL,'KU','Active Member','2026-11-06 09:40:24'),('usr_nmosgca_mw3htxj4','User txj4','usr_nmosgca_mw3htxj4@workspace.local',NULL,'KU','Active Member','2026-11-05 11:59:53'),('usr_o2dvh9x_mwojuz62','User uz62','usr_o2dvh9x_mwojuz62@workspace.local',NULL,'KU','Active Member','2026-11-20 05:39:52'),('usr_pf57azp_mwn70xgn','User 0xgn','usr_pf57azp_mwn70xgn@workspace.local',NULL,'KU','Active Member','2026-11-19 06:52:47'),('usr_pkllg6s_mwno78cv','User 78cv','usr_pkllg6s_mwno78cv@workspace.local',NULL,'KU','Active Member','2026-11-19 14:53:35'),('usr_q3dodbs_mwni1462','User 1462','usr_q3dodbs_mwni1462@workspace.local',NULL,'KU','Active Member','2026-11-19 12:00:52'),('usr_q7e95ss_mwne108m','User 108m','usr_q7e95ss_mwne108m@workspace.local',NULL,'KU','Active Member','2026-11-19 10:08:48'),('usr_qto7yan_mwnwosne','User osne','usr_qto7yan_mwnwosne@workspace.local',NULL,'KU','Active Member','2026-11-19 18:51:11'),('usr_social','Social & Content Scheduler','social@zunme.ai','bc77f147ec90bbe83f45a150fa4c427e:44c757937a70ba1bb1c866606a8a6a9cf40f97a9c65d2fcd1c4057c4566a6bb0284f3a7927efc4b109dcbc3a177f0d0af496e35dc54817cebfd4e48e7b6a8929','SC','Social','2026-11-05 06:47:11'),('usr_superadmin','Super Admin Governance','superadmin@zunme.ai','bc77f147ec90bbe83f45a150fa4c427e:44c757937a70ba1bb1c866606a8a6a9cf40f97a9c65d2fcd1c4057c4566a6bb0284f3a7927efc4b109dcbc3a177f0d0af496e35dc54817cebfd4e48e7b6a8929','SA','Super Admin','2026-11-05 06:47:11'),('usr_test_alpha_mw3fsn5x','User sn5x','usr_test_alpha_mw3fsn5x@workspace.local',NULL,'KU','Active Member','2026-11-05 11:02:54'),('usr_test_beta_mw3fsn5x','User sn5x','usr_test_beta_mw3fsn5x@workspace.local',NULL,'KU','Active Member','2026-11-05 11:02:54'),('usr_tzn3ihh_mw3i28w0','User 28w0','usr_tzn3ihh_mw3i28w0@workspace.local',NULL,'KU','Active Member','2026-11-05 12:06:22'),('usr_u7uooeb_mvuujs3d','User js3d','usr_u7uooeb_mvuujs3d@device.local',NULL,'KU','Active Member','2026-10-30 10:45:59'),('usr_w6r0ept_mwnk6zii','User 6zii','usr_w6r0ept_mwnk6zii@workspace.local',NULL,'KU','Active Member','2026-11-19 13:01:25'),('usr_xvi8nhk_mwnwp9o0','User p9o0','usr_xvi8nhk_mwnwp9o0@workspace.local',NULL,'KU','Pro Member','2026-11-19 18:51:34'),('usr_ytilyl8_mwnhlaoo','User laoo','usr_ytilyl8_mwnhlaoo@workspace.local',NULL,'KU','Active Member','2026-11-19 11:48:34');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `warehouse_categories`
--

DROP TABLE IF EXISTS `warehouse_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `warehouse_categories` (
  `id` varchar(64) NOT NULL,
  `name` varchar(64) NOT NULL,
  `slug` varchar(64) NOT NULL,
  `icon` varchar(64) DEFAULT 'package',
  `display_order` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `warehouse_categories`
--

LOCK TABLES `warehouse_categories` WRITE;
/*!40000 ALTER TABLE `warehouse_categories` DISABLE KEYS */;
INSERT INTO `warehouse_categories` VALUES ('cat_copy','Copy Packs','copy-packs','file-text',4),('cat_placement','Product Placement','product-placement','package',6),('cat_prompts','Prompts','prompts','sparkles',2),('cat_scripts','Scripts','scripts','video',3),('cat_templates','Templates','templates','layout',1),('cat_workflows','Workflows','workflows','cpu',5);
/*!40000 ALTER TABLE `warehouse_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `warehouse_templates`
--

DROP TABLE IF EXISTS `warehouse_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `warehouse_templates` (
  `id` varchar(64) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `category` varchar(64) NOT NULL,
  `creator_name` varchar(128) NOT NULL,
  `creator_id` varchar(64) DEFAULT NULL,
  `is_verified_creator` tinyint(1) DEFAULT 1,
  `tags` longtext NOT NULL,
  `licensing` varchar(64) DEFAULT 'Commercial Pro',
  `downloads` int(11) DEFAULT 0,
  `likes` int(11) DEFAULT 0,
  `format` varchar(64) DEFAULT 'Structured Blueprint',
  `rating` float DEFAULT 4.9,
  `moderation_status` varchar(32) DEFAULT 'APPROVED',
  `is_saved` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_wh_cat` (`category`),
  KEY `idx_wh_status` (`moderation_status`),
  KEY `idx_wh_rating` (`rating`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `warehouse_templates`
--

LOCK TABLES `warehouse_templates` WRITE;
/*!40000 ALTER TABLE `warehouse_templates` DISABLE KEYS */;
INSERT INTO `warehouse_templates` VALUES ('asset_1','High-Converting SaaS Landing Page Framework','Proven multi-section copy blueprint with value proposition, pain point hooks, and feature comparison matrix.','Templates','Elena Rostova',NULL,1,'[\"SaaS\", \"Copywriting\", \"Conversion\"]','Commercial Pro',1420,312,'Structured Blueprint',4.9,'APPROVED',1,'2026-11-05 09:34:23'),('asset_2','Autonomous Competitor SEO Audit Prompt Chain','Systematic prompt chain for extracting semantic keyword gaps, backlink opportunities, and SERP competitor weaknesses.','Prompts','Marcus Vance',NULL,0,'[\"SEO\", \"Keyword Research\", \"Auditing\"]','Standard Community',840,198,'Multi-step Prompt Chain',4.8,'APPROVED',0,'2026-11-05 09:34:23'),('asset_3','YouTube Creator 10x Script Pipeline','Hook-Story-Offer template engineered for YouTube long-form retention, timestamps, and thumbnail caption pairings.','Scripts','Alex Johnson',NULL,1,'[\"Video\", \"YouTube\", \"Retention\"]','Commercial Pro',2150,540,'Video Script Matrix',5,'APPROVED',1,'2026-11-05 09:34:23'),('asset_4','Omnichannel B2B Cold Outreach Campaign Pack','7-stage personalized email sequence, LinkedIn connection messages, and follow-up templates for enterprise sales.','Copy Packs','Sarah Connor',NULL,1,'[\"Outreach\", \"B2B Sales\", \"Email Sequence\"]','Commercial Pro',1670,422,'Email Pack (.md)',4.9,'APPROVED',0,'2026-11-05 09:34:23'),('asset_5','AI Newsletter Automated Editorial Workflow','Curate, synthesize, and format weekly industry tech briefs with citation anchors and sponsor shoutouts.','Workflows','Dev Team',NULL,1,'[\"Newsletter\", \"Workflow\", \"Editorial\"]','Open Source',980,245,'SOP & Prompt Workflow',4.7,'APPROVED',0,'2026-11-05 09:34:23'),('asset_6','Brand Sponsorship Integration Kit & Product Placement Schema','Complete contract schema, native video sponsor integration overlay, and automated conversion tracking for brand product placements in AI content.','Product Placement','Marcus Vance',NULL,1,'[\"ProductPlacement\", \"Sponsorship\", \"BrandDeals\", \"Monetization\"]','Commercial Pro',4120,890,'Sponsorship Schema (.json / .md)',4.97,'APPROVED',0,'2026-11-05 09:34:23');
/*!40000 ALTER TABLE `warehouse_templates` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-25 12:07:02
