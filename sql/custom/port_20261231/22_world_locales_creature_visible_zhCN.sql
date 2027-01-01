-- zhCN locales_creature: player-visible missing entries + empty subname_loc4 fixes
-- Adds 11 missing player-visible rows and fills 11 existing subname_loc4 fields.
-- Writes only to `locales_creature`; does NOT modify `creature_template`.
-- 11 missing rows: 9623, 22014, 22921, 29806, 30560, 38526, 42488, 42598, 49268, 67921, 9004200
-- 11 subname_loc4 updates: 14841, 16279, 35806, 35871, 36524, 36630, 38517, 38796, 44464, 56000, 64065
SET NAMES utf8mb4;

INSERT INTO `locales_creature` (`entry`, `name_loc4`, `subname_loc4`) VALUES
(9623, 'A-Me 01', NULL),
(22014, '银月城平民', NULL),
(22921, '复仇军囚犯（阿尔法静止间）', NULL),
(29806, 'E型检修员', NULL),
(30560, 'RP-GG', NULL),
(38526, 'B.C.消除者', NULL),
(42488, '首席工程师尹', '工程学供应商'),
(42598, 'GS-9x多功能机器人', NULL),
(49268, 'D-1000', NULL),
(67921, '凶残的迫击炮杀手曼弗雷德', NULL),
(9004200, '舰队指挥官菲尔拉伦', NULL)
ON DUPLICATE KEY UPDATE
  `name_loc4` = VALUES(`name_loc4`),
  `subname_loc4` = VALUES(`subname_loc4`);

UPDATE `locales_creature` SET `subname_loc4` = '射击场' WHERE `entry` = 14841 AND IFNULL(`subname_loc4`, '') = '';
UPDATE `locales_creature` SET `subname_loc4` = '潜行者训练师' WHERE `entry` = 16279 AND IFNULL(`subname_loc4`, '') = '';
UPDATE `locales_creature` SET `subname_loc4` = '潜行者训练师' WHERE `entry` = 35806 AND IFNULL(`subname_loc4`, '') = '';
UPDATE `locales_creature` SET `subname_loc4` = '潜行者训练师' WHERE `entry` = 35871 AND IFNULL(`subname_loc4`, '') = '';
UPDATE `locales_creature` SET `subname_loc4` = '潜行者训练师' WHERE `entry` = 36524 AND IFNULL(`subname_loc4`, '') = '';
UPDATE `locales_creature` SET `subname_loc4` = '潜行者训练师' WHERE `entry` = 36630 AND IFNULL(`subname_loc4`, '') = '';
UPDATE `locales_creature` SET `subname_loc4` = '潜行者训练师' WHERE `entry` = 38517 AND IFNULL(`subname_loc4`, '') = '';
UPDATE `locales_creature` SET `subname_loc4` = '潜行者训练师' WHERE `entry` = 38796 AND IFNULL(`subname_loc4`, '') = '';
UPDATE `locales_creature` SET `subname_loc4` = '潜行者训练师' WHERE `entry` = 44464 AND IFNULL(`subname_loc4`, '') = '';
UPDATE `locales_creature` SET `subname_loc4` = '基础法术' WHERE `entry` = 56000 AND IFNULL(`subname_loc4`, '') = '';
UPDATE `locales_creature` SET `subname_loc4` = '美酒商' WHERE `entry` = 64065 AND IFNULL(`subname_loc4`, '') = '';
