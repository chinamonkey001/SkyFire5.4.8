-- Sync core gossip option localizations into the table actually read by SkyFire_548.
-- SkyFire commit 355b90a1a2 ("Implement gossip option locale schema") switched the
-- loader from locales_gossip_menu_option to gossip_menu_option_locale
-- (MenuID, OptionID, Locale, OptionText, BoxText). That table was still empty,
-- so NPC gossip options such as battle pet trainers (menu 14991) fell back to English.
-- Source: world.locales_gossip_menu_option (zhCN => locale 4), 6,154 rows.
-- Writes only to `gossip_menu_option_locale`; does NOT modify base tables.
SET NAMES utf8mb4;

INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`, `BoxText`)
SELECT g.`MenuID`,
       g.`OptionID`,
       'zhCN',
       l.`option_text_loc4`,
       CASE WHEN l.`box_text_loc4` IS NOT NULL AND l.`box_text_loc4` <> '' THEN l.`box_text_loc4` ELSE NULL END
FROM `gossip_menu_option` g
JOIN `locales_gossip_menu_option` l
  ON l.`menu_id` = g.`MenuID` AND l.`id` = g.`OptionID`
WHERE l.`option_text_loc4` IS NOT NULL AND l.`option_text_loc4` <> ''
ON DUPLICATE KEY UPDATE
  `OptionText` = VALUES(`OptionText`),
  `BoxText`   = VALUES(`BoxText`);
