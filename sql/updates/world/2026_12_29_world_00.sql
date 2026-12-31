-- 2026-12-29
-- Fix two groups of startup DBErrors.log issues:
--   1) item 48707 Gilnean Mastiff Collar lost its spellid_1 in 2026_08_13 updates,
--      but item_script_names never got the item_gilnean_mastiff_collar binding, so
--      quest 14204 "From the Shadows" could not use the collar.
--   2) Heroic Deadmines difficulty-template loot rows reference single-item
--      reference_loot_template groups 50021-50048, which were missing from the DB.
--      The referenced item id is stored in creature_loot_template.item; restore the
--      28 reference groups with that one-to-one mapping (chance 100, count 1).
--      Do NOT delete the creature_loot_template rows: they drive the actual drop rate.

INSERT INTO `item_script_names` (`Id`, `ScriptName`)
VALUES (48707, 'item_gilnean_mastiff_collar')
ON DUPLICATE KEY UPDATE `ScriptName` = 'item_gilnean_mastiff_collar';

INSERT INTO `reference_loot_template`
(`entry`, `item`, `ChanceOrQuestChance`, `lootmode`, `groupid`, `mincountOrRef`, `maxcount`) VALUES
(50021, 52365, 100, 1, 0, 1, 1),
(50022, 52495, 100, 1, 0, 1, 1),
(50023, 55286, 100, 1, 0, 1, 1),
(50024, 55287, 100, 1, 0, 1, 1),
(50025, 55288, 100, 1, 0, 1, 1),
(50026, 55313, 100, 1, 0, 1, 1),
(50027, 55314, 100, 1, 0, 1, 1),
(50028, 55315, 100, 1, 0, 1, 1),
(50029, 55430, 100, 1, 0, 1, 1),
(50030, 55431, 100, 1, 0, 1, 1),
(50031, 55432, 100, 1, 0, 1, 1),
(50032, 55610, 100, 1, 0, 1, 1),
(50033, 55611, 100, 1, 0, 1, 1),
(50034, 55612, 100, 1, 0, 1, 1),
(50035, 55637, 100, 1, 0, 1, 1),
(50036, 55638, 100, 1, 0, 1, 1),
(50037, 55639, 100, 1, 0, 1, 1),
(50038, 55709, 100, 1, 0, 1, 1),
(50039, 55710, 100, 1, 0, 1, 1),
(50040, 55711, 100, 1, 0, 1, 1),
(50041, 62063, 100, 1, 0, 1, 1),
(50042, 62073, 100, 1, 0, 1, 1),
(50043, 62122, 100, 1, 0, 1, 1),
(50044, 65897, 100, 1, 0, 1, 1),
(50045, 66974, 100, 1, 0, 1, 1),
(50046, 67122, 100, 1, 0, 1, 1),
(50047, 67136, 100, 1, 0, 1, 1),
(50048, 68787, 100, 1, 0, 1, 1)
ON DUPLICATE KEY UPDATE
`item` = VALUES(`item`),
`ChanceOrQuestChance` = VALUES(`ChanceOrQuestChance`),
`lootmode` = VALUES(`lootmode`),
`groupid` = VALUES(`groupid`),
`mincountOrRef` = VALUES(`mincountOrRef`),
`maxcount` = VALUES(`maxcount`);
