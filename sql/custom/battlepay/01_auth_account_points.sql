-- Battle Pay (in-game shop) - auth database changes
-- Apply manually:  mysql -u root -p123456 auth < 01_auth_account_points.sql
--
-- 1) Donate points balance stored on the account (1 point = 10000 units, see BATTLE_PAY_CURRENCY_PRECISION)
-- 2) Purchase log table
--
-- NOTE: If the column already exists, skip the ALTER TABLE statement.

ALTER TABLE `account`
  ADD COLUMN `dp` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'Battle Pay points (precision 10000)' AFTER `hasBoost`;

CREATE TABLE IF NOT EXISTS `battlepay_log` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `accountId` int(10) unsigned NOT NULL,
  `characterGuid` int(10) unsigned NOT NULL DEFAULT '0',
  `realm` int(10) unsigned NOT NULL DEFAULT '0',
  `item` int(10) unsigned NOT NULL DEFAULT '0',
  `price` int(10) unsigned NOT NULL DEFAULT '0',
  `time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_account` (`accountId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='Battle Pay purchase log';
