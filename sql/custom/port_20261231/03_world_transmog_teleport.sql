-- =====================================================================
-- P1 npc_teleport + P2 CustomTransmogrification (world database)
-- =====================================================================

-- 1) SkyFire strings used by CustomTransmogrification (15008-15032) and played-time reward (15033)
DELETE FROM `skyfire_string` WHERE `entry` BETWEEN 15008 AND 15033;
INSERT INTO `skyfire_string` (`entry`, `content_default`) VALUES
(15008, 'Item transmogrified.'),
(15009, 'Equipment slot is empty.'),
(15010, 'Invalid source item selected.'),
(15011, 'Source item does not exist.'),
(15012, 'Destination item does not exist.'),
(15013, 'Selected items are invalid.'),
(15014, 'Not enough money.'),
(15015, 'You don''t have enough tokens.'),
(15016, 'Transmogrifications removed.'),
(15017, 'There are no transmogrifications.'),
(15018, 'Invalid name inserted.'),
(15019, 'Head'),
(15020, 'Shoulder'),
(15021, 'Shirt'),
(15022, 'Chest'),
(15023, 'Waist'),
(15024, 'Legs'),
(15025, 'Feet'),
(15026, 'Wrists'),
(15027, 'Hands'),
(15028, 'Back'),
(15029, 'Main Hand Weapon'),
(15030, 'Secondary Hand Weapon'),
(15031, 'Ranged Weapon'),
(15032, 'Tabard');

INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES
(15033, 'Played-time reward granted.', '游戏时长奖励已发放。');

-- 2) npc_text used by Transmogrification and Teleport NPCs
DELETE FROM `npc_text` WHERE `ID` IN (300000, 300001, 300002, 300003, 300004, 601083, 601084);
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`) VALUES
(300000, 'Where would you like to go?', 'Where would you like to go?'),
(300001, 'For the Alliance! Where would you like to go?', 'For the Alliance! Where would you like to go?'),
(300002, 'What dungeons do you want to explore?', 'What dungeons do you want to explore?'),
(300003, 'What raid dungeons do you want to explore?', 'What raid dungeons do you want to explore?'),
(300004, 'Where would you like to go?', 'Where would you like to go?'),
(601083, 'I can change the appearance of your equipment. What would you like to do?', 'I can change the appearance of your equipment. What would you like to do?'),
(601084, 'Here you can save or apply your transmogrification sets.', 'Here you can save or apply your transmogrification sets.');

-- 3) Teleport NPC (ScriptName: npc_teleport)
INSERT INTO `creature_template`
  (`entry`, `modelid1`, `name`, `subname`, `gossip_menu_id`, `minlevel`, `maxlevel`,
   `faction_A`, `faction_H`, `npcflag`, `speed_walk`, `speed_run`, `scale`,
   `unit_class`, `unit_flags`, `type`, `AIName`, `MovementType`, `ScriptName`)
VALUES
  (190000, 29133, 'Teleport', 'Teleport Master', 0, 90, 90,
   35, 35, 1, 1.0, 1.14286, 0.5,
   1, 512, 7, '', 0, 'npc_teleport')
ON DUPLICATE KEY UPDATE
  `modelid1`=29133, `modelid2`=0, `name`='Teleport', `scale`=0.5, `npcflag`=1, `ScriptName`='npc_teleport';

-- 4) Transmogrifier NPC (ScriptName: npc_transmogrifier)
INSERT INTO `creature_template`
  (`entry`, `modelid1`, `name`, `subname`, `gossip_menu_id`, `minlevel`, `maxlevel`,
   `faction_A`, `faction_H`, `npcflag`, `speed_walk`, `speed_run`, `scale`,
   `unit_class`, `unit_flags`, `type`, `AIName`, `MovementType`, `ScriptName`)
VALUES
  (190011, 29133, 'Transmogrification', 'Transmogrifier', 0, 90, 90,
   35, 35, 1, 1.0, 1.14286, 1.0,
   1, 512, 7, '', 0, 'npc_transmogrifier')
ON DUPLICATE KEY UPDATE
  `name`='Transmogrification', `subname`='Transmogrifier', `npcflag`=1, `ScriptName`='npc_transmogrifier';

-- 5) Spawn NPCs (adjust coordinates to your capital city if desired)
-- GUIDs 9008001/9008002 are reserved for these two NPCs (avoid GUID 190011, already used by another spawn).
DELETE FROM `creature` WHERE `guid` IN (9008001, 9008002);
INSERT INTO `creature`
  (`guid`, `id`, `map`, `spawnMask`, `phaseId`, `phaseGroup`, `modelid`, `equipment_id`,
   `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`,
   `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `unit_flags`, `dynamicflags`)
VALUES
  (9008001, 190000, 0, 1, 0, 0, 0, 0, -8828.0, 626.0, 94.0, 0.0, 300, 0, 0, 1000000, 0, 0, 0, 0, 0),
  (9008002, 190011, 0, 1, 0, 0, 0, 0, -8840.0, 626.0, 94.0, 0.0, 300, 0, 0, 1000000, 0, 0, 0, 0, 0);

-- If your `creature` table layout differs, use in-game GM commands instead:
--   .npc add 190000
--   .npc add 190011
