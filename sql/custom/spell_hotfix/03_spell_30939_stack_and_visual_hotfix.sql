-- 30939 (Rage of Magtheridon): add stacking support.
-- SpellAuraOptions row 2000003 is created from template 38 (all-zero row) and
-- assigned to spell 30939. StackAmount 255 lets the aura accumulate stacks;
-- each stack multiplies the three 30% haste effects by the stack count.
INSERT INTO `hotfix_spell_aura_options`
    (`Id`, `TemplateId`, `StackAmount`, `ProcChance`, `ProcCharges`, `ProcFlags`, `Comment`)
VALUES
    (2000003, 38, 255, 0, 0, 0, '30939 custom stackable aura options')
ON DUPLICATE KEY UPDATE
    `TemplateId` = VALUES(`TemplateId`),
    `StackAmount` = VALUES(`StackAmount`),
    `ProcChance` = VALUES(`ProcChance`),
    `ProcCharges` = VALUES(`ProcCharges`),
    `ProcFlags` = VALUES(`ProcFlags`),
    `Comment` = VALUES(`Comment`);

INSERT INTO `hotfix_spell`
    (`Id`, `TemplateId`, `SpellAuraOptionsId`, `Comment`)
VALUES
    (30939, NULL, 2000003, '30939 link stackable aura options')
ON DUPLICATE KEY UPDATE
    `SpellAuraOptionsId` = VALUES(`SpellAuraOptionsId`),
    `Comment` = VALUES(`Comment`);

-- Client-side visual removal without modifying client files:
-- SpellVisual 7822 is used only by spell 30939. Its ImpactKit/StateKit are
-- cleared in the server DB2 mirror, and this hotfix_data row tells the client
-- to request the modified SpellVisual row via CMSG_REQUEST_HOTFIX.
DELETE FROM `hotfix_data` WHERE `entry` = 7822 AND `type` = 4146370265;
INSERT INTO `hotfix_data` (`entry`, `type`, `hotfixDate`)
VALUES (7822, 4146370265, NOW());
