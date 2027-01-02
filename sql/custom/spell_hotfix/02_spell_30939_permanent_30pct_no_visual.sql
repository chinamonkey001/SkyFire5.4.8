-- Spell 30939: Rage of Magtheridon (玛瑟里顿之怒)
-- 1) All three haste effects set to 30%:
--    Id 20567 = EffectIndex 0, ranged haste (aura 140), originally 25%
--    Id 20568 = EffectIndex 1, melee haste (aura 138), originally 30%
--    Id 20569 = EffectIndex 2, casting speed (aura 65), originally 30%
-- 2) Permanent duration (SpellDuration Id 21 = -1 ms)
-- 3) Remove visual effect (SpellVisual1/SpellVisual2 = 0)
-- SpellMisc Id 15897 is used only by spell 30939 in Spell.dbc.

INSERT INTO `hotfix_spell_effect` (`Id`, `EffectBasePoints`, `Comment`)
VALUES
  (20567, 30, '30939 ranged haste -> 30%'),
  (20568, 30, '30939 melee haste -> 30%'),
  (20569, 30, '30939 casting speed -> 30%')
ON DUPLICATE KEY UPDATE
  `EffectBasePoints` = VALUES(`EffectBasePoints`),
  `Comment` = VALUES(`Comment`);

INSERT INTO `hotfix_spell_misc` (`Id`, `DurationIndex`, `SpellVisual1`, `SpellVisual2`, `Comment`)
VALUES
  (15897, 21, 0, 0, '30939 permanent duration and no visual effect')
ON DUPLICATE KEY UPDATE
  `DurationIndex` = VALUES(`DurationIndex`),
  `SpellVisual1` = VALUES(`SpellVisual1`),
  `SpellVisual2` = VALUES(`SpellVisual2`),
  `Comment` = VALUES(`Comment`);
