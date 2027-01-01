-- Fix zhCN option alignment for other city/guard guide gossip menus.
-- The 2022-07-01 translation source had older menu layouts (extra/removed options such as
-- Battle Pet Trainer, Weapon Master, Battlemaster, etc.), so importing by raw OptionID
-- left the Chinese options shifted or paired with the wrong service.
-- This realigns each current base gossip_menu_option row to its correct zhCN translation.
-- Writes only to locale tables; base gossip_menu_option is not modified.
SET NAMES utf8mb4;

-- Menu 721: Bluffwatcher (Thunder Bluff)
UPDATE `gossip_menu_option_locale` SET `OptionText` = CASE `OptionID`
  WHEN 0 THEN '拍卖行' WHEN 1 THEN '银行' WHEN 2 THEN '职业训练师'
  WHEN 3 THEN '公会注册员及公会商人' WHEN 4 THEN '旅店' WHEN 5 THEN '邮箱'
  WHEN 6 THEN '专业训练师' WHEN 7 THEN '兽栏管理员' WHEN 8 THEN '双足飞龙管理员'
  WHEN 9 THEN '飞艇管理员' END
WHERE `MenuID` = 721 AND `Locale` = 'zhCN' AND `OptionID` BETWEEN 0 AND 9;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = CASE `id`
  WHEN 0 THEN '拍卖行' WHEN 1 THEN '银行' WHEN 2 THEN '职业训练师'
  WHEN 3 THEN '公会注册员及公会商人' WHEN 4 THEN '旅店' WHEN 5 THEN '邮箱'
  WHEN 6 THEN '专业训练师' WHEN 7 THEN '兽栏管理员' WHEN 8 THEN '双足飞龙管理员'
  WHEN 9 THEN '飞艇管理员' END
WHERE `menu_id` = 721 AND `id` BETWEEN 0 AND 9;

-- Menu 2121: Ironforge Guard
UPDATE `gossip_menu_option_locale` SET `OptionText` = CASE `OptionID`
  WHEN 0 THEN '拍卖行' WHEN 1 THEN '铁炉堡银行' WHEN 2 THEN '矿道地铁'
  WHEN 3 THEN '狮鹫管理员' WHEN 4 THEN '公会注册员及公会商人' WHEN 5 THEN '旅店'
  WHEN 6 THEN '邮箱' WHEN 7 THEN '兽栏管理员' WHEN 8 THEN '战场军官'
  WHEN 9 THEN '理发师' WHEN 10 THEN '职业训练师' WHEN 11 THEN '专业训练师' END
WHERE `MenuID` = 2121 AND `Locale` = 'zhCN' AND `OptionID` BETWEEN 0 AND 11;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = CASE `id`
  WHEN 0 THEN '拍卖行' WHEN 1 THEN '铁炉堡银行' WHEN 2 THEN '矿道地铁'
  WHEN 3 THEN '狮鹫管理员' WHEN 4 THEN '公会注册员及公会商人' WHEN 5 THEN '旅店'
  WHEN 6 THEN '邮箱' WHEN 7 THEN '兽栏管理员' WHEN 8 THEN '战场军官'
  WHEN 9 THEN '理发师' WHEN 10 THEN '职业训练师' WHEN 11 THEN '专业训练师' END
WHERE `menu_id` = 2121 AND `id` BETWEEN 0 AND 11;

-- Menu 2352: Darnassus Sentinel
UPDATE `gossip_menu_option_locale` SET `OptionText` = CASE `OptionID`
  WHEN 0 THEN '拍卖行' WHEN 1 THEN '银行' WHEN 2 THEN '角鹰兽管理员'
  WHEN 3 THEN '公会注册员及公会商人' WHEN 4 THEN '旅店' WHEN 5 THEN '邮箱'
  WHEN 6 THEN '兽栏管理员' WHEN 7 THEN '战场军官' WHEN 8 THEN '职业训练师'
  WHEN 9 THEN '专业训练师' END
WHERE `MenuID` = 2352 AND `Locale` = 'zhCN' AND `OptionID` BETWEEN 0 AND 9;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = CASE `id`
  WHEN 0 THEN '拍卖行' WHEN 1 THEN '银行' WHEN 2 THEN '角鹰兽管理员'
  WHEN 3 THEN '公会注册员及公会商人' WHEN 4 THEN '旅店' WHEN 5 THEN '邮箱'
  WHEN 6 THEN '兽栏管理员' WHEN 7 THEN '战场军官' WHEN 8 THEN '职业训练师'
  WHEN 9 THEN '专业训练师' END
WHERE `menu_id` = 2352 AND `id` BETWEEN 0 AND 9;

-- Menu 7633: Silvermoon City Guardian
UPDATE `gossip_menu_option_locale` SET `OptionText` = CASE `OptionID`
  WHEN 0 THEN '拍卖行' WHEN 1 THEN '银行' WHEN 2 THEN '龙鹰管理员'
  WHEN 3 THEN '职业训练师' WHEN 4 THEN '公会注册员及公会商人' WHEN 5 THEN '旅店'
  WHEN 6 THEN '邮箱' WHEN 7 THEN '专业训练师' WHEN 8 THEN '兽栏管理员' END
WHERE `MenuID` = 7633 AND `Locale` = 'zhCN' AND `OptionID` BETWEEN 0 AND 8;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = CASE `id`
  WHEN 0 THEN '拍卖行' WHEN 1 THEN '银行' WHEN 2 THEN '龙鹰管理员'
  WHEN 3 THEN '职业训练师' WHEN 4 THEN '公会注册员及公会商人' WHEN 5 THEN '旅店'
  WHEN 6 THEN '邮箱' WHEN 7 THEN '专业训练师' WHEN 8 THEN '兽栏管理员' END
WHERE `menu_id` = 7633 AND `id` BETWEEN 0 AND 8;

-- Menu 7777: Exodar Peacekeeper
UPDATE `gossip_menu_option_locale` SET `OptionText` = CASE `OptionID`
  WHEN 0 THEN '拍卖行' WHEN 1 THEN '银行' WHEN 2 THEN '角鹰兽管理员'
  WHEN 3 THEN '公会注册员及公会商人' WHEN 4 THEN '旅店' WHEN 5 THEN '邮箱'
  WHEN 6 THEN '兽栏管理员' WHEN 7 THEN '战场军官' WHEN 8 THEN '职业训练师'
  WHEN 9 THEN '专业训练师' WHEN 10 THEN '重铸' END
WHERE `MenuID` = 7777 AND `Locale` = 'zhCN' AND `OptionID` BETWEEN 0 AND 10;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = CASE `id`
  WHEN 0 THEN '拍卖行' WHEN 1 THEN '银行' WHEN 2 THEN '角鹰兽管理员'
  WHEN 3 THEN '公会注册员及公会商人' WHEN 4 THEN '旅店' WHEN 5 THEN '邮箱'
  WHEN 6 THEN '兽栏管理员' WHEN 7 THEN '战场军官' WHEN 8 THEN '职业训练师'
  WHEN 9 THEN '专业训练师' WHEN 10 THEN '重铸' END
WHERE `menu_id` = 7777 AND `id` BETWEEN 0 AND 10;

-- Menu 8282: Shattrath City Peacekeeper
UPDATE `gossip_menu_option_locale` SET `OptionText` = CASE `OptionID`
  WHEN 0 THEN '天涯旅店' WHEN 1 THEN '银行' WHEN 2 THEN '旅店'
  WHEN 3 THEN '飞行管理员' WHEN 4 THEN '邮箱' WHEN 5 THEN '兽栏管理员'
  WHEN 6 THEN '战场军官' WHEN 7 THEN '专业训练师' WHEN 8 THEN '魔法织布机'
  WHEN 9 THEN '炼金实验室' WHEN 10 THEN '宝石商人' END
WHERE `MenuID` = 8282 AND `Locale` = 'zhCN' AND `OptionID` BETWEEN 0 AND 10;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = CASE `id`
  WHEN 0 THEN '天涯旅店' WHEN 1 THEN '银行' WHEN 2 THEN '旅店'
  WHEN 3 THEN '飞行管理员' WHEN 4 THEN '邮箱' WHEN 5 THEN '兽栏管理员'
  WHEN 6 THEN '战场军官' WHEN 7 THEN '专业训练师' WHEN 8 THEN '魔法织布机'
  WHEN 9 THEN '炼金实验室' WHEN 10 THEN '宝石商人' END
WHERE `menu_id` = 8282 AND `id` BETWEEN 0 AND 10;

-- Menu 8357: Scryer Arcane Guardian
UPDATE `gossip_menu_option_locale` SET `OptionText` = CASE `OptionID`
  WHEN 0 THEN '天涯旅店' WHEN 1 THEN '银行' WHEN 2 THEN '旅店'
  WHEN 3 THEN '飞行管理员' WHEN 4 THEN '邮箱' WHEN 5 THEN '兽栏管理员'
  WHEN 6 THEN '战场军官' WHEN 7 THEN '职业训练师' WHEN 8 THEN '专业训练师'
  WHEN 9 THEN '炼金实验室' WHEN 10 THEN '宝石商人' WHEN 11 THEN '魔法织布机' END
WHERE `MenuID` = 8357 AND `Locale` = 'zhCN' AND `OptionID` BETWEEN 0 AND 11;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = CASE `id`
  WHEN 0 THEN '天涯旅店' WHEN 1 THEN '银行' WHEN 2 THEN '旅店'
  WHEN 3 THEN '飞行管理员' WHEN 4 THEN '邮箱' WHEN 5 THEN '兽栏管理员'
  WHEN 6 THEN '战场军官' WHEN 7 THEN '职业训练师' WHEN 8 THEN '专业训练师'
  WHEN 9 THEN '炼金实验室' WHEN 10 THEN '宝石商人' WHEN 11 THEN '魔法织布机' END
WHERE `menu_id` = 8357 AND `id` BETWEEN 0 AND 11;

-- Menu 8419: Aldor Vindicator
UPDATE `gossip_menu_option_locale` SET `OptionText` = CASE `OptionID`
  WHEN 0 THEN '天涯旅店' WHEN 1 THEN '银行' WHEN 2 THEN '旅店'
  WHEN 3 THEN '飞行管理员' WHEN 4 THEN '邮箱' WHEN 5 THEN '兽栏管理员'
  WHEN 6 THEN '战场军官' WHEN 7 THEN '专业训练师' WHEN 8 THEN '魔法织布机'
  WHEN 9 THEN '炼金实验室' WHEN 10 THEN '宝石商人' END
WHERE `MenuID` = 8419 AND `Locale` = 'zhCN' AND `OptionID` BETWEEN 0 AND 10;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = CASE `id`
  WHEN 0 THEN '天涯旅店' WHEN 1 THEN '银行' WHEN 2 THEN '旅店'
  WHEN 3 THEN '飞行管理员' WHEN 4 THEN '邮箱' WHEN 5 THEN '兽栏管理员'
  WHEN 6 THEN '战场军官' WHEN 7 THEN '专业训练师' WHEN 8 THEN '魔法织布机'
  WHEN 9 THEN '炼金实验室' WHEN 10 THEN '宝石商人' END
WHERE `menu_id` = 8419 AND `id` BETWEEN 0 AND 10;

-- Menu 8851: Theramore Guard
UPDATE `gossip_menu_option_locale` SET `OptionText` = CASE `OptionID`
  WHEN 0 THEN '你看起来是个非常明智的人。为什么不来读一读这份传单并谈谈你的想法呢？'
  WHEN 1 THEN '银行' WHEN 2 THEN '职业训练师' WHEN 3 THEN '专业训练师' END
WHERE `MenuID` = 8851 AND `Locale` = 'zhCN' AND `OptionID` BETWEEN 0 AND 3;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = CASE `id`
  WHEN 0 THEN '你看起来是个非常明智的人。为什么不来读一读这份传单并谈谈你的想法呢？'
  WHEN 1 THEN '银行' WHEN 2 THEN '职业训练师' WHEN 3 THEN '专业训练师' END
WHERE `menu_id` = 8851 AND `id` BETWEEN 0 AND 3;

-- Menu 11969: Darkspear Headhunter
UPDATE `gossip_menu_option_locale` SET `OptionText` = CASE `OptionID`
  WHEN 0 THEN '拍卖行' WHEN 1 THEN '银行' WHEN 2 THEN '职业训练师'
  WHEN 3 THEN '旅店' WHEN 4 THEN '邮箱' WHEN 5 THEN '专业训练师'
  WHEN 6 THEN '兽栏管理员' WHEN 7 THEN '商贩' END
WHERE `MenuID` = 11969 AND `Locale` = 'zhCN' AND `OptionID` BETWEEN 0 AND 7;
UPDATE `locales_gossip_menu_option` SET `option_text_loc4` = CASE `id`
  WHEN 0 THEN '拍卖行' WHEN 1 THEN '银行' WHEN 2 THEN '职业训练师'
  WHEN 3 THEN '旅店' WHEN 4 THEN '邮箱' WHEN 5 THEN '专业训练师'
  WHEN 6 THEN '兽栏管理员' WHEN 7 THEN '商贩' END
WHERE `menu_id` = 11969 AND `id` BETWEEN 0 AND 7;
