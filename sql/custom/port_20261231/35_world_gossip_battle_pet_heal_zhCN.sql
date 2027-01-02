-- Fix zhCN labels for stable-master battle-pet healing and lost-companion gossip.
-- The older 5.4.8 Chinese gossip dump has shifted option_text rows for many
-- menu/id pairs, so the healing option was shown as "进入试炼场。" or
-- "我的迷你鹦鹉不见了。" (and the lost-companion option as "我想寄养宠物。").
-- Update both the table read by SkyFire_548 (gossip_menu_option_locale) and
-- the legacy locales_gossip_menu_option table; base gossip_menu_option stays
-- untouched.
SET NAMES utf8mb4;

UPDATE `gossip_menu_option_locale` gl
JOIN `gossip_menu_option` gm
  ON gm.`MenuID` = gl.`MenuID` AND gm.`OptionID` = gl.`OptionID`
SET gl.`OptionText` = '我想治疗并复活我的战斗宠物。'
WHERE gl.`Locale` = 'zhCN' AND gm.`OptionType` = 21;

UPDATE `locales_gossip_menu_option` l
JOIN `gossip_menu_option` gm
  ON gm.`MenuID` = l.`menu_id` AND gm.`OptionID` = l.`id`
SET l.`option_text_loc4` = '我想治疗并复活我的战斗宠物。'
WHERE gm.`OptionType` = 21;

UPDATE `gossip_menu_option_locale` gl
JOIN `gossip_menu_option` gm
  ON gm.`MenuID` = gl.`MenuID` AND gm.`OptionID` = gl.`OptionID`
SET gl.`OptionText` = '我在寻找失散的同伴。'
WHERE gl.`Locale` = 'zhCN' AND gm.`OptionText` = 'I''m looking for a lost companion.';

UPDATE `locales_gossip_menu_option` l
JOIN `gossip_menu_option` gm
  ON gm.`MenuID` = l.`menu_id` AND gm.`OptionID` = l.`id`
SET l.`option_text_loc4` = '我在寻找失散的同伴。'
WHERE gm.`OptionText` = 'I''m looking for a lost companion.';

UPDATE `gossip_menu_option_locale` gl
JOIN `gossip_menu_option` gm
  ON gm.`MenuID` = gl.`MenuID` AND gm.`OptionID` = gl.`OptionID`
SET gl.`OptionText` = '我准备好离开了，杜尔科特。'
WHERE gl.`Locale` = 'zhCN' AND gm.`OptionText` = 'I am ready to leave, Durkot.';

UPDATE `locales_gossip_menu_option` l
JOIN `gossip_menu_option` gm
  ON gm.`MenuID` = l.`menu_id` AND gm.`OptionID` = l.`id`
SET l.`option_text_loc4` = '我准备好离开了，杜尔科特。'
WHERE gm.`OptionText` = 'I am ready to leave, Durkot.';
