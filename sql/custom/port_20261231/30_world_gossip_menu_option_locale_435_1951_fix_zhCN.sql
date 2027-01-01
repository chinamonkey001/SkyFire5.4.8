-- Fix off-by-one zhCN option text for capital city guide menus 435 (Stormwind) and 1951 (Orgrimmar).
-- Current world.gossip_menu_option no longer has the old Battle Pet Trainer option (OptionID 0) that
-- existed in the 2022-07-01 translation source, so every localized line was shifted down by one.
-- Realign translations to the current base gossip_menu_option rows by OptionID.
-- Writes only to locale tables; base gossip_menu_option is not modified.
SET NAMES utf8mb4;

-- Active locale table read by SkyFire_548.
UPDATE `gossip_menu_option_locale` SET `OptionText` = '|cFF0008E8新功能|r：重铸' WHERE `MenuID` = 435 AND `OptionID` = 0 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '|cFF0008E8新功能|r：幻化' WHERE `MenuID` = 435 AND `OptionID` = 1 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '|cFF0008E8新功能|r：虚空仓库' WHERE `MenuID` = 435 AND `OptionID` = 2 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '拍卖行' WHERE `MenuID` = 435 AND `OptionID` = 3 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '银行' WHERE `MenuID` = 435 AND `OptionID` = 4 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '理发师' WHERE `MenuID` = 435 AND `OptionID` = 5 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '职业训练师' WHERE `MenuID` = 435 AND `OptionID` = 6 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '双足飞龙管理员' WHERE `MenuID` = 435 AND `OptionID` = 7 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '公会注册员及公会商人' WHERE `MenuID` = 435 AND `OptionID` = 8 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '旅店' WHERE `MenuID` = 435 AND `OptionID` = 9 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '邮箱' WHERE `MenuID` = 435 AND `OptionID` = 10 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '名胜地' WHERE `MenuID` = 435 AND `OptionID` = 11 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '传送门' WHERE `MenuID` = 435 AND `OptionID` = 12 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '专业训练师' WHERE `MenuID` = 435 AND `OptionID` = 13 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '兽栏管理员' WHERE `MenuID` = 435 AND `OptionID` = 14 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '商贩' WHERE `MenuID` = 435 AND `OptionID` = 15 AND `Locale` = 'zhCN';

UPDATE `gossip_menu_option_locale` SET `OptionText` = '|cFF0008E8新功能|r：重铸' WHERE `MenuID` = 1951 AND `OptionID` = 0 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '|cFF0008E8新功能|r：幻化' WHERE `MenuID` = 1951 AND `OptionID` = 1 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '|cFF0008E8新功能|r：虚空仓库' WHERE `MenuID` = 1951 AND `OptionID` = 2 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '拍卖行' WHERE `MenuID` = 1951 AND `OptionID` = 3 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '银行' WHERE `MenuID` = 1951 AND `OptionID` = 4 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '理发师' WHERE `MenuID` = 1951 AND `OptionID` = 5 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '战场军官' WHERE `MenuID` = 1951 AND `OptionID` = 6 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '职业训练师' WHERE `MenuID` = 1951 AND `OptionID` = 7 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '双足飞龙管理员' WHERE `MenuID` = 1951 AND `OptionID` = 8 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '公会注册员及公会商人' WHERE `MenuID` = 1951 AND `OptionID` = 9 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '旅店' WHERE `MenuID` = 1951 AND `OptionID` = 10 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '军官的休息室' WHERE `MenuID` = 1951 AND `OptionID` = 11 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '传送门' WHERE `MenuID` = 1951 AND `OptionID` = 12 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '专业训练师' WHERE `MenuID` = 1951 AND `OptionID` = 13 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '兽栏管理员' WHERE `MenuID` = 1951 AND `OptionID` = 14 AND `Locale` = 'zhCN';
UPDATE `gossip_menu_option_locale` SET `OptionText` = '飞艇管理员' WHERE `MenuID` = 1951 AND `OptionID` = 15 AND `Locale` = 'zhCN';

-- Legacy locale table kept in sync for future migrations/reference.
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '|cFF0008E8新功能|r：重铸' WHERE `menu_id` = 435 AND `id` = 0;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '|cFF0008E8新功能|r：幻化' WHERE `menu_id` = 435 AND `id` = 1;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '|cFF0008E8新功能|r：虚空仓库' WHERE `menu_id` = 435 AND `id` = 2;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '拍卖行' WHERE `menu_id` = 435 AND `id` = 3;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '银行' WHERE `menu_id` = 435 AND `id` = 4;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '理发师' WHERE `menu_id` = 435 AND `id` = 5;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '职业训练师' WHERE `menu_id` = 435 AND `id` = 6;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '双足飞龙管理员' WHERE `menu_id` = 435 AND `id` = 7;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '公会注册员及公会商人' WHERE `menu_id` = 435 AND `id` = 8;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '旅店' WHERE `menu_id` = 435 AND `id` = 9;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '邮箱' WHERE `menu_id` = 435 AND `id` = 10;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '名胜地' WHERE `menu_id` = 435 AND `id` = 11;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '传送门' WHERE `menu_id` = 435 AND `id` = 12;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '专业训练师' WHERE `menu_id` = 435 AND `id` = 13;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '兽栏管理员' WHERE `menu_id` = 435 AND `id` = 14;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '商贩' WHERE `menu_id` = 435 AND `id` = 15;

UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '|cFF0008E8新功能|r：重铸' WHERE `menu_id` = 1951 AND `id` = 0;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '|cFF0008E8新功能|r：幻化' WHERE `menu_id` = 1951 AND `id` = 1;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '|cFF0008E8新功能|r：虚空仓库' WHERE `menu_id` = 1951 AND `id` = 2;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '拍卖行' WHERE `menu_id` = 1951 AND `id` = 3;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '银行' WHERE `menu_id` = 1951 AND `id` = 4;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '理发师' WHERE `menu_id` = 1951 AND `id` = 5;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '战场军官' WHERE `menu_id` = 1951 AND `id` = 6;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '职业训练师' WHERE `menu_id` = 1951 AND `id` = 7;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '双足飞龙管理员' WHERE `menu_id` = 1951 AND `id` = 8;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '公会注册员及公会商人' WHERE `menu_id` = 1951 AND `id` = 9;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '旅店' WHERE `menu_id` = 1951 AND `id` = 10;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '军官的休息室' WHERE `menu_id` = 1951 AND `id` = 11;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '传送门' WHERE `menu_id` = 1951 AND `id` = 12;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '专业训练师' WHERE `menu_id` = 1951 AND `id` = 13;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '兽栏管理员' WHERE `menu_id` = 1951 AND `id` = 14;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = '飞艇管理员' WHERE `menu_id` = 1951 AND `id` = 15;
