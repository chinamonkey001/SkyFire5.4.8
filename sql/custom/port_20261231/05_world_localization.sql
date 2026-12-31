-- =====================================================================
-- SkyFire_548 localization additions for ported custom systems
-- Range map: 15008-15032 transmogrification, 15033 played-time reward,
-- 15034-15236 npc_teleport, 16000-16020 transmogrification gossip + AHBot commands
-- =====================================================================

-- 1) Localize existing CustomTransmogrification strings (15008-15032)
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15008, 'Item transmogrified.', '幻化成功。') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15009, 'Equipment slot is empty.', '装备栏为空。') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15010, 'Invalid source item selected.', '选择的源物品无效。') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15011, 'Source item does not exist.', '源物品不存在。') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15012, 'Destination item does not exist.', '目标物品不存在。') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15013, 'Selected items are invalid.', '选择的物品无效。') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15014, 'Not enough money.', '金币不足。') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15015, 'You don''t have enough tokens.', '你的代币不足。') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15016, 'Transmogrifications removed.', '幻化已移除。') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15017, 'There are no transmogrifications.', '当前没有幻化。') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15018, 'Invalid name inserted.', '输入的套装名称无效。') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15019, 'Head', '头部') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15020, 'Shoulder', '肩部') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15021, 'Shirt', '衬衣') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15022, 'Chest', '胸部') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15023, 'Waist', '腰部') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15024, 'Legs', '腿部') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15025, 'Feet', '脚部') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15026, 'Wrists', '手腕') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15027, 'Hands', '手') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15028, 'Back', '背部') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15029, 'Main Hand Weapon', '主手武器') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15030, 'Secondary Hand Weapon', '副手武器') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15031, 'Ranged Weapon', '远程武器') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15032, 'Tabard', '战袍') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES (15033, 'Played-time reward granted.', '游戏时长奖励已发放。') ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);

-- 2) npc_teleport menu entries (15034-15234) with icon markup preserved
DELETE FROM `skyfire_string` WHERE `entry` BETWEEN 15034 AND 15234;
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`, `content_loc8`) VALUES
(15034, '|TInterface/ICONS/Spell_Arcane_TeleportStormWind:25|t Stormwind', '|TInterface/ICONS/Spell_Arcane_TeleportStormWind:25|t 暴风城', '|TInterface/ICONS/Spell_Arcane_TeleportStormWind:25|t Штормград'),
(15035, '|TInterface/ICONS/Spell_Arcane_TeleportOrgrimmar:25|t Orgrimmar', '|TInterface/ICONS/Spell_Arcane_TeleportOrgrimmar:25|t 奥格瑞玛', '|TInterface/ICONS/Spell_Arcane_TeleportOrgrimmar:25|t Оргриммар'),
(15036, '|TInterface/ICONS/Spell_Arcane_TeleportDarnassus:25|t Darnassus', '|TInterface/ICONS/Spell_Arcane_TeleportDarnassus:25|t 达纳苏斯', '|TInterface/ICONS/Spell_Arcane_TeleportDarnassus:25|t Дарнас'),
(15037, '|TInterface/ICONS/Spell_Arcane_TeleportIronForge:25|t Ironforge', '|TInterface/ICONS/Spell_Arcane_TeleportIronForge:25|t 铁炉堡', '|TInterface/ICONS/Spell_Arcane_TeleportIronForge:25|t Стальгорн'),
(15038, '|TInterface/ICONS/Spell_Arcane_TeleportExodar:25|t Exodar', '|TInterface/ICONS/Spell_Arcane_TeleportExodar:25|t 埃索达', '|TInterface/ICONS/Spell_Arcane_TeleportExodar:25|t Эксодар'),
(15039, '|TInterface/ICONS/Spell_Arcane_TeleportThunderBluff:25|t Thunder Bluff', '|TInterface/ICONS/Spell_Arcane_TeleportThunderBluff:25|t 雷霆崖', '|TInterface/ICONS/Spell_Arcane_TeleportThunderBluff:25|t Громовой утес'),
(15040, '|TInterface/ICONS/Spell_Arcane_TeleportUnderCity:25|t Undercity', '|TInterface/ICONS/Spell_Arcane_TeleportUnderCity:25|t 幽暗城', '|TInterface/ICONS/Spell_Arcane_TeleportUnderCity:25|t Подгород'),
(15041, '|TInterface/ICONS/Spell_Arcane_TeleportSilvermoon:25|t Silvermoon', '|TInterface/ICONS/Spell_Arcane_TeleportSilvermoon:25|t 银月城', '|TInterface/ICONS/Spell_Arcane_TeleportSilvermoon:25|t Луносвет'),
(15042, '|TInterface/ICONS/Spell_Arcane_TeleportDalaran:25|t Dalaran', '|TInterface/ICONS/Spell_Arcane_TeleportDalaran:25|t 达拉然', '|TInterface/ICONS/Spell_Arcane_TeleportDalaran:25|t Даларан'),
(15043, '|TInterface/ICONS/Spell_Arcane_TeleportShattrath:25|t Shattrath', '|TInterface/ICONS/Spell_Arcane_TeleportShattrath:25|t 沙塔斯', '|TInterface/ICONS/Spell_Arcane_TeleportShattrath:25|t Шаттрат'),
(15044, '|TInterface/ICONS/inv_helmet_74:25|t Classic Dungeons', '|TInterface/ICONS/inv_helmet_74:25|t 经典地下城', '|TInterface/ICONS/inv_helmet_74:25|t Классические подземелья'),
(15045, '|TInterface/ICONS/inv_helmet_90:25|t The Burning Crusade Dungeons', '|TInterface/ICONS/inv_helmet_90:25|t 燃烧的远征地下城', '|TInterface/ICONS/inv_helmet_90:25|t Подземелья BC'),
(15046, '|TInterface/ICONS/inv_helmet_151:25|t Wrath of the Lich King Dungeons', '|TInterface/ICONS/inv_helmet_151:25|t 巫妖王之怒地下城', '|TInterface/ICONS/inv_helmet_151:25|t Подземелья WotLK'),
(15047, '|TInterface/ICONS/inv_helmet_100:25|t Cataclysm Dungeons', '|TInterface/ICONS/inv_helmet_100:25|t 大地的裂变地下城', '|TInterface/ICONS/inv_helmet_100:25|t Подземелья Cataclysm'),
(15048, '|TInterface/ICONS/inv_helmet_mail_panda_b_01:25|t Mists of Pandaria Dungeons', '|TInterface/ICONS/inv_helmet_mail_panda_b_01:25|t 熊猫人之谜地下城', '|TInterface/ICONS/inv_helmet_mail_panda_b_01:25|t Подземелья Pandaria'),
(15049, '|TInterface/ICONS/thumbup:25|t Raid Teleports', '|TInterface/ICONS/thumbup:25|t 团队副本传送', '|TInterface/ICONS/thumbup:25|t Рейдовые телепорты'),
(15050, '|TInterface/ICONS/achievement_zone_easternkingdoms_01:25|t Eastern Kingdoms', '|TInterface/ICONS/achievement_zone_easternkingdoms_01:25|t 东部王国', '|TInterface/ICONS/achievement_zone_easternkingdoms_01:25|t Восточные королевства'),
(15051, '|TInterface/ICONS/achievement_zone_kalimdor_01:25|t Kalimdor', '|TInterface/ICONS/achievement_zone_kalimdor_01:25|t 卡利姆多', '|TInterface/ICONS/achievement_zone_kalimdor_01:25|t Калимдор'),
(15052, '|TInterface/ICONS/achievement_zone_outland_01:25|t Outland', '|TInterface/ICONS/achievement_zone_outland_01:25|t 外域', '|TInterface/ICONS/achievement_zone_outland_01:25|t Запределье'),
(15053, '|TInterface/ICONS/achievement_zone_northrend_01:25|t Northrend', '|TInterface/ICONS/achievement_zone_northrend_01:25|t 诺森德', '|TInterface/ICONS/achievement_zone_northrend_01:25|t Нордскол'),
(15054, '|TInterface/ICONS/spell_shaman_stormearthfire:25|t Cataclysm', '|TInterface/ICONS/spell_shaman_stormearthfire:25|t 大地的裂变', '|TInterface/ICONS/spell_shaman_stormearthfire:25|t Катаклизм'),
(15055, '|TInterface/ICONS/expansionicon_mistsofpandaria:25|t Pandaria', '|TInterface/ICONS/expansionicon_mistsofpandaria:25|t 潘达利亚', '|TInterface/ICONS/expansionicon_mistsofpandaria:25|t Пандария'),
(15056, '|TInterface/ICONS/achievement_bg_winwsg:25|t PvP Areas', '|TInterface/ICONS/achievement_bg_winwsg:25|t PvP 区域', '|TInterface/ICONS/achievement_bg_winwsg:25|t PvP территории'),
(15057, '|TInterface/ICONS/Achievement_Boss_Mekgineer_Thermaplugg .png:25|t Gnomeregan', '|TInterface/ICONS/Achievement_Boss_Mekgineer_Thermaplugg .png:25|t 诺莫瑞根', '|TInterface/ICONS/Achievement_Boss_Mekgineer_Thermaplugg .png:25|t Гномреган'),
(15058, '|TInterface/ICONS/Achievement_Boss_Bazil_Thredd:25|t The Stockade', '|TInterface/ICONS/Achievement_Boss_Bazil_Thredd:25|t 暴风城监狱', '|TInterface/ICONS/Achievement_Boss_Bazil_Thredd:25|t Тюрьма'),
(15059, '|TInterface/ICONS/Spell_Shadow_SummonFelGuard:25|t Ragefire Chasm', '|TInterface/ICONS/Spell_Shadow_SummonFelGuard:25|t 怒焰裂谷', '|TInterface/ICONS/Spell_Shadow_SummonFelGuard:25|t Огненная пропасть'),
(15060, '|TInterface/ICONS/achievement_boss_charlgarazorflank:25|t Razorfen Kraul', '|TInterface/ICONS/achievement_boss_charlgarazorflank:25|t 剃刀沼泽', '|TInterface/ICONS/achievement_boss_charlgarazorflank:25|t Лабиринты Иглошкурых'),
(15061, '|TInterface/ICONS/achievement_boss_amnennar_the_coldbringer:25|t Razorfen Downs', '|TInterface/ICONS/achievement_boss_amnennar_the_coldbringer:25|t 剃刀高地', '|TInterface/ICONS/achievement_boss_amnennar_the_coldbringer:25|t Курганы Иглошкурых'),
(15062, '|TInterface/ICONS/achievement_boss_mutanus_the_devourer:25|t Wailing Caverns', '|TInterface/ICONS/achievement_boss_mutanus_the_devourer:25|t 哀嚎洞穴', '|TInterface/ICONS/achievement_boss_mutanus_the_devourer:25|t Пещеры стенаний'),
(15063, '|TInterface/ICONS/achievement_boss_bazil_akumai:25|t Blackfathom Deeps', '|TInterface/ICONS/achievement_boss_bazil_akumai:25|t 黑暗深渊', '|TInterface/ICONS/achievement_boss_bazil_akumai:25|t Непроглядная пучина'),
(15064, '|TInterface/ICONS/achievement_boss_emperordagranthaurissan:25|t Blackrock Depths', '|TInterface/ICONS/achievement_boss_emperordagranthaurissan:25|t 黑石深渊', '|TInterface/ICONS/achievement_boss_emperordagranthaurissan:25|t Глубины Черной горы'),
(15065, '|TInterface/ICONS/achievement_boss_generaldrakkisath:25|t Blackrock Spire', '|TInterface/ICONS/achievement_boss_generaldrakkisath:25|t 黑石塔', '|TInterface/ICONS/achievement_boss_generaldrakkisath:25|t Пик Черной горы'),
(15066, '|TInterface/ICONS/ability_warrior_decisivestrike:25|t Forgotten City', '|TInterface/ICONS/ability_warrior_decisivestrike:25|t 遗忘之城', '|TInterface/ICONS/ability_warrior_decisivestrike:25|t Забытый Город'),
(15067, '|TInterface/ICONS/achievement_boss_princesstheradras:25|t Maraudon', '|TInterface/ICONS/achievement_boss_princesstheradras:25|t 玛拉顿', '|TInterface/ICONS/achievement_boss_princesstheradras:25|t Мародон'),
(15068, '|TInterface/ICONS/spell_deathknight_armyofthedead:25|t Stratholme', '|TInterface/ICONS/spell_deathknight_armyofthedead:25|t 斯坦索姆', '|TInterface/ICONS/spell_deathknight_armyofthedead:25|t Стратхольм'),
(15069, '|TInterface/ICONS/achievement_boss_shadeoferanikus:25|t Temple of Atal''Hakkar', '|TInterface/ICONS/achievement_boss_shadeoferanikus:25|t 阿塔哈卡神庙', '|TInterface/ICONS/achievement_boss_shadeoferanikus:25|t Храм Атал''Хаккара'),
(15070, '|TInterface/ICONS/achievement_boss_archaedas:25|t Uldaman', '|TInterface/ICONS/achievement_boss_archaedas:25|t 奥达曼', '|TInterface/ICONS/achievement_boss_archaedas:25|t Ульдаман'),
(15071, '|TInterface/ICONS/achievement_boss_chiefukorzsandscalp:25|t Zul''Farrak', '|TInterface/ICONS/achievement_boss_chiefukorzsandscalp:25|t 祖尔法拉克', '|TInterface/ICONS/achievement_boss_chiefukorzsandscalp:25|t Зул''Фаррак'),
(15072, '|TInterface/PaperDollInfoFrame/UI-GearManager-Undo:25|t [Back]', '|TInterface/PaperDollInfoFrame/UI-GearManager-Undo:25|t [返回]', '|TInterface/PaperDollInfoFrame/UI-GearManager-Undo:25|t [Назад]'),
(15073, '|TInterface/ICONS/achievement_boss_talonkingikiss:25|t Sethekk Halls', '|TInterface/ICONS/achievement_boss_talonkingikiss:25|t 塞泰克大厅', '|TInterface/ICONS/achievement_boss_talonkingikiss:25|t Сетеккские залы'),
(15074, '|TInterface/ICONS/achievement_boss_exarch_maladaar:25|t Auchenai Crypts', '|TInterface/ICONS/achievement_boss_exarch_maladaar:25|t 奥金尼地穴', '|TInterface/ICONS/achievement_boss_exarch_maladaar:25|t Аукенайские гробницы'),
(15075, '|TInterface/ICONS/achievement_boss_murmur:25|t Shadow Labyrinth', '|TInterface/ICONS/achievement_boss_murmur:25|t 暗影迷宫', '|TInterface/ICONS/achievement_boss_murmur:25|t Темный лабиринт'),
(15076, '|TInterface/ICONS/achievement_boss_nexus_prince_shaffar:25|t Mana-Tombs', '|TInterface/ICONS/achievement_boss_nexus_prince_shaffar:25|t 法力陵墓', '|TInterface/ICONS/achievement_boss_nexus_prince_shaffar:25|t Гробницы маны'),
(15077, '|TInterface/ICONS/achievement_boss_epochhunter:25|t Escape from Durnholde Keep', '|TInterface/ICONS/achievement_boss_epochhunter:25|t 逃离敦霍尔德', '|TInterface/ICONS/achievement_boss_epochhunter:25|t Побег из Дарнхольда'),
(15078, '|TInterface/ICONS/achievement_boss_aeonus_01:25|t The Black Morass', '|TInterface/ICONS/achievement_boss_aeonus_01:25|t 黑色沼泽', '|TInterface/ICONS/achievement_boss_aeonus_01:25|t Черные топи'),
(15079, '|TInterface/ICONS/achievement_boss_theblackstalker:25|t The Underbog', '|TInterface/ICONS/achievement_boss_theblackstalker:25|t 幽暗沼泽', '|TInterface/ICONS/achievement_boss_theblackstalker:25|t Нижетопь'),
(15080, '|TInterface/ICONS/achievement_boss_quagmirran:25|t The Slave Pens', '|TInterface/ICONS/achievement_boss_quagmirran:25|t 奴隶围栏', '|TInterface/ICONS/achievement_boss_quagmirran:25|t Узилище'),
(15081, '|TInterface/ICONS/achievement_boss_warlord_kalithresh:25|t The Steamvault', '|TInterface/ICONS/achievement_boss_warlord_kalithresh:25|t 蒸汽地窟', '|TInterface/ICONS/achievement_boss_warlord_kalithresh:25|t Паровое подземелье'),
(15082, '|TInterface/ICONS/achievement_boss_kelidanthebreaker:25|t The Blood Furnace', '|TInterface/ICONS/achievement_boss_kelidanthebreaker:25|t 鲜血熔炉', '|TInterface/ICONS/achievement_boss_kelidanthebreaker:25|t Кузня Крови'),
(15083, '|TInterface/ICONS/achievement_boss_omartheunscarred_01:25|t Hellfire Ramparts', '|TInterface/ICONS/achievement_boss_omartheunscarred_01:25|t 地狱火城墙', '|TInterface/ICONS/achievement_boss_omartheunscarred_01:25|t Бастионы Адского Пламени'),
(15084, '|TInterface/ICONS/achievement_boss_kargathbladefist_01:25|t The Shattered Halls', '|TInterface/ICONS/achievement_boss_kargathbladefist_01:25|t 破碎大厅', '|TInterface/ICONS/achievement_boss_kargathbladefist_01:25|t Разрушенные залы'),
(15085, '|TInterface/ICONS/Achievement_Boss_Kael''thasSunstrider_01.png:25|t Magisters'' Terrace', '|TInterface/ICONS/Achievement_Boss_Kael''thasSunstrider_01.png:25|t 魔导师平台', '|TInterface/ICONS/Achievement_Boss_Kael''thasSunstrider_01.png:25|t Терраса Магистров'),
(15086, '|TInterface/ICONS/achievement_boss_pathaleonthecalculator:25|t The Mechanar', '|TInterface/ICONS/achievement_boss_pathaleonthecalculator:25|t 能源舰', '|TInterface/ICONS/achievement_boss_pathaleonthecalculator:25|t Механар'),
(15087, '|TInterface/ICONS/achievement_boss_harbinger_skyriss:25|t The Arcatraz', '|TInterface/ICONS/achievement_boss_harbinger_skyriss:25|t 禁魔监狱', '|TInterface/ICONS/achievement_boss_harbinger_skyriss:25|t Аркатрац'),
(15088, '|TInterface/ICONS/achievement_boss_warpsplinter:25|t The Botanica', '|TInterface/ICONS/achievement_boss_warpsplinter:25|t 生态船', '|TInterface/ICONS/achievement_boss_warpsplinter:25|t Ботаника'),
(15089, '|TInterface/ICONS/achievement_dungeon_azjoluppercity_heroic:25|t Azjol-Nerub', '|TInterface/ICONS/achievement_dungeon_azjoluppercity_heroic:25|t 艾卓-尼鲁布', '|TInterface/ICONS/achievement_dungeon_azjoluppercity_heroic:25|t Азжол-Неруб'),
(15090, '|TInterface/ICONS/achievement_dungeon_azjollowercity_heroic:25|t Ahn''kahet: The Old Kingdom', '|TInterface/ICONS/achievement_dungeon_azjollowercity_heroic:25|t 安卡赫特：古代王国', '|TInterface/ICONS/achievement_dungeon_azjollowercity_heroic:25|t Ан''кахет: Старое Королевство'),
(15091, '|TInterface/ICONS/achievement_dungeon_cotstratholme_heroic:25|t The Culling of Stratholme', '|TInterface/ICONS/achievement_dungeon_cotstratholme_heroic:25|t 净化斯坦索姆', '|TInterface/ICONS/achievement_dungeon_cotstratholme_heroic:25|t Очищение Стратхольма'),
(15092, '|TInterface/ICONS/inv_spear_05:25|t Trial of the Champion', '|TInterface/ICONS/inv_spear_05:25|t 冠军的试炼', '|TInterface/ICONS/inv_spear_05:25|t Испытание чемпиона'),
(15093, '|TInterface/ICONS/Achievement_Dungeon_Drak''Tharon_Heroic.png:25|t Drak''Tharon Keep', '|TInterface/ICONS/Achievement_Dungeon_Drak''Tharon_Heroic.png:25|t 达克萨隆要塞', '|TInterface/ICONS/Achievement_Dungeon_Drak''Tharon_Heroic.png:25|t Крепость Драк''Тарон'),
(15094, '|TInterface/ICONS/achievement_dungeon_gundrak_heroic:25|t Gundrak', '|TInterface/ICONS/achievement_dungeon_gundrak_heroic:25|t 古达克', '|TInterface/ICONS/achievement_dungeon_gundrak_heroic:25|t Гундрак'),
(15095, '|TInterface/ICONS/achievement_boss_lichking:25|t The Frozen Halls', '|TInterface/ICONS/achievement_boss_lichking:25|t 冰封大厅', '|TInterface/ICONS/achievement_boss_lichking:25|t Ледяные залы'),
(15096, '|TInterface/ICONS/achievement_dungeon_icecrown_pitofsaron:25|t Pit of Saron', '|TInterface/ICONS/achievement_dungeon_icecrown_pitofsaron:25|t 萨隆矿坑', '|TInterface/ICONS/achievement_dungeon_icecrown_pitofsaron:25|t Яма Сарона'),
(15097, '|TInterface/ICONS/achievement_dungeon_icecrown_forgeofsouls:25|t Forge of Souls', '|TInterface/ICONS/achievement_dungeon_icecrown_forgeofsouls:25|t 灵魂烘炉', '|TInterface/ICONS/achievement_dungeon_icecrown_forgeofsouls:25|t Кузня Душ'),
(15098, '|TInterface/ICONS/achievement_dungeon_icecrown_hallsofreflection:25|t Halls of Reflection', '|TInterface/ICONS/achievement_dungeon_icecrown_hallsofreflection:25|t 映像大厅', '|TInterface/ICONS/achievement_dungeon_icecrown_hallsofreflection:25|t Залы Отражений'),
(15099, '|TInterface/ICONS/achievement_dungeon_nexus80_25man:25|t The Nexus', '|TInterface/ICONS/achievement_dungeon_nexus80_25man:25|t 魔枢', '|TInterface/ICONS/achievement_dungeon_nexus80_25man:25|t Подземелья Нексуса'),
(15100, '|TInterface/ICONS/achievement_dungeon_nexus80_heroic:25|t The Oculus', '|TInterface/ICONS/achievement_dungeon_nexus80_heroic:25|t 魔环', '|TInterface/ICONS/achievement_dungeon_nexus80_heroic:25|t Окулус'),
(15101, '|TInterface/ICONS/achievement_dungeon_theviolethold_heroic:25|t The Violet Hold', '|TInterface/ICONS/achievement_dungeon_theviolethold_heroic:25|t 紫罗兰监狱', '|TInterface/ICONS/achievement_dungeon_theviolethold_heroic:25|t Аметистовая крепость'),
(15102, '|TInterface/ICONS/achievement_dungeon_ulduar80_heroic:25|t Halls of Lightning', '|TInterface/ICONS/achievement_dungeon_ulduar80_heroic:25|t 闪电大厅', '|TInterface/ICONS/achievement_dungeon_ulduar80_heroic:25|t Чертоги Молний'),
(15103, '|TInterface/ICONS/achievement_dungeon_ulduar77_heroic:25|t Halls of Stone', '|TInterface/ICONS/achievement_dungeon_ulduar77_heroic:25|t 岩石大厅', '|TInterface/ICONS/achievement_dungeon_ulduar77_heroic:25|t Чертоги Камня'),
(15104, '|TInterface/ICONS/achievement_dungeon_utgardekeep_heroic:25|t Utgarde Keep', '|TInterface/ICONS/achievement_dungeon_utgardekeep_heroic:25|t 乌特加德城堡', '|TInterface/ICONS/achievement_dungeon_utgardekeep_heroic:25|t Крепость Утгард'),
(15105, '|TInterface/ICONS/achievement_dungeon_utgardepinnacle_heroic:25|t Utgarde Pinnacle', '|TInterface/ICONS/achievement_dungeon_utgardepinnacle_heroic:25|t 乌特加德之巅', '|TInterface/ICONS/achievement_dungeon_utgardepinnacle_heroic:25|t Вершина Утгард'),
(15106, '|TInterface/ICONS/Achievement_Boss_ArchmageArugal:25|t Shadowfang Keep', '|TInterface/ICONS/Achievement_Boss_ArchmageArugal:25|t 影牙城堡', '|TInterface/ICONS/Achievement_Boss_ArchmageArugal:25|t Крепость Темного клыка'),
(15107, '|TInterface/ICONS/Achievement_Boss_EdwinVancleef:25|t The Deadmines', '|TInterface/ICONS/Achievement_Boss_EdwinVancleef:25|t 死亡矿井', '|TInterface/ICONS/Achievement_Boss_EdwinVancleef:25|t Мертвые Копи'),
(15108, '|TInterface/ICONS/achievement_dungeon_blackrockcaverns:25|t Blackrock Caverns', '|TInterface/ICONS/achievement_dungeon_blackrockcaverns:25|t 黑石岩窟', '|TInterface/ICONS/achievement_dungeon_blackrockcaverns:25|t Пещеры Черной горы'),
(15109, '|TInterface/ICONS/achievement_dungeon_throne-of-the-tides:25|t Throne of the Tides', '|TInterface/ICONS/achievement_dungeon_throne-of-the-tides:25|t 潮汐王座', '|TInterface/ICONS/achievement_dungeon_throne-of-the-tides:25|t Трон Приливов'),
(15110, '|TInterface/ICONS/achievement_dungeon_skywall:25|t The Vortex Pinnacle', '|TInterface/ICONS/achievement_dungeon_skywall:25|t 旋云之巅', '|TInterface/ICONS/achievement_dungeon_skywall:25|t Вершина Смерча'),
(15111, '|TInterface/ICONS/achievement_dungeon_deepholm:25|t The Stonecore', '|TInterface/ICONS/achievement_dungeon_deepholm:25|t 巨石之核', '|TInterface/ICONS/achievement_dungeon_deepholm:25|t Каменные Недра'),
(15112, '|TInterface/ICONS/achievement_dungeon_lostcity-of-tolvir:25|t The Lost City of the Tol''vir', '|TInterface/ICONS/achievement_dungeon_lostcity-of-tolvir:25|t 托维尔失落之城', '|TInterface/ICONS/achievement_dungeon_lostcity-of-tolvir:25|t Затерянный город Тол''вир'),
(15113, '|TInterface/ICONS/achievement_dungeon_halls-of-origination:25|t Halls of Origination', '|TInterface/ICONS/achievement_dungeon_halls-of-origination:25|t 起源大厅', '|TInterface/ICONS/achievement_dungeon_halls-of-origination:25|t Чертоги Созидания'),
(15114, '|TInterface/ICONS/achievement_dungeon_grimbatol:25|t Grim Batol', '|TInterface/ICONS/achievement_dungeon_grimbatol:25|t 格瑞姆巴托', '|TInterface/ICONS/achievement_dungeon_grimbatol:25|t Грим Батол'),
(15115, '|TInterface/ICONS/achievement_boss_nefarion:25|t Blackwing Descent', '|TInterface/ICONS/achievement_boss_nefarion:25|t 黑翼血环', '|TInterface/ICONS/achievement_boss_nefarion:25|t Твердыня Крыла Тьмы'),
(15116, '|TInterface/ICONS/spell_fire_twilightcano:25|t The Bastion of Twilight', '|TInterface/ICONS/spell_fire_twilightcano:25|t 暮光堡垒', '|TInterface/ICONS/spell_fire_twilightcano:25|t Сумеречный бастион'),
(15117, '|TInterface/ICONS/achievement_boss_murmur:25|t Throne of the Four Winds', '|TInterface/ICONS/achievement_boss_murmur:25|t 风神王座', '|TInterface/ICONS/achievement_boss_murmur:25|t Трон Четырех Ветров'),
(15118, '|TInterface/ICONS/achievement_boss_magtheridon:25|t Baradin Hold', '|TInterface/ICONS/achievement_boss_magtheridon:25|t 巴拉丁监狱', '|TInterface/ICONS/achievement_boss_magtheridon:25|t Крепость Барадин'),
(15119, '|TInterface/ICONS/achievement_zone_firelands:25|t Firelands', '|TInterface/ICONS/achievement_zone_firelands:25|t 火焰之地', '|TInterface/ICONS/achievement_zone_firelands:25|t Огненные Просторы'),
(15120, '|TInterface/ICONS/inv_misc_demonsoul:25|t Dragon Soul', '|TInterface/ICONS/inv_misc_demonsoul:25|t 巨龙之魂', '|TInterface/ICONS/inv_misc_demonsoul:25|t Душа Дракона'),
(15121, '|TInterface/ICONS/achievement_boss_infinitecorruptor:25|t End Time', '|TInterface/ICONS/achievement_boss_infinitecorruptor:25|t 时光之末', '|TInterface/ICONS/achievement_boss_infinitecorruptor:25|t Конец Времен'),
(15122, '|TInterface/ICONS/achievment_boss_wellofeternity:25|t Well of Eternity', '|TInterface/ICONS/achievment_boss_wellofeternity:25|t 永恒之井', '|TInterface/ICONS/achievment_boss_wellofeternity:25|t Источник Вечности'),
(15123, '|TInterface/ICONS/achievment_raid_houroftwilight:25|t Hour of Twilight', '|TInterface/ICONS/achievment_raid_houroftwilight:25|t 暮光审判', '|TInterface/ICONS/achievment_raid_houroftwilight:25|t Время Сумерек'),
(15124, '|TInterface/ICONS/achievement_boss_hakkar:25|t Zul''Gurub', '|TInterface/ICONS/achievement_boss_hakkar:25|t 祖尔格拉布', '|TInterface/ICONS/achievement_boss_hakkar:25|t Зул''Гуруб'),
(15125, '|TInterface/ICONS/achievement_boss_zuljin:25|t Zul''Aman', '|TInterface/ICONS/achievement_boss_zuljin:25|t 祖阿曼', '|TInterface/ICONS/achievement_boss_zuljin:25|t Зул''Аман'),
(15126, '|TInterface/ICONS/achievement_dungeon_nexus70_heroic:25|t Nexus', '|TInterface/ICONS/achievement_dungeon_nexus70_heroic:25|t 魔枢', '|TInterface/ICONS/achievement_dungeon_nexus70_heroic:25|t Нексус'),
(15127, '|TInterface/ICONS/achievement_shadowpan_hideout:25|t Shado-Pan Monastery', '|TInterface/ICONS/achievement_shadowpan_hideout:25|t 影踪禅院', '|TInterface/ICONS/achievement_shadowpan_hideout:25|t Монастырь Шадо-Пан'),
(15128, '|TInterface/ICONS/spell_holy_senseundead:25|t Scholomance', '|TInterface/ICONS/spell_holy_senseundead:25|t 通灵学院', '|TInterface/ICONS/spell_holy_senseundead:25|t Некроситет'),
(15129, '|TInterface/ICONS/inv_helmet_52:25|t Scarlet Monastery', '|TInterface/ICONS/inv_helmet_52:25|t 血色修道院', '|TInterface/ICONS/inv_helmet_52:25|t Монастырь Алого ордена'),
(15130, '|TInterface/ICONS/achievement_dungeon_mogupalace:25|t Mogu''shan Palace', '|TInterface/ICONS/achievement_dungeon_mogupalace:25|t 魔古山宫殿', '|TInterface/ICONS/achievement_dungeon_mogupalace:25|t Дворец Могу''шан'),
(15131, '|TInterface/ICONS/inv_helmet_52:25|t Scarlet Halls', '|TInterface/ICONS/inv_helmet_52:25|t 血色大厅', '|TInterface/ICONS/inv_helmet_52:25|t Залы Алого ордена'),
(15132, '|TInterface/ICONS/achievement_greatwall:25|t Gate of the Setting Sun', '|TInterface/ICONS/achievement_greatwall:25|t 残阳关', '|TInterface/ICONS/achievement_greatwall:25|t Врата Заходящего Солнца'),
(15133, '|TInterface/ICONS/achievement_dungeon_siegeofniuzaotemple:25|t Siege of Niuzao Temple', '|TInterface/ICONS/achievement_dungeon_siegeofniuzaotemple:25|t 围攻砮皂寺', '|TInterface/ICONS/achievement_dungeon_siegeofniuzaotemple:25|t Осада храма Нюцзао'),
(15134, '|TInterface/ICONS/achievement_jadeserpent:25|t Temple of the Jade Serpent', '|TInterface/ICONS/achievement_jadeserpent:25|t 青龙寺', '|TInterface/ICONS/achievement_jadeserpent:25|t Храм Нефритовой Змеи'),
(15135, '|TInterface/ICONS/achievement_brewery:25|t Stormstout Brewery', '|TInterface/ICONS/achievement_brewery:25|t 风暴烈酒酿造厂', '|TInterface/ICONS/achievement_brewery:25|t Хмелеварня Буйных Портеров'),
(15136, '|TInterface/ICONS/achievement_boss_illidan:25|t Black Temple', '|TInterface/ICONS/achievement_boss_illidan:25|t 黑暗神殿', '|TInterface/ICONS/achievement_boss_illidan:25|t Черный храм'),
(15137, '|TInterface/ICONS/achievement_boss_nefarion:25|t Blackwing Lair', '|TInterface/ICONS/achievement_boss_nefarion:25|t 黑翼之巢', '|TInterface/ICONS/achievement_boss_nefarion:25|t Логово Крыла Тьмы'),
(15138, '|TInterface/ICONS/Achievement_Boss_Archimonde .png:25|t Battle for Mount Hyjal', '|TInterface/ICONS/Achievement_Boss_Archimonde .png:25|t 海加尔山之战', '|TInterface/ICONS/Achievement_Boss_Archimonde .png:25|t Битва за гору Хиджал'),
(15139, '|TInterface/ICONS/achievement_boss_ladyvashj:25|t Serpentshrine Cavern', '|TInterface/ICONS/achievement_boss_ladyvashj:25|t 毒蛇神殿', '|TInterface/ICONS/achievement_boss_ladyvashj:25|t Змеиное святилище'),
(15140, '|TInterface/ICONS/achievement_reputation_argentchampion:25|t Trial of the Crusader', '|TInterface/ICONS/achievement_reputation_argentchampion:25|t 十字军的试炼', '|TInterface/ICONS/achievement_reputation_argentchampion:25|t Испытание крестоносца'),
(15141, '|TInterface/ICONS/achievement_boss_gruulthedragonkiller:25|t Gruul''s Lair', '|TInterface/ICONS/achievement_boss_gruulthedragonkiller:25|t 格鲁尔的巢穴', '|TInterface/ICONS/achievement_boss_gruulthedragonkiller:25|t Логово Груула'),
(15142, '|TInterface/ICONS/achievement_boss_magtheridon:25|t Magtheridon''s Lair', '|TInterface/ICONS/achievement_boss_magtheridon:25|t 玛瑟里顿的巢穴', '|TInterface/ICONS/achievement_boss_magtheridon:25|t Логово Магтеридона'),
(15143, '|TInterface/ICONS/achievement_dungeon_icecrown_icecrownentrance:25|t Icecrown Citadel', '|TInterface/ICONS/achievement_dungeon_icecrown_icecrownentrance:25|t 冰冠堡垒', '|TInterface/ICONS/achievement_dungeon_icecrown_icecrownentrance:25|t Цитадель Ледяной Короны'),
(15144, '|TInterface/ICONS/achievement_boss_princemalchezaar_02:25|t Karazhan', '|TInterface/ICONS/achievement_boss_princemalchezaar_02:25|t 卡拉赞', '|TInterface/ICONS/achievement_boss_princemalchezaar_02:25|t Каражан'),
(15145, '|TInterface/ICONS/achievement_boss_ragnaros:25|t Molten Core', '|TInterface/ICONS/achievement_boss_ragnaros:25|t 熔火之心', '|TInterface/ICONS/achievement_boss_ragnaros:25|t Огненные Недра'),
(15146, '|TInterface/ICONS/achievement_dungeon_naxxramas_10man:25|t Naxxramas', '|TInterface/ICONS/achievement_dungeon_naxxramas_10man:25|t 纳克萨玛斯', '|TInterface/ICONS/achievement_dungeon_naxxramas_10man:25|t Наксрамас'),
(15147, '|TInterface/ICONS/achievement_boss_onyxia:25|t Onyxia''s Lair', '|TInterface/ICONS/achievement_boss_onyxia:25|t 奥妮克希亚的巢穴', '|TInterface/ICONS/achievement_boss_onyxia:25|t Логово Ониксии'),
(15148, '|TInterface/ICONS/achievement_boss_ossiriantheunscarred:25|t Ruins of Ahn''Qiraj', '|TInterface/ICONS/achievement_boss_ossiriantheunscarred:25|t 安其拉废墟', '|TInterface/ICONS/achievement_boss_ossiriantheunscarred:25|t Руины Ан''Киража'),
(15149, '|TInterface/ICONS/achievement_boss_kiljaedan:25|t Sunwell Plateau', '|TInterface/ICONS/achievement_boss_kiljaedan:25|t 太阳之井高地', '|TInterface/ICONS/achievement_boss_kiljaedan:25|t Плато Солнечного Колодца'),
(15150, '|TInterface/ICONS/achievement_character_bloodelf_male:25|t The Eye', '|TInterface/ICONS/achievement_character_bloodelf_male:25|t 风暴要塞', '|TInterface/ICONS/achievement_character_bloodelf_male:25|t Око'),
(15151, '|TInterface/ICONS/achievement_boss_cthun:25|t Temple of Ahn''Qiraj', '|TInterface/ICONS/achievement_boss_cthun:25|t 安其拉神殿', '|TInterface/ICONS/achievement_boss_cthun:25|t Храм Ан''Киража'),
(15152, '|TInterface/ICONS/Achievement_Boss_Malygos_01:25|t The Eye of Eternity', '|TInterface/ICONS/Achievement_Boss_Malygos_01:25|t 永恒之眼', '|TInterface/ICONS/Achievement_Boss_Malygos_01:25|t Око Вечности'),
(15153, '|TInterface/ICONS/achievement_dungeon_coablackdragonflight_10man:25|t Obsidian Sanctum', '|TInterface/ICONS/achievement_dungeon_coablackdragonflight_10man:25|t 黑曜石圣殿', '|TInterface/ICONS/achievement_dungeon_coablackdragonflight_10man:25|t Обсидиановое святилище'),
(15154, '|TInterface/ICONS/spell_shadow_twilight:25|t Ruby Sanctum', '|TInterface/ICONS/spell_shadow_twilight:25|t 红玉圣殿', '|TInterface/ICONS/spell_shadow_twilight:25|t Рубиновое святилище'),
(15155, '|TInterface/ICONS/achievement_dungeon_ulduarraid_misc_01:25|t Ulduar', '|TInterface/ICONS/achievement_dungeon_ulduarraid_misc_01:25|t 奥杜尔', '|TInterface/ICONS/achievement_dungeon_ulduarraid_misc_01:25|t Ульдуар'),
(15156, '|TInterface/ICONS/achievement_boss_kologarn_01:25|t Vault of Archavon', '|TInterface/ICONS/achievement_boss_kologarn_01:25|t 阿尔卡冯的宝库', '|TInterface/ICONS/achievement_boss_kologarn_01:25|t Склеп Аркавона'),
(15157, '|TInterface/ICONS/achievement_raid_terraceofendlessspring04:25|t Terrace of Endless Spring', '|TInterface/ICONS/achievement_raid_terraceofendlessspring04:25|t 永春台', '|TInterface/ICONS/achievement_raid_terraceofendlessspring04:25|t Терраса Вечной Весны'),
(15158, '|TInterface/ICONS/achievement_raid_mantidraid07:25|t Heart of Fear', '|TInterface/ICONS/achievement_raid_mantidraid07:25|t 恐惧之心', '|TInterface/ICONS/achievement_raid_mantidraid07:25|t Сердце Страха'),
(15159, '|TInterface/ICONS/achievement_moguraid_06:25|t Mogu''shan Vaults', '|TInterface/ICONS/achievement_moguraid_06:25|t 魔古山宝库', '|TInterface/ICONS/achievement_moguraid_06:25|t Подземелья Могу''шан'),
(15160, '|TInterface/ICONS/archaeology_5_0_thunderkinginsignia:25|t Throne of Thunder', '|TInterface/ICONS/archaeology_5_0_thunderkinginsignia:25|t 雷电王座', '|TInterface/ICONS/archaeology_5_0_thunderkinginsignia:25|t Престол Гроз'),
(15161, '|TInterface/ICONS/inv_axe_60:25|t Siege of Orgrimmar', '|TInterface/ICONS/inv_axe_60:25|t 决战奥格瑞玛', '|TInterface/ICONS/inv_axe_60:25|t Осада Оргриммара'),
(15162, '|TInterface/ICONS/achievement_zone_elwynnforest:25|t Elwynn Forest', '|TInterface/ICONS/achievement_zone_elwynnforest:25|t 艾尔文森林', '|TInterface/ICONS/achievement_zone_elwynnforest:25|t Элвиннский Лес'),
(15163, '|TInterface/ICONS/achievement_zone_eversongwoods:25|t Eversong Woods', '|TInterface/ICONS/achievement_zone_eversongwoods:25|t 永歌森林', '|TInterface/ICONS/achievement_zone_eversongwoods:25|t Леса Вечной Песни'),
(15164, '|TInterface/ICONS/achievement_zone_dunmorogh:25|t Dun Morogh', '|TInterface/ICONS/achievement_zone_dunmorogh:25|t 丹莫罗', '|TInterface/ICONS/achievement_zone_dunmorogh:25|t Дун Морог'),
(15165, '|TInterface/ICONS/achievement_zone_tirisfalglades_01:25|t Tirisfal Glades', '|TInterface/ICONS/achievement_zone_tirisfalglades_01:25|t 提瑞斯法林地', '|TInterface/ICONS/achievement_zone_tirisfalglades_01:25|t Тирисфальские Леса'),
(15166, '|TInterface/ICONS/achievement_zone_ghostlands:25|t Ghostlands', '|TInterface/ICONS/achievement_zone_ghostlands:25|t 鬼魂之地', '|TInterface/ICONS/achievement_zone_ghostlands:25|t Призрачные Земли'),
(15167, '|TInterface/ICONS/achievement_zone_lochmodan:25|t Loch Modan', '|TInterface/ICONS/achievement_zone_lochmodan:25|t 洛克莫丹', '|TInterface/ICONS/achievement_zone_lochmodan:25|t Лок Модан'),
(15168, '|TInterface/ICONS/achievement_zone_silverpine_01:25|t Silverpine Forest', '|TInterface/ICONS/achievement_zone_silverpine_01:25|t 银松森林', '|TInterface/ICONS/achievement_zone_silverpine_01:25|t Серебрянный Бор'),
(15169, '|TInterface/ICONS/achievement_zone_westfall_01:25|t Westfall', '|TInterface/ICONS/achievement_zone_westfall_01:25|t 西部荒野', '|TInterface/ICONS/achievement_zone_westfall_01:25|t Западный край'),
(15170, '|TInterface/ICONS/achievement_zone_redridgemountains:25|t Redridge Mountains', '|TInterface/ICONS/achievement_zone_redridgemountains:25|t 赤脊山', '|TInterface/ICONS/achievement_zone_redridgemountains:25|t Красногорье'),
(15171, '|TInterface/ICONS/achievement_zone_duskwood:25|t Duskwood', '|TInterface/ICONS/achievement_zone_duskwood:25|t 暮色森林', '|TInterface/ICONS/achievement_zone_duskwood:25|t Сумеречный лес'),
(15172, '|TInterface/ICONS/achievement_zone_hillsbradfoothills:25|t Hillsbrad Foothills', '|TInterface/ICONS/achievement_zone_hillsbradfoothills:25|t 希尔斯布莱德丘陵', '|TInterface/ICONS/achievement_zone_hillsbradfoothills:25|t Предгорья Хилсбрада'),
(15173, '|TInterface/ICONS/achievement_zone_wetlands_01:25|t The Wetlands', '|TInterface/ICONS/achievement_zone_wetlands_01:25|t 湿地', '|TInterface/ICONS/achievement_zone_wetlands_01:25|t Болотина'),
(15174, '|TInterface/ICONS/Achievement_Zone_AlteracMountains_01:25|t Alterac Mountains', '|TInterface/ICONS/Achievement_Zone_AlteracMountains_01:25|t 奥特兰克山脉', '|TInterface/ICONS/Achievement_Zone_AlteracMountains_01:25|t Альтеракские горы'),
(15175, '|TInterface/ICONS/achievement_zone_arathihighlands_01:25|t Arathi Highlands', '|TInterface/ICONS/achievement_zone_arathihighlands_01:25|t 阿拉希高地', '|TInterface/ICONS/achievement_zone_arathihighlands_01:25|t Нагорье Арати'),
(15176, '|TInterface/ICONS/Achievement_Zone_Stranglethorn_01:25|t Stranglethorn Vale', '|TInterface/ICONS/Achievement_Zone_Stranglethorn_01:25|t 荆棘谷', '|TInterface/ICONS/Achievement_Zone_Stranglethorn_01:25|t Тернистая долина'),
(15177, '|TInterface/ICONS/achievement_zone_badlands_01:25|t Badlands', '|TInterface/ICONS/achievement_zone_badlands_01:25|t 荒芜之地', '|TInterface/ICONS/achievement_zone_badlands_01:25|t Бесплодные земли'),
(15178, '|TInterface/ICONS/achievement_zone_swampsorrows_01:25|t Swamp of Sorrows', '|TInterface/ICONS/achievement_zone_swampsorrows_01:25|t 悲伤沼泽', '|TInterface/ICONS/achievement_zone_swampsorrows_01:25|t Болото печали'),
(15179, '|TInterface/ICONS/achievement_zone_hinterlands_01:25|t The Hinterlands', '|TInterface/ICONS/achievement_zone_hinterlands_01:25|t 辛特兰', '|TInterface/ICONS/achievement_zone_hinterlands_01:25|t Внутренние земли'),
(15180, '|TInterface/ICONS/achievement_zone_searinggorge_01:25|t Searing Gorge', '|TInterface/ICONS/achievement_zone_searinggorge_01:25|t 灼热峡谷', '|TInterface/ICONS/achievement_zone_searinggorge_01:25|t Тлеющее ущелье'),
(15181, '|TInterface/ICONS/achievement_zone_blastedlands_01:25|t Burning Steppes', '|TInterface/ICONS/achievement_zone_blastedlands_01:25|t 燃烧平原', '|TInterface/ICONS/achievement_zone_blastedlands_01:25|t Выжженные земли'),
(15182, '|TInterface/ICONS/achievement_zone_burningsteppes_01:25|t Blasted Lands', '|TInterface/ICONS/achievement_zone_burningsteppes_01:25|t 诅咒之地', '|TInterface/ICONS/achievement_zone_burningsteppes_01:25|t Пылающие степи'),
(15183, '|TInterface/ICONS/achievement_zone_westernplaguelands_01:25|t Western Plaguelands', '|TInterface/ICONS/achievement_zone_westernplaguelands_01:25|t 西瘟疫之地', '|TInterface/ICONS/achievement_zone_westernplaguelands_01:25|t Западные Чумные земли'),
(15184, '|TInterface/ICONS/achievement_zone_easternplaguelands:25|t Eastern Plaguelands', '|TInterface/ICONS/achievement_zone_easternplaguelands:25|t 东瘟疫之地', '|TInterface/ICONS/achievement_zone_easternplaguelands:25|t Восточные Чумные земли'),
(15185, '|TInterface/ICONS/achievement_zone_deadwindpass:25|t Deadwind Pass', '|TInterface/ICONS/achievement_zone_deadwindpass:25|t 逆风小径', '|TInterface/ICONS/achievement_zone_deadwindpass:25|t Перевал Мертвого Ветра'),
(15186, '|TInterface/ICONS/achievement_zone_isleofqueldanas:25|t Quel''Danas', '|TInterface/ICONS/achievement_zone_isleofqueldanas:25|t 奎尔丹纳斯岛', '|TInterface/ICONS/achievement_zone_isleofqueldanas:25|t Остров Кель''Данас'),
(15187, '|TInterface/ICONS/achievement_zone_azuremystisle_01:25|t Azuremyst Isle', '|TInterface/ICONS/achievement_zone_azuremystisle_01:25|t 秘蓝岛', '|TInterface/ICONS/achievement_zone_azuremystisle_01:25|t Остров лазурной дымки'),
(15188, '|TInterface/ICONS/achievement_zone_darnassus:25|t Teldrassil', '|TInterface/ICONS/achievement_zone_darnassus:25|t 泰达希尔', '|TInterface/ICONS/achievement_zone_darnassus:25|t Тельдрассил'),
(15189, '|TInterface/ICONS/achievement_zone_durotar:25|t Durotar', '|TInterface/ICONS/achievement_zone_durotar:25|t 杜隆塔尔', '|TInterface/ICONS/achievement_zone_durotar:25|t Дуротар'),
(15190, '|TInterface/ICONS/achievement_zone_mulgore_01:25|t Mulgore', '|TInterface/ICONS/achievement_zone_mulgore_01:25|t 莫高雷', '|TInterface/ICONS/achievement_zone_mulgore_01:25|t Мулгор'),
(15191, '|TInterface/ICONS/achievement_zone_bloodmystisle_01:25|t Bloodmyst Isle', '|TInterface/ICONS/achievement_zone_bloodmystisle_01:25|t 秘血岛', '|TInterface/ICONS/achievement_zone_bloodmystisle_01:25|t Остров кровавой дымки'),
(15192, '|TInterface/ICONS/achievement_zone_darkshore_01:25|t Darkshore', '|TInterface/ICONS/achievement_zone_darkshore_01:25|t 黑海岸', '|TInterface/ICONS/achievement_zone_darkshore_01:25|t Темные берега'),
(15193, '|TInterface/ICONS/achievement_zone_barrens_01:25|t The Barrens', '|TInterface/ICONS/achievement_zone_barrens_01:25|t 贫瘠之地', '|TInterface/ICONS/achievement_zone_barrens_01:25|t Степи'),
(15194, '|TInterface/ICONS/achievement_zone_stonetalon_01:25|t Stonetalon Mountains', '|TInterface/ICONS/achievement_zone_stonetalon_01:25|t 石爪山脉', '|TInterface/ICONS/achievement_zone_stonetalon_01:25|t Когтистые горы'),
(15195, '|TInterface/ICONS/achievement_zone_ashenvale_01:25|t Ashenvale', '|TInterface/ICONS/achievement_zone_ashenvale_01:25|t 灰谷', '|TInterface/ICONS/achievement_zone_ashenvale_01:25|t Ясеневый лес'),
(15196, '|TInterface/ICONS/achievement_zone_thousandneedles_01:25|t Thousand Needles', '|TInterface/ICONS/achievement_zone_thousandneedles_01:25|t 千针石林', '|TInterface/ICONS/achievement_zone_thousandneedles_01:25|t Тысяча игл'),
(15197, '|TInterface/ICONS/achievement_zone_desolace:25|t Desolace', '|TInterface/ICONS/achievement_zone_desolace:25|t 凄凉之地', '|TInterface/ICONS/achievement_zone_desolace:25|t Пустоши'),
(15198, '|TInterface/ICONS/achievement_zone_dustwallowmarsh:25|t Dustwallow Marsh', '|TInterface/ICONS/achievement_zone_dustwallowmarsh:25|t 尘泥沼泽', '|TInterface/ICONS/achievement_zone_dustwallowmarsh:25|t Пылевые топи'),
(15199, '|TInterface/ICONS/achievement_zone_feralas:25|t Feralas', '|TInterface/ICONS/achievement_zone_feralas:25|t 菲拉斯', '|TInterface/ICONS/achievement_zone_feralas:25|t Фералас'),
(15200, '|TInterface/ICONS/achievement_zone_tanaris_01:25|t Tanaris', '|TInterface/ICONS/achievement_zone_tanaris_01:25|t 塔纳利斯', '|TInterface/ICONS/achievement_zone_tanaris_01:25|t Танарис'),
(15201, '|TInterface/ICONS/achievement_zone_azshara_01:25|t Azshara', '|TInterface/ICONS/achievement_zone_azshara_01:25|t 艾萨拉', '|TInterface/ICONS/achievement_zone_azshara_01:25|t Азшара'),
(15202, '|TInterface/ICONS/achievement_zone_felwood:25|t Felwood', '|TInterface/ICONS/achievement_zone_felwood:25|t 费伍德森林', '|TInterface/ICONS/achievement_zone_felwood:25|t Оскверненный лес'),
(15203, '|TInterface/ICONS/achievement_zone_ungorocrater_01:25|t Un''Goro Crater', '|TInterface/ICONS/achievement_zone_ungorocrater_01:25|t 安戈洛环形山', '|TInterface/ICONS/achievement_zone_ungorocrater_01:25|t Кратер Ун''Горо'),
(15204, '|TInterface/ICONS/achievement_zone_silithus_01:25|t Silithus', '|TInterface/ICONS/achievement_zone_silithus_01:25|t 希利苏斯', '|TInterface/ICONS/achievement_zone_silithus_01:25|t Силитус'),
(15205, '|TInterface/ICONS/achievement_zone_winterspring:25|t Winterspring', '|TInterface/ICONS/achievement_zone_winterspring:25|t 冬泉谷', '|TInterface/ICONS/achievement_zone_winterspring:25|t Зимние ключи'),
(15206, '|TInterface/ICONS/spell_arcane_teleportmoonglade:25|t Moonglade', '|TInterface/ICONS/spell_arcane_teleportmoonglade:25|t 月光林地', '|TInterface/ICONS/spell_arcane_teleportmoonglade:25|t Лунная поляна'),
(15207, '|TInterface/ICONS/achievement_zone_hellfirepeninsula_01:25|t Hellfire Peninsula', '|TInterface/ICONS/achievement_zone_hellfirepeninsula_01:25|t 地狱火半岛', '|TInterface/ICONS/achievement_zone_hellfirepeninsula_01:25|t Полуостров Адского пламени'),
(15208, '|TInterface/ICONS/achievement_zone_zangarmarsh:25|t Zangarmarsh', '|TInterface/ICONS/achievement_zone_zangarmarsh:25|t 赞加沼泽', '|TInterface/ICONS/achievement_zone_zangarmarsh:25|t Зангартопь'),
(15209, '|TInterface/ICONS/achievement_zone_terrokar:25|t Terokkar Forest', '|TInterface/ICONS/achievement_zone_terrokar:25|t 泰罗卡森林', '|TInterface/ICONS/achievement_zone_terrokar:25|t Лес Тероккар'),
(15210, '|TInterface/ICONS/achievement_zone_nagrand_01:25|t Nagrand', '|TInterface/ICONS/achievement_zone_nagrand_01:25|t 纳格兰', '|TInterface/ICONS/achievement_zone_nagrand_01:25|t Награнд'),
(15211, '|TInterface/ICONS/achievement_zone_bladesedgemtns_01:25|t Blade''s Edge Mountains', '|TInterface/ICONS/achievement_zone_bladesedgemtns_01:25|t 刀锋山', '|TInterface/ICONS/achievement_zone_bladesedgemtns_01:25|t Острогорье'),
(15212, '|TInterface/ICONS/achievement_zone_netherstorm_01:25|t Netherstorm', '|TInterface/ICONS/achievement_zone_netherstorm_01:25|t 虚空风暴', '|TInterface/ICONS/achievement_zone_netherstorm_01:25|t Пустоверть'),
(15213, '|TInterface/ICONS/achievement_zone_shadowmoon:25|t Shadowmoon Valley', '|TInterface/ICONS/achievement_zone_shadowmoon:25|t 影月谷', '|TInterface/ICONS/achievement_zone_shadowmoon:25|t Долина призрачной луны'),
(15214, '|TInterface/ICONS/achievement_zone_boreantundra_01:25|t Borean Tundra', '|TInterface/ICONS/achievement_zone_boreantundra_01:25|t 北风苔原', '|TInterface/ICONS/achievement_zone_boreantundra_01:25|t Борейская тундра'),
(15215, '|TInterface/ICONS/achievement_zone_howlingfjord_01:25|t Howling Fjord', '|TInterface/ICONS/achievement_zone_howlingfjord_01:25|t 嚎风峡湾', '|TInterface/ICONS/achievement_zone_howlingfjord_01:25|t Ревущий фьорд'),
(15216, '|TInterface/ICONS/achievement_zone_dragonblight_01:25|t Dragonblight', '|TInterface/ICONS/achievement_zone_dragonblight_01:25|t 龙骨荒野', '|TInterface/ICONS/achievement_zone_dragonblight_01:25|t Драконий погост'),
(15217, '|TInterface/ICONS/achievement_zone_grizzlyhills_01:25|t Grizzly Hills', '|TInterface/ICONS/achievement_zone_grizzlyhills_01:25|t 灰熊丘陵', '|TInterface/ICONS/achievement_zone_grizzlyhills_01:25|t Седые холмы'),
(15218, '|TInterface/ICONS/achievement_zone_zuldrak_03:25|t Zul''Drak', '|TInterface/ICONS/achievement_zone_zuldrak_03:25|t 祖达克', '|TInterface/ICONS/achievement_zone_zuldrak_03:25|t Зул''Драк'),
(15219, '|TInterface/ICONS/achievement_zone_sholazar_01:25|t Sholazar Basin', '|TInterface/ICONS/achievement_zone_sholazar_01:25|t 索拉查盆地', '|TInterface/ICONS/achievement_zone_sholazar_01:25|t Низина Шолазар'),
(15220, '|TInterface/ICONS/achievement_zone_crystalsong_01:25|t Crystalsong Forest', '|TInterface/ICONS/achievement_zone_crystalsong_01:25|t 晶歌森林', '|TInterface/ICONS/achievement_zone_crystalsong_01:25|t Хрустальная песня'),
(15221, '|TInterface/ICONS/achievement_zone_stormpeaks_01:25|t Storm Peaks', '|TInterface/ICONS/achievement_zone_stormpeaks_01:25|t 风暴峭壁', '|TInterface/ICONS/achievement_zone_stormpeaks_01:25|t Грозовая гряда'),
(15222, '|TInterface/ICONS/achievement_zone_icecrown_01:25|t Icecrown', '|TInterface/ICONS/achievement_zone_icecrown_01:25|t 冰冠冰川', '|TInterface/ICONS/achievement_zone_icecrown_01:25|t Ледяная корона'),
(15223, '|TInterface/ICONS/Achievement_BG_killingblow_most:25|t Booty Bay', '|TInterface/ICONS/Achievement_BG_killingblow_most:25|t 藏宝海湾', '|TInterface/ICONS/Achievement_BG_killingblow_most:25|t Пиратская бухта'),
(15224, '|TInterface/ICONS/Achievement_BG_killingblow_most:25|t Gadgetzan', '|TInterface/ICONS/Achievement_BG_killingblow_most:25|t 加基森', '|TInterface/ICONS/Achievement_BG_killingblow_most:25|t Прибамбасск'),
(15225, '|TInterface/ICONS/Achievement_BG_killingblow_most:25|t Ratchet', '|TInterface/ICONS/Achievement_BG_killingblow_most:25|t 棘齿城', '|TInterface/ICONS/Achievement_BG_killingblow_most:25|t Кабестан'),
(15226, '|TInterface/ICONS/spell_arcane_teleportmoonglade:25|t Nighthaven', '|TInterface/ICONS/spell_arcane_teleportmoonglade:25|t 永夜港', '|TInterface/ICONS/spell_arcane_teleportmoonglade:25|t Ночная гавань'),
(15227, '|TInterface/ICONS/achievement_zone_nagrand_01:25|t Halaa', '|TInterface/ICONS/achievement_zone_nagrand_01:25|t 哈兰', '|TInterface/ICONS/achievement_zone_nagrand_01:25|t Халаа'),
(15228, '|TInterface/ICONS/achievement_zone_netherstorm_01:25|t Area 52', '|TInterface/ICONS/achievement_zone_netherstorm_01:25|t 52区', '|TInterface/ICONS/achievement_zone_netherstorm_01:25|t Зона 52'),
(15229, '|TInterface/ICONS/achievement_zone_winterspring:25|t Everlook', '|TInterface/ICONS/achievement_zone_winterspring:25|t 永望镇', '|TInterface/ICONS/achievement_zone_winterspring:25|t Круговзор'),
(15230, '|TInterface/ICONS/achievement_zone_stormpeaks_01:25|t K3', '|TInterface/ICONS/achievement_zone_stormpeaks_01:25|t K3', '|TInterface/ICONS/achievement_zone_stormpeaks_01:25|t К-З'),
(15231, '|TInterface/ICONS/Achievement_Arena_2v2_7:25|t Gurubashi Arena', '|TInterface/ICONS/Achievement_Arena_2v2_7:25|t 古拉巴什竞技场', '|TInterface/ICONS/Achievement_Arena_2v2_7:25|t Арена Гурубаши'),
(15232, '|TInterface/ICONS/Achievement_Arena_2v2_7:25|t Ring of Blood Arena', '|TInterface/ICONS/Achievement_Arena_2v2_7:25|t 鲜血竞技场', '|TInterface/ICONS/Achievement_Arena_2v2_7:25|t Арена в Круге Крови'),
(15233, '|TInterface/ICONS/Achievement_Arena_2v2_7:25|t Ring of Trials', '|TInterface/ICONS/Achievement_Arena_2v2_7:25|t 试炼竞技场', '|TInterface/ICONS/Achievement_Arena_2v2_7:25|t Круг Испытаний'),
(15234, '|TInterface/ICONS/achievement_zone_stormpeaks_03:25|t Wintergrasp', '|TInterface/ICONS/achievement_zone_stormpeaks_03:25|t 冬拥湖', '|TInterface/ICONS/achievement_zone_stormpeaks_03:25|t Озеро ледяных оков');

-- 3) npc_teleport UI messages (15235-15236)
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`, `content_loc8`) VALUES
(15235, 'Are you sure you want to teleport to:


', '你确定要传送到以下地点吗？


', 'Вы уверены, что вы хотите попасть
на локацию:


'),
(15236, '|cffff0000You are in combat!|r', '|cffff0000你正处于战斗状态！|r', '|cffff0000Вы в бою!|r')
ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`), `content_loc8`=VALUES(`content_loc8`);

-- 4) Transmogrification gossip UI strings (16000-16015)
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES
(16000, 'How does transmogrification work?', '幻化是怎么工作的？'),
(16001, 'Manage sets', '管理套装'),
(16002, 'Remove all transmogrifications', '移除所有幻化'),
(16003, 'Remove transmogrifications from all equipped items?', '移除所有已装备物品的幻化？'),
(16004, 'Update menu', '刷新菜单'),
(16005, 'How do sets work?', '套装是怎么使用的？'),
(16006, 'Save set', '保存套装'),
(16007, 'Back...', '返回...'),
(16008, 'Use this set', '使用此套装'),
(16009, 'Using this set for transmogrify will bind transmogrified items to you and make them non-refundable and non-tradeable.\nDo you wish to continue?\n\n', '使用此套装进行幻化会使被幻化的物品与你绑定，并变为不可退款、不可交易。\n是否继续？\n\n'),
(16010, 'Delete set', '删除套装'),
(16011, 'Are you sure you want to delete %s?', '你确定要删除 %s 吗？'),
(16012, 'Insert set name', '输入套装名称'),
(16013, 'Using this item for transmogrify will bind it to you and make it non-refundable and non-tradeable.\nDo you wish to continue?\n\n', '使用此物品进行幻化会使它与你绑定，并变为不可退款、不可交易。\n是否继续？\n\n'),
(16014, 'Remove transmogrification', '移除幻化'),
(16015, 'Remove transmogrification from the slot?', '移除该装备栏的幻化？')
ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);

-- 5) AHBot command messages (16016-16020)
INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES
(16016, 'AHBot %s amount: %u', 'AHBot %s 数量：%u'),
(16017, 'AHBot %s ratio: %u', 'AHBot %s 比例：%u'),
(16018, 'AHBot configuration reloaded.', 'AHBot 配置已重新加载。'),
(16019, 'AHBot items - alliance: %u, horde: %u, neutral: %u, total: %u', 'AHBot 物品数量 - 联盟：%u，部落：%u，中立：%u，总计：%u'),
(16020, 'AHBot %s - alliance: %u, horde: %u, neutral: %u', 'AHBot %s - 联盟：%u，部落：%u，中立：%u')
ON DUPLICATE KEY UPDATE `content_default`=VALUES(`content_default`), `content_loc4`=VALUES(`content_loc4`);

-- 6) Localized NPC gossip text (locales_npc_text, zhCN = loc4)
REPLACE INTO `locales_npc_text` (`ID`, `Text0_0_loc4`, `Text0_1_loc4`) VALUES (300000, '你想去哪里？', '你想去哪里？');
REPLACE INTO `locales_npc_text` (`ID`, `Text0_0_loc4`, `Text0_1_loc4`) VALUES (300001, '为了联盟！你想去哪里？', '为了联盟！你想去哪里？');
REPLACE INTO `locales_npc_text` (`ID`, `Text0_0_loc4`, `Text0_1_loc4`) VALUES (300002, '你想探索哪些地下城？', '你想探索哪些地下城？');
REPLACE INTO `locales_npc_text` (`ID`, `Text0_0_loc4`, `Text0_1_loc4`) VALUES (300003, '你想探索哪些团队副本？', '你想探索哪些团队副本？');
REPLACE INTO `locales_npc_text` (`ID`, `Text0_0_loc4`, `Text0_1_loc4`) VALUES (300004, '你想去哪里？', '你想去哪里？');
REPLACE INTO `locales_npc_text` (`ID`, `Text0_0_loc4`, `Text0_1_loc4`) VALUES (601083, '我可以改变你装备的外观。你想做什么？', '我可以改变你装备的外观。你想做什么？');
REPLACE INTO `locales_npc_text` (`ID`, `Text0_0_loc4`, `Text0_1_loc4`) VALUES (601084, '在这里你可以保存或应用你的幻化套装。', '在这里你可以保存或应用你的幻化套装。');

-- 7) Localized creature names for custom NPCs (locales_creature, zhCN = loc4)
REPLACE INTO `locales_creature` (`entry`, `name_loc1`,`name_loc2`,`name_loc3`,`name_loc4`,`name_loc5`,`name_loc6`,`name_loc7`,`name_loc8`,`name_loc9`,`name_loc10`,`name_loc11`, `subname_loc4`) VALUES
(190000, '', '', '', '传送员', '', '', '', '', '', '', '', '传送大师'),
(190011, '', '', '', '幻化师', '', '', '', '', '', '', '', '装备幻化');
