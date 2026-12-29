-- Battle Pay (in-game shop) - world database tables
-- Apply manually:  mysql -u root -p123456 world < 02_world_battlepay_tables.sql
-- Adapted from pandaria_5.4.8 sql/updates/world/battlepay/*.sql (data-only there) to full DDL.

CREATE TABLE IF NOT EXISTS `battle_pay_product` (
  `id` int(10) unsigned NOT NULL,
  `title` varchar(55) NOT NULL,
  `description` varchar(500) NOT NULL,
  `icon` int(10) unsigned NOT NULL DEFAULT '0',
  `price` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'Price in points (multiplied by 10000 internally)',
  `discount` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'Discount percent, 0..99',
  `displayId` int(10) unsigned NOT NULL DEFAULT '0',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '0 = item, 2 = service',
  `choiceType` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `flags` int(10) unsigned NOT NULL DEFAULT '0',
  `flagsInfo` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Battle Pay products';

CREATE TABLE IF NOT EXISTS `battle_pay_product_locale` (
  `ID` int(10) unsigned NOT NULL,
  `Locale` varchar(4) NOT NULL,
  `Title` varchar(55) NOT NULL,
  `Description` varchar(500) NOT NULL,
  PRIMARY KEY (`ID`, `Locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Battle Pay product locale strings';

CREATE TABLE IF NOT EXISTS `battle_pay_product_items` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `itemId` int(10) unsigned NOT NULL DEFAULT '0',
  `count` int(10) unsigned NOT NULL DEFAULT '1',
  `productId` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_product` (`productId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Battle Pay product delivered items';

CREATE TABLE IF NOT EXISTS `battle_pay_group` (
  `id` int(10) unsigned NOT NULL,
  `idx` int(10) unsigned NOT NULL DEFAULT '0',
  `name` varchar(16) NOT NULL,
  `icon` int(10) unsigned NOT NULL DEFAULT '0',
  `type` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '0 = grid, 1 = single',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Battle Pay groups';

CREATE TABLE IF NOT EXISTS `battle_pay_group_locale` (
  `ID` int(10) unsigned NOT NULL,
  `Locale` varchar(4) NOT NULL,
  `Name` varchar(16) NOT NULL,
  PRIMARY KEY (`ID`, `Locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Battle Pay group locale strings';

CREATE TABLE IF NOT EXISTS `battle_pay_entry` (
  `id` int(10) unsigned NOT NULL,
  `productId` int(10) unsigned NOT NULL,
  `groupId` int(10) unsigned NOT NULL,
  `idx` int(10) NOT NULL DEFAULT '0',
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `icon` int(10) unsigned NOT NULL DEFAULT '0',
  `displayId` int(10) unsigned NOT NULL DEFAULT '0',
  `banner` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '0 = featured, 1 = discount, 2 = new, 3 = custom',
  `flags` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_product` (`productId`),
  KEY `idx_group` (`groupId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Battle Pay shop entries';

CREATE TABLE IF NOT EXISTS `battle_pay_entry_locale` (
  `ID` int(10) unsigned NOT NULL,
  `Locale` varchar(4) NOT NULL,
  `Title` varchar(255) NOT NULL,
  `Description` text NOT NULL,
  PRIMARY KEY (`ID`, `Locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Battle Pay entry locale strings';
