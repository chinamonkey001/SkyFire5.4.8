-- 139368 (势不可挡): 10% damage done per stack, stack up to 99, permanent.
-- Effect 183816 (EffectSpellId=139368, EffectIndex=0): keep/set EffectBasePoints=10.
INSERT INTO `hotfix_spell_effect`
    (`Id`, `TemplateId`, `EffectBasePoints`, `Comment`)
VALUES
    (183816, NULL, 10, '139368 each stack increases damage done by 10%')
ON DUPLICATE KEY UPDATE
    `EffectBasePoints` = VALUES(`EffectBasePoints`),
    `Comment` = VALUES(`Comment`);

-- Copy SpellAuraOptions 14278 (only used by 139368) and set StackAmount=99.
INSERT INTO `hotfix_spell_aura_options`
    (`Id`, `TemplateId`, `StackAmount`, `Comment`)
VALUES
    (2000004, 14278, 99, '139368 stack up to 99')
ON DUPLICATE KEY UPDATE
    `TemplateId` = VALUES(`TemplateId`),
    `StackAmount` = VALUES(`StackAmount`),
    `Comment` = VALUES(`Comment`);

-- Copy SpellMisc 113322 (only used by 139368) and set DurationIndex=21 (infinite).
INSERT INTO `hotfix_spell_misc`
    (`Id`, `TemplateId`, `DurationIndex`, `Comment`)
VALUES
    (2000005, 113322, 21, '139368 permanent duration')
ON DUPLICATE KEY UPDATE
    `TemplateId` = VALUES(`TemplateId`),
    `DurationIndex` = VALUES(`DurationIndex`),
    `Comment` = VALUES(`Comment`);

-- Link spell 139368 to the copied sub-rows.
INSERT INTO `hotfix_spell`
    (`Id`, `TemplateId`, `SpellAuraOptionsId`, `SpellMiscId`, `Comment`)
VALUES
    (139368, NULL, 2000004, 2000005, '139368 10pct per stack, 99 stacks, permanent')
ON DUPLICATE KEY UPDATE
    `SpellAuraOptionsId` = VALUES(`SpellAuraOptionsId`),
    `SpellMiscId` = VALUES(`SpellMiscId`),
    `Comment` = VALUES(`Comment`);
