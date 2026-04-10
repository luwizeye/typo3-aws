-- MySQL dump 10.13  Distrib 8.0.45, for Linux (x86_64)
--
-- Host: localhost    Database: typo3-db
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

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
-- Current Database: `typo3-db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `typo3-db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `typo3-db`;

--
-- Table structure for table `backend_layout`
--

DROP TABLE IF EXISTS `backend_layout`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `backend_layout` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `sorting` int NOT NULL DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `t3ver_oid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_wsid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_state` smallint NOT NULL DEFAULT '0',
  `t3ver_stage` int NOT NULL DEFAULT '0',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `icon` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`,`hidden`),
  KEY `t3ver_oid` (`t3ver_oid`,`t3ver_wsid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `backend_layout`
--

LOCK TABLES `backend_layout` WRITE;
/*!40000 ALTER TABLE `backend_layout` DISABLE KEYS */;
/*!40000 ALTER TABLE `backend_layout` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `be_dashboards`
--

DROP TABLE IF EXISTS `be_dashboards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `be_dashboards` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `cruser_id` int unsigned NOT NULL DEFAULT '0',
  `widgets` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `identifier` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`uid`),
  KEY `identifier` (`identifier`),
  KEY `parent` (`pid`,`deleted`,`hidden`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `be_dashboards`
--

LOCK TABLES `be_dashboards` WRITE;
/*!40000 ALTER TABLE `be_dashboards` DISABLE KEYS */;
INSERT INTO `be_dashboards` VALUES (1,0,1775715123,1775715123,0,0,0,0,1,'{\"04deb2ffd74a98540722e899745bcc3547b13a3b\":{\"identifier\":\"t3information\"},\"8e81254d41e03b8dc4db3cae6e4105ccbba87e90\":{\"identifier\":\"docGettingStarted\"}}','6df3633f2c87b76ac19db50c36e9de0007582c7d','My dashboard');
/*!40000 ALTER TABLE `be_dashboards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `be_groups`
--

DROP TABLE IF EXISTS `be_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `be_groups` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `tables_select` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `db_mountpoints` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `file_mountpoints` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `file_permissions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `workspace_perms` smallint unsigned NOT NULL DEFAULT '0',
  `pagetypes_select` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `tables_modify` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `non_exclude_fields` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `explicit_allowdeny` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `allowed_languages` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `custom_options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `groupMods` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `mfa_providers` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `TSconfig` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `subgroup` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `category_perms` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `availableWidgets` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`,`hidden`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `be_groups`
--

LOCK TABLES `be_groups` WRITE;
/*!40000 ALTER TABLE `be_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `be_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `be_sessions`
--

DROP TABLE IF EXISTS `be_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `be_sessions` (
  `ses_id` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `ses_iplock` varchar(39) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `ses_userid` int unsigned NOT NULL DEFAULT '0',
  `ses_tstamp` int unsigned NOT NULL DEFAULT '0',
  `ses_data` longblob DEFAULT (NULL),
  PRIMARY KEY (`ses_id`),
  KEY `ses_tstamp` (`ses_tstamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `be_sessions`
--

LOCK TABLES `be_sessions` WRITE;
/*!40000 ALTER TABLE `be_sessions` DISABLE KEYS */;
INSERT INTO `be_sessions` VALUES ('e1599b17e8f0234ea3dacc84e32a8c31b1065093e71360b94050da604b11e816','[DISABLED]',1,1775719471,_binary 'a:1:{s:26:\"formProtectionSessionToken\";s:64:\"6a37a4b87302839b4008ad7cbf7abe6a19599676ad618d97e23f67c96b636f2a\";}');
/*!40000 ALTER TABLE `be_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `be_users`
--

DROP TABLE IF EXISTS `be_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `be_users` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `disable` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `lang` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `uc` mediumblob DEFAULT (NULL),
  `workspace_id` int NOT NULL DEFAULT '0',
  `mfa` mediumblob DEFAULT (NULL),
  `password_reset_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `usergroup` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `avatar` int unsigned NOT NULL DEFAULT '0',
  `db_mountpoints` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `file_mountpoints` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `realName` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `admin` smallint unsigned NOT NULL DEFAULT '0',
  `options` smallint unsigned NOT NULL DEFAULT '3',
  `file_permissions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `workspace_perms` smallint unsigned NOT NULL DEFAULT '1',
  `userMods` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `allowed_languages` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `TSconfig` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `lastlogin` bigint NOT NULL DEFAULT '0',
  `category_perms` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  PRIMARY KEY (`uid`),
  KEY `username` (`username`),
  KEY `parent` (`pid`,`deleted`,`disable`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `be_users`
--

LOCK TABLES `be_users` WRITE;
/*!40000 ALTER TABLE `be_users` DISABLE KEYS */;
INSERT INTO `be_users` VALUES (1,0,1775715088,1775715088,0,0,0,0,NULL,'default',_binary 'a:6:{s:10:\"moduleData\";a:5:{s:28:\"dashboard/current_dashboard/\";s:40:\"6df3633f2c87b76ac19db50c36e9de0007582c7d\";s:10:\"FormEngine\";a:2:{i:0;a:2:{s:32:\"86205c5935270b8ee413592ec1b62292\";a:5:{i:0;s:25:\"Main TypoScript Rendering\";i:1;a:5:{s:4:\"edit\";a:1:{s:12:\"sys_template\";a:1:{i:1;s:4:\"edit\";}}s:7:\"defVals\";N;s:12:\"overrideVals\";N;s:11:\"columnsOnly\";N;s:6:\"noView\";N;}i:2;s:35:\"&edit%5Bsys_template%5D%5B1%5D=edit\";i:3;a:5:{s:5:\"table\";s:12:\"sys_template\";s:3:\"uid\";i:1;s:3:\"pid\";i:1;s:3:\"cmd\";s:4:\"edit\";s:12:\"deleteAccess\";b:1;}i:4;s:73:\"/typo3/module/web/ts?token=14e03af7a4cc077c0e5535181e85a0d9f399ba42&id=1&\";}s:32:\"1302ddf7ee7cba7d6024461a678d8e3b\";a:5:{i:0;s:25:\"Main TypoScript Rendering\";i:1;a:5:{s:4:\"edit\";a:1:{s:12:\"sys_template\";a:1:{i:1;s:4:\"edit\";}}s:7:\"defVals\";N;s:12:\"overrideVals\";N;s:11:\"columnsOnly\";a:1:{s:12:\"sys_template\";a:1:{i:0;s:6:\"config\";}}s:6:\"noView\";N;}i:2;s:79:\"&edit%5Bsys_template%5D%5B1%5D=edit&columnsOnly%5Bsys_template%5D%5B0%5D=config\";i:3;a:5:{s:5:\"table\";s:12:\"sys_template\";s:3:\"uid\";i:1;s:3:\"pid\";i:1;s:3:\"cmd\";s:4:\"edit\";s:12:\"deleteAccess\";b:1;}i:4;s:73:\"/typo3/module/web/ts?token=14e03af7a4cc077c0e5535181e85a0d9f399ba42&id=1&\";}}i:1;s:32:\"1302ddf7ee7cba7d6024461a678d8e3b\";}s:57:\"TYPO3\\CMS\\Backend\\Utility\\BackendUtility::getUpdateSignal\";a:0:{}s:6:\"web_ts\";a:1:{s:6:\"action\";s:25:\"web_typoscript_infomodify\";}s:25:\"web_typoscript_infomodify\";a:1:{s:23:\"selectedTemplatePerPage\";a:1:{i:1;i:1;}}}s:14:\"emailMeAtLogin\";i:0;s:8:\"titleLen\";i:50;s:20:\"edit_docModuleUpload\";s:1:\"1\";s:15:\"moduleSessionID\";a:5:{s:28:\"dashboard/current_dashboard/\";s:40:\"fe9bfd9542cd58d21ee51f38ec4d1302b8375bab\";s:10:\"FormEngine\";s:40:\"0d4e48e4bd40fcd5f23e8c8af08003e5c8ba5f94\";s:57:\"TYPO3\\CMS\\Backend\\Utility\\BackendUtility::getUpdateSignal\";s:40:\"0d4e48e4bd40fcd5f23e8c8af08003e5c8ba5f94\";s:6:\"web_ts\";s:40:\"fe9bfd9542cd58d21ee51f38ec4d1302b8375bab\";s:25:\"web_typoscript_infomodify\";s:40:\"fe9bfd9542cd58d21ee51f38ec4d1302b8375bab\";}s:10:\"inlineView\";s:111:\"{\"tt_content\":{\"NEW69d74c6b14a76155392438\":{\"sys_file_reference\":[1],\"tx_bootstrappackage_carousel_item\":[1]}}}\";}',0,NULL,'','web','$argon2i$v=19$m=65536,t=16,p=1$TGxMZzlEdW5uRTlrMk83eQ$rMR5sH+AdNIB1KHVHZqDkwQBE0QARr1QDaXMiidx0fA','',0,NULL,'','','',1,3,NULL,1,NULL,'',NULL,1775718789,NULL);
/*!40000 ALTER TABLE `be_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_hash`
--

DROP TABLE IF EXISTS `cache_hash`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_hash` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `identifier` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `expires` int unsigned NOT NULL DEFAULT '0',
  `content` longblob DEFAULT (NULL),
  PRIMARY KEY (`id`),
  KEY `cache_id` (`identifier`(180),`expires`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_hash`
--

LOCK TABLES `cache_hash` WRITE;
/*!40000 ALTER TABLE `cache_hash` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_hash` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_hash_tags`
--

DROP TABLE IF EXISTS `cache_hash_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_hash_tags` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `identifier` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `tag` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `cache_id` (`identifier`(191)),
  KEY `cache_tag` (`tag`(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_hash_tags`
--

LOCK TABLES `cache_hash_tags` WRITE;
/*!40000 ALTER TABLE `cache_hash_tags` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_hash_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_pages`
--

DROP TABLE IF EXISTS `cache_pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_pages` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `identifier` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `expires` int unsigned NOT NULL DEFAULT '0',
  `content` longblob DEFAULT (NULL),
  PRIMARY KEY (`id`),
  KEY `cache_id` (`identifier`(180),`expires`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_pages`
--

LOCK TABLES `cache_pages` WRITE;
/*!40000 ALTER TABLE `cache_pages` DISABLE KEYS */;
INSERT INTO `cache_pages` VALUES (6,'1_ad56e271f0c4c366',1775914962,_binary 'xú\Ìkè\€6\Ús˝+\ıÄ∂@eΩ¸í\◊\ˆ]≤…•IõfõMØhØá%Q6≥í®ä≤7\»ø!)…≤,{\Ÿ&A±˛`[ú\·\Ãp$á\·±eé\ﬂ\Ò\Òp¨•xN.h†ù–±u\"K|ñ\‰$\…5x≤Ü∂Ìéµ…É\«/O_ˇz\ˆ-\Ú8öu&\‚E8ôO5í\Ë?ük¢å\‡`\÷A\ô\ƒ$\«\»_\‡åì|™-\ÛPFg\Ú@\◊Q\ÁãGòì\0±\ÂÇÄ\ÍK=b,\ÁyÜStÜ˝Kêy\Ùà$opL\Ù=\Às§\Ô<\Âc\√XØ\◊]Ø¨†ß™B\◊g±\—\È|\ÒzA9Zè”ú ¯õ≤5…Ä\–S¨tDû“å&sîñF\Âqñ<Ä\Í\ÍafÑ ñíq∂\Ã|ÇNï^\–ú\0\√X¸˝wÜc≤f\Ÿ%•9\≈Q¥A~FpÆ8~èyJ2t~âq∂`oNQü$B\À$\0\ÿ\”6ûû˝–≠±\ˆY∫\…\Ë|ë#\ÀuG∫m\⁄\ƒ\¬&±.z\Ú\ƒ\·î% mFj\’\0TK3î®\‚\Át\rY\'$\„¿\ÊY≤,\∆9‘ì\Úkg\‘[™Çº\“ræIô\”e\Ÿ\‹\Ë\Ë∫0^DìK†M5\nu4¥\»H8’å\Ã¡\ \‹pΩëå\ÿ\·\–!æ\Ôå0\ˆà\Ì\€wn\ﬂxµ∏‚ï®ﬁÖ/\r\‰bPß±JÇnL˝åq\Ê]\…ú*ßyDfX{b®ˇ\Â]BLù¸±§´©\ˆV_b\ÏüB´ºàh®\\‡©\ˆ\Ï…îs¢ïµ0\◊Tõ\–\ŒYV\√T\⁄?}q\ﬁ¿]Q≤NYñ\◊P\◊4\»”Ä@Cà.æ-ÕØsGdj}ã¿oiºåÀÇ’åy\‡ø5öú\·\Ì∑!ã\"∂n\‡\∆Ã£0\"ûé\”T\˜qäwô∞f˚õ70 TÅ_jª¶\‰˘&\"|AH^T\Z>\'qjñ≠b≠5#∫‹∞G=ª~\ﬂ\È\ı\Ò\–vg˙N\‡x\ﬁ\–&|åI8∞F&\ˆ<8t\Ì±˙§gè0˚\·\»3†EÇR\◊\Á¸ü\÷p\ÿŸ£˛`®°òO5&—Æõ\…*º\0º\‚ÀàI6\'Å\Óπ~8∞áæèáCøáG!åF=\˜l<]}\‘\˜{\ﬁ 0m2t=≥\'\‹\÷uâ\Ÿ¯é=ÑÉJæ°5∞\ˆ]\À\Á¸ÄX\Ó9\ƒ˘}\”q¬æ\Î}\‚:#\€rL}4\¬\Óê\Ùù°\„\ˆ\ƒ\Zl:ÅkÖV\ﬂ\Ï\r˙Ω\∏|\ÍSì\“\«	K(xe)§à$àw\Z{lŒ∫\˜ª\Ÿ\⁄-3Tè>\ÒX∞A4òj©>AK¶r\‘\–-$~\"≤\"ën\ \·`)äM‰Å£ê$à\Ü-s= !^F9\⁄}îé–ï§ú≥TõMxú©¬Çç`≠{sÅ+\—\ı[\’\Ùª§Dt-b\»*\∆û\‚8ΩB\r¨É	r*-U\‹%oa \ÿ<\∆\≈\ÙéñNŒ†/ÑDØO_F^Whêd«àˇB–íã\Œ[¿¯m˘\ƒ\‡R†˙cåvF`\…Kûb¯Éqd	C\ÿ\ÕI.fè\ÅÇHFI£å0ñ∫∑ï4†<¶¸®æü≤\—¸¡m9`Ÿá°ˇP |®\∆ílé1yL|à9r[\Ú\"^èëˇÅ\‡,A1\Àn\ÕAˇ17•´¢˚Es\Í\ÎEH‹ê∫ò)£MaVsSö)O¶b*sDfòz≤¯¶î3≤bójî>L⁄º)Uû\√¸∆øSí\Û\ÒU*∏9QºÜ\Ÿ¯¶ïõS\’¡mHgd\„\Ë|4 ≠-\Ìb`©˘çä\œóÉÕä\Ú•ò¡\Î\Z@x\Î!\Ûó\\XQs:ø§©Æ\‚R\rú_∆ò&	\Ãg\ÁJá≥äf’ò\Ÿ9T¨@E[\‹z´%≤Ågw&ñ,.ì∏+Ö*ˇzâBòFä¿?\"ê¿C\n\Ô∞<[;äâç\ÍN\‘\ÙDp)G\‹r!ƒ™XX¿\√Âèækø≤¥úÆè\Ãuô°îrÆ¢¸µ6Sjr¿£˙ß\Ùè\ŒVóQ/πX˝A1≠fíZ\√\Zí?ç\Ámt\Ùfrz\"\“<ò\Â\ÒÃøQö&\ÿr£\ »ãÑº\ÀWs\r\·≤	\È6ÇGD\¬9\’˙0\ÌTië3˛ÜçwÆñõ&+íA}Wí?+\Ë\›E:\“\r;ù=ÄBùÉ#\Ì6-gs\»∆Ñ_DNπhò\ {v—áyº@Æ§k©Bæ\ﬂ\„@\ﬁO±\ıåE\\µks8\–-Å\0	q$®\ \“t\Ÿ¿k\…\Ìy©\Íä[¢´\‹|€π™v\‘\’\")@≠V/vª@M\∆lS\‚*öî\n à®T2\€s¶NÉØ*ì,£F\‡ßÖ˚U\ˆ]ª2¨\Z3¶\»qã∞6>°ôíänkGqã˛a¡br±&ù\Ã\À?≤õ:^\ı\ˆ@\Â†\À,ì\Î\ èV8¨≥+y5}Vµ.\'oõ£`\€\Á;\–ﬂïH\«\Ÿ7F¨}8><\\´6\∆K∂N\Ùò$\À+⁄¥;V∂\À#gE\Ì†à\ŒZ¬™U\⁄\œ7rúkE\ˆD\ﬁr:∑ùáBÅ\˜±SÅ˛±”ªV\Ï$d\Õ\ÔC\Á\ˆ°\Û#\Ë\Ô>r*\–\ﬂ\"r˙◊äút\ÈE¥X|π†[\–\ŸVç\˜qTÅÆGc\Õ\⁄sßFgÄMf\Õ\ jß\∆P\À*Õ•µ\ÍS\—¿jØFÆ\…\·ñlª∂±O™\ˆT—´vp∆ñúD∫µ\Îûe\ZYÄQÖÇºàG4h¯sôiØ3úNµ<[ÄgP≥5 Jö\‰$[a\»w˚¶i\Ó\‚@í.\ˆ~\Â˙\Â.D∆õ\0Ñ˚MÖ?o\≈\ﬂ\‚6ñ%ö¶™ØGï-Ü¸zo\’mGôüy°h\‘¡((\Z+˙]Ñ\’Aám\√E\·Œì^\Ï@r±V\‡l\”\0ãeôr\Ò \À›Æq\ﬂS\Í\ÈÇt\¬\ƒ:˙A<πs<\’#(œôÉ∞\Èí\Ì9Qã≥\◊?G:µZP˙j\ı8±˚+DMπÑ©W¢5/‹è\‡f-K\ﬂ\Ó6B:∂\–xÕá[‹¨\\Û|>\◊+º7—ëœΩâ>k¿\«\‡so¢|>\˜&˙ ¿\«\‡so¢è¯Pe∑÷ü\»\…2JX‚ã≥y/~Z\ıüˇ\€\Èoø˛\ƒ^]û˝\Ò¸\"{\Ù\–{•øx\„\Òüæ˝< è^¶\·£?\”G\œ\ˆ\Î\Í\≈\œ\Ê\„á\⁄\Ï\Àc\ÛN\ÙmK\’>¸-≥\ËÎØåêFê\ƒ41†rv±L#Ü\√uﬂ§\ÛØæ9A\Ô—ø\‰\ÒK\Ù5\‡®\√¡c\‘“∑\ﬂ\0’øék+\ﬂ\·`\ÙI¯∫Æ˝I¯Z∂i~\Z∆Ωè¡xbH\◊?∂¥S[\⁄=\Ù\‘\ZIm\…[˚π°=Üá≥øÇ¿ﬁ∫C+≤X\Âk]°ò,¨=\‰\‚^\Œb\Ÿ@¯\Ù\Â∫Ø~ô\Î@.x3ï[UkuÆ¿\ŸY€Ç;\Õ\ı≠˙°ímQßbQ=M\‰\·ï\ÍºSiØÊÅß¢\\û\ÒçH\‚*éº\Úp˛\‰\·´\”\Ô.<2<}∂\'ÑDÆôÆ Öä\ﬂ\⁄i\Óçî™Æµµç-Å8\–K\„Qã*ul\€\Ã\‚\X≥ï{g\ Z\Ù8)En¥@\’\’\€q\–z\“\ÎÄsó2yìc\«=Z∞|-\„C‹Ø\’#∂\≈\ÎUû˘I\” àZ\Í|\Zy‰ï®ä≥\ﬂg@ﬂ´\»\œZB\ıv&.\Ïp°P\\+C\Úª6é\Ë¢\«+Jyä}ÄëêedøáÇë\Í \ÍXUêkä≠KtW\’9¥∞\‹^g{>≤\Ò\‹“É\\M\Ì\ÔV\ﬂ∏\«SNú1o\ÈJ?à\Õv\rˇ∏ª#C\€\«\√C\›\Ÿ;Cíå\˜õZ^∫qs%Ωe$«âí»Ö\‹_+9T∑í\Zªnªa±\›.vÆªa\"k\„ÍêÆ¸Søã\‰•≈©\ˆ$ôGî/Æh†:\r]\‡\ﬁzG≤—≥â\Õ¿\–¡≠ø√ú>W©nπ\ﬁ\‘W&\È\Ï\’2Iƒµ\ﬂ5\Õ[´\˜\ﬂƒ≠\‚\Í\Œ+ÿ≠8r{\·Å9/5uw.Å\ﬁ6$Y&Ní3q5XtBr>#å!Ø\”\Óê=z[˘&<\ˆ\ÓG~›âë6O\›\’\ÊgdF\Œ|q[ö&ó¸vA_ü,¥“™ù˛≠!\ËYM\◊˘ê\Âü{\Ë\ﬂ™∫E\ı\Ô™<±˘π\À–∫≠;\Ã_\€&\‚G&\√\ıYp%Môô\Z*∏ãw{«Ö˚ã\"yq¶\œeë∏\Û#Kã{Bµ´5\ıCA\€˙{w™\€\Í6P1YW\€\ﬂ\≈˝ëk\‹¡˙}áåzæe\⁄\‚r∫?0m\Ë⁄¶\€\Ôa”¥=\›y\ˆ\◊\˜›Åm\˜M\«\«Vé¬£cíÓõù+\ÿB@)\¬LI%Æ1\À\„2\‚\Ì\ÚΩ\ZV\ıöç\◊\‚f#ŸΩ±&ñC$\“I\ı\ˆ\ı\ÚQ\≈k\œ~|Mˇ\\í\÷N\\ÿø{ê¡.\‰Bù\⁄B{\ÍØÖ\‚O±ø fâ∑\ÙFc\ıﬁÉ\ﬂO_úˇ~\n\œ\Ôg%\ÊÔØàœ≤†z>\ÀÿääÉ \nPod\–NÄ<\Üë	«©|ÅHyã\ﬂ;cM\Ãa\„ü\Á\‚\’%_*ù±à˙õWd˝q∂èˇ/syå\ÎL≠úåKµåµˇ˛OrrAeB¸\◊x\Œ%©\ﬁ¯õ\'\’[L¯Ö]{ãâ*qDâ]/\Èâß^\“%Ωzâ%J˙¢\r\ÊX\„~!ñ\ÁT\È@î∫µR\—Dq\ŒCÅá\ÕJR§\—¡J\Ï\Ê\Õ\Ûã\¬)1K4\Œ\È\‡\ÌE\Û%\Â≤ÿÖ8_R\‡[M\Ó≤˘ñ}êΩÇmåT€üÇ\‘{©y;û\“∞Æ\’\Á?yˇ\njò\”'),(7,'3_6c72fb5e7aa1c688',1775914987,_binary 'xú\Ì]è\„∂\Ò9˛<µ-Y∂\‰\…gªH\ˆÆ\…!w\…\‚vÉ¢\Ëä¢lf%Q%˚å\‡˛{á§$À≤≠\›u6\Ì°=?\ÿ\÷p83\ŒpÜ\‰œÜÉŸØb6ù)^\—;/\Ÿ\Ãy© Ñ\'9MrûÜ\ˆhê˘ãW?]\›˛˝˙5Z\Áq¥\Ï\Õ\Âäp≤Z41æ1$å\‚`\ŸC\ô\«4«à¨q&hæ0ä<4]¿\Ë\Õ_ò&\Í}\ı-4@<A˘ö\"†˙ìÉæ\Â<yÜStç\…=HÑ¸˙ñ&ø\‡ò%\Ëû\Á\»\ﬁy*fñµ\›n˚~\’¡Luá>\·±\’\Î}uªfm©/XN¸M˘ñf¿\ËiV&bâHY∆íJ)O#äréK_@wÖ˝0\n3JOiÇ/2B—ï\÷zá`Àø\ÕpL∑<ª¢,g8ävàd\Áö\„X§4C7\˜gk˛\¬IÄ\"Fh\"P$¥}\˜\„\œ\÷w\◊o˚\r÷Ñßªå≠\÷9\Zzûk\⁄{Çx\ÿ&\÷GØ?Ç8Ç\Ò§\Õh£ ÉjYÜ2\n]H\Œ60êmB3l\ﬁ$!\œbúC?%èú\Ìå˘Ö‰µñ\Û] ù>\œVV\œ4\Â\‰E,πä\—\¬`\–\«@ÎåÜ√∫\√fYXû\ÔwÇ=á%\ƒq1\ˆ©\ÌMõ8olΩÅ^\¬\n\ÒFv\Ô√óÅÄr1®\”\⁄$A?f$„Çáy_±\0£\ Y\—\Â7>/\Úπ•z⁄º§ú&˝W¡6\„£Y` Öa˘5Pi\¬\„\Õ\Î\rV‘®z%0_cEA8\ÁYS´ˇ\Í\›Mw\√\Ë6\ÂY\ﬁ@›≤ _/\n#°¶z¯∫öS\—\≈\kÜ\À\‚\"Æ\0-™\˜¡Ä4X\√«ØCE|\€¬çπ\œ\"`D}ß©Ipäô\\ˆ¯8_µ0¿WÅa\Zás)\Ú]D≈ö“ºûQ5\Û9çS´ú\⁄\⁄\ŸJ_≥B†+,\€˘\ÿ#cg4\∆S\€7$N\‡¯˛‘¶O\∆4ú\›\ˆ}2ùz∂Kác:≤•I∆°\Î[0\"I©OÑ¯\Àp:ª∂;ûL\r”Ä\·Ö\ﬁ$\«\ı4Y•ÄŸÉÉY1\ÕV40}èÑ{JûN\…ª!û∏\ÓhÇ˚6ûÑû\Èé\…»üõN=0ív\Îyt0û«ûL\¬I-\ﬂt8±\'\ˆs\ÀG&$†\√!9\‘q\…x\‡8\·\ÿ\ÛÉ1\ı\◊:\”u±7•cg\Íx£	N(8Å7á\„¡h2Ö\›\Ú\ÈOCJ`ø©\Â[\Û,¢—ö–è{\È∫áC$8\·	ìÆp§\¬j¡büØx\ﬂ§üm-,˝Uv¥tPò˚<\ÿ!\0s¨2],T\‡1$\"∫°ë9T•ê\‡\Ú¡\‘hDx§ÃÄÜ∏àrt¯®L9`E9\Á)ƒÇ«•ñl$k\”_I\\õ§2\Ùo›ìp~œ®\\ùd\‘+CòHqÇú\Àu•\—l\¬$\ÊL\∆=\r\Ó”èKvØ\ú˘˙G8§3K\·$\—\«\”Wæ€ó\Z§Y\ÒøQTπ˛\À6q)üåT\ﬂ\≈\Ë ∂KQ\ÒîBQQ\Ê≠hÆbªOEé@A4c4Å\0\n\"iE°©§1ù˙˛é\Áà\Â/.\ÂÄ\’*\‹Aˇâ\[5\–d\◊\≈\‰%\‡x\ÙR\Ú\“iª»ø•8KPÃ≥ã9\»†ã\√S\Èj\Ô\Ó¢\Ëc¡àY∫\ƒ©\Àd£ã6É\ƒ\Ë©4Sñ\Ãd6\‘!3dØ<~*eX§˘Ωé\Û\ÁIûJU\‰ê!ëg%qÇR¡”â\‚-$\Ùd¶ª+t\Í\‡\“]Å\ƒ8zã;Ω|∏ß]ñ:x®oT~\Ê∏\n6&\nπ	0\◊,\0\˜6CN\n!gQÖ9S‹≥\‘\‘~©£\ÁbÃíR\‚ï\÷·≤¶Yfyù\‰+Q\—∑9jÖl\·Â≥â•¿\’>\A°J\ƒ\ﬂ_¢Q\È¯I<§\Ò\ŒÀ≥üGô\Z\È\ÂDß\'íKq´B\Ó1k∞úW?\Ê\·¸U\–*])\◊XòjìSTÆ¢\Ìµë©H59\‡Qˇ3\œ\⁄GoØÀí®ü\…\Ì\\\ÛA3≠≥9£5ä?ãWß\Ëò§sf\"wäêÍâå<iß\'\Ÿ\n´\ﬁ‘ó{˙æÿ¨Ñ#ÿè(≥ë,@8*\˜¨câ´\ﬁX∞gh\Õ\Ò¡\√\√r≥dC3ÿÉ?ó\‰oJz\œ1Çû2\√^\Ô®A7\¬F<C:Z\ŒW∞üìvE8r`zÎ¨±\À5\Ã%¢4%ç\ÿh¡∞\Ÿ»èWÑ3Üï´g<z\\GÕê√Ån)8Hà#IUA#\–l	nOtd•z)>9So\Ô\˜ã´GS-ä\Ù:`\ı\Óp	4îœ∂%ÆΩI´†\ÚàZ%\À#c\Íµ¯jòí†àZ#Äü¶w9\"\Ùh l≥\Z\ÃLHë\„\¬\÷\ÿ¯lì¸H\ÕTTL\€\Ë\ƒm\Ó;“©-a\ıG-S\›]/o\‘Zdô:\…\–\ÿ\Ÿ\·º\Œ\‰’∂Y=∫\\Óâª©\ \œ\˜†øë∫Ÿ∑\"\÷q;>\ﬂxæW#\∆OæMÃò&\≈c:åïß\ÂQY\—È¶à-O∏\’Ii?_\œq\Â9˙º\„r\◊AX\“˛g<(œä\œ‘Å\‘1\ÔÉXá<Zâ§±¸S9\–??\‰Lä\‘á;Ö˚ \\˜s∏—£NL~	U{⁄è†ø/°™n˙ü\ú\Ò£<\'-¸àï\'6_\Ëb∫ﬁ´\Òã\’Mè\£πUD\À\”Æ\÷\ÊœÇ9Y∂;\Î\ÎKü≈¥\œ\„\Z\«r\ı\Ê*ø™\œv™3≠\ˆ\·N	W\ÁY¶êw\Êß-≤rA]ﬂº˛\Ê˝\’\˜w>]û\ŸØ!GS˘%)T˛6nÆN\r¨9åSliTL\Áñµ\Ï2\◊^˚añe\ÌQùü5ï^rüW\"∑F†˚öß[gÖ\'Oµö\Í<÷êô©{\Ô8Åª¯\">\«˝Q≠fD\√S\ﬁ2æ#+ˇù§â!mçNJ¸w\‰Q$Oß\ÒX{hI~\Ÿ;6±\À,Lñ7ú1°PV\· \ım\ {\„U\∆\îÑ\'\÷Xm4\‰=Ü\„P2í\‡\‘$\È\‘<e\”\ıa\…i¸\”}\ˆg¡≠\Á+\»\√‘∫xüú\‡\'5\Ò\‘\'\Ô\”N,•øâMªñ}<ä]Gú;\‚x>\Óë}6$\≈¯x®Uôƒìá´\Ëëäë;ïT\Í\nåV≤p\Ë˚V\\†áåÉ\ﬁ¯\\ÿD=5k	ë™\ÛZØìU\ƒ\ƒ˙ÅQ\Í\Îü\˜\‚l™µº\…D\Ê†\Èl\⁄rû\”\Ác/ue\‡S\rfû.\ﬂI\"K%∑,_ÔßÆ¨˙ëïòuù \Ã[y\«p\Á\√t\ﬁeA,π!Öå>C	ó\Âîr%RIçúUÇx@∂≥\¬\Û)<éjJ%ø˛\‹J\€\◊ù\⁄¸å¶Qp\"+Laó\".\Û¸f\∆píV„∫£Å\0#\—6ùnwˇ\“˙“™óE˝ØY \Òò\œs∫\÷#h]∂£=\Ÿt*\Ô»àõ©p-Mµ=µ¥sóW\Û˚K}A2E™R†äá7\n$ã¥,åh\‘44\ˆ˝è.[\Î\Îg]˛Pf\Ï–Å•yya˛à≤\’);\‘ë\·¿ñ\ıºd2∞\…‘≥\ﬁxÑ\€7â\Î±xÑx\€ÇáA8\√ù\ÌˇrPµ*T\",µT≤nSm\ı\Â\Í]Ña˝j¬≠,\Âê=ö\Ú¿F!Ω¨\ﬂ8\–/®\◊f∆õoYBni\„%û\rfø~Çñ\…aÀù<\ˆŸ∑é\Ù{∑R\ÒWò¨©l\ 7&F\ÓLóä∏zw\Û\·\nœá\Î\n\Û\√{Jx\‘\œ\◊\ﬂ0YJ¢ågÜ∫\ﬁ0^}`°	«©|Î¢™|vßRbgf\»L\ˆ\Œ\ÒM.Àµ+\∆t∫\Ê#ª\˜tr∂õ\Õ˛π:É∫Çπ\÷V&î^f\∆?˛©8y†3)ˇ-^	E\n\»fÉó\ı´\‚\ŒVB4!éÑ\ÿM»®\ÒzàÜå%d$%\Ã±w!ã\Ë\›PB\«\Í5†r@≤A7O⁄ùî\0”≥ùT≥\€\‰≠\»x\0q5\‰M E˛§0T=.ïbΩ\·\»\≈~˙7…Ω˘\∆'),(8,'2_a52662ae64675277',1775914989,_binary 'xú\Ì]è\„∂\Ò9˛<µ-Y∂\‰\…gªH\ˆÆ\…!w\…\‚vÉ¢\Ëä¢lf%Q%˚å\‡˛{á§$À≤÷ªv6\Ì°=?\ÿ9úg83\‰œÜÉŸØb6ù)^\—;/\Ÿ\Ã~©ZOrö\‰<\rm\«œå˘ãW?]\›˛˝˙5Z\Áq¥\Ï\Õ\Âäp≤Z41æ1d\≈¡≤á\‡3èiéY\„L\–|ayh∫\0—õø0M\‘˚\Í[,hÄxÇ\Ú5EÄ\ı\'}\Ày.\Úß\Ë\Zì{\‡˘;\Ù-M~¡1K\–<œë	¥\ÛT\Ã,kª\›\ˆ˝jÄô\Í}\¬c´\◊˚\Ív\Õ\⁄R_∞ú\"¯õ\Ú-ÕÄ\‡”§L\ƒë≤å%+îRûF\Â	`ñæÄ\·\n\∆afî\"û\“	^dÑ¢+-\Ù\'@0ñˇö\·ònyvHY\Œp\Ì\…(\Œ5\≈∞HiÜn\Ó1\Œ\÷¸Ñì\0Eå\–D\n†H\Ë˚\Ó«ü≠\ÔÆ\ﬂ\ˆ§	Ow[≠s4\Ù<◊¥\ˆÒ∞ç¨è^v\„	põ\—\∆0\0—≤eÜêúm`\"€Ñf»ºIBû\≈8áqäπ\⁄\Û›ê\◊R\Œw)w˙<[Y=”îã±\‰0FÉ¡≠3\Z.\ÎXeayæ;\‹	\ˆ\\:î\«\≈ÿß∂7\rl\‚Lº±\ıF	+\ƒ9º_\Z\–\≈ Nkì˝òëå\Ê}Eî*gyDó\ﬂ\Ûò\Œ-˝øßµK≤i\“l≥0>ö6a˝SòïQï\Zº0ﬁº^\–`EçjTÀµ0VdÅsû5 µ\ÙØ\ﬁ›¥`7ånSû\Â\r\–-\Ú\ı\"†0j™áØ´\Â7¡]øF†∑,.‚™°Ö5\„>\Ëo\'e¯¯u»£ào[∞1\˜YÑ®o\‚45	N\Ò\·$ﬁû\Á´òJ\"\"\–K\„p)Eæã®XSö\◊™>ßqjï+[\€ZijVxÖeª#{d\Ïå\∆xj{Å\„Ü\ƒ	ﬂü⁄î\‚	¡òÜì°;¿æO¶S\œv\ÈpLG∂‘à¡8t}f$1\ıâNßc\◊v«ì©Åb\Z0º0¿ò\‰º\Œ\„Ujh=ÿó\”lE\”\˜H8±ßÑ\‡Èîå∞\‚âÎéÜ¿∏o\„I\ËôÓòå¸I0∞\È\‘\Û#©∂ûG\„	q\Ï\…$ú\‘¸Má{b?7dB:\‚ëCóåéé=?S\œq\Ì°30]{S:v¶é7ö\–\·Ñ\‚Åx\√p8å&\„Qxö?˝ip	\‰75\ÿ\ÁE~8Çû0\–\⁄\nHZ\Z\Ï,\ˆ˘ä\˜}A˙\Ÿ\÷ZÉE\ qñ\ﬁ\ı\Á>vàÄ \Ãv°<ãi#˘\—\rçÃ°rÖl îâ&AÑw¿Ç\–Qéï≤l£0\Á<5ñsó∫±$#Iõ˛J\¬J\Á#ß´ÎëÑ\Û{F\Â\ˆ#\›Z\È£Dä\‡\\\Óçnñ)g“±\È\Ê>˝\Œb\˜\n\Ô¿\\;¿78*¿\‰ú\…X2\'ë>ø≤Œæî \ÕN!ˇEÖêº\Ïó“âA\Ì@\Ùß8O )*ö\“EÇØ)¿\Õ¿˙†Õï\Û\ˆ©\»àfå&\‡!¡ÉÄ´¨0\Ù/\Â4`\"f‚§ºø\„9b˘ãK)`µœû¿ˇç¯≠h≤;E\‰%`w\ÙR\Ù\“fO°Kqñ†ògSê¿)\n\Á\‚\’\÷}\n£è#figbó\—\ƒ)\‹\"üsq¶4ô\…p\Á\œû\Ú¯\\Ã∞\r\Û{\Ì\…F=8´\»!\"œä2\‚?&Ç\Ûë\‚-D\ÏÑûª+úî¡%®3∫éq\Ùü¥\Ú\·w\ÈXjÁ°æQ˘ô\„\ \Ÿlò(dîoÆY\0\ÊmÜúBÆ¢rs¶∏g©©\ÌR;\œ?ƒò%	ƒº+-\√eç≥û\Ã\Ú\…\rVÇ¢=ls\÷\n\ÿ\¬\ÀgcK5Wâﬁ£LïÄø?G!Ñö\“\O0$·êÜ{òü˝:\ \‡Go\':<ëT*è[2â¨õ\Â\n¯∏˙1◊Øj≠¬ï\ÚqçÖ©≤ò™A\≈*Z_ëä#†\Z\ı?\ÛA˝\Ë\ÌeY\"\ı3ôØ54\—:ö3Z´°\Ë≥x’Ö«å ö3ô\nB§\'2rV*\'\…\n´\Œ\⁄À§Ω/6+\·2•6í0GeR∫0\∆\Í\‘…Ä¨†µ\∆è\ÛÕí\r\Õ \…~.\Œﬂî¯ûc=•ÜΩ\ﬁQá\ÓÑL;E:úZ\ŒWê±IΩà\"ú\n91ùk\Ër\ÛE	(UI6z0§˘\ÒéÉp∆∞2\ıåGB\œ\Î®b8ê-	q$±™\÷d¡≠¢âé¥To≈ù1u˛æ\ﬂ\\\ı<öbQ`\‘©wá[†°l∂\ÕqmMZïE\‘\"Y)SØEW∑)ä®5¯iZ\·\Òê#DOnÑ,´AÃÑ9\Ó`∂Ü\∆v…èîLÖ≈¥çì∞\Â˛†í∂ìÄ\r\ÓTFX˝Q\€\¬\Í(\È4Ü\À;µûY¶é,\Ú¨xÑ\“√í{îT[s\ıs˙±\Ìª>\Ú0\ÍQ†C-gh,ˇT\Œ\Û\œm÷â\Íò\⁄\Ìu}\’pLA\∆”Äo3¶I\Òàl7?*î\Í\Óäÿ≤\√;π˝|\Õ\Õyíπ\È√ï\À\Ì\Ì?chz\√ˇ,-\Ì)¿G°æ\ÿN∑üØÌåûd;	›ä/¶sπ\È¸\Ú˚b9u\◊ˇÑÂåüd9i\·G¨<±˘b@\–\ı^å_\Ï®\ÓzÇÕ≠\"Zv\'\\≠\‰œÇ5Y∂\Î\ÎKü≈¥\œ\„\Z\«r\ı\Ê*5©\œv™3≠\ˆ\·NŸÆŒ≥L!/\≈N[diÇ∫æy˝\Õ˚´\Ô\Ô|∫8≥¡^Éè¶\KT®¸m\‹\\uM¨9ç.≤4	*¢sK≤Zô\ÎØ˝4ÀÉ≤\ˆ,è\ŒœöB/©\œ+ñ[3\–c\Õ\Ó\«\÷Ya\Á©VSú\«23u≥}†Pê\≈\ÒC‘ü\‘kF4\Ï≤\ñ\Úi˘\Ô\ƒM)_\‘y(\Ò\ﬂ\·Gïàú\…N„±∂\–˝≤w¨bóiò,`x@ÖBYfÉ‘∑)\ÔçW/¿RûT≠∞\«\Ë£!\œ\Ëq;%!\Ÿ|B\ı\0â:5ªt˙±1,\ÈÜ\Ô≥?n=w\Ï èc;EªsÅ\œ\Í<¢©Nﬁßul•øâ\Ã	r-˝xπ~\Óà\‚\√~\Ô\Ì≥)\¬\«S≠\ $ŒûÆ\¬WD\ OTH\ÓTXPQ®+0Z¡¬°Y\ÏcX}\Êá\€0F\„ÉG\ı–¨D™êkaºNV\ÎG&©oJÿãÉ©\÷\Ó&„òÉÆ£ñá)}>\ÍRW˛ù´/\Ût˘æHY\nπe˘zøreÕè¨¥¨\Î\0a\›\ +Ü;ñ\Û\ﬁ\–\ıB	\Ï∏!ÖÄ>C	ó\Âír#R1ç\\UbxÄ\ˆd\Á94éjF%Ω˛\‹J€∑\'•˘-£\‡DVêBí\".3¸f¿–â´q\€\—\0ÄºH¥UÁ¥µ\È˝?\È\’€¢˛◊¨èx\ \Á9M\Î	∏.Kh;ª∫Ç\Òq3Æπ©≤SKwy3øø\”$\„Q§\n*x£ödçÉj-\Î\"\Z•\Õ\Ûå˝¯£ª\÷˙\ˆYW?î;`i^ﬁó?°.uJ\∆uGd8∞e¡.ôl2\ı\ÏÅ7\·¡¿\ˆM\‚˙C\Ï!\ﬁƒ∂\«á\‡a\Œ0ÑGg@˚øî•JKÕï,\€Tôæ|£@Ωk0¨_=∏ïï\\\–dèfÜ<ØQ@/\Î7\n\Ù\Í\ıÑô\Ò\Ê\«[ñêÖ\⁄xâgÉŸØü†gr\ÿs\'O}\ˆΩ#˝\ﬁ√≠¸&k*˚ÜÚçàë;”µ\‡Æ\ﬁ\›|∏\«\Û·∫Ç¸\ûû\ı\Ûu\∆7LVí\0+ÄQ^\Z/=\–œÑ\„TæTQU6ªûdÿô2é}Ös|ì\ÀrÏäÆÉÆy\ƒ\»\Ó=]¡~ú\Ìf≥?\∆EÆN†Æ`©µí	%ñô\Òè*JàL≤ãWB°Ç˘±\Ÿ\‡e˝fá∏≥\Õß\ÒÆán\…ß\Ÿ2ñ-#\…\Ò`fàù∏YDÔÜ≤u,[ΩF´úê¨B\–›ì\ˆ \≈¿\Ù¡A™\€m\“Vh§¥\\\›\Ú&ê@üÑ™∆•¢¨7y \ÿOˇ3\„\Óv'),(9,'4_3d2a16081acbc4cb',1775914991,_binary 'xú\Ì]ì£∏\Ò˘¸+¥$I\’a¯º∂Sw≥õª≠€Ωõ⁄ô´T*õö l\›\0\"\Ïu]\ÌOKå1ff|s\…V≤~∞ç\‘\Ínµ∫\’\›RÉ\Á\Êh˛+ü\œ\ÊZä\◊\‰é\⁄K:øî->Krí\‰\Z<ô\÷ÿ≤\Ê\⁄\‚≈´üÆnˇ~˝\Zm\Ú8Z\r\‚E8Y/5í\Ë?\ﬂh¢ç\‡`5@\Y\ƒ$\«\»\ﬂ\‡åì|©y®;\01Xº\–u4¯\Í[\ÃIÄXÇ\Ú\rAÄ\ı\'}\ÀX\Œ\Ûß\Ë\Z˚\˜¿\Ú\ˆ\Ë[í¸Çcö†Xû#h\Á)ü\∆n∑z\’\0=UÜ>ãç¡\‡´\€\r\ÂhG<NsÇ\‡o\ v$rÄOë\“MxJ3ö¨QJX\Zî3ƒÅY\ÚÜKáQòÇXJ\ƒYë˘])π†w8Ç±¯˚\◊\«d«≤{@Jsä£hè¸å\‡\\Q¸\Ûîd\Ë\Ê\„l\√~A8	PD}íI\0}\ﬂ˝¯≥\Ò\›\ı\€aÉ¥\œ\“}F◊õôÆ\Î\Ë\÷»ö\"∂ë\r\—\Îè¿ß,n3\“¿ Zö°å¿?ß[ò\».!2oíêe1\Œaú\‰G¨vFΩB5‰µî\Û}\ \Ï!\À\÷\∆@\◊\≈\‚E4πå\—R£0FCõåÑKÕ∏\√VôÆ\Áågä]á6\Ò}\€¡\ÿ#ñ;,ﬂû∫\„\rå\‚Fà∑b¯æ44†ãAú\∆6	Ü1\ı3\∆Yò%	P™ú\ÊY˝Hv|a®ˇ•]ÇMù¸´†€•\ˆQ/∞\Îü¬¨ºàh®\‘\‡•\ˆ\Ê\ıík¢U£XÆ•∂& ú≥¨©§\ı\Ó¶ª•dó≤,oÄ\ÓhêoñÅâ]>|]-ø\Œ}ë•˘5Ω•qW\r-¨\Û@8)(\√«ØCEl◊ÇçôG# D<ß©\Ó\„O2a\Ì˘1∂nAÄ©$<Ω‘éóí\Á˚à\\r!yΩ†r\·sßFπ≤µ≠ï¶fÑÄóñ3\ˆ∞\ÎO\Ï\Ò\œ,7∞ù–∑\€\Ûf!x\ÍcL¬©Èå∞\Á˘≥ôk9ƒú\ÿN@#Fì\–\Òòë¿4\Ù9ˇã9õMÀôLg\ZäI@\ÒRc\Ûz\ZØB@\Î¡æåòdk\Ëû\ÎáSk\Ê˚x6\Û\«\ÿ	\Ò\‘q\∆&0\ÓYx\Z∫∫3\Ò\«\ﬁ4Yd\Êz£±P[\◊%£\…‘∑≠\È4ú\÷¸\ÕÃ©5µûõ?\Í\ƒ4\Ò\ÿ&∂\„OF∂N\\/ò\◊v,\”ÈéÉ\›ô\ÿ3\€Oâ9%xdÆöì\—x:á˝¸©OÉK ø≠˘\√+rm\’\ËN\»\«˚i\·¡v%\˜ä\„©˙8a	\ÙD®0G\ÿ4h\Ï±5z\‹f;#≥\„\Â\Z\ˆà¿\√î3ë,•˚\—\«H¸DdK\"›î~•\Õ#\‰Å∆ë$à\¯\‘\‚\"\ \—\Ò£\‘\ËÄn%Êú•0W™±$#H\Î\ﬁZ¿\n%d¢~\Îë>c\˜îà=J¯æ“ë\Ò\'(¿π\ÿ^\Z\›:¨eNÖ\˜S\ÕC\Ú<\ ˛ﬁÉMwÄoqTÄ]\⁄”â`N }<~i\¬C!Aí\ı!ˇA^@\Ù\ÒK\Èƒ†õ ˙>BGH\Úä¶\£\‡ê\n\E∞>hMr\È\·=\¬s\"%	∏Qp3\‡O+\√K9\r(è)\Ôï\˜w,G4q),7\„¸\ﬂÄ\ﬂ*\ÒÄ$˚>\"ØàvG.E/l∂˝[Ç≥\≈,ªòÇ\ÿ\0˙(<Ø≤\Ó>å\Ê\‘\◊Kìx\"vr\Ù\·¶=g\ @ì\≈\Ÿ\«3ƒ∞,~*fÿ´ŸΩr\˜\ÁQèûäïÁ∞•˚œä2b•õxV§xa}\Ò\È˛äΩ2∏uF\÷¿1é\ﬁ\‚^+7∏K\«R;˘ç\ \œW\ŒfKy!R}C0o=d~¡\≈*J7ß\Û{ö\Í\ .ï\Û¸Cåií@`ºÆ\\-j|\‰dV70Hl∞`õ≥ñ¿^=[≤π\ d™¸˝9\n!Ü\ﬂ√êÄC\n\Ó<?áuí\⁄NTx\"®T∑\n D¶Y7ã\p\ı£Ø_\’ZÖ+\Â\„s]¶:UÉåUîæ6\"!F@4\Í˙Y˝dY\"\ı2ë\‘5\—:¶\”Z´!\È\”x›ÖGè ö\”ë/B§\«3ˇI˘û Àç:µ/3˚!ﬂÆ5Ñ#HK§\⁄¿ô\ÎRõ@¸™\Ú+\rRá\÷\Z=<\Ã7M∂$ÉL¸π8S\‚{é§\Z\'™\“\Ò\Èxj9[CZ\'\Ù\"äp\ \≈\ƒT≠†\À=\Ã\„%†P%\ÿ\Ë¡ês\‰ß;\¬\≈\“\‘3q5Øìnà\·@∂$ƒë¿*[#êd∑í&:\—RµwNDWI˛asU\ÛhäEbÄQG§\ﬁoÅö¥\Ÿ6«µ5)TQãdu¢LÉ]\’&9(¢\÷\‡ßiÖßCN=∫≤¨1B‰∏É\Ÿ\Z\Zü\Ì!ô\nãniΩ∞\Â˛∞a1\Èlp\'3\¬\Íè‹¶˙á^ﬁ©¥\»2y†°∞w¿yô=H´≠≥jvπ»å˚±ä\œ\˜ øÅ˙…∑<\÷i?>\ﬂy~T\√\«K∂K\Ùò$\≈s:\ˆï\›¸»®®ª+¢´≥\Í\‰\ˆ\Ûµ˚Qñ£Sæò\Œ≈¶\Ûç\‡€©ª˛\'lg¸(€ëGÖóõ\¬\Úñ\„?cAyV|¶$\ÓI:&\—J¡¥’ü\ y˛˘!Sí®æò[ÏÉçøüπMenÕÉ˝/\Îb{ª>à\Òã€™ªaG£àV\›	W+˘3`MV\Ì¡\Íz\«Pg1\Ì\Û∏∆±\\=áÖt\ı\ŸNu¶\’>\‹)\€\Âyñ\Œ\≈\Õ˘\—iã®_ê\˜\ƒ7Øøy\ı˝ùG\÷\0ß7\ÿk\\—~â\nïøçõ´Æâ5ß\—Eñ$AEtaV\À!u\‡uòfyP÷û\Â\…˘YS\Ë%\ıE\≈rkj¨\ﬁ˝\ÿ:+\Ï<\’jä\ÛTBz&Øøè4†\n≤¯\">G˝QΩzD\¬.o)ﬂâñˇN\‹\ƒ\‡|£\ŒCâˇ?≤é\‰â\Ï4k-—Øß*vôÜâ*á3*äZ$øuqoº\ŒXñí∞§jÖ=÷á>≤åú∂\„P\Õ=\Z®‘©ﬁ•\”ç°I7|\˜ò\√Yp\Îπcy[\Ì\Œ~R\Á	Mµp\‚>≠c+˝Mdz»µ\Ù\„Q\‰z¸\‹	\≈\Û~\Ô\Ì≥I¬ßS≠\ $û<]âØà§ü®ê\‹…∞†¢PW`¥ÇÖc≥8ƒ∞*˚BmG£\ÒQ\Í\'öÖHV{-µ\◊\…:¢|\Û¿$\’\ÌO	{q0\’\⁄\›Ds\‘u6j9O\È\ÛQó∫<\©˙≤HW\Ôã$\ıí;öo+W\÷¸àrÃ∫X÷≠ºb∏\Û`9Ôµ≤™v‹ê@@ü°ÑâöJ±…òF,Ü¨C<B\€[\Ê˘\Z\'Ö•Ç\ﬁpa§\Ì[Ü^i~F\À»ô/\ L!I\·ó~3`\Ë\ƒ’∏\Ìh\0@^\ƒ€™\”o\Ì_zˇOz’∂®˛5\Î#\ÛyN\”zÆ\À\⁄ŒÆÆ`º\' nF\¬57Uvj(\„.o\Êw˙\‹\œX\…BÅ\ \ﬁ\»&Q\„ [À∫àF)A\Û<\„0˛‰Æµæ}V\’e¿höó\˜\Âè(^ù˘õ8c\ﬂY¢™◊üé,\ÊZ#w2∆£ë\Â\Èæ\„ô\ÿ\\\ﬂwßñ5\Ÿ>6É ∞\Õ\Ì˛rTª*î,¨W¢lSf˙\‚µ˘BÇYøüp+*π†\…\Z\œ5q^#Å^÷Ø®∑\‰;s\ÌÕè∑4\Òo$j\Ì%ûè\Êø~Çû\Èqœù8\ı9\Ùé\’\À∑B\W\ÿ\ﬂ\—gä\◊&\∆\Œ\\å∏zw\Û\·\nœá\Î\n\Ú\√{\‚≥,®üØ3∂•¢íXå\‚àV{	\ËÅ6x&ß\‚Õã™¸\Ÿ5\√\ˆ\\q\Ï+ú\„õ\\\‘lWtmt\Õ\"\Í\Ôﬂì5\Ï\«\Ÿ~>ˇc\\\‰\Ú\Í\nñZ)óbôkˇ¯ß§\‰Ç\»˚∑x\Õ%*òùè^÷Ø\;K2\—l±Eã\’lãª\Ÿ2©^\Zå\Z\ﬂ\ÛªêF\‰\Œ≠\—\Í6Z≈ÑDÇÍû∂Ifg\…nßI[¢q°\≈Q-o¡\‡\'	!´q	Ø\Îöc˚\È\ﬂ\Î¿˚í'),(10,'5_974993b02cc5b2f5',1775914992,_binary 'xú\Ì]ì£6\Ú9˛Z\ÓÓ™Ç±¡\ÿ\‡µ}ï\Ã\Ó%[\…&S;ì∫∫∫Ωö l\Ì\0\‚\ÿ\ÎJ\Âø_Kå1ffú\…\›V≤~∞ç\‘\Í/u´[RÉ\Á\„\—¸g>üÕµØ\…\r¥ótnøî->Krí\‰\Z<ç\Õ\…»ûkãØ~º∫˝\Á\ık¥\…\„h5Xà\·dΩ\‘H¢ˇt£â6ÇÉ\’\0¡gì#É3N\Ú•V\‰°\Ó\0\ƒ`\ÒB\◊\—\‡ãØ1\'b	\ 7\÷-\Ù5c9\œ3ú¢k\Ï\ﬂG\»€£ØI\Ú\«4Aﬂ±<G:\–\ŒS>7å\›n7\Ù™z™}É¡∑\ —éxú\Ê¡ﬂî\ÌH\‰\0ü\"•#ö\îf4Y£î∞4\"(gà≥\‰ó00£0#±î$à≥\"\Û	∫RzAoqc\Ò\˜\Ôé…ée\˜Äî\ÊG\—˘¡π¢¯\Ê)\…\–\Õ=\∆ŸÜ}@8	PD}íI\0}\ﬂ¸\ì\Ò\Õ\ı\˜\√iü•˚åÆ79\ZªÆ£õ#säX\ÿF6DØ?;ú≤∏\ÕHc\0ÉjiÜ2C¸únAê]B2d\ﬁ$!\Àbú\√8…èò\ÌåzÖj\»k-\Á˚îYCñ≠çÅÆã…ãhr£•FaåÜ6	óöqá9\Ã27\\\œ\Œª-\‚˚ñÉ±GLwòæ5um\„\rå\‚Fà∑b¯æ44†ãAù\∆6	Ü1\ı3\∆Yò%	0™ú\ÊY]®M\Úº0T\”@ô\‡V\'ˇ)\Ëv©}\‘¨É§\0\ËEDC•!/µ7Øó$X≠\Zï¿¨-µ5ï\‡úe\rH5	WooZ∞[Jv)\À\Ú\Ëé˘fêá\Ë\Ú\·\À\ \nt\Ó\„à,\«_\"0_\Zq\’\–¬ö1Ã∏ÅìÇM|¸2dQ\ƒv-ÿòy4B\ƒ\”qö\Í>N\Ò±ê	k\À\«ÿ∫ì\\ÃS;ûQû\Ô#\¬7Ñ\‰\ıº\ ˘\œIú\Z\Â\◊.Wzú^nò\Œ\ƒ√Æo[\œL7∞ú–∑\À\Ûf&!x\ÍcL\¬\È\ÿa\œ\Ûg3\◊t\»\ÿ&S\∆\»\œ\0â¶°\œ˘\ﬂ∆≥ôÌòé=ùi(&\≈K\r|J\»\ı4^ÖÄ\ÒÉõ1\…\÷$\–=\◊ß\Ê\Ã\˜\Òl\ÊO∞\‚©\„L\∆¿∏g\‚i\Ë\Íé\ÌOºi02\…\Ã\ıFaΩÆKF\ˆ‘∑\Ã\È4ú\÷¸\Õ\∆Ssj>7˛\‘\»xå\'±\ﬂYVhª^`\◊rÃ±5\“ª3b[3ÀùL\…xJ\\»\n\‹q8∂Gì©=	˚˘Süó@~[\Ûóê?\¬\«	K¿\Â¢\nF8\Z¨\n4\ˆÿö\r=\Ó≥ùë¸R7TXx,\ÿ#\Z\0¨/ôó2\Ã\Ë6?ŸíH\À¯Qà\Ê\Ú¿§HDxœä\\Hàã(G«è\“d∫ïòsñj´Öè+\’Xí§uo-`E$B´\ﬂz§\œ\ÿ=%b-1ÆX<\≈	\np.÷èF∑ìïS\ÂT\Ûê|Ñ»±Ö\˜\‡¥\‡[\‡x\÷\‘\Ã	§è\«/}t(4H≤>\‰ˇ ®\‡bµ}¸R:1®æè\–Q$íº¢)\‚%ûb\ÃZì\\Frè\ÅÇHFI\·\¬	\ƒ\Õ\n\√\RN\ c\ {\ı˝\r\À\Õ_\\J\À’∂ˇW\‡\◊j< …æè\»+\‚É˚ëK\—\◊\ÌCˇ=¡YÇbñ]LA¨}ûäWywFs\Í\Î•K<ªH-˙pSHÉûä3e`\…b≠\Î\„rU?3,\∆\Ï^\≈\Û\Û®GO\≈\ sXö˝gE±rπV§x\È{y\Ë˛äΩ:∏uF\÷¿1éæ«Ω^>>\‡.K<\‰7*?\\õ-\ÂÖH˘\ı\r\r¿Ω\ıê˘≥(√ú\Œ\Ôi™+øT1\ÙO1¶I	\∫\nô®\Òë¬¨n`êX`(:¿6•ñ¿^=[≤π\⁄\ı=\»T	¯\€sB\¬)øá!á\‹y~\Û(R µú®\ÙDP©\"nï@àe\›,f¿\√’è~<UkïÆîè\Ãuπ•©\ZdÆ¢Ïµë©5:†Qˇ\”\œ\⁄\«\‡†\À©óâ\Õ[\ÛA≠s:≠5í>ç\◊]x\Ùí:=˚BH¯x\Ê?i_\'\»r£\ﬁ¬ó;¯!ﬂÆ5Ñ#\ÿwH≥$Ä9\"v®KÕÜUm†4\ÿ¥\Ê¯\Ë\·aæi≤%Ï∏üã\Û7%æ\Áê` \Õp08\ÈPù∞\Ì\Œ¡êéE\À\Ÿ\Z\ˆm\¬.¢ß\\¶6\ \n∫\\\√<^\nSRÄçõä¸t\≈A8£X∫z\∆\"Æ\‰:\ÈÜtK¿AB	¨≤5\›¡\∆\‡V\“D\'V™ñ\‚NAtµô?,ÆJé¶Z$uD\Í\Ì\Ò®Iüms\\{ìRA\ÂµJV\'\∆4h\—UmíÉ\"jI\0?M/<rÇ\Ë—ç∞\Ÿj\”!Eé;ò≠°\Ò\Ÿ.\Òö©∞\Ë¶\÷[Æì~¿wrcX˝ë\ÀTˇ\–\À;ïÅY&O,î\ˆ8Ø≥iµmVIóìè\Ì(\ÿ\ı˘\Ù\˜ P?˘V\ƒ:\Ì\«\Á;œèjƒò ci¿vâì§x@¶\„X\ŸÕèÃä∫ª\"∫\Íp´Nn?]œ±\Â9\ÿ˚ñœÆs±\Î|%¯\Ÿw\ÍÆﬂÖ\ÔL\Â;\Ú§\Ò≥\Î\\\Ï:?Ä˛>{N\›\ıª\˚Qû\”<kø‹Åñ◊Åˇ? ≥\‚u£∆Ö‚É∞«îZG\⁄\Í/•∏}»±$™?ò\Û-å\"Zuo∏Zõ?¶p\’¨Æwu\”>èk\À\’2,§ç\◊g;’ôV˚pßló\ÁY:7\‰Gß-¢NA^ﬂº˛\Í\›’∑wYú\ﬁ`Ø¡GS˘%*T˛6nÆ∫kä\—Eñ$AEtaV\À!u\‡u≥<(kKyr~\÷TzI}Q±‹í@ç’ª[gÖùßZMuûjH\œ\‰˝\ˆët@¡.æà\œQTØë∞kAhﬂâïˇF\‹ƒ∞hDùáˇ~dΩ\»\Ÿi<\÷Z¢_\rNM\Ï2egL(57H~\Î\‚\ﬁxù±<%aI\’\nk¨}$d9m«° $ö{,P\r®SΩÀ¶\ZCìn¯\Ó1á≥\‡\÷s\«\n\Ú0∂>⁄ù¸§\Œöj\‚\ƒ}Z\«R˙´\»\Ùêk\Ÿ«£\»\ıƒπä\Á\„\ﬁ	\⁄gíÑOE≠\ $û,Æ\ƒWD2NTH\ÓdZPQ®+0Z\…¬±[_ï<¢áå£—∏+Åïm\Õ˙A$´∫ñ\⁄\ÎdQæy@Vu	T\¬^úSµ9ë\ŒuùM^\ŒS˙t¨¶Æ|™\Ÿ,\“’ª\"IDy\‰é\Êõ\√ñ@¢˙≤Æ\rÑy+o\Z\Ó<ò\Œ{MU%∞\Ü\“\‚%LîPä\ıH¶6b2d\Ÿ\·\⁄ﬁ™Œß\–8©#\ÙÜ#m_6\Ùj\ÛöF\Œ|QU\n[~ôˇ7\ÛÜN\\çKè\0\Ï¶x\€t˙ù˛s\Ô§W-ã\Í_≥L\‚1ü\Át≠G\‡∫l_\€\Ÿ’ïì\˜\‰\≈ÕÑ∏\Ê¶⁄§\Z π\À˙\√\’>\˜3E≤^†äá7≤Iî:\»÷≤<¢QQ\–<õ8å?πr≠/°UDô∑\√\0ö\Ê\Âµ˘#äTgæmg\‚èG¶®\ﬁ\ıß#”üπ\Ê»µ\'x42=\›wº1\ˆ\◊\˜›©i\⁄#\À\«\„ ¨qè÷à?’®\n%+≈ï®ﬁî~\ÒñÅ|ˇ`\\øép+\n∫†…ú\Ã5q\ #Å^\÷o®ó\‰+s\Ì\Õ∑4\Òo$j\Ì%ûè\Ê?ˇ=\”\„û;qVtËù®w!nÖ‚Ø∞ø!¢o,ﬁíò8sU˛˛\Í\Ì\Õ˚+<\ÔØ+\»\˜\Ôàœ≤†~æ\ŒÿñäÇíí˚\∆Iì\ˆ\»\0°púä.™rg\◊\–\÷\\i\Ì+ú\„õ\\\‘hW\Ù-t\Õ\0\Õ˛Y√∫ú\Ì\Á\Û?\«E.±^¡î+c\„R=s\Ì_ˇñî\\Pù\„ØπDr\“˘\Ëe˝\÷ø3%\ÕK¥òÕñâh±ö-∂hôéGsç\Ô˘]H#r7Æ\ﬁ ªçV!ê(JP\›\”\ˆ \…¿\Ï\Ï \Ÿ\Ì4iK4.¥8™\ÂM \ÿ˘EB\»\‚\\\¬+≈∫\„âä˝\Âø g˙');
/*!40000 ALTER TABLE `cache_pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_pages_tags`
--

DROP TABLE IF EXISTS `cache_pages_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_pages_tags` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `identifier` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `tag` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `cache_id` (`identifier`(191)),
  KEY `cache_tag` (`tag`(191))
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_pages_tags`
--

LOCK TABLES `cache_pages_tags` WRITE;
/*!40000 ALTER TABLE `cache_pages_tags` DISABLE KEYS */;
INSERT INTO `cache_pages_tags` VALUES (55,'1_ad56e271f0c4c366','pages_2'),(56,'1_ad56e271f0c4c366','pages_3'),(57,'1_ad56e271f0c4c366','pages_4'),(58,'1_ad56e271f0c4c366','pages_5'),(59,'1_ad56e271f0c4c366','pages_1'),(60,'1_ad56e271f0c4c366','sys_file_1'),(61,'1_ad56e271f0c4c366','sys_file_metadata_1'),(62,'1_ad56e271f0c4c366','sys_file_2'),(63,'1_ad56e271f0c4c366','sys_file_metadata_2'),(64,'1_ad56e271f0c4c366','tt_content_1'),(65,'1_ad56e271f0c4c366','tx_bootstrappackage_carousel_item_1'),(66,'1_ad56e271f0c4c366','sys_file_3'),(67,'1_ad56e271f0c4c366','sys_file_metadata_3'),(68,'1_ad56e271f0c4c366','pageId_1'),(69,'3_6c72fb5e7aa1c688','pages_2'),(70,'3_6c72fb5e7aa1c688','pages_3'),(71,'3_6c72fb5e7aa1c688','pages_4'),(72,'3_6c72fb5e7aa1c688','pages_5'),(73,'3_6c72fb5e7aa1c688','sys_file_1'),(74,'3_6c72fb5e7aa1c688','sys_file_metadata_1'),(75,'3_6c72fb5e7aa1c688','sys_file_2'),(76,'3_6c72fb5e7aa1c688','sys_file_metadata_2'),(77,'3_6c72fb5e7aa1c688','pages_1'),(78,'3_6c72fb5e7aa1c688','pageId_3'),(79,'2_a52662ae64675277','pages_2'),(80,'2_a52662ae64675277','pages_3'),(81,'2_a52662ae64675277','pages_4'),(82,'2_a52662ae64675277','pages_5'),(83,'2_a52662ae64675277','sys_file_1'),(84,'2_a52662ae64675277','sys_file_metadata_1'),(85,'2_a52662ae64675277','sys_file_2'),(86,'2_a52662ae64675277','sys_file_metadata_2'),(87,'2_a52662ae64675277','pages_1'),(88,'2_a52662ae64675277','pageId_2'),(89,'4_3d2a16081acbc4cb','pages_2'),(90,'4_3d2a16081acbc4cb','pages_3'),(91,'4_3d2a16081acbc4cb','pages_4'),(92,'4_3d2a16081acbc4cb','pages_5'),(93,'4_3d2a16081acbc4cb','sys_file_1'),(94,'4_3d2a16081acbc4cb','sys_file_metadata_1'),(95,'4_3d2a16081acbc4cb','sys_file_2'),(96,'4_3d2a16081acbc4cb','sys_file_metadata_2'),(97,'4_3d2a16081acbc4cb','pages_1'),(98,'4_3d2a16081acbc4cb','pageId_4'),(99,'5_974993b02cc5b2f5','pages_2'),(100,'5_974993b02cc5b2f5','pages_3'),(101,'5_974993b02cc5b2f5','pages_4'),(102,'5_974993b02cc5b2f5','pages_5'),(103,'5_974993b02cc5b2f5','sys_file_1'),(104,'5_974993b02cc5b2f5','sys_file_metadata_1'),(105,'5_974993b02cc5b2f5','sys_file_2'),(106,'5_974993b02cc5b2f5','sys_file_metadata_2'),(107,'5_974993b02cc5b2f5','pages_1'),(108,'5_974993b02cc5b2f5','pageId_5');
/*!40000 ALTER TABLE `cache_pages_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_rootline`
--

DROP TABLE IF EXISTS `cache_rootline`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_rootline` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `identifier` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `expires` int unsigned NOT NULL DEFAULT '0',
  `content` longblob DEFAULT (NULL),
  PRIMARY KEY (`id`),
  KEY `cache_id` (`identifier`(180),`expires`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_rootline`
--

LOCK TABLES `cache_rootline` WRITE;
/*!40000 ALTER TABLE `cache_rootline` DISABLE KEYS */;
INSERT INTO `cache_rootline` VALUES (1,'1__0_0_1_1',1778311183,_binary 'xúuUMs\€8˝/:wv≠8é]\Ê\‘iw∫áù^ú\ˆƒ°)J\ÊX\"Uä\Ì\…\‰øø\Ì\ÙF<\|\0©…õ$´gFv+\Úf…öTìl™gI\Í\Á\≈\ZùµB\ÎâT`Å\r\„\‚\ﬁn7\€z˚∏];7\rë<õ∫~BœñTç\Ëà¸ñ£l\Z°\ôTx´êÉ™…ë©ZA;£\'|ﬁí©*∑\œjRua_˝H*£\œﬂÑ\ÂFé 5æ\Û√ùçÑ^\ÛS‹ä°ÿ´•=S\›\ƒ:Aß\Ù◊∫&U_Øô\n\Ó`´\'\√cp\ı*¿∞ê0?Xo<\÷»∂\r\€1é\rí˙VΩ\ÏπV≠\Ï*¸«ßä,\∆¡[µ\…\◊TL\ˆ90~Bn0Í´û\‡#å*q⁄ãW\·èp∆èÇ\Îla#ª\ÒŒîVí≥û\ˆRù¢\”FäpL+@.hk\Ù@\Á∫X\–&c\⁄˙\◊Q8#r\Ó,üSg\\\∂\ÊE\Ôß√à\Ï˚Gbí\ÀW ≤ññZ	\¬h\Ìc>â\ÎYõ\∆\ÏÎù¢º\ıå\ˆ\Ã\¬\œq.\…&\0âÆ£b~©õ©\˜)\ˆJ\Ò¡Ãí<|*X\‘\nH\‡\Á\¬vq˛© $Ii\⁄\Íæ\◊\ÁhJ’àK¥¨`Üù©;z\«!br@R¢ïΩ4G\nF,6\Ìi∫)¯≥B\Áßf\Í6R~\ƒj≠øJ|4S\rWè\ˆì\'2µ¶3ßCv)˙∫¿ß\·†bôÊª¨´u\‰Ä\˜S2\rg	òN ôiJ‰éé\‡\»8	P|\ÁΩrZ\ÎWÑu\÷ ´\0ûm\Ÿ\‡\ı=˚\‹%¯ïPò¡\“\…\nì≤^|)\⁄Ã±\ \Ã\Ë∫\ˆ\◊g˚æ	8v≠πtsç7°kˇˇû˛\˜eˇ\Ú\ı\ﬂ/?æˇ\Û\ÌNQ\‹,\ \	rqªkÿ§∏Éû–ëa5J)\\ê\·Q\\Fä•\–\Âj8+\Âm°∏˘∞˙k\„Ö8\ÙΩè\√vπ¡\ı¢\…ÿ∂nπ\◊|+©˛Æ\\\ÙQùtŒ¨Uû•2S•40>\ﬂ\‡Y\ƒwìæüö7›±#I\“–â_<\Ê?a\Û\‹4},ì\"°tcTä\Íö\‹(r\Ò\€(\›\È\Ó˘QC≤[B\rPTµ¸Q(ª5)D;å\«8Ñ\0?\È\ÁP\ˆßR§\‰\¬l;U-\»5;\‘\ÛCV}TG\ZûH\„\"%Q÷≥˘~3Cˇ`é¡RTèñM˝?ln7\Á≥\Ò\œ\Áñf∏S≠\"I^\À\n\nJü\’Zú\·;\Úëg\Ã=í€Å\\<\ÁAy\‰fêÑº\∆Yí\Ì\∆b)4\Û}&\nq\Ï\ÃRå\À\Í(4Ωt¥|.∫∞\ı∞3Z)\Ã\r´a)H\'¿\Ô\Ôø\«l\Ì'),(2,'1__0_0_0_0',1778311184,_binary 'xúuUMs\€8˝/:wv≠8é]\Ê\‘iw∫áù^ú\ˆƒ°)J\ÊX\"Uä\Ì\…\‰øø\Ì\ÙF<\|\0©…õ$´gFv+\Úf…öTìl™gI\Í\Á\≈\ZùµB\ÎâT`Å\r\„\‚\ﬁn7\€z˚∏];7\rë<õ∫~BœñTç\Ëà¸ñ£l\Z°\ôTx´êÉ™…ë©ZA;£\'|ﬁí©*∑\œjRua_˝H*£\œﬂÑ\ÂFé 5æ\Û√ùçÑ^\ÛS‹ä°ÿ´•=S\›\ƒ:Aß\Ù◊∫&U_Øô\n\Ó`´\'\√cp\ı*¿∞ê0?Xo<\÷»∂\r\€1é\rí˙VΩ\ÏπV≠\Ï*¸«ßä,\∆¡[µ\…\◊TL\ˆ90~Bn0Í´û\‡#å*q⁄ãW\·èp∆èÇ\Îla#ª\ÒŒîVí≥û\ˆRù¢\”FäpL+@.hk\Ù@\Á∫X\–&c\⁄˙\◊Q8#r\Ó,üSg\\\∂\ÊE\Ôß√à\Ï˚Gbí\ÀW ≤ññZ	\¬h\Ìc>â\ÎYõ\∆\ÏÎù¢º\ıå\ˆ\Ã\¬\œq.\…&\0âÆ£b~©õ©\˜)\ˆJ\Ò¡Ãí<|*X\‘\nH\‡\Á\¬vq˛© $Ii\⁄\Íæ\◊\ÁhJ’àK¥¨`Üù©;z\«!br@R¢ïΩ4G\nF,6\Ìi∫)¯≥B\Áßf\Í6R~\ƒj≠øJ|4S\rWè\ˆì\'2µ¶3ßCv)˙∫¿ß\·†bôÊª¨´u\‰Ä\˜S2\rg	òN ôiJ‰éé\‡\»8	P|\ÁΩrZ\ÎWÑu\÷ ´\0ûm\Ÿ\‡\ı=˚\‹%¯ïPò¡\“\…\nì≤^|)\⁄Ã±\ \Ã\Ë∫\ˆ\◊g˚æ	8v≠πtsç7°kˇˇû˛\˜eˇ\Ú\ı\ﬂ/?æˇ\Û\ÌNQ\‹,\ \	rqªkÿ§∏Éû–ëa5J)\\ê\·Q\\Fä•\–\Âj8+\Âm°∏˘∞˙k\„Ö8\ÙΩè\√vπ¡\ı¢\…ÿ∂nπ\◊|+©˛Æ\\\ÙQùtŒ¨Uû•2S•40>\ﬂ\‡Y\ƒwìæüö7›±#I\“–â_<\Ê?a\Û\‹4},ì\"°tcTä\Íö\‹(r\Ò\€(\›\È\Ó˘QC≤[B\rPTµ¸Q(ª5)D;å\«8Ñ\0?\È\ÁP\ˆßR§\‰\¬l;U-\»5;\‘\ÛCV}TG\ZûH\„\"%Q÷≥˘~3Cˇ`é¡RTèñM˝?ln7\Á≥\Ò\œ\Áñf∏S≠\"I^\À\n\nJü\’Zú\·;\Úëg\Ã=í€Å\\<\ÁAy\‰fêÑº\∆Yí\Ì\∆b)4\Û}&\nq\Ï\ÃRå\À\Í(4Ωt¥|.∫∞\ı∞3Z)\Ã\r´a)H\'¿\Ô\Ôø\«l\Ì'),(3,'2__0_0_0_0',1778311184,_binary 'xú\ÌVKè\€6˛/:çeØ—ûÇ¶hE.\ﬁz\"hâí	K§JR\Ò\Zã˝\ÔrHäíº@{ê†πqæ!á\‰<æZ¨ã^‰è¥8¨ä]läl\‡U\ˆ»ã\ı£ìzîrêvEf¥°]\ÔÄ˝~ªœ∑\€\›\n5•™®aÕæ\»*\÷2√úø\˜Ã´äâ\0º/2∞™å\·c¢JëCë’å4JpΩ.\Ú\"[e∏QKe∏h‹õ∑;´{(2%Øô.\Ô\róp\’g4¡*nZY^Ç\’^£oö¥T4m\Òüw:∏£\ÕWÇ\ÙT1a∞ñÉ*\„˚\ÚUÄç\ÛÉΩ0\ﬂz¨\‚u∂\Îvf¯o≥˘\ ë…ù´\0^\ı\Ù%àz\„w\‡fÑ\◊5¶:M\Õ\‘æ|p\Á\≈\È•\„ãnro>\Ÿ\Ô¸ª\˜øBú¡›∑ì¨n\—®é…üéOø}˙\˘è\ﬂ?.2¢†\œ≤r0iJ)xô\‘Jv$yx©ì(\“C\‘\Õ3\·]œû{\"o“∞Ÿêr\√:⁄ì^q–ö[Üπº˙u\Îs¶ís\ÎYp\r<\€@b∏\Ë@\Ú|í]X\Ívh2\‹\Ò\Ó\Ïa¯¡\”\ﬁ[\Û\∆\«\Ÿz\ˆ\‹£ÉX\»>\ıl	k\‡L\'±á7∂\Ù&ß.`\œ\‡Å\ÍIáS\Ò‘â˝J\‚Ωç\¬PLië\Ë\·4\ﬂhÎñ™Üô≥uÆ\⁄piMµ˘\“\€:ÆãÇ]ø\√\€¯‘ç˝Tyf\ƒ\÷g˙áUT\–FO3]H¢U\Â9µ\ÚÄtr\Úáª]•™¥\˜nn9dY\À\Ù§ç¢•A\0>I\”?≠H x˙]àgd@g\‡ö\ÿ\‹QRö¥úb›∞≥p5\ÃC\“\ÊA ∫â\«!âN¥º@dIy‹ø\ﬁŒïD@ê*kõ\\ZSépQ∂C\≈f\÷L\ﬁ\Õ	˚+\ˆú\Êí$µl[yçO<åSûÅ	Y≠\ÿ\ﬂ\È\ı6∞B\n^“ñ¥\\\\¶ó\»fqµ=\Ω∏\Ã;\«W\„nHs\Â<ø¥\Ù~\‘-Ã•F◊£Æ§™ö©l\Ìpp)‰•ô]UPZê˘5gj\ÊUøa\∆\Ê\Á°;â4\œ^≠Éó≠5ü¥\÷\’˝÷∫\ÿo\ﬁh≠yæ˚Ü≠\’h\⁄YC*\œ}\ı∞ßæå\‹ˇ¯ed	îê\"íµgá\Ã\Í\ÙññßS\'|ó û=4©è≈¶Ä\Úº˚94Mw|\€rB\Ù9J>¶(\Ã;âCcêù\‰3≈≠S\⁄s@d`\'ENC)\È›Ö§äKdG∑éç*JÆ|&í+ƒà \r†\ZJëæÇà$\ﬂfú8c†Ä!S)πi\⁄\ƒ4Kxáç\\ã\‚í;\'xúBµÆbi¢:∑ì|\«\∆u$ì]ã¶ÄpJ{d\·é){N†x\œ\Îw3Æ\Êˇi\\E¸˛∏\ZToé´ûÄqßï…∏\næx\˜sT˝?ç™˘∑\ZU]˝@åç&¿5Z\ÛØF\◊7\Œ˝e\–Q\ˆ\ı!?∫\Ï'),(4,'3__0_0_0_0',1778311184,_binary 'xú\ÌVKo\€8˛/:/∂¢«Ær\n⁄¢{X\‰\‚\Ù∞\'Çñ(ô∞D™$\«\Ú\ﬂw¯%9¿\Ó°@ä\ˆ\∆˘Üí\Û¯fH±*^XÅ\ÓH±ÀãU¨ãl`Uv«ä\ıùïz\'!ênãL+M∫\ﬁ\€\Ìfã6õ\€\‹iJYMömëU¥•öZ+~\ÔëU\Â¯Xd`Uj\Õ:\Z08Fyï\"ª\"´)n§\‡zU†\"\À3∑Q	©o\Ã\∆\rZ\›MëIq˛LU)YØôÄ´ú	Z1›ä\Ú¨\"xç∫(\‹\ﬁ§°\ÿ\ﬁ\Í\‡é\Â\˜DRÆ∞É,\„˚P`m˝`.DèU¨Æ\√vU¿\Œ\Ã˝[Øü®\ƒ\"π3\‡YM_\‚Po¸\n‹å\\n¢Feß\†®√á\÷∑^ú^:∞±G\ﬁ|≤\ﬂ‡´≠ˇï\√)\‹}9à\Í-Åjˇ\œˇ}ø¸\Ù\◊˝\√\◊/üQPGY9\Ë4\n•\‡\Zºåk):ú<º‘â\ÈÉ!\Í˙≥Æß\œ=í5i\ÿLHô¶\Èq/h\ı%sπúˇπ\Ò9Sâìæ\Ù4∏û≠!1lt`}\Êq™ÄDR\Ì\–d.m?êÄ\√\˜\\‚ö5>\“∆∑\«kI)DC\Ù©oKàY\Ô†*â>\ÿk\…ELù@ü¡’£\ÿá\"™\'p\ÚÑ\„ΩçùÉ°ú\“2Q\√aæ\—T.ë\r\’	f*]∂	`õ(˝≠7ï\\%9=„öµ\Ò©k\Û©\ÚH±©\–\ÙyTêFMsù¨(ë\Â1µ2wb\ÚáΩúÖ¨î\˜.2,≤¨frPZíR;\0>I\r\”?≠à!!X˙]àst@f`\nõ\ÏëBË¥†bb\›pk\‡jòá§E;éÀ∫â\«!ã§<Adqy‹ø\⁄ÃïòC\‡jkì\Ú •fºláä\Œ¨®∏ö!\ˆW\Ù9\Õ%Åk—∂\‚ü∏k¶<\“Z\“\Ô\È\ı7&∞\\pVí∑åü¶óàfqµ9\µ∏\Ã:\ÀX\„nH}f\Z<ø¥\Ùq\‘-Ã•FW£Æ$≤ö©L\Ì0p)‰•û]UPZê˘5£r\ÊUøa\∆\Á«°;\4\œ^çÉó\ÕMök~Ωπno∂\Î7ö+B∑?∞π˙M{kH\Â\˜\‹Ywp\Í\À\»\Õ\è?Fñpí£àd\Ìô¡\"≥:ΩÇ•\Âi\’	ﬂ•≤\'FM*\«c±)8y\ﬁˇ,ö¶ª|\„≤B\Ùπì|Lù0\Ô$çA∂í\œªNi\œëÅ≠9\ÕIIó\¿\Ë.G™n\È\ÿ—Æc£äí-üâd1\"éú\Zêì\"}\—\\ê|õ±‚åÅ\Êò\"H\…M\”&n°Y\¬[l\‰Z\'.πsÇ\«9ƒ°f§p´XöNù\€Jæcªu$\'&ªM¡¡)\ÌMêÖ;¶\Ï9Å\‚=Ø\Ôf`Eˇk`u¯\ıÅ5®\ﬁX=ˇæ\˜Å\’r≤òœ´\‡ãøG\’_iTE?jTµ\ı1\÷\n{\‘dh\ı\Z]\ﬂ8\˜{î˝IG\Ÿ\◊SUª\Œ'),(5,'4__0_0_0_0',1778311184,_binary 'xú\ÌVKè\‹(˛/>Gª{˙\œ)J¢\›\√j.=9\Ï	\—6v£∂çpzZ£˘\Ô)(¿\ÿÓëíC§D…ç˙\n\n®\«WE\ÛU˛\Ã\Û\Ïû\Ê˚4V˘:O^&\˜<øª∑RèR\“6O¥“¥\Ì-∞\€mv\Ÿf≥MQS»íj∂\–\Ï\Ú§d\r\”\ÃZq{Oº,Y\ÁÅwyV•÷ºeÉc¨+cdü\'#µ\\Ø\Ú,O\“7*!5\Ôj≥q∑\›\›]ûHq˘\»T!yØπÄ´\–+πnDq\ˆV3xç∫*\“–ÆhÕà˚º\’¡Mñv§ßíuz+1\»\"º/K=¨≠ÃÖ\Ÿ\∆a%Ø*ø]\Â∞3¡\Î\ı&âà\ÓL=xQ”ó \ÍåﬂÄ\Î^A‘òlìc¯≤µ«≠ßóé∫Œú˘hø¡W;\˜+\ƒ\‹}=ä\Ú\Z,Å\Í\ﬂÅ¸˚˛\¯\·ü\˜˙∏\»àÇ:A»äA\«Q(Dß¡À§í¢%\—\„¿K≠@?¢Æüo{\ˆ\‘!yáÕÑîk\÷“û\ÙíÉV_\Ã\Â\ÙØçÀôRú\ıµg\ﬁ5\l\râa£\…\Û¿.\ -U3\‘	\Óx\€9~\xÄ\˜Vºvq6û=\ıDK\∆ ¢è=[@\ƒjxSQ\Ï\·ç\rΩä©\ÿx†|á\·\ÿC<U‰Çé~!\·Ö\Œ\∆a(¶∏H\‘púo4uKe\ÕtÑô:óMÿ¥¶J\ÓMóëE¯\ˆ\ÁN\Û&<um>Uú1\ıˇ!\r\nZ´i¶wÇ(Feqä≠¯< ≠ò¸\·ÃÆ!KÂºõY\÷2=*-i°ÄO\“AÉ¡¯O+H\‚\Ÿ–ô∏\"&w§:.ßêÅD7l\r\\\Ûê4Ÿæ#EUá\„êDGZú!≤ƒá<\Ï_m\ÊJ\“Aê*kì\\nSé\ÆhÜí\Õ¨ò∏ô!\ˆó\Ï)\Œ%A*\—4\‚û∏+¶8≤J≤ˇ\„\Î\ÔL`;\—\ÒÇ6§\·\›yzâ®Wõ#\0ﬂä¿ºµ|5\ÓÜd\–Æ¡\ÛKK\ÔF\›\¬\\|pat5\Í\n*Àô\ \‘óB^\Í\ŸuA•ô_q&g^ufl~\Z\⁄c\ÁŸãq\≤µfì÷ö\ﬁn≠ªª\›˙ï÷öe\€\ÿZ›á¶ù’ß\Ú\œ\‹W\˜p\Í\Û\»\Õ\è7#K†Ñ≠3XdVß7∞∏<≠:\‚ªXv\ƒ\Ë†I\Â8,4î\Á\›œ¢q∫#\‡⁄ñÇ\œQr1Ea\ﬁI,\ZÇl%ó)v”û[)p\ZJQóp¿\Ë.$U\\\";\⁄uhTA≤\Â3ël!i\0EﬂÄP\n\Ù\ÂE$8/π6c\≈yô\¬K\—M\”&n°Y\¬[l\‰Zó\‹9¡\√Ç®ô(pJEﬂπ≠\‰:6Æ±†\ÌZ4Ñc⁄õ wL\ŸsÖ{^~öq5˚Æq\Ò\€\„™WΩ:Æ:˛˝\∆UúV&\„*¯\‚\ÌüQ\ıw\ZU≥5™\⁄˙ÅkEÄ=*:4˙õF\◊W\Œ˝e\—Q\ˆ\Â+)≠ª'),(6,'5__0_0_0_0',1778311184,_binary 'xú\ÌVMè\”<˛/9#H\⁄\Ì∂dOB\Ír\‡dπâìZM\Ï`;t´\’˛w∆ü±ì\"Ω\Ôi\‹2\œ83\ˆ|<3∏\\ïè¥,\Ópπ\À\ÀGYÆ\Àl§uvG\ÀÕùë+ ›ñôí\n\˜É∂\€Õ∂\ÿlns´©DçYh∂eVìé(b¨∏≥GZ◊Ñy\‡uôÅU°\Ìâ\«\‡7\¬\ÍŸïYCP+¯\ÓeYîYûŸÉíEYk\\\Á´≠º)3¡\œÔà¨\Â\‡Î≥µAj™:^ùº\ŸÆ#/uòµ#n	rØ7:p\“9CÑ©,˘(™p¡\"\˜∞2Å\–ãç\√j\⁄4˛∏,\·dfÆ\÷?à@<\Úô{\,”õX\‘ø∑ºÇ¥\—K4J\"¶¸kèõ0¶Nß4∫.ú˘\Ëº\∆W[\˜*ã\}9\˙,Åjˇmè>Ω\Ÿﬂø˝¯\Ê\Ûá\˜\Ô¢\ #§™\ZU¸ä3¡Eç\‡=ä\Ó¡\È˘ä¯ûêm\ıÄh?êáqA\€8[:ìTëh¥\Íí\Ÿ\Z\Œ_n\\≠\‘¸§.\ÒÅ\€*®ì˝\⁄/„°£∂#K(#Ÿçm\Êb˙jH\’\¢˚=‹ø°≠K∑\q@J)\·C`¯è¥p+\"£Ä;w¯\¬”êêàH}\œ\˜\„aÄ¥\ ($ˇ@\·\∆\Œ\∆\Œ\¬\–Tq≥\»\Ò0?®˚ãñ®\”˝.∫0’ç•˙:\Ë~Æ#ãåúø2Eªp’µ~Tu$H\˜i¸Ü<(p+”ÇgIÇEuå≠¯∫@=O\ﬁp\"ó3µt\—-4ó,[\Z§∏RÄG\‚QÅ¡¯M+\"(\Z?*†N¿≥Pât-	\ŒU\‹U°\"a∏\’p=\ŒS\“;Ü™¶\røC1puÇ\Ã\"ü\Úp~µô+É*@4Xí\›\0“ñ¢¨\Í∆ö\Ã,	øZ!\Œ\◊\‰!Æ%é\Z\ﬁu¸Æ∏õ:®:!íFê\Ô±˚ùX\∆4Aá:\ N©\ﬁ.\\\Î_\0æñ7Äiohk:\r≈†\ŒTA‰óñ^O∫Öπ¯«Ö\—’§´∞®g*\›;B\nu©f\ÓÇ\nZ*ø°DÃ¢\Í\ÃH˝8\ˆ\◊Ÿì\r\ƒ…àÕØè\ÿ\Ì\Õv˝ã[∑øqƒ∫•÷ó\ÚsØª\r\ıq\‚fx«ãâ%¨d)\"˙v\Ã`êYü^¡\‚\ˆ4\Íà\Ôb\Ÿ£Éí\ŒqX\nVûOCÉ\∆\Ân7∆åbn%óS+\Ã\'âACíç\‰*\≈|«¥gÄ¿¿F\núf•hJ8`\nó%U˚i\Ÿ\—|áA$\”>âd\Z1 ñ¨\Ëêï}y\—úó‹ò1‚åÅ<fô\¬KëßtàhV\õ∏÷äK\ÓL\∞ïXTo\ˆ+¥¶˝\‰6íõ\ÿ\ˆ;ã£Sã°`\·ò\ˆdéî=(¯yz6[k\Òø∂Vã_\ﬂZΩ\Í\ ÷ö\\Ôs__\r\'s5_[ak˝∑™˛M´j\ÒªVU\”?êc%∞GÉ\«N˝ß\’\ıˇ˝[eˇ\–U\ˆ\È\'\„ø{');
/*!40000 ALTER TABLE `cache_rootline` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_rootline_tags`
--

DROP TABLE IF EXISTS `cache_rootline_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_rootline_tags` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `identifier` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `tag` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `cache_id` (`identifier`(191)),
  KEY `cache_tag` (`tag`(191))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_rootline_tags`
--

LOCK TABLES `cache_rootline_tags` WRITE;
/*!40000 ALTER TABLE `cache_rootline_tags` DISABLE KEYS */;
INSERT INTO `cache_rootline_tags` VALUES (1,'1__0_0_1_1','pageId_1'),(2,'1__0_0_0_0','pageId_1'),(3,'2__0_0_0_0','pageId_1'),(4,'2__0_0_0_0','pageId_2'),(5,'3__0_0_0_0','pageId_1'),(6,'3__0_0_0_0','pageId_3'),(7,'4__0_0_0_0','pageId_1'),(8,'4__0_0_0_0','pageId_4'),(9,'5__0_0_0_0','pageId_1'),(10,'5__0_0_0_0','pageId_5');
/*!40000 ALTER TABLE `cache_rootline_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fe_groups`
--

DROP TABLE IF EXISTS `fe_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fe_groups` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `subgroup` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `felogin_redirectPid` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`,`hidden`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fe_groups`
--

LOCK TABLES `fe_groups` WRITE;
/*!40000 ALTER TABLE `fe_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `fe_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fe_sessions`
--

DROP TABLE IF EXISTS `fe_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fe_sessions` (
  `ses_id` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `ses_iplock` varchar(39) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `ses_userid` int unsigned NOT NULL DEFAULT '0',
  `ses_tstamp` int unsigned NOT NULL DEFAULT '0',
  `ses_data` mediumblob DEFAULT (NULL),
  `ses_permanent` smallint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`ses_id`),
  KEY `ses_tstamp` (`ses_tstamp`,`ses_userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fe_sessions`
--

LOCK TABLES `fe_sessions` WRITE;
/*!40000 ALTER TABLE `fe_sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `fe_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fe_users`
--

DROP TABLE IF EXISTS `fe_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fe_users` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `disable` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `tx_extbase_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `uc` blob DEFAULT (NULL),
  `is_online` int unsigned NOT NULL DEFAULT '0',
  `mfa` mediumblob DEFAULT (NULL),
  `felogin_forgotHash` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `usergroup` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '',
  `name` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `first_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `middle_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `last_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `address` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `telephone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `fax` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `title` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `zip` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `city` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `country` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `www` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `company` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `image` int unsigned NOT NULL DEFAULT '0',
  `lastlogin` bigint NOT NULL DEFAULT '0',
  `felogin_redirectPid` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`username`(100)),
  KEY `username` (`username`(100)),
  KEY `is_online` (`is_online`),
  KEY `felogin_forgotHash` (`felogin_forgotHash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fe_users`
--

LOCK TABLES `fe_users` WRITE;
/*!40000 ALTER TABLE `fe_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `fe_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pages`
--

DROP TABLE IF EXISTS `pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pages` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `fe_group` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `sorting` int NOT NULL DEFAULT '0',
  `rowDescription` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `editlock` smallint unsigned NOT NULL DEFAULT '0',
  `sys_language_uid` int NOT NULL DEFAULT '0',
  `l10n_parent` int unsigned NOT NULL DEFAULT '0',
  `l10n_source` int unsigned NOT NULL DEFAULT '0',
  `l10n_state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `l10n_diffsource` mediumblob DEFAULT (NULL),
  `t3ver_oid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_wsid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_state` smallint NOT NULL DEFAULT '0',
  `t3ver_stage` int NOT NULL DEFAULT '0',
  `perms_userid` int unsigned NOT NULL DEFAULT '0',
  `perms_groupid` int unsigned NOT NULL DEFAULT '0',
  `perms_user` smallint unsigned NOT NULL DEFAULT '0',
  `perms_group` smallint unsigned NOT NULL DEFAULT '0',
  `perms_everybody` smallint unsigned NOT NULL DEFAULT '0',
  `SYS_LASTCHANGED` int unsigned NOT NULL DEFAULT '0',
  `shortcut` int unsigned NOT NULL DEFAULT '0',
  `content_from_pid` int unsigned NOT NULL DEFAULT '0',
  `mount_pid` int unsigned NOT NULL DEFAULT '0',
  `tx_impexp_origuid` int NOT NULL DEFAULT '0',
  `sitemap_priority` decimal(2,1) NOT NULL DEFAULT '0.5',
  `doktype` int unsigned NOT NULL DEFAULT '0',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `slug` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `TSconfig` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `php_tree_stop` smallint unsigned NOT NULL DEFAULT '0',
  `categories` int unsigned NOT NULL DEFAULT '0',
  `layout` int unsigned NOT NULL DEFAULT '0',
  `extendToSubpages` smallint unsigned NOT NULL DEFAULT '0',
  `nav_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `nav_hide` smallint unsigned NOT NULL DEFAULT '0',
  `subtitle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `target` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `lastUpdated` bigint NOT NULL DEFAULT '0',
  `newUntil` bigint NOT NULL DEFAULT '0',
  `cache_timeout` int unsigned NOT NULL DEFAULT '0',
  `cache_tags` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `no_search` smallint unsigned NOT NULL DEFAULT '0',
  `shortcut_mode` int unsigned NOT NULL DEFAULT '0',
  `keywords` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `abstract` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `author_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `media` int unsigned NOT NULL DEFAULT '0',
  `is_siteroot` smallint unsigned NOT NULL DEFAULT '0',
  `mount_pid_ol` smallint NOT NULL DEFAULT '0',
  `module` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `l18n_cfg` smallint unsigned NOT NULL DEFAULT '0',
  `backend_layout` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `backend_layout_next_level` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `tsconfig_includes` longtext COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `seo_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `no_index` smallint unsigned NOT NULL DEFAULT '0',
  `no_follow` smallint unsigned NOT NULL DEFAULT '0',
  `sitemap_changefreq` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `canonical_link` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (_utf8mb4''),
  `og_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `og_description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `og_image` int unsigned NOT NULL DEFAULT '0',
  `twitter_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `twitter_description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `twitter_image` int unsigned NOT NULL DEFAULT '0',
  `twitter_card` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `nav_icon_set` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `nav_icon_identifier` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `nav_icon` int unsigned DEFAULT '0',
  `thumbnail` int unsigned DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `determineSiteRoot` (`is_siteroot`),
  KEY `language_identifier` (`l10n_parent`,`sys_language_uid`),
  KEY `slug` (`slug`(127)),
  KEY `parent` (`pid`,`deleted`,`hidden`),
  KEY `translation_source` (`l10n_source`),
  KEY `t3ver_oid` (`t3ver_oid`,`t3ver_wsid`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pages`
--

LOCK TABLES `pages` WRITE;
/*!40000 ALTER TABLE `pages` DISABLE KEYS */;
INSERT INTO `pages` VALUES (1,0,1775717473,1775715116,0,0,0,0,'',0,NULL,0,0,0,0,NULL,_binary '{\"TSconfig\":\"\",\"abstract\":\"\",\"author\":\"\",\"author_email\":\"\",\"backend_layout\":\"\",\"backend_layout_next_level\":\"\",\"cache_tags\":\"\",\"cache_timeout\":\"\",\"canonical_link\":\"\",\"categories\":\"\",\"content_from_pid\":\"\",\"description\":\"\",\"doktype\":\"\",\"editlock\":\"\",\"endtime\":\"\",\"extendToSubpages\":\"\",\"fe_group\":\"\",\"hidden\":\"\",\"is_siteroot\":\"\",\"keywords\":\"\",\"l18n_cfg\":\"\",\"lastUpdated\":\"\",\"layout\":\"\",\"media\":\"\",\"module\":\"\",\"nav_hide\":\"\",\"nav_icon\":\"\",\"nav_icon_set\":\"\",\"nav_title\":\"\",\"newUntil\":\"\",\"no_follow\":\"\",\"no_index\":\"\",\"no_search\":\"\",\"og_description\":\"\",\"og_image\":\"\",\"og_title\":\"\",\"php_tree_stop\":\"\",\"rowDescription\":\"\",\"seo_title\":\"\",\"sitemap_changefreq\":\"\",\"sitemap_priority\":\"\",\"slug\":\"\",\"starttime\":\"\",\"subtitle\":\"\",\"target\":\"\",\"thumbnail\":\"\",\"title\":\"\",\"tsconfig_includes\":\"\",\"twitter_card\":\"\",\"twitter_description\":\"\",\"twitter_image\":\"\",\"twitter_title\":\"\"}',0,0,0,0,1,1,31,31,1,1775717473,0,0,0,0,0.5,1,'root','/',NULL,0,0,0,0,'',0,'','','',0,0,0,'',0,0,NULL,NULL,NULL,'','',0,1,0,'',0,'pagets__default','pagets__default','','',0,0,'','','',NULL,0,'',NULL,0,'','','',0,0),(2,1,1775715560,1775715560,0,0,0,0,'0',256,NULL,0,0,0,0,NULL,'',0,0,0,0,1,0,31,27,0,1775715560,0,0,0,0,0.5,1,'Home','/home',NULL,0,0,0,0,'',0,'','','',0,0,0,'',0,0,NULL,NULL,NULL,'','',0,0,0,'',0,'','','','',0,0,'','','',NULL,0,'',NULL,0,'','','',0,0),(3,1,1775715560,1775715560,0,0,0,0,'0',512,NULL,0,0,0,0,NULL,'',0,0,0,0,1,0,31,27,0,1775715560,0,0,0,0,0.5,1,'About','/about',NULL,0,0,0,0,'',0,'','','',0,0,0,'',0,0,NULL,NULL,NULL,'','',0,0,0,'',0,'','','','',0,0,'','','',NULL,0,'',NULL,0,'','','',0,0),(4,1,1775715560,1775715560,0,0,0,0,'0',768,NULL,0,0,0,0,NULL,'',0,0,0,0,1,0,31,27,0,1775715560,0,0,0,0,0.5,1,'News','/news',NULL,0,0,0,0,'',0,'','','',0,0,0,'',0,0,NULL,NULL,NULL,'','',0,0,0,'',0,'','','','',0,0,'','','',NULL,0,'',NULL,0,'','','',0,0),(5,1,1775715560,1775715560,0,0,0,0,'0',1024,NULL,0,0,0,0,NULL,'',0,0,0,0,1,0,31,27,0,1775715560,0,0,0,0,0.5,1,'Publication','/publication',NULL,0,0,0,0,'',0,'','','',0,0,0,'',0,0,NULL,NULL,NULL,'','',0,0,0,'',0,'','','','',0,0,'','','',NULL,0,'',NULL,0,'','','',0,0);
/*!40000 ALTER TABLE `pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_be_shortcuts`
--

DROP TABLE IF EXISTS `sys_be_shortcuts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_be_shortcuts` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `userid` int unsigned NOT NULL DEFAULT '0',
  `route` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `arguments` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `sorting` int NOT NULL DEFAULT '0',
  `sc_group` smallint NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `event` (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_be_shortcuts`
--

LOCK TABLES `sys_be_shortcuts` WRITE;
/*!40000 ALTER TABLE `sys_be_shortcuts` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_be_shortcuts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_category`
--

DROP TABLE IF EXISTS `sys_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_category` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `sorting` int NOT NULL DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `sys_language_uid` int NOT NULL DEFAULT '0',
  `l10n_parent` int unsigned NOT NULL DEFAULT '0',
  `l10n_state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `l10n_diffsource` mediumblob DEFAULT (NULL),
  `t3ver_oid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_wsid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_state` smallint NOT NULL DEFAULT '0',
  `t3ver_stage` int NOT NULL DEFAULT '0',
  `items` int NOT NULL DEFAULT '0',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `parent` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `category_parent` (`parent`),
  KEY `category_list` (`pid`,`deleted`,`sys_language_uid`),
  KEY `parent` (`pid`,`deleted`,`hidden`),
  KEY `t3ver_oid` (`t3ver_oid`,`t3ver_wsid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_category`
--

LOCK TABLES `sys_category` WRITE;
/*!40000 ALTER TABLE `sys_category` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_category_record_mm`
--

DROP TABLE IF EXISTS `sys_category_record_mm`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_category_record_mm` (
  `uid_local` int unsigned NOT NULL DEFAULT '0',
  `uid_foreign` int unsigned NOT NULL DEFAULT '0',
  `sorting` int unsigned NOT NULL DEFAULT '0',
  `sorting_foreign` int unsigned NOT NULL DEFAULT '0',
  `tablenames` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `fieldname` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`uid_local`,`uid_foreign`,`tablenames`,`fieldname`),
  KEY `uid_local` (`uid_local`),
  KEY `uid_foreign` (`uid_foreign`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_category_record_mm`
--

LOCK TABLES `sys_category_record_mm` WRITE;
/*!40000 ALTER TABLE `sys_category_record_mm` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_category_record_mm` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_csp_resolution`
--

DROP TABLE IF EXISTS `sys_csp_resolution`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_csp_resolution` (
  `summary` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created` int unsigned NOT NULL,
  `scope` varchar(264) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `mutation_identifier` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `mutation_collection` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `meta` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  PRIMARY KEY (`summary`),
  KEY `created` (`created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_csp_resolution`
--

LOCK TABLES `sys_csp_resolution` WRITE;
/*!40000 ALTER TABLE `sys_csp_resolution` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_csp_resolution` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_file`
--

DROP TABLE IF EXISTS `sys_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_file` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `last_indexed` int NOT NULL DEFAULT '0',
  `identifier` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `identifier_hash` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `folder_hash` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `extension` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `name` tinytext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `sha1` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `creation_date` int NOT NULL DEFAULT '0',
  `modification_date` int NOT NULL DEFAULT '0',
  `size` bigint NOT NULL DEFAULT '0',
  `storage` int unsigned NOT NULL DEFAULT '0',
  `type` int unsigned NOT NULL DEFAULT '0',
  `mime_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `missing` smallint unsigned NOT NULL DEFAULT '0',
  `metadata` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `sel01` (`storage`,`identifier_hash`),
  KEY `folder` (`storage`,`folder_hash`),
  KEY `tstamp` (`tstamp`),
  KEY `lastindex` (`last_indexed`),
  KEY `sha1` (`sha1`),
  KEY `parent` (`pid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_file`
--

LOCK TABLES `sys_file` WRITE;
/*!40000 ALTER TABLE `sys_file` DISABLE KEYS */;
INSERT INTO `sys_file` VALUES (1,0,1775716229,1775716229,'/_assets/9b80d86a98af3ecc38aabe297d2c3695/Images/BootstrapPackage.svg','760d1af8a806b3df149ba4826a7f15c966215a7c','5e8c86041e2022a51f63bbaf56b3ae90109db902','svg','BootstrapPackage.svg','c57287d7c99a50c84cfb15cd5f1385cd9a4fc998',1775716186,1755690722,3700,0,2,'image/svg+xml',0,0),(2,0,1775716229,1775716229,'/_assets/9b80d86a98af3ecc38aabe297d2c3695/Images/BootstrapPackageInverted.svg','f4a6353e4d97d78f98f9d3ab740020169d2f33db','5e8c86041e2022a51f63bbaf56b3ae90109db902','svg','BootstrapPackageInverted.svg','57a4291a1c84e72ba894b59fe4c3ac4e20d83582',1775716186,1755690722,3648,0,2,'image/svg+xml',0,0),(3,0,1775717547,1775717547,'/user_upload/08.jpg','9b44f826e87de2ee33b7c8780cd58163d5894c76','19669f1e02c2f16705ec7587044c66443be70725','jpg','08.jpg','43419dee589d6e7f02555448b3478f8b104dfcf7',1775717547,1775717547,2016410,1,2,'image/jpeg',0,0);
/*!40000 ALTER TABLE `sys_file` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_file_collection`
--

DROP TABLE IF EXISTS `sys_file_collection`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_file_collection` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `sys_language_uid` int NOT NULL DEFAULT '0',
  `l10n_parent` int unsigned NOT NULL DEFAULT '0',
  `l10n_state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `l10n_diffsource` mediumblob DEFAULT (NULL),
  `t3ver_oid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_wsid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_state` smallint NOT NULL DEFAULT '0',
  `t3ver_stage` int NOT NULL DEFAULT '0',
  `title` tinytext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'static',
  `files` int unsigned NOT NULL DEFAULT '0',
  `folder_identifier` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `recursive` smallint unsigned NOT NULL DEFAULT '0',
  `category` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`,`hidden`),
  KEY `t3ver_oid` (`t3ver_oid`,`t3ver_wsid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_file_collection`
--

LOCK TABLES `sys_file_collection` WRITE;
/*!40000 ALTER TABLE `sys_file_collection` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_file_collection` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_file_metadata`
--

DROP TABLE IF EXISTS `sys_file_metadata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_file_metadata` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `sys_language_uid` int NOT NULL DEFAULT '0',
  `l10n_parent` int unsigned NOT NULL DEFAULT '0',
  `l10n_state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `l10n_diffsource` mediumblob DEFAULT (NULL),
  `t3ver_oid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_wsid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_state` smallint NOT NULL DEFAULT '0',
  `t3ver_stage` int NOT NULL DEFAULT '0',
  `title` tinytext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `alternative` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `categories` int unsigned NOT NULL DEFAULT '0',
  `file` int unsigned NOT NULL DEFAULT '0',
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `width` int NOT NULL DEFAULT '0',
  `height` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `file` (`file`),
  KEY `fal_filelist` (`l10n_parent`,`sys_language_uid`),
  KEY `parent` (`pid`),
  KEY `t3ver_oid` (`t3ver_oid`,`t3ver_wsid`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_file_metadata`
--

LOCK TABLES `sys_file_metadata` WRITE;
/*!40000 ALTER TABLE `sys_file_metadata` DISABLE KEYS */;
INSERT INTO `sys_file_metadata` VALUES (1,0,1775716228,1775716228,0,0,NULL,'',0,0,0,0,NULL,NULL,0,1,NULL,244,68),(2,0,1775716228,1775716228,0,0,NULL,'',0,0,0,0,NULL,NULL,0,2,NULL,244,68),(3,0,1775717547,1775717547,0,0,NULL,'',0,0,0,0,NULL,NULL,0,3,NULL,6139,4093);
/*!40000 ALTER TABLE `sys_file_metadata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_file_processedfile`
--

DROP TABLE IF EXISTS `sys_file_processedfile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_file_processedfile` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `tstamp` int NOT NULL DEFAULT '0',
  `crdate` int NOT NULL DEFAULT '0',
  `storage` int NOT NULL DEFAULT '0',
  `original` int NOT NULL DEFAULT '0',
  `identifier` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `name` tinytext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `processing_url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `configuration` blob DEFAULT (NULL),
  `configurationsha1` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `originalfilesha1` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `task_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `checksum` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `width` int DEFAULT '0',
  `height` int DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `combined_1` (`original`,`task_type`(100),`configurationsha1`),
  KEY `identifier` (`storage`,`identifier`(180))
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_file_processedfile`
--

LOCK TABLES `sys_file_processedfile` WRITE;
/*!40000 ALTER TABLE `sys_file_processedfile` DISABLE KEYS */;
INSERT INTO `sys_file_processedfile` VALUES (1,1775716228,1775716228,0,1,'',NULL,'',_binary 'a:7:{s:5:\"width\";N;s:6:\"height\";N;s:8:\"minWidth\";N;s:9:\"minHeight\";N;s:8:\"maxWidth\";N;s:9:\"maxHeight\";N;s:4:\"crop\";N;}','24f48d5b4de7d99b7144e6559156976855e74b5d','c57287d7c99a50c84cfb15cd5f1385cd9a4fc998','Image.CropScaleMask','9dda85e487',244,68),(2,1775716228,1775716228,0,2,'',NULL,'',_binary 'a:7:{s:5:\"width\";N;s:6:\"height\";N;s:8:\"minWidth\";N;s:9:\"minHeight\";N;s:8:\"maxWidth\";N;s:9:\"maxHeight\";N;s:4:\"crop\";N;}','24f48d5b4de7d99b7144e6559156976855e74b5d','57a4291a1c84e72ba894b59fe4c3ac4e20d83582','Image.CropScaleMask','30454c0444',244,68),(3,1775717547,1775717547,1,3,'/_processed_/f/e/preview_08_dbd8c0ebe4.jpg','preview_08_dbd8c0ebe4.jpg','',_binary 'a:2:{s:5:\"width\";i:64;s:6:\"height\";i:64;}','551dfa8957f1a04693c61acf34bc959a1ca971c4','43419dee589d6e7f02555448b3478f8b104dfcf7','Image.Preview','dbd8c0ebe4',64,43),(4,1775717548,1775717547,1,3,'',NULL,'',_binary 'a:7:{s:5:\"width\";N;s:6:\"height\";N;s:8:\"minWidth\";N;s:9:\"minHeight\";N;s:8:\"maxWidth\";N;s:9:\"maxHeight\";i:150;s:4:\"crop\";N;}','cfe93cbb07d0cfbe7800b799777ad2e70305dbab','43419dee589d6e7f02555448b3478f8b104dfcf7','Image.CropScaleMask','eeef7e0e07',225,150),(5,1775717548,1775717547,1,3,'',NULL,'',_binary 'a:3:{s:8:\"maxWidth\";i:145;s:9:\"maxHeight\";i:45;s:6:\"height\";s:3:\"45m\";}','99641ee1e111db8018e526d3105ad5631f8f88a4','43419dee589d6e7f02555448b3478f8b104dfcf7','Image.CropScaleMask','c0db70dfd6',67,45),(6,1775717570,1775717570,1,3,'',NULL,'',_binary 'a:7:{s:5:\"width\";N;s:6:\"height\";N;s:8:\"minWidth\";N;s:9:\"minHeight\";N;s:8:\"maxWidth\";i:1920;s:9:\"maxHeight\";N;s:4:\"crop\";N;}','d7dc90283c33ac9dc05c8b692f36c876f70b06ba','43419dee589d6e7f02555448b3478f8b104dfcf7','Image.CropScaleMask','f8a4086136',0,0),(7,1775717570,1775717570,1,3,'',NULL,'',_binary 'a:7:{s:5:\"width\";N;s:6:\"height\";N;s:8:\"minWidth\";N;s:9:\"minHeight\";N;s:8:\"maxWidth\";i:1650;s:9:\"maxHeight\";N;s:4:\"crop\";N;}','6e09c840783dba73ff8c3e0ed7bdbdea4d16a287','43419dee589d6e7f02555448b3478f8b104dfcf7','Image.CropScaleMask','9a72c2fd8b',0,0),(8,1775717570,1775717570,1,3,'',NULL,'',_binary 'a:7:{s:5:\"width\";N;s:6:\"height\";N;s:8:\"minWidth\";N;s:9:\"minHeight\";N;s:8:\"maxWidth\";i:1380;s:9:\"maxHeight\";N;s:4:\"crop\";N;}','0843592157612098070cdd9547747c8224d79a43','43419dee589d6e7f02555448b3478f8b104dfcf7','Image.CropScaleMask','e0eb1ce644',0,0),(9,1775717570,1775717570,1,3,'',NULL,'',_binary 'a:7:{s:5:\"width\";N;s:6:\"height\";N;s:8:\"minWidth\";N;s:9:\"minHeight\";N;s:8:\"maxWidth\";i:1020;s:9:\"maxHeight\";N;s:4:\"crop\";N;}','beb33334b0e57b496a959f278bf15c5fa36dc8e5','43419dee589d6e7f02555448b3478f8b104dfcf7','Image.CropScaleMask','0ac1f701b1',0,0),(10,1775717570,1775717570,1,3,'',NULL,'',_binary 'a:7:{s:5:\"width\";N;s:6:\"height\";N;s:8:\"minWidth\";N;s:9:\"minHeight\";N;s:8:\"maxWidth\";i:500;s:9:\"maxHeight\";N;s:4:\"crop\";N;}','81c13e849ae84d032c9f0e3805b43b5c2b54d6ef','43419dee589d6e7f02555448b3478f8b104dfcf7','Image.CropScaleMask','e6cd72ca28',0,0),(11,1775717570,1775717570,1,3,'',NULL,'',_binary 'a:7:{s:5:\"width\";N;s:6:\"height\";N;s:8:\"minWidth\";N;s:9:\"minHeight\";N;s:8:\"maxWidth\";i:374;s:9:\"maxHeight\";N;s:4:\"crop\";N;}','fe99132c8b06a533c81165edcdfea60272e46f99','43419dee589d6e7f02555448b3478f8b104dfcf7','Image.CropScaleMask','afb48a78f2',0,0);
/*!40000 ALTER TABLE `sys_file_processedfile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_file_reference`
--

DROP TABLE IF EXISTS `sys_file_reference`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_file_reference` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `sys_language_uid` int NOT NULL DEFAULT '0',
  `l10n_parent` int unsigned NOT NULL DEFAULT '0',
  `l10n_state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `l10n_diffsource` mediumblob DEFAULT (NULL),
  `t3ver_oid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_wsid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_state` smallint NOT NULL DEFAULT '0',
  `t3ver_stage` int NOT NULL DEFAULT '0',
  `uid_local` int NOT NULL DEFAULT '0',
  `title` tinytext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `alternative` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `uid_foreign` int NOT NULL DEFAULT '0',
  `tablenames` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `fieldname` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `sorting_foreign` int NOT NULL DEFAULT '0',
  `link` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (_utf8mb4''),
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `crop` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `autoplay` smallint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `tablenames_fieldname` (`tablenames`(32),`fieldname`(12)),
  KEY `deleted` (`deleted`),
  KEY `uid_local` (`uid_local`),
  KEY `uid_foreign` (`uid_foreign`),
  KEY `combined_1` (`l10n_parent`,`t3ver_oid`,`t3ver_wsid`,`t3ver_state`,`deleted`),
  KEY `parent` (`pid`,`deleted`,`hidden`),
  KEY `t3ver_oid` (`t3ver_oid`,`t3ver_wsid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_file_reference`
--

LOCK TABLES `sys_file_reference` WRITE;
/*!40000 ALTER TABLE `sys_file_reference` DISABLE KEYS */;
INSERT INTO `sys_file_reference` VALUES (1,1,1775717566,1775717566,0,0,0,0,NULL,'',0,0,0,0,3,NULL,NULL,1,'tx_bootstrappackage_carousel_item','background_image',1,'',NULL,'{\"default\":{\"cropArea\":{\"x\":0,\"y\":0,\"width\":1,\"height\":1},\"selectedRatio\":\"NaN\",\"focusArea\":null},\"xlarge\":{\"cropArea\":{\"x\":0,\"y\":0,\"width\":1,\"height\":1},\"selectedRatio\":\"NaN\",\"focusArea\":null},\"large\":{\"cropArea\":{\"x\":0,\"y\":0,\"width\":1,\"height\":1},\"selectedRatio\":\"NaN\",\"focusArea\":null},\"medium\":{\"cropArea\":{\"x\":0,\"y\":0,\"width\":1,\"height\":1},\"selectedRatio\":\"NaN\",\"focusArea\":null},\"small\":{\"cropArea\":{\"x\":0,\"y\":0,\"width\":1,\"height\":1},\"selectedRatio\":\"NaN\",\"focusArea\":null},\"extrasmall\":{\"cropArea\":{\"x\":0,\"y\":0,\"width\":1,\"height\":1},\"selectedRatio\":\"NaN\",\"focusArea\":null}}',0);
/*!40000 ALTER TABLE `sys_file_reference` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_file_storage`
--

DROP TABLE IF EXISTS `sys_file_storage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_file_storage` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `is_public` smallint NOT NULL DEFAULT '0',
  `processingfolder` tinytext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `is_browsable` smallint unsigned NOT NULL DEFAULT '1',
  `is_default` smallint unsigned NOT NULL DEFAULT '0',
  `is_writable` smallint unsigned NOT NULL DEFAULT '1',
  `is_online` smallint unsigned NOT NULL DEFAULT '1',
  `auto_extract_metadata` smallint unsigned NOT NULL DEFAULT '1',
  `driver` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `configuration` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_file_storage`
--

LOCK TABLES `sys_file_storage` WRITE;
/*!40000 ALTER TABLE `sys_file_storage` DISABLE KEYS */;
INSERT INTO `sys_file_storage` VALUES (1,0,1775715526,1775715526,0,'This is the local fileadmin/ directory. This storage mount has been created automatically by TYPO3.',1,NULL,'fileadmin',1,1,1,1,1,'Local','<?xml version=\"1.0\" encoding=\"utf-8\" standalone=\"yes\" ?>\n<T3FlexForms>\n    <data>\n        <sheet index=\"sDEF\">\n            <language index=\"lDEF\">\n                <field index=\"basePath\">\n                    <value index=\"vDEF\">fileadmin/</value>\n                </field>\n                <field index=\"pathType\">\n                    <value index=\"vDEF\">relative</value>\n                </field>\n                <field index=\"caseSensitive\">\n                    <value index=\"vDEF\">1</value>\n                </field>\n            </language>\n        </sheet>\n    </data>\n</T3FlexForms>');
/*!40000 ALTER TABLE `sys_file_storage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_filemounts`
--

DROP TABLE IF EXISTS `sys_filemounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_filemounts` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `sorting` int NOT NULL DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `identifier` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `read_only` smallint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`,`hidden`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_filemounts`
--

LOCK TABLES `sys_filemounts` WRITE;
/*!40000 ALTER TABLE `sys_filemounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_filemounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_history`
--

DROP TABLE IF EXISTS `sys_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_history` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `actiontype` smallint NOT NULL DEFAULT '0',
  `usertype` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'BE',
  `userid` int unsigned DEFAULT NULL,
  `originaluserid` int unsigned DEFAULT NULL,
  `recuid` int NOT NULL DEFAULT '0',
  `tablename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `history_data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `workspace` int DEFAULT '0',
  `correlation_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`uid`),
  KEY `recordident_1` (`tablename`(100),`recuid`),
  KEY `recordident_2` (`tablename`(100),`tstamp`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_history`
--

LOCK TABLES `sys_history` WRITE;
/*!40000 ALTER TABLE `sys_history` DISABLE KEYS */;
INSERT INTO `sys_history` VALUES (1,1775715560,1,'BE',1,0,2,'pages','{\"doktype\":\"1\",\"slug\":\"\\/home\",\"categories\":\"0\",\"layout\":\"0\",\"lastUpdated\":0,\"newUntil\":0,\"cache_timeout\":\"0\",\"shortcut\":0,\"shortcut_mode\":\"0\",\"content_from_pid\":0,\"mount_pid\":0,\"module\":\"\",\"hidden\":0,\"starttime\":0,\"endtime\":0,\"l10n_parent\":0,\"l10n_diffsource\":\"\",\"sitemap_priority\":\"0.5\",\"twitter_card\":\"\",\"pid\":1,\"sorting\":256,\"perms_userid\":1,\"perms_groupid\":0,\"perms_user\":31,\"perms_group\":27,\"perms_everybody\":0,\"nav_hide\":0,\"title\":\"Home\",\"sys_language_uid\":0,\"crdate\":1775715560,\"t3ver_stage\":0,\"tstamp\":1775715560,\"uid\":2}',0,'0400$0bc6bf7f7fd3b027faf7047c648ab018:f11830df10b4b0bca2db34810c2241b3'),(2,1775715560,1,'BE',1,0,3,'pages','{\"doktype\":\"1\",\"slug\":\"\\/about\",\"categories\":\"0\",\"layout\":\"0\",\"lastUpdated\":0,\"newUntil\":0,\"cache_timeout\":\"0\",\"shortcut\":0,\"shortcut_mode\":\"0\",\"content_from_pid\":0,\"mount_pid\":0,\"module\":\"\",\"hidden\":0,\"starttime\":0,\"endtime\":0,\"l10n_parent\":0,\"l10n_diffsource\":\"\",\"sitemap_priority\":\"0.5\",\"twitter_card\":\"\",\"pid\":1,\"sorting\":512,\"perms_userid\":1,\"perms_groupid\":0,\"perms_user\":31,\"perms_group\":27,\"perms_everybody\":0,\"nav_hide\":0,\"title\":\"About\",\"sys_language_uid\":0,\"crdate\":1775715560,\"t3ver_stage\":0,\"tstamp\":1775715560,\"uid\":3}',0,'0400$0bc6bf7f7fd3b027faf7047c648ab018:fe15eeb7d49e64e2cea91ab53fcf0db1'),(3,1775715560,1,'BE',1,0,4,'pages','{\"doktype\":\"1\",\"slug\":\"\\/news\",\"categories\":\"0\",\"layout\":\"0\",\"lastUpdated\":0,\"newUntil\":0,\"cache_timeout\":\"0\",\"shortcut\":0,\"shortcut_mode\":\"0\",\"content_from_pid\":0,\"mount_pid\":0,\"module\":\"\",\"hidden\":0,\"starttime\":0,\"endtime\":0,\"l10n_parent\":0,\"l10n_diffsource\":\"\",\"sitemap_priority\":\"0.5\",\"twitter_card\":\"\",\"pid\":1,\"sorting\":768,\"perms_userid\":1,\"perms_groupid\":0,\"perms_user\":31,\"perms_group\":27,\"perms_everybody\":0,\"nav_hide\":0,\"title\":\"News\",\"sys_language_uid\":0,\"crdate\":1775715560,\"t3ver_stage\":0,\"tstamp\":1775715560,\"uid\":4}',0,'0400$0bc6bf7f7fd3b027faf7047c648ab018:412add0b3eb6ec8f1cb6710aea92e21e'),(4,1775715560,1,'BE',1,0,5,'pages','{\"doktype\":\"1\",\"slug\":\"\\/publication\",\"categories\":\"0\",\"layout\":\"0\",\"lastUpdated\":0,\"newUntil\":0,\"cache_timeout\":\"0\",\"shortcut\":0,\"shortcut_mode\":\"0\",\"content_from_pid\":0,\"mount_pid\":0,\"module\":\"\",\"hidden\":0,\"starttime\":0,\"endtime\":0,\"l10n_parent\":0,\"l10n_diffsource\":\"\",\"sitemap_priority\":\"0.5\",\"twitter_card\":\"\",\"pid\":1,\"sorting\":1024,\"perms_userid\":1,\"perms_groupid\":0,\"perms_user\":31,\"perms_group\":27,\"perms_everybody\":0,\"nav_hide\":0,\"title\":\"Publication\",\"sys_language_uid\":0,\"crdate\":1775715560,\"t3ver_stage\":0,\"tstamp\":1775715560,\"uid\":5}',0,'0400$0bc6bf7f7fd3b027faf7047c648ab018:7ef5a4e3e11db8ac3fea4d7a75468161'),(5,1775715886,2,'BE',1,0,1,'sys_template','{\"oldRecord\":{\"config\":\"page = PAGE\\npage.10 = TEXT\\npage.10.value (\\n   <div style=\\\"width: 800px; margin: 15% auto;\\\">\\n      <div style=\\\"width: 300px;\\\">\\n        <svg xmlns=\\\"http:\\/\\/www.w3.org\\/2000\\/svg\\\" viewBox=\\\"0 0 150 42\\\"><path d=\\\"M60.2 14.4v27h-3.8v-27h-6.7v-3.3h17.1v3.3h-6.6zm20.2 12.9v14h-3.9v-14l-7.7-16.2h4.1l5.7 12.2 5.7-12.2h3.9l-7.8 16.2zm19.5 2.6h-3.6v11.4h-3.8V11.1s3.7-.3 7.3-.3c6.6 0 8.5 4.1 8.5 9.4 0 6.5-2.3 9.7-8.4 9.7m.4-16c-2.4 0-4.1.3-4.1.3v12.6h4.1c2.4 0 4.1-1.6 4.1-6.3 0-4.4-1-6.6-4.1-6.6m21.5 27.7c-7.1 0-9-5.2-9-15.8 0-10.2 1.9-15.1 9-15.1s9 4.9 9 15.1c.1 10.6-1.8 15.8-9 15.8m0-27.7c-3.9 0-5.2 2.6-5.2 12.1 0 9.3 1.3 12.4 5.2 12.4 3.9 0 5.2-3.1 5.2-12.4 0-9.4-1.3-12.1-5.2-12.1m19.9 27.7c-2.1 0-5.3-.6-5.7-.7v-3.1c1 .2 3.7.7 5.6.7 2.2 0 3.6-1.9 3.6-5.2 0-3.9-.6-6-3.7-6H138V24h3.1c3.5 0 3.7-3.6 3.7-5.3 0-3.4-1.1-4.8-3.2-4.8-1.9 0-4.1.5-5.3.7v-3.2c.5-.1 3-.7 5.2-.7 4.4 0 7 1.9 7 8.3 0 2.9-1 5.5-3.3 6.3 2.6.2 3.8 3.1 3.8 7.3 0 6.6-2.5 9-7.3 9\\\"\\/><path fill=\\\"#FF8700\\\" d=\\\"M31.7 28.8c-.6.2-1.1.2-1.7.2-5.2 0-12.9-18.2-12.9-24.3 0-2.2.5-3 1.3-3.6C12 1.9 4.3 4.2 1.9 7.2 1.3 8 1 9.1 1 10.6c0 9.5 10.1 31 17.3 31 3.3 0 8.8-5.4 13.4-12.8M28.4.5c6.6 0 13.2 1.1 13.2 4.8 0 7.6-4.8 16.7-7.2 16.7-4.4 0-9.9-12.1-9.9-18.2C24.5 1 25.6.5 28.4.5\\\"\\/><\\/svg>\\n      <\\/div>\\n      <h4 style=\\\"font-family: sans-serif;\\\">Welcome to a default website made with <a href=\\\"https:\\/\\/typo3.org\\\">TYPO3<\\/a><\\/h4>\\n   <\\/div>\\n)\\npage.100 = CONTENT\\npage.100 {\\n    table = tt_content\\n    select {\\n        orderBy = sorting\\n        where = {#colPos}=0\\n    }\\n}\\n\"},\"newRecord\":{\"config\":\"\"}}',0,'0400$14ea80bbb83546414a41398a77009938:35af6288617af54964e77af08c30949a'),(6,1775715906,2,'BE',1,0,1,'sys_template','{\"oldRecord\":{\"include_static_file\":\"EXT:fluid_styled_content\\/Configuration\\/TypoScript\\/,EXT:fluid_styled_content\\/Configuration\\/TypoScript\\/Styling\\/\",\"description\":\"This is an Empty Site Package TypoScript record.\\n\\nFor each website you need a TypoScript record on the main page of your website (on the top level). For better maintenance all TypoScript should be extracted into external files via @import \'EXT:site_myproject\\/Configuration\\/TypoScript\\/setup.typoscript\'\"},\"newRecord\":{\"include_static_file\":\"\",\"description\":\"This is an Empty Site Package TypoScript record.\\r\\n\\r\\nFor each website you need a TypoScript record on the main page of your website (on the top level). For better maintenance all TypoScript should be extracted into external files via @import \'EXT:site_myproject\\/Configuration\\/TypoScript\\/setup.typoscript\'\"}}',0,'0400$e268b3d8c7b91504387e33e7d6a42c5e:35af6288617af54964e77af08c30949a'),(7,1775716221,2,'BE',1,0,1,'sys_template','{\"oldRecord\":{\"include_static_file\":\"\"},\"newRecord\":{\"include_static_file\":\"EXT:bootstrap_package\\/Configuration\\/TypoScript,EXT:bootstrap_package\\/Configuration\\/TypoScript\\/Bootstrap5,EXT:bootstrap_package\\/Configuration\\/TypoScript\\/ContentElement\"}}',0,'0400$bbd8af884c838f033fb0d777610a2561:35af6288617af54964e77af08c30949a'),(8,1775717466,2,'BE',1,0,1,'pages','{\"oldRecord\":{\"backend_layout\":\"\",\"backend_layout_next_level\":\"\",\"fe_group\":\"0\",\"l10n_diffsource\":null},\"newRecord\":{\"backend_layout\":\"pagets__default\",\"backend_layout_next_level\":\"pagets__default\",\"fe_group\":\"\",\"l10n_diffsource\":\"{\\\"TSconfig\\\":\\\"\\\",\\\"abstract\\\":\\\"\\\",\\\"author\\\":\\\"\\\",\\\"author_email\\\":\\\"\\\",\\\"backend_layout\\\":\\\"\\\",\\\"backend_layout_next_level\\\":\\\"\\\",\\\"cache_tags\\\":\\\"\\\",\\\"cache_timeout\\\":\\\"\\\",\\\"canonical_link\\\":\\\"\\\",\\\"categories\\\":\\\"\\\",\\\"content_from_pid\\\":\\\"\\\",\\\"description\\\":\\\"\\\",\\\"doktype\\\":\\\"\\\",\\\"editlock\\\":\\\"\\\",\\\"endtime\\\":\\\"\\\",\\\"extendToSubpages\\\":\\\"\\\",\\\"fe_group\\\":\\\"\\\",\\\"hidden\\\":\\\"\\\",\\\"is_siteroot\\\":\\\"\\\",\\\"keywords\\\":\\\"\\\",\\\"l18n_cfg\\\":\\\"\\\",\\\"lastUpdated\\\":\\\"\\\",\\\"layout\\\":\\\"\\\",\\\"media\\\":\\\"\\\",\\\"module\\\":\\\"\\\",\\\"nav_hide\\\":\\\"\\\",\\\"nav_icon\\\":\\\"\\\",\\\"nav_icon_set\\\":\\\"\\\",\\\"nav_title\\\":\\\"\\\",\\\"newUntil\\\":\\\"\\\",\\\"no_follow\\\":\\\"\\\",\\\"no_index\\\":\\\"\\\",\\\"no_search\\\":\\\"\\\",\\\"og_description\\\":\\\"\\\",\\\"og_image\\\":\\\"\\\",\\\"og_title\\\":\\\"\\\",\\\"php_tree_stop\\\":\\\"\\\",\\\"rowDescription\\\":\\\"\\\",\\\"seo_title\\\":\\\"\\\",\\\"sitemap_changefreq\\\":\\\"\\\",\\\"sitemap_priority\\\":\\\"\\\",\\\"slug\\\":\\\"\\\",\\\"starttime\\\":\\\"\\\",\\\"subtitle\\\":\\\"\\\",\\\"target\\\":\\\"\\\",\\\"thumbnail\\\":\\\"\\\",\\\"title\\\":\\\"\\\",\\\"tsconfig_includes\\\":\\\"\\\",\\\"twitter_card\\\":\\\"\\\",\\\"twitter_description\\\":\\\"\\\",\\\"twitter_image\\\":\\\"\\\",\\\"twitter_title\\\":\\\"\\\"}\"}}',0,'0400$b2944ce79031ac832af9ea14add41a52:e175f7045d7ccbfb26ffcf279422c2e5'),(9,1775717473,2,'BE',1,0,1,'pages','{\"oldRecord\":{\"title\":\"Home\"},\"newRecord\":{\"title\":\"root\"}}',0,'0400$ccc12ba786f313ec1462f8724c48aaaf:e175f7045d7ccbfb26ffcf279422c2e5'),(10,1775717566,1,'BE',1,0,1,'tt_content','{\"CType\":\"carousel\",\"categories\":\"0\",\"layout\":\"0\",\"frame_class\":\"default\",\"space_before_class\":\"\",\"space_after_class\":\"\",\"colPos\":\"3\",\"date\":0,\"header_layout\":\"0\",\"header_position\":\"\",\"imagewidth\":0,\"imageheight\":0,\"imageorient\":\"0\",\"imagecols\":\"1\",\"recursive\":\"0\",\"list_type\":\"\",\"sectionIndex\":\"1\",\"hidden\":\"0\",\"starttime\":0,\"endtime\":0,\"l18n_parent\":0,\"l18n_diffsource\":\"\",\"bullets_type\":\"0\",\"cols\":\"0\",\"table_class\":\"\",\"table_delimiter\":\"124\",\"table_enclosure\":\"0\",\"table_header_position\":\"0\",\"table_tfoot\":0,\"target\":\"\",\"uploads_description\":0,\"uploads_type\":\"0\",\"icon_type\":\"default\",\"icon_color\":\"#FFFFFF\",\"icon_background\":\"#333333\",\"items_per_page\":10,\"subitems_header_layout\":\"2\",\"pid\":1,\"sorting\":256,\"sys_language_uid\":0,\"header\":\"\",\"header_class\":\"\",\"header_link\":\"\",\"subheader\":\"\",\"subheader_class\":\"\",\"pi_flexform\":\"<?xml version=\\\"1.0\\\" encoding=\\\"utf-8\\\" standalone=\\\"yes\\\" ?>\\n<T3FlexForms>\\n    <data>\\n        <sheet index=\\\"sDEF\\\">\\n            <language index=\\\"lDEF\\\">\\n                <field index=\\\"autoplay\\\">\\n                    <value index=\\\"vDEF\\\">0<\\/value>\\n                <\\/field>\\n                <field index=\\\"interval\\\">\\n                    <value index=\\\"vDEF\\\">5000<\\/value>\\n                <\\/field>\\n                <field index=\\\"transition\\\">\\n                    <value index=\\\"vDEF\\\">fade<\\/value>\\n                <\\/field>\\n                <field index=\\\"wrap\\\">\\n                    <value index=\\\"vDEF\\\">1<\\/value>\\n                <\\/field>\\n                <field index=\\\"show_nav_title\\\">\\n                    <value index=\\\"vDEF\\\">0<\\/value>\\n                <\\/field>\\n            <\\/language>\\n        <\\/sheet>\\n    <\\/data>\\n<\\/T3FlexForms>\",\"frame_layout\":\"default\",\"frame_options\":\"\",\"background_color_class\":\"none\",\"background_image_options\":\"<?xml version=\\\"1.0\\\" encoding=\\\"utf-8\\\" standalone=\\\"yes\\\" ?>\\n<T3FlexForms>\\n    <data>\\n        <sheet index=\\\"sDEF\\\">\\n            <language index=\\\"lDEF\\\">\\n                <field index=\\\"behaviour\\\">\\n                    <value index=\\\"vDEF\\\">cover<\\/value>\\n                <\\/field>\\n                <field index=\\\"parallax\\\">\\n                    <value index=\\\"vDEF\\\">0<\\/value>\\n                <\\/field>\\n                <field index=\\\"fade\\\">\\n                    <value index=\\\"vDEF\\\">0<\\/value>\\n                <\\/field>\\n                <field index=\\\"filter\\\">\\n                    <value index=\\\"vDEF\\\"><\\/value>\\n                <\\/field>\\n            <\\/language>\\n        <\\/sheet>\\n    <\\/data>\\n<\\/T3FlexForms>\",\"linkToTop\":\"0\",\"fe_group\":\"\",\"editlock\":\"0\",\"rowDescription\":\"\",\"crdate\":1775717566,\"t3ver_stage\":0,\"tstamp\":1775717566,\"uid\":1}',0,'0400$d8983f96f96e2ba5f4987aec52d8f361:7fa2c035f26826fe83eeecaaeddc4d40'),(11,1775717566,1,'BE',1,0,1,'tx_bootstrappackage_carousel_item','{\"tt_content\":0,\"item_type\":\"header\",\"starttime\":0,\"endtime\":0,\"l10n_parent\":0,\"layout\":\"secondary\",\"header_layout\":\"1\",\"header_position\":\"\",\"subheader_layout\":\"2\",\"text_color\":\"#FFFFFF\",\"background_color\":\"#333333\",\"pid\":1,\"sorting\":256,\"header\":\"GOV.RW\",\"header_class\":\"none\",\"subheader\":\"\",\"subheader_class\":\"none\",\"nav_title\":\"\",\"link\":\"\",\"background_image_options\":\"<?xml version=\\\"1.0\\\" encoding=\\\"utf-8\\\" standalone=\\\"yes\\\" ?>\\n<T3FlexForms>\\n    <data>\\n        <sheet index=\\\"sDEF\\\">\\n            <language index=\\\"lDEF\\\">\\n                <field index=\\\"behaviour\\\">\\n                    <value index=\\\"vDEF\\\">cover<\\/value>\\n                <\\/field>\\n                <field index=\\\"parallax\\\">\\n                    <value index=\\\"vDEF\\\">0<\\/value>\\n                <\\/field>\\n                <field index=\\\"fade\\\">\\n                    <value index=\\\"vDEF\\\">0<\\/value>\\n                <\\/field>\\n                <field index=\\\"filter\\\">\\n                    <value index=\\\"vDEF\\\"><\\/value>\\n                <\\/field>\\n            <\\/language>\\n        <\\/sheet>\\n    <\\/data>\\n<\\/T3FlexForms>\",\"hidden\":\"0\",\"sys_language_uid\":0,\"l10n_diffsource\":\"{\\\"background_color\\\":\\\"\\\",\\\"background_image\\\":\\\"\\\",\\\"background_image_options\\\":\\\"\\\",\\\"endtime\\\":\\\"\\\",\\\"header\\\":\\\"\\\",\\\"header_class\\\":\\\"\\\",\\\"header_layout\\\":\\\"\\\",\\\"header_position\\\":\\\"\\\",\\\"hidden\\\":\\\"\\\",\\\"item_type\\\":\\\"\\\",\\\"layout\\\":\\\"\\\",\\\"link\\\":\\\"\\\",\\\"nav_title\\\":\\\"\\\",\\\"starttime\\\":\\\"\\\",\\\"subheader\\\":\\\"\\\",\\\"subheader_class\\\":\\\"\\\",\\\"subheader_layout\\\":\\\"\\\",\\\"text_color\\\":\\\"\\\",\\\"tt_content\\\":\\\"\\\"}\",\"crdate\":1775717566,\"t3ver_stage\":0,\"tstamp\":1775717566,\"uid\":1}',0,'0400$d8983f96f96e2ba5f4987aec52d8f361:38c1adf1783e2211f5a3729775f3dc66'),(12,1775717566,1,'BE',1,0,1,'sys_file_reference','{\"sorting_foreign\":0,\"title\":null,\"description\":null,\"alternative\":null,\"autoplay\":0,\"hidden\":\"0\",\"l10n_parent\":0,\"l10n_diffsource\":\"\",\"pid\":1,\"crop\":\"{\\\"default\\\":{\\\"cropArea\\\":{\\\"x\\\":0,\\\"y\\\":0,\\\"width\\\":1,\\\"height\\\":1},\\\"selectedRatio\\\":\\\"NaN\\\",\\\"focusArea\\\":null},\\\"xlarge\\\":{\\\"cropArea\\\":{\\\"x\\\":0,\\\"y\\\":0,\\\"width\\\":1,\\\"height\\\":1},\\\"selectedRatio\\\":\\\"NaN\\\",\\\"focusArea\\\":null},\\\"large\\\":{\\\"cropArea\\\":{\\\"x\\\":0,\\\"y\\\":0,\\\"width\\\":1,\\\"height\\\":1},\\\"selectedRatio\\\":\\\"NaN\\\",\\\"focusArea\\\":null},\\\"medium\\\":{\\\"cropArea\\\":{\\\"x\\\":0,\\\"y\\\":0,\\\"width\\\":1,\\\"height\\\":1},\\\"selectedRatio\\\":\\\"NaN\\\",\\\"focusArea\\\":null},\\\"small\\\":{\\\"cropArea\\\":{\\\"x\\\":0,\\\"y\\\":0,\\\"width\\\":1,\\\"height\\\":1},\\\"selectedRatio\\\":\\\"NaN\\\",\\\"focusArea\\\":null},\\\"extrasmall\\\":{\\\"cropArea\\\":{\\\"x\\\":0,\\\"y\\\":0,\\\"width\\\":1,\\\"height\\\":1},\\\"selectedRatio\\\":\\\"NaN\\\",\\\"focusArea\\\":null}}\",\"uid_local\":\"3\",\"sys_language_uid\":0,\"crdate\":1775717566,\"t3ver_stage\":0,\"tstamp\":1775717566,\"uid\":1}',0,'0400$d8983f96f96e2ba5f4987aec52d8f361:4cf496f597e7b095ce8b755e6cec3c0c'),(13,1775717584,2,'BE',1,0,1,'tt_content','{\"oldRecord\":{\"frame_class\":\"default\",\"l18n_diffsource\":\"\"},\"newRecord\":{\"frame_class\":\"none\",\"l18n_diffsource\":\"{\\\"CType\\\":\\\"\\\",\\\"background_color_class\\\":\\\"\\\",\\\"background_image\\\":\\\"\\\",\\\"background_image_options\\\":\\\"\\\",\\\"categories\\\":\\\"\\\",\\\"colPos\\\":\\\"\\\",\\\"date\\\":\\\"\\\",\\\"editlock\\\":\\\"\\\",\\\"endtime\\\":\\\"\\\",\\\"fe_group\\\":\\\"\\\",\\\"frame_class\\\":\\\"\\\",\\\"frame_layout\\\":\\\"\\\",\\\"frame_options\\\":\\\"\\\",\\\"header\\\":\\\"\\\",\\\"header_class\\\":\\\"\\\",\\\"header_layout\\\":\\\"\\\",\\\"header_link\\\":\\\"\\\",\\\"header_position\\\":\\\"\\\",\\\"hidden\\\":\\\"\\\",\\\"layout\\\":\\\"\\\",\\\"linkToTop\\\":\\\"\\\",\\\"pi_flexform\\\":\\\"\\\",\\\"rowDescription\\\":\\\"\\\",\\\"sectionIndex\\\":\\\"\\\",\\\"space_after_class\\\":\\\"\\\",\\\"space_before_class\\\":\\\"\\\",\\\"starttime\\\":\\\"\\\",\\\"subheader\\\":\\\"\\\",\\\"subheader_class\\\":\\\"\\\",\\\"tx_bootstrappackage_carousel_item\\\":\\\"\\\"}\"}}',0,'0400$3a52b43e5b8759fb39b7f67f21e3bb32:7fa2c035f26826fe83eeecaaeddc4d40'),(14,1775717584,2,'BE',1,0,1,'tx_bootstrappackage_carousel_item','{\"oldRecord\":{\"l10n_diffsource\":\"{\\\"background_color\\\":\\\"\\\",\\\"background_image\\\":\\\"\\\",\\\"background_image_options\\\":\\\"\\\",\\\"endtime\\\":\\\"\\\",\\\"header\\\":\\\"\\\",\\\"header_class\\\":\\\"\\\",\\\"header_layout\\\":\\\"\\\",\\\"header_position\\\":\\\"\\\",\\\"hidden\\\":\\\"\\\",\\\"item_type\\\":\\\"\\\",\\\"layout\\\":\\\"\\\",\\\"link\\\":\\\"\\\",\\\"nav_title\\\":\\\"\\\",\\\"starttime\\\":\\\"\\\",\\\"subheader\\\":\\\"\\\",\\\"subheader_class\\\":\\\"\\\",\\\"subheader_layout\\\":\\\"\\\",\\\"text_color\\\":\\\"\\\",\\\"tt_content\\\":\\\"\\\"}\"},\"newRecord\":{\"l10n_diffsource\":\"{\\\"hidden\\\":\\\"\\\"}\"}}',0,'0400$3a52b43e5b8759fb39b7f67f21e3bb32:38c1adf1783e2211f5a3729775f3dc66'),(15,1775717587,2,'BE',1,0,1,'tt_content','{\"oldRecord\":{\"l18n_diffsource\":\"{\\\"CType\\\":\\\"\\\",\\\"background_color_class\\\":\\\"\\\",\\\"background_image\\\":\\\"\\\",\\\"background_image_options\\\":\\\"\\\",\\\"categories\\\":\\\"\\\",\\\"colPos\\\":\\\"\\\",\\\"date\\\":\\\"\\\",\\\"editlock\\\":\\\"\\\",\\\"endtime\\\":\\\"\\\",\\\"fe_group\\\":\\\"\\\",\\\"frame_class\\\":\\\"\\\",\\\"frame_layout\\\":\\\"\\\",\\\"frame_options\\\":\\\"\\\",\\\"header\\\":\\\"\\\",\\\"header_class\\\":\\\"\\\",\\\"header_layout\\\":\\\"\\\",\\\"header_link\\\":\\\"\\\",\\\"header_position\\\":\\\"\\\",\\\"hidden\\\":\\\"\\\",\\\"layout\\\":\\\"\\\",\\\"linkToTop\\\":\\\"\\\",\\\"pi_flexform\\\":\\\"\\\",\\\"rowDescription\\\":\\\"\\\",\\\"sectionIndex\\\":\\\"\\\",\\\"space_after_class\\\":\\\"\\\",\\\"space_before_class\\\":\\\"\\\",\\\"starttime\\\":\\\"\\\",\\\"subheader\\\":\\\"\\\",\\\"subheader_class\\\":\\\"\\\",\\\"tx_bootstrappackage_carousel_item\\\":\\\"\\\"}\"},\"newRecord\":{\"l18n_diffsource\":\"{\\\"CType\\\":\\\"\\\",\\\"categories\\\":\\\"\\\",\\\"colPos\\\":\\\"\\\",\\\"date\\\":\\\"\\\",\\\"editlock\\\":\\\"\\\",\\\"endtime\\\":\\\"\\\",\\\"fe_group\\\":\\\"\\\",\\\"frame_class\\\":\\\"\\\",\\\"header\\\":\\\"\\\",\\\"header_class\\\":\\\"\\\",\\\"header_layout\\\":\\\"\\\",\\\"header_link\\\":\\\"\\\",\\\"header_position\\\":\\\"\\\",\\\"hidden\\\":\\\"\\\",\\\"layout\\\":\\\"\\\",\\\"linkToTop\\\":\\\"\\\",\\\"pi_flexform\\\":\\\"\\\",\\\"rowDescription\\\":\\\"\\\",\\\"sectionIndex\\\":\\\"\\\",\\\"space_after_class\\\":\\\"\\\",\\\"space_before_class\\\":\\\"\\\",\\\"starttime\\\":\\\"\\\",\\\"subheader\\\":\\\"\\\",\\\"subheader_class\\\":\\\"\\\",\\\"tx_bootstrappackage_carousel_item\\\":\\\"\\\"}\"}}',0,'0400$3754f8950a33f68a9189106e15e1b140:7fa2c035f26826fe83eeecaaeddc4d40'),(16,1775719178,2,'BE',1,0,1,'sys_template','{\"oldRecord\":{\"config\":\"\"},\"newRecord\":{\"config\":\"page {\\r\\n  logo {\\r\\n    file = fileadmin\\/images\\/logo.png\\r\\n  }\\r\\n}\"}}',0,'0400$7c6721debf1b54ac132e37d75948b0f7:35af6288617af54964e77af08c30949a');
/*!40000 ALTER TABLE `sys_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_http_report`
--

DROP TABLE IF EXISTS `sys_http_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_http_report` (
  `uuid` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` smallint unsigned NOT NULL DEFAULT '0',
  `created` int unsigned NOT NULL,
  `changed` int unsigned NOT NULL,
  `type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `scope` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `request_time` bigint unsigned NOT NULL,
  `meta` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `details` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `summary` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`uuid`),
  KEY `type_scope` (`type`,`scope`),
  KEY `created` (`created`),
  KEY `changed` (`changed`),
  KEY `request_time` (`request_time`),
  KEY `summary_created` (`summary`,`created`),
  KEY `all_conditions` (`type`,`status`,`scope`,`summary`,`request_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_http_report`
--

LOCK TABLES `sys_http_report` WRITE;
/*!40000 ALTER TABLE `sys_http_report` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_http_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_lockedrecords`
--

DROP TABLE IF EXISTS `sys_lockedrecords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_lockedrecords` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `userid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `record_table` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `record_uid` int NOT NULL DEFAULT '0',
  `record_pid` int NOT NULL DEFAULT '0',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `feuserid` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `event` (`userid`,`tstamp`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_lockedrecords`
--

LOCK TABLES `sys_lockedrecords` WRITE;
/*!40000 ALTER TABLE `sys_lockedrecords` DISABLE KEYS */;
INSERT INTO `sys_lockedrecords` VALUES (23,1,1775719179,'sys_template',1,0,'web',0);
/*!40000 ALTER TABLE `sys_lockedrecords` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_log`
--

DROP TABLE IF EXISTS `sys_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_log` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `userid` int unsigned NOT NULL DEFAULT '0',
  `action` smallint unsigned NOT NULL DEFAULT '0',
  `recuid` int unsigned NOT NULL DEFAULT '0',
  `tablename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `recpid` int NOT NULL DEFAULT '0',
  `error` smallint unsigned NOT NULL DEFAULT '0',
  `details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `type` smallint unsigned NOT NULL DEFAULT '0',
  `channel` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `details_nr` smallint NOT NULL DEFAULT '0',
  `IP` varchar(39) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `log_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `event_pid` int NOT NULL DEFAULT '-1',
  `workspace` int NOT NULL DEFAULT '0',
  `request_id` varchar(13) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `time_micro` double NOT NULL DEFAULT '0',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `level` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'info',
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  PRIMARY KEY (`uid`),
  KEY `event` (`userid`,`event_pid`),
  KEY `recuidIdx` (`recuid`),
  KEY `user_auth` (`type`,`action`,`tstamp`),
  KEY `request` (`request_id`),
  KEY `combined_1` (`tstamp`,`type`,`userid`),
  KEY `errorcount` (`tstamp`,`error`),
  KEY `index_channel` (`channel`),
  KEY `index_level` (`level`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_log`
--

LOCK TABLES `sys_log` WRITE;
/*!40000 ALTER TABLE `sys_log` DISABLE KEYS */;
INSERT INTO `sys_log` VALUES (1,1775715120,1,1,0,'',0,0,'User %s logged in from ###IP###',255,'user',0,'102.22.171.183','[\"web\"]',-1,-99,'',0,'','info',NULL,NULL),(2,1775715560,1,1,2,'pages',0,0,'Record {table}:{uid} was inserted on page {pid}',1,'content',0,'102.22.171.183','{\"table\":\"pages\",\"uid\":2,\"pid\":1}',1,0,'',0,'','info',NULL,NULL),(3,1775715560,1,1,3,'pages',0,0,'Record {table}:{uid} was inserted on page {pid}',1,'content',0,'102.22.171.183','{\"table\":\"pages\",\"uid\":3,\"pid\":1}',1,0,'',0,'','info',NULL,NULL),(4,1775715560,1,1,4,'pages',0,0,'Record {table}:{uid} was inserted on page {pid}',1,'content',0,'102.22.171.183','{\"table\":\"pages\",\"uid\":4,\"pid\":1}',1,0,'',0,'','info',NULL,NULL),(5,1775715560,1,1,5,'pages',0,0,'Record {table}:{uid} was inserted on page {pid}',1,'content',0,'102.22.171.183','{\"table\":\"pages\",\"uid\":5,\"pid\":1}',1,0,'',0,'','info',NULL,NULL),(6,1775715844,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"nav_icon_set\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8317',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(7,1775715844,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"nav_icon_set\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8317',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(8,1775715844,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"nav_icon\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8317',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(9,1775715844,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"nav_icon\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8317',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(10,1775715844,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"nav_icon\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8321',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(11,1775715844,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"thumbnail\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8317',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(12,1775715844,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"thumbnail\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8317',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(13,1775715844,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"thumbnail\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8321',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(14,1775715844,1,2,1,'pages',0,2,'SQL error: \"{reason}\" ({table}:{uid})',1,'content',0,'102.22.171.183','{\"reason\":\"An exception occurred while executing a query: Unknown column \'nav_icon\' in \'field list\'\",\"table\":\"pages\",\"uid\":1}',-1,0,'',0,'','info',NULL,NULL),(15,1775715886,1,2,1,'sys_template',0,0,'Record {table}:{uid} was updated',1,'content',0,'102.22.171.183','{\"table\":\"sys_template\",\"uid\":1,\"history\":\"5\"}',1,0,'',0,'','info',NULL,NULL),(16,1775715906,1,2,1,'sys_template',0,0,'Record {table}:{uid} was updated',1,'content',0,'102.22.171.183','{\"table\":\"sys_template\",\"uid\":1,\"history\":\"6\"}',1,0,'',0,'','info',NULL,NULL),(17,1775716221,1,2,1,'sys_template',0,0,'Record {table}:{uid} was updated',1,'content',0,'102.22.171.183','{\"table\":\"sys_template\",\"uid\":1,\"history\":\"7\"}',1,0,'',0,'','info',NULL,NULL),(18,1775717406,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"nav_icon_set\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8317',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(19,1775717406,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"nav_icon_set\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8317',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(20,1775717406,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"nav_icon\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8317',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(21,1775717406,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"nav_icon\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8317',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(22,1775717406,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"nav_icon\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8321',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(23,1775717406,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"thumbnail\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8317',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(24,1775717406,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"thumbnail\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8317',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(25,1775717406,1,0,0,'',0,2,'Core: Error handler (BE): PHP Warning: Undefined array key \"thumbnail\" in /var/www/typo3-site/vendor/typo3/cms-core/Classes/DataHandling/DataHandler.php line 8321',5,'php',0,'102.22.171.183','',-1,0,'',0,'','warning',NULL,NULL),(26,1775717406,1,2,1,'pages',0,2,'SQL error: \"{reason}\" ({table}:{uid})',1,'content',0,'102.22.171.183','{\"reason\":\"An exception occurred while executing a query: Unknown column \'nav_icon\' in \'field list\'\",\"table\":\"pages\",\"uid\":1}',-1,0,'',0,'','info',NULL,NULL),(27,1775717466,1,2,1,'pages',0,0,'Record {table}:{uid} was updated',1,'content',0,'102.22.171.183','{\"table\":\"pages\",\"uid\":1,\"history\":\"8\"}',0,0,'',0,'','info',NULL,NULL),(28,1775717473,1,2,1,'pages',0,0,'Record {table}:{uid} was updated',1,'content',0,'102.22.171.183','{\"table\":\"pages\",\"uid\":1,\"history\":\"9\"}',0,0,'',0,'','info',NULL,NULL),(29,1775717547,1,1,0,'',0,0,'Uploading file \"{identifier}\" to \"{destination}\"',2,'file',0,'102.22.171.183','{\"identifier\":\"08.jpg\",\"destination\":\"\\/user_upload\\/\"}',-1,0,'',0,'','info',NULL,NULL),(30,1775717566,1,1,1,'tt_content',0,0,'Record {table}:{uid} was inserted on page {pid}',1,'content',0,'102.22.171.183','{\"table\":\"tt_content\",\"uid\":1,\"pid\":1}',1,0,'',0,'','info',NULL,NULL),(31,1775717566,1,1,1,'tx_bootstrappackage_carousel_item',0,0,'Record {table}:{uid} was inserted on page {pid}',1,'content',0,'102.22.171.183','{\"table\":\"tx_bootstrappackage_carousel_item\",\"uid\":1,\"pid\":1}',1,0,'',0,'','info',NULL,NULL),(32,1775717566,1,1,1,'sys_file_reference',0,0,'Record {table}:{uid} was inserted on page {pid}',1,'content',0,'102.22.171.183','{\"table\":\"sys_file_reference\",\"uid\":1,\"pid\":1}',1,0,'',0,'','info',NULL,NULL),(33,1775717566,1,2,1,'tt_content',0,0,'Record {table}:{uid} was updated',1,'content',0,'102.22.171.183','{\"table\":\"tt_content\",\"uid\":1,\"history\":0}',1,0,'',0,'','info',NULL,NULL),(34,1775717566,1,2,1,'tx_bootstrappackage_carousel_item',0,0,'Record {table}:{uid} was updated',1,'content',0,'102.22.171.183','{\"table\":\"tx_bootstrappackage_carousel_item\",\"uid\":1,\"history\":0}',1,0,'',0,'','info',NULL,NULL),(35,1775717584,1,2,1,'tt_content',0,0,'Record {table}:{uid} was updated',1,'content',0,'102.22.171.183','{\"table\":\"tt_content\",\"uid\":1,\"history\":\"13\"}',1,0,'',0,'','info',NULL,NULL),(36,1775717584,1,2,1,'tx_bootstrappackage_carousel_item',0,0,'Record {table}:{uid} was updated',1,'content',0,'102.22.171.183','{\"table\":\"tx_bootstrappackage_carousel_item\",\"uid\":1,\"history\":\"14\"}',1,0,'',0,'','info',NULL,NULL),(37,1775717587,1,2,1,'tt_content',0,0,'Record {table}:{uid} was updated',1,'content',0,'102.22.171.183','{\"table\":\"tt_content\",\"uid\":1,\"history\":\"15\"}',1,0,'',0,'','info',NULL,NULL),(38,1775718789,1,1,0,'',0,0,'User %s logged in from ###IP###',255,'user',0,'102.22.171.183','[\"web\"]',-1,-99,'',0,'','info',NULL,NULL),(39,1775718830,1,2,0,'site',0,0,'Site configuration \'%s\' was updated.',6,'site',0,'102.22.171.183','[\"main\"]',-1,0,'',0,'','info',NULL,NULL),(40,1775718832,1,2,0,'site',0,0,'Site configuration \'%s\' was updated.',6,'site',0,'102.22.171.183','[\"main\"]',-1,0,'',0,'','info',NULL,NULL),(41,1775718836,1,1,0,'',0,0,'User {username} has cleared the cache (cacheCmd={command})',3,'default',0,'102.22.171.183','{\"username\":\"web\",\"command\":\"pages\"}',-1,0,'',0,'','info',NULL,NULL),(42,1775718838,1,1,0,'',0,0,'User {username} has cleared the cache (cacheCmd={command})',3,'default',0,'102.22.171.183','{\"username\":\"web\",\"command\":\"all\"}',-1,0,'',0,'','info',NULL,NULL),(43,1775719178,1,2,1,'sys_template',0,0,'Record {table}:{uid} was updated',1,'content',0,'102.22.171.183','{\"table\":\"sys_template\",\"uid\":1,\"history\":\"16\"}',1,0,'',0,'','info',NULL,NULL),(44,1775719181,1,1,0,'',0,0,'User {username} has cleared the cache (cacheCmd={command})',3,'default',0,'102.22.171.183','{\"username\":\"web\",\"command\":\"pages\"}',-1,0,'',0,'','info',NULL,NULL);
/*!40000 ALTER TABLE `sys_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_messenger_messages`
--

DROP TABLE IF EXISTS `sys_messenger_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_messenger_messages` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `body` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `headers` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue_name` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL,
  `available_at` datetime NOT NULL,
  `delivered_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `queue_name` (`queue_name`),
  KEY `available_at` (`available_at`),
  KEY `delivered_at` (`delivered_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_messenger_messages`
--

LOCK TABLES `sys_messenger_messages` WRITE;
/*!40000 ALTER TABLE `sys_messenger_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_messenger_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_news`
--

DROP TABLE IF EXISTS `sys_news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_news` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`,`hidden`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_news`
--

LOCK TABLES `sys_news` WRITE;
/*!40000 ALTER TABLE `sys_news` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_note`
--

DROP TABLE IF EXISTS `sys_note`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_note` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `sorting` int NOT NULL DEFAULT '0',
  `cruser` int unsigned NOT NULL DEFAULT '0',
  `category` int unsigned NOT NULL DEFAULT '0',
  `subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `personal` smallint unsigned NOT NULL DEFAULT '0',
  `position` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_note`
--

LOCK TABLES `sys_note` WRITE;
/*!40000 ALTER TABLE `sys_note` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_note` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_reaction`
--

DROP TABLE IF EXISTS `sys_reaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_reaction` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `updatedon` int unsigned NOT NULL DEFAULT '0',
  `createdon` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `disabled` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `impersonate_user` int unsigned NOT NULL DEFAULT '0',
  `storage_pid` int unsigned NOT NULL DEFAULT '0',
  `reaction_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `identifier` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `table_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `fields` json DEFAULT (NULL),
  PRIMARY KEY (`uid`),
  UNIQUE KEY `identifier_key` (`identifier`),
  KEY `index_source` (`reaction_type`(5)),
  KEY `parent` (`pid`,`deleted`,`disabled`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_reaction`
--

LOCK TABLES `sys_reaction` WRITE;
/*!40000 ALTER TABLE `sys_reaction` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_reaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_refindex`
--

DROP TABLE IF EXISTS `sys_refindex`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_refindex` (
  `hash` varchar(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL DEFAULT '',
  `tablename` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `recuid` int unsigned NOT NULL DEFAULT '0',
  `field` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '2147483647',
  `t3ver_state` int unsigned NOT NULL DEFAULT '0',
  `flexpointer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `softref_key` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `softref_id` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `sorting` int NOT NULL DEFAULT '0',
  `workspace` int unsigned NOT NULL DEFAULT '0',
  `ref_table` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `ref_uid` int NOT NULL DEFAULT '0',
  `ref_field` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `ref_hidden` smallint unsigned NOT NULL DEFAULT '0',
  `ref_starttime` int unsigned NOT NULL DEFAULT '0',
  `ref_endtime` int unsigned NOT NULL DEFAULT '2147483647',
  `ref_t3ver_state` int unsigned NOT NULL DEFAULT '0',
  `ref_sorting` int NOT NULL DEFAULT '0',
  `ref_string` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`hash`),
  KEY `lookup_rec` (`tablename`,`recuid`,`field`,`workspace`,`ref_t3ver_state`,`ref_hidden`,`ref_starttime`,`ref_endtime`),
  KEY `lookup_ref` (`ref_table`,`ref_uid`,`tablename`,`workspace`,`t3ver_state`,`hidden`,`starttime`,`endtime`),
  KEY `lookup_string` (`ref_string`(191)),
  KEY `idx_softref_key` (`softref_key`,`ref_uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_refindex`
--

LOCK TABLES `sys_refindex` WRITE;
/*!40000 ALTER TABLE `sys_refindex` DISABLE KEYS */;
INSERT INTO `sys_refindex` VALUES ('22650531ec7ef56bbfc514bb98a30966','tx_bootstrappackage_carousel_item',1,'tt_content',0,0,2147483647,0,'','','',0,0,'tt_content',1,'',0,0,2147483647,0,0,''),('492dd930b8f60827688eb9f5332f18c9','sys_file_reference',1,'uid_local',0,0,2147483647,0,'','','',0,0,'sys_file',3,'',0,0,2147483647,0,0,''),('7eb2997080a2536dca8859e8990c4419','tx_bootstrappackage_carousel_item',1,'background_image',0,0,2147483647,0,'','','',0,0,'sys_file_reference',1,'',0,0,2147483647,0,0,''),('d762da2cbea3fc2bcaf1db96ded74dd7','sys_file',3,'storage',0,0,2147483647,0,'','','',0,0,'sys_file_storage',1,'',0,0,2147483647,0,0,''),('e2a40f94dd6b5d35183f7cbfc0da5ab9','tt_content',1,'tx_bootstrappackage_carousel_item',0,0,2147483647,0,'','','',0,0,'tx_bootstrappackage_carousel_item',1,'',0,0,2147483647,0,0,'');
/*!40000 ALTER TABLE `sys_refindex` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_registry`
--

DROP TABLE IF EXISTS `sys_registry`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_registry` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `entry_namespace` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `entry_key` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `entry_value` mediumblob DEFAULT (NULL),
  PRIMARY KEY (`uid`),
  UNIQUE KEY `entry_identifier` (`entry_namespace`,`entry_key`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_registry`
--

LOCK TABLES `sys_registry` WRITE;
/*!40000 ALTER TABLE `sys_registry` DISABLE KEYS */;
INSERT INTO `sys_registry` VALUES (1,'installUpdate','TYPO3\\CMS\\Install\\Updates\\BackendGroupsExplicitAllowDenyMigration',_binary 'i:1;'),(2,'installUpdate','TYPO3\\CMS\\Install\\Updates\\BackendModulePermissionMigration',_binary 'i:1;'),(3,'installUpdate','TYPO3\\CMS\\Install\\Updates\\IndexedSearchCTypeMigration',_binary 'i:1;'),(4,'installUpdate','TYPO3\\CMS\\Install\\Updates\\MigrateSiteSettingsConfigUpdate',_binary 'i:1;'),(5,'installUpdate','TYPO3\\CMS\\Install\\Updates\\PagesRecyclerDoktypeMigration',_binary 'i:1;'),(6,'installUpdate','TYPO3\\CMS\\Install\\Updates\\SynchronizeColPosAndCTypeWithDefaultLanguage',_binary 'i:1;'),(7,'installUpdate','TYPO3\\CMS\\Install\\Updates\\SysFileCollectionIdentifierMigration',_binary 'i:1;'),(8,'installUpdate','TYPO3\\CMS\\Install\\Updates\\SysFileMountIdentifierMigration',_binary 'i:1;'),(9,'installUpdate','TYPO3\\CMS\\Install\\Updates\\SysLogSerializationUpdate',_binary 'i:1;'),(10,'installUpdate','TYPO3\\CMS\\Install\\Updates\\SysTemplateNoWorkspaceMigration',_binary 'i:1;'),(11,'installUpdate','TYPO3\\CMS\\Extensionmanager\\Updates\\FeLoginModeExtractionUpdate',_binary 'i:1;'),(12,'installUpdateRows','rowUpdatersDone',_binary 'a:1:{i:0;s:69:\"TYPO3\\CMS\\Install\\Updates\\RowUpdater\\SysRedirectRootPageMoveMigration\";}'),(13,'core','formProtectionSessionToken:1',_binary 's:64:\"6a37a4b87302839b4008ad7cbf7abe6a19599676ad618d97e23f67c96b636f2a\";');
/*!40000 ALTER TABLE `sys_registry` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_template`
--

DROP TABLE IF EXISTS `sys_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_template` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `sorting` int NOT NULL DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `tx_impexp_origuid` int NOT NULL DEFAULT '0',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `root` smallint unsigned NOT NULL DEFAULT '0',
  `clear` smallint unsigned NOT NULL DEFAULT '0',
  `constants` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `include_static_file` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `basedOn` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `includeStaticAfterBasedOn` smallint unsigned NOT NULL DEFAULT '0',
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `static_file_mode` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `roottemplate` (`deleted`,`hidden`,`root`),
  KEY `parent` (`pid`,`deleted`,`hidden`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_template`
--

LOCK TABLES `sys_template` WRITE;
/*!40000 ALTER TABLE `sys_template` DISABLE KEYS */;
INSERT INTO `sys_template` VALUES (1,1,1775719178,1775715116,0,0,0,0,0,'This is an Empty Site Package TypoScript record.\r\n\r\nFor each website you need a TypoScript record on the main page of your website (on the top level). For better maintenance all TypoScript should be extracted into external files via @import \'EXT:site_myproject/Configuration/TypoScript/setup.typoscript\'',0,'Main TypoScript Rendering',1,3,'','EXT:bootstrap_package/Configuration/TypoScript,EXT:bootstrap_package/Configuration/TypoScript/Bootstrap5,EXT:bootstrap_package/Configuration/TypoScript/ContentElement',NULL,0,'page {\r\n  logo {\r\n    file = fileadmin/images/logo.png\r\n  }\r\n}',0);
/*!40000 ALTER TABLE `sys_template` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sys_webhook`
--

DROP TABLE IF EXISTS `sys_webhook`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sys_webhook` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `updatedon` int unsigned NOT NULL DEFAULT '0',
  `createdon` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `disabled` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `webhook_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `identifier` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `secret` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (_utf8mb4''),
  `method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `verify_ssl` smallint unsigned NOT NULL DEFAULT '1',
  `additional_headers` json DEFAULT (NULL),
  PRIMARY KEY (`uid`),
  UNIQUE KEY `identifier_key` (`identifier`),
  KEY `index_source` (`webhook_type`(5)),
  KEY `parent` (`pid`,`deleted`,`disabled`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sys_webhook`
--

LOCK TABLES `sys_webhook` WRITE;
/*!40000 ALTER TABLE `sys_webhook` DISABLE KEYS */;
/*!40000 ALTER TABLE `sys_webhook` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tt_content`
--

DROP TABLE IF EXISTS `tt_content`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tt_content` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `fe_group` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `sorting` int NOT NULL DEFAULT '0',
  `rowDescription` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `editlock` smallint unsigned NOT NULL DEFAULT '0',
  `sys_language_uid` int NOT NULL DEFAULT '0',
  `l18n_parent` int unsigned NOT NULL DEFAULT '0',
  `l10n_source` int unsigned NOT NULL DEFAULT '0',
  `l10n_state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `l18n_diffsource` mediumblob DEFAULT (NULL),
  `t3ver_oid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_wsid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_state` smallint NOT NULL DEFAULT '0',
  `t3ver_stage` int NOT NULL DEFAULT '0',
  `frame_class` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `colPos` int unsigned NOT NULL DEFAULT '0',
  `table_caption` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tx_impexp_origuid` int NOT NULL DEFAULT '0',
  `CType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `categories` int unsigned NOT NULL DEFAULT '0',
  `layout` int unsigned NOT NULL DEFAULT '0',
  `space_before_class` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `space_after_class` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `date` bigint NOT NULL DEFAULT '0',
  `header` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `header_layout` int unsigned NOT NULL DEFAULT '0',
  `header_position` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `header_link` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (_utf8mb4''),
  `subheader` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `bodytext` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `image` int unsigned NOT NULL DEFAULT '0',
  `assets` int unsigned NOT NULL DEFAULT '0',
  `imagewidth` int unsigned NOT NULL DEFAULT '0',
  `imageheight` int unsigned NOT NULL DEFAULT '0',
  `imageorient` int unsigned NOT NULL DEFAULT '0',
  `imageborder` smallint unsigned NOT NULL DEFAULT '0',
  `image_zoom` smallint unsigned NOT NULL DEFAULT '0',
  `imagecols` int unsigned NOT NULL DEFAULT '0',
  `pages` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `recursive` int unsigned NOT NULL DEFAULT '0',
  `list_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `media` int unsigned NOT NULL DEFAULT '0',
  `records` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `sectionIndex` smallint unsigned NOT NULL DEFAULT '1',
  `linkToTop` smallint unsigned NOT NULL DEFAULT '0',
  `pi_flexform` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `selected_categories` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `category_field` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `bullets_type` int unsigned NOT NULL DEFAULT '0',
  `cols` int unsigned NOT NULL DEFAULT '0',
  `table_class` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `table_delimiter` int unsigned NOT NULL DEFAULT '0',
  `table_enclosure` int unsigned NOT NULL DEFAULT '0',
  `table_header_position` int unsigned NOT NULL DEFAULT '0',
  `table_tfoot` smallint unsigned NOT NULL DEFAULT '0',
  `file_collections` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `filelink_size` smallint unsigned NOT NULL DEFAULT '0',
  `filelink_sorting` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `filelink_sorting_direction` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `target` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `uploads_description` smallint unsigned NOT NULL DEFAULT '0',
  `uploads_type` int unsigned NOT NULL DEFAULT '0',
  `header_class` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `subheader_class` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `teaser` text COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `aspect_ratio` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1.3333333333333',
  `items_per_page` int unsigned DEFAULT '10',
  `readmore_label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `quote_source` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `quote_link` varchar(1024) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `panel_class` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `file_folder` text COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `icon_set` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `icon_file` int unsigned DEFAULT '0',
  `icon_position` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `icon_size` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `icon_type` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `icon_color` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `icon_background` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `external_media_title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `external_media_source` varchar(1024) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `external_media_ratio` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `tx_bootstrappackage_card_group_item` int unsigned DEFAULT '0',
  `tx_bootstrappackage_carousel_item` int unsigned DEFAULT '0',
  `tx_bootstrappackage_accordion_item` int unsigned DEFAULT '0',
  `tx_bootstrappackage_icon_group_item` int unsigned DEFAULT '0',
  `tx_bootstrappackage_tab_item` int unsigned DEFAULT '0',
  `tx_bootstrappackage_timeline_item` int unsigned DEFAULT '0',
  `frame_layout` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `frame_options` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `background_color_class` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `background_image` int unsigned DEFAULT '0',
  `background_image_options` mediumtext COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `subitems_header_layout` int unsigned NOT NULL DEFAULT '4',
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`sorting`),
  KEY `t3ver_oid` (`t3ver_oid`,`t3ver_wsid`),
  KEY `language` (`l18n_parent`,`sys_language_uid`),
  KEY `translation_source` (`l10n_source`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tt_content`
--

LOCK TABLES `tt_content` WRITE;
/*!40000 ALTER TABLE `tt_content` DISABLE KEYS */;
INSERT INTO `tt_content` VALUES (1,1,1775717587,1775717566,0,0,0,0,'',256,'',0,0,0,0,NULL,_binary '{\"CType\":\"\",\"categories\":\"\",\"colPos\":\"\",\"date\":\"\",\"editlock\":\"\",\"endtime\":\"\",\"fe_group\":\"\",\"frame_class\":\"\",\"header\":\"\",\"header_class\":\"\",\"header_layout\":\"\",\"header_link\":\"\",\"header_position\":\"\",\"hidden\":\"\",\"layout\":\"\",\"linkToTop\":\"\",\"pi_flexform\":\"\",\"rowDescription\":\"\",\"sectionIndex\":\"\",\"space_after_class\":\"\",\"space_before_class\":\"\",\"starttime\":\"\",\"subheader\":\"\",\"subheader_class\":\"\",\"tx_bootstrappackage_carousel_item\":\"\"}',0,0,0,0,'none',3,NULL,0,'carousel',0,0,'','',0,'',0,'','','',NULL,0,0,0,0,0,0,0,1,NULL,0,'',0,NULL,1,0,'<?xml version=\"1.0\" encoding=\"utf-8\" standalone=\"yes\" ?>\n<T3FlexForms>\n    <data>\n        <sheet index=\"sDEF\">\n            <language index=\"lDEF\">\n                <field index=\"autoplay\">\n                    <value index=\"vDEF\">0</value>\n                </field>\n                <field index=\"interval\">\n                    <value index=\"vDEF\">5000</value>\n                </field>\n                <field index=\"transition\">\n                    <value index=\"vDEF\">fade</value>\n                </field>\n                <field index=\"wrap\">\n                    <value index=\"vDEF\">1</value>\n                </field>\n                <field index=\"show_nav_title\">\n                    <value index=\"vDEF\">0</value>\n                </field>\n            </language>\n        </sheet>\n    </data>\n</T3FlexForms>',NULL,'',0,0,'',124,0,0,0,NULL,0,'','','',0,0,'','',NULL,'1.3333333333333',10,'','','','default',NULL,'','',0,'','default','default','#FFFFFF','#333333','','','',0,1,0,0,0,0,'default','','none',0,'<?xml version=\"1.0\" encoding=\"utf-8\" standalone=\"yes\" ?>\n<T3FlexForms>\n    <data>\n        <sheet index=\"sDEF\">\n            <language index=\"lDEF\">\n                <field index=\"behaviour\">\n                    <value index=\"vDEF\">cover</value>\n                </field>\n                <field index=\"parallax\">\n                    <value index=\"vDEF\">0</value>\n                </field>\n                <field index=\"fade\">\n                    <value index=\"vDEF\">0</value>\n                </field>\n                <field index=\"filter\">\n                    <value index=\"vDEF\"></value>\n                </field>\n            </language>\n        </sheet>\n    </data>\n</T3FlexForms>',2);
/*!40000 ALTER TABLE `tt_content` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tx_bootstrappackage_accordion_item`
--

DROP TABLE IF EXISTS `tx_bootstrappackage_accordion_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tx_bootstrappackage_accordion_item` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `sorting` int NOT NULL DEFAULT '0',
  `sys_language_uid` int NOT NULL DEFAULT '0',
  `l10n_parent` int unsigned NOT NULL DEFAULT '0',
  `l10n_state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `t3_origuid` int unsigned NOT NULL DEFAULT '0',
  `l10n_diffsource` mediumblob DEFAULT (NULL),
  `t3ver_oid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_wsid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_state` smallint NOT NULL DEFAULT '0',
  `t3ver_stage` int NOT NULL DEFAULT '0',
  `tt_content` int unsigned DEFAULT '0',
  `header` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `bodytext` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `media` int unsigned DEFAULT '0',
  `mediaorient` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'left',
  `imagecols` smallint unsigned NOT NULL DEFAULT '1',
  `image_zoom` smallint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`,`hidden`),
  KEY `t3ver_oid` (`t3ver_oid`,`t3ver_wsid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tx_bootstrappackage_accordion_item`
--

LOCK TABLES `tx_bootstrappackage_accordion_item` WRITE;
/*!40000 ALTER TABLE `tx_bootstrappackage_accordion_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `tx_bootstrappackage_accordion_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tx_bootstrappackage_card_group_item`
--

DROP TABLE IF EXISTS `tx_bootstrappackage_card_group_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tx_bootstrappackage_card_group_item` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `sorting` int NOT NULL DEFAULT '0',
  `sys_language_uid` int NOT NULL DEFAULT '0',
  `l10n_parent` int unsigned NOT NULL DEFAULT '0',
  `l10n_state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `t3_origuid` int unsigned NOT NULL DEFAULT '0',
  `l10n_diffsource` mediumblob DEFAULT (NULL),
  `t3ver_oid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_wsid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_state` smallint NOT NULL DEFAULT '0',
  `t3ver_stage` int NOT NULL DEFAULT '0',
  `tt_content` int unsigned DEFAULT '0',
  `header` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `subheader` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `image` int NOT NULL DEFAULT '0',
  `bodytext` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `link` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `link_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `link_icon_set` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `link_icon_identifier` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `link_icon` int unsigned DEFAULT '0',
  `link_class` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`,`hidden`),
  KEY `t3ver_oid` (`t3ver_oid`,`t3ver_wsid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tx_bootstrappackage_card_group_item`
--

LOCK TABLES `tx_bootstrappackage_card_group_item` WRITE;
/*!40000 ALTER TABLE `tx_bootstrappackage_card_group_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `tx_bootstrappackage_card_group_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tx_bootstrappackage_carousel_item`
--

DROP TABLE IF EXISTS `tx_bootstrappackage_carousel_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tx_bootstrappackage_carousel_item` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `sorting` int NOT NULL DEFAULT '0',
  `sys_language_uid` int NOT NULL DEFAULT '0',
  `l10n_parent` int unsigned NOT NULL DEFAULT '0',
  `l10n_state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `t3_origuid` int unsigned NOT NULL DEFAULT '0',
  `l10n_diffsource` mediumblob DEFAULT (NULL),
  `t3ver_oid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_wsid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_state` smallint NOT NULL DEFAULT '0',
  `t3ver_stage` int NOT NULL DEFAULT '0',
  `tt_content` int unsigned DEFAULT '0',
  `item_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `layout` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `header` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `header_layout` smallint unsigned NOT NULL DEFAULT '1',
  `header_position` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'center',
  `header_class` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `subheader` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `subheader_layout` smallint unsigned NOT NULL DEFAULT '2',
  `subheader_class` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `nav_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `button_text` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `bodytext` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `image` int unsigned DEFAULT '0',
  `link` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `text_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `background_color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `background_image` int unsigned DEFAULT '0',
  `background_image_options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`,`hidden`),
  KEY `t3ver_oid` (`t3ver_oid`,`t3ver_wsid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tx_bootstrappackage_carousel_item`
--

LOCK TABLES `tx_bootstrappackage_carousel_item` WRITE;
/*!40000 ALTER TABLE `tx_bootstrappackage_carousel_item` DISABLE KEYS */;
INSERT INTO `tx_bootstrappackage_carousel_item` VALUES (1,1,1775717587,1775717566,0,0,0,0,1,0,0,NULL,0,_binary '{\"hidden\":\"\"}',0,0,0,0,1,'header','secondary','GOV.RW',1,'','none','',2,'none','','',NULL,0,'','#FFFFFF','#333333',1,'<?xml version=\"1.0\" encoding=\"utf-8\" standalone=\"yes\" ?>\n<T3FlexForms>\n    <data>\n        <sheet index=\"sDEF\">\n            <language index=\"lDEF\">\n                <field index=\"behaviour\">\n                    <value index=\"vDEF\">cover</value>\n                </field>\n                <field index=\"parallax\">\n                    <value index=\"vDEF\">0</value>\n                </field>\n                <field index=\"fade\">\n                    <value index=\"vDEF\">0</value>\n                </field>\n                <field index=\"filter\">\n                    <value index=\"vDEF\"></value>\n                </field>\n            </language>\n        </sheet>\n    </data>\n</T3FlexForms>');
/*!40000 ALTER TABLE `tx_bootstrappackage_carousel_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tx_bootstrappackage_icon_group_item`
--

DROP TABLE IF EXISTS `tx_bootstrappackage_icon_group_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tx_bootstrappackage_icon_group_item` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `sorting` int NOT NULL DEFAULT '0',
  `sys_language_uid` int NOT NULL DEFAULT '0',
  `l10n_parent` int unsigned NOT NULL DEFAULT '0',
  `l10n_state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `t3_origuid` int unsigned NOT NULL DEFAULT '0',
  `l10n_diffsource` mediumblob DEFAULT (NULL),
  `t3ver_oid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_wsid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_state` smallint NOT NULL DEFAULT '0',
  `t3ver_stage` int NOT NULL DEFAULT '0',
  `tt_content` int unsigned DEFAULT '0',
  `header` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `subheader` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `bodytext` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `link` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `icon_set` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `icon_identifier` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `icon_file` int unsigned DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`,`hidden`),
  KEY `t3ver_oid` (`t3ver_oid`,`t3ver_wsid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tx_bootstrappackage_icon_group_item`
--

LOCK TABLES `tx_bootstrappackage_icon_group_item` WRITE;
/*!40000 ALTER TABLE `tx_bootstrappackage_icon_group_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `tx_bootstrappackage_icon_group_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tx_bootstrappackage_tab_item`
--

DROP TABLE IF EXISTS `tx_bootstrappackage_tab_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tx_bootstrappackage_tab_item` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `sorting` int NOT NULL DEFAULT '0',
  `sys_language_uid` int NOT NULL DEFAULT '0',
  `l10n_parent` int unsigned NOT NULL DEFAULT '0',
  `l10n_state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `t3_origuid` int unsigned NOT NULL DEFAULT '0',
  `l10n_diffsource` mediumblob DEFAULT (NULL),
  `t3ver_oid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_wsid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_state` smallint NOT NULL DEFAULT '0',
  `t3ver_stage` int NOT NULL DEFAULT '0',
  `tt_content` int unsigned DEFAULT '0',
  `header` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `bodytext` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `media` int unsigned DEFAULT '0',
  `mediaorient` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'left',
  `imagecols` smallint unsigned NOT NULL DEFAULT '1',
  `image_zoom` smallint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`,`hidden`),
  KEY `t3ver_oid` (`t3ver_oid`,`t3ver_wsid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tx_bootstrappackage_tab_item`
--

LOCK TABLES `tx_bootstrappackage_tab_item` WRITE;
/*!40000 ALTER TABLE `tx_bootstrappackage_tab_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `tx_bootstrappackage_tab_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tx_bootstrappackage_timeline_item`
--

DROP TABLE IF EXISTS `tx_bootstrappackage_timeline_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tx_bootstrappackage_timeline_item` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `deleted` smallint unsigned NOT NULL DEFAULT '0',
  `hidden` smallint unsigned NOT NULL DEFAULT '0',
  `starttime` int unsigned NOT NULL DEFAULT '0',
  `endtime` int unsigned NOT NULL DEFAULT '0',
  `sys_language_uid` int NOT NULL DEFAULT '0',
  `l10n_parent` int unsigned NOT NULL DEFAULT '0',
  `l10n_state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `t3_origuid` int unsigned NOT NULL DEFAULT '0',
  `l10n_diffsource` mediumblob DEFAULT (NULL),
  `t3ver_oid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_wsid` int unsigned NOT NULL DEFAULT '0',
  `t3ver_state` smallint NOT NULL DEFAULT '0',
  `t3ver_stage` int NOT NULL DEFAULT '0',
  `tt_content` int unsigned DEFAULT '0',
  `date` datetime DEFAULT NULL,
  `header` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `bodytext` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `icon_set` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `icon_identifier` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `icon_file` int unsigned DEFAULT '0',
  `image` int unsigned DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `parent` (`pid`,`deleted`,`hidden`),
  KEY `t3ver_oid` (`t3ver_oid`,`t3ver_wsid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tx_bootstrappackage_timeline_item`
--

LOCK TABLES `tx_bootstrappackage_timeline_item` WRITE;
/*!40000 ALTER TABLE `tx_bootstrappackage_timeline_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `tx_bootstrappackage_timeline_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tx_extensionmanager_domain_model_extension`
--

DROP TABLE IF EXISTS `tx_extensionmanager_domain_model_extension`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tx_extensionmanager_domain_model_extension` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `extension_key` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `remote` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ter',
  `version` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `alldownloadcounter` int unsigned NOT NULL DEFAULT '0',
  `downloadcounter` int unsigned NOT NULL DEFAULT '0',
  `title` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `serialized_dependencies` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `author_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `author_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `ownerusername` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `md5hash` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `authorcompany` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `integer_version` int NOT NULL DEFAULT '0',
  `lastreviewedversion` int NOT NULL DEFAULT '0',
  `documentation_link` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `distribution_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `distribution_welcome_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `state` int unsigned NOT NULL DEFAULT '0',
  `category` int unsigned NOT NULL DEFAULT '0',
  `last_updated` bigint NOT NULL DEFAULT '0',
  `update_comment` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT (NULL),
  `current_version` smallint unsigned NOT NULL DEFAULT '0',
  `review_state` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  UNIQUE KEY `versionextrepo` (`extension_key`,`version`,`remote`),
  KEY `index_extrepo` (`extension_key`,`remote`),
  KEY `index_versionrepo` (`integer_version`,`remote`,`extension_key`),
  KEY `index_currentversions` (`current_version`,`review_state`),
  KEY `parent` (`pid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tx_extensionmanager_domain_model_extension`
--

LOCK TABLES `tx_extensionmanager_domain_model_extension` WRITE;
/*!40000 ALTER TABLE `tx_extensionmanager_domain_model_extension` DISABLE KEYS */;
/*!40000 ALTER TABLE `tx_extensionmanager_domain_model_extension` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tx_impexp_presets`
--

DROP TABLE IF EXISTS `tx_impexp_presets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tx_impexp_presets` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int unsigned NOT NULL DEFAULT '0',
  `tstamp` int unsigned NOT NULL DEFAULT '0',
  `crdate` int unsigned NOT NULL DEFAULT '0',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `public` smallint NOT NULL DEFAULT '0',
  `item_uid` int NOT NULL DEFAULT '0',
  `user_uid` int unsigned NOT NULL DEFAULT '0',
  `preset_data` blob DEFAULT (NULL),
  PRIMARY KEY (`uid`),
  KEY `lookup` (`item_uid`),
  KEY `parent` (`pid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tx_impexp_presets`
--

LOCK TABLES `tx_impexp_presets` WRITE;
/*!40000 ALTER TABLE `tx_impexp_presets` DISABLE KEYS */;
/*!40000 ALTER TABLE `tx_impexp_presets` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-10 16:26:22
