-- SkyFire_548 spell hotfix overlay tables (world database).
-- These tables are loaded after the client DBC files and before SpellInfo is built.
-- Only non-NULL columns override the base DBC row. Rows not present in these tables
-- leave the original DBC data untouched.

CREATE TABLE IF NOT EXISTS `hotfix_spell` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `SpellName` varchar(255) DEFAULT NULL,
  `runeCostID` int(10) unsigned DEFAULT NULL,
  `SpellScalingId` int(10) unsigned DEFAULT NULL,
  `SpellAuraOptionsId` int(10) unsigned DEFAULT NULL,
  `SpellAuraRestrictionsId` int(10) unsigned DEFAULT NULL,
  `SpellCastingRequirementsId` int(10) unsigned DEFAULT NULL,
  `SpellCategoriesId` int(10) unsigned DEFAULT NULL,
  `SpellClassOptionsId` int(10) unsigned DEFAULT NULL,
  `SpellCooldownsId` int(10) unsigned DEFAULT NULL,
  `SpellEquippedItemsId` int(10) unsigned DEFAULT NULL,
  `SpellInterruptsId` int(10) unsigned DEFAULT NULL,
  `SpellLevelsId` int(10) unsigned DEFAULT NULL,
  `SpellReagentsId` int(10) unsigned DEFAULT NULL,
  `SpellShapeshiftId` int(10) unsigned DEFAULT NULL,
  `SpellTargetRestrictionsId` int(10) unsigned DEFAULT NULL,
  `SpellTotemsId` int(10) unsigned DEFAULT NULL,
  `ResearchProject` int(10) unsigned DEFAULT NULL,
  `SpellMiscId` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_effect` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `EffectDifficulty` int(10) unsigned DEFAULT NULL,
  `Effect` int(10) unsigned DEFAULT NULL,
  `EffectValueMultiplier` float DEFAULT NULL,
  `EffectApplyAuraName` int(10) unsigned DEFAULT NULL,
  `EffectAuraTickCount` int(10) unsigned DEFAULT NULL,
  `EffectBasePoints` int(11) DEFAULT NULL,
  `EffectBonusMultiplier` float DEFAULT NULL,
  `EffectDamageMultiplier` float DEFAULT NULL,
  `EffectChainTarget` int(10) unsigned DEFAULT NULL,
  `EffectDieSides` int(11) DEFAULT NULL,
  `EffectItemType` int(10) unsigned DEFAULT NULL,
  `EffectMechanic` int(10) unsigned DEFAULT NULL,
  `EffectMiscValue` int(11) DEFAULT NULL,
  `EffectMiscValueB` int(11) DEFAULT NULL,
  `EffectPointsPerComboPoint` float DEFAULT NULL,
  `EffectRadiusIndex` int(10) unsigned DEFAULT NULL,
  `EffectRadiusMaxIndex` int(10) unsigned DEFAULT NULL,
  `EffectRealPointsPerLevel` float DEFAULT NULL,
  `EffectSpellClassMask1` int(10) unsigned DEFAULT NULL,
  `EffectSpellClassMask2` int(10) unsigned DEFAULT NULL,
  `EffectSpellClassMask3` int(10) unsigned DEFAULT NULL,
  `EffectSpellClassMask4` int(10) unsigned DEFAULT NULL,
  `EffectTriggerSpell` int(10) unsigned DEFAULT NULL,
  `EffectImplicitTargetA` int(10) unsigned DEFAULT NULL,
  `EffectImplicitTargetB` int(10) unsigned DEFAULT NULL,
  `EffectSpellId` int(10) unsigned DEFAULT NULL,
  `EffectIndex` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_misc` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `Attributes` int(10) unsigned DEFAULT NULL,
  `AttributesEx` int(10) unsigned DEFAULT NULL,
  `AttributesEx2` int(10) unsigned DEFAULT NULL,
  `AttributesEx3` int(10) unsigned DEFAULT NULL,
  `AttributesEx4` int(10) unsigned DEFAULT NULL,
  `AttributesEx5` int(10) unsigned DEFAULT NULL,
  `AttributesEx6` int(10) unsigned DEFAULT NULL,
  `AttributesEx7` int(10) unsigned DEFAULT NULL,
  `AttributesEx8` int(10) unsigned DEFAULT NULL,
  `AttributesEx9` int(10) unsigned DEFAULT NULL,
  `CastingTimeIndex` int(10) unsigned DEFAULT NULL,
  `DurationIndex` int(10) unsigned DEFAULT NULL,
  `RangeIndex` int(10) unsigned DEFAULT NULL,
  `Speed` float DEFAULT NULL,
  `SpellVisual1` int(10) unsigned DEFAULT NULL,
  `SpellVisual2` int(10) unsigned DEFAULT NULL,
  `SpellIconID` int(10) unsigned DEFAULT NULL,
  `ActiveIconID` int(10) unsigned DEFAULT NULL,
  `SchoolMask` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_aura_options` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `StackAmount` int(10) unsigned DEFAULT NULL,
  `ProcChance` int(10) unsigned DEFAULT NULL,
  `ProcCharges` int(10) unsigned DEFAULT NULL,
  `ProcFlags` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_aura_restrictions` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `CasterAuraState` int(10) unsigned DEFAULT NULL,
  `TargetAuraState` int(10) unsigned DEFAULT NULL,
  `CasterAuraStateNot` int(10) unsigned DEFAULT NULL,
  `TargetAuraStateNot` int(10) unsigned DEFAULT NULL,
  `CasterAuraSpell` int(10) unsigned DEFAULT NULL,
  `TargetAuraSpell` int(10) unsigned DEFAULT NULL,
  `ExcludeCasterAuraSpell` int(10) unsigned DEFAULT NULL,
  `ExcludeTargetAuraSpell` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_casting_requirements` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `FacingCasterFlags` int(10) unsigned DEFAULT NULL,
  `AreaGroupId` int(11) DEFAULT NULL,
  `RequiresSpellFocus` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_categories` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `Category` int(10) unsigned DEFAULT NULL,
  `DmgClass` int(10) unsigned DEFAULT NULL,
  `Dispel` int(10) unsigned DEFAULT NULL,
  `Mechanic` int(10) unsigned DEFAULT NULL,
  `PreventionType` int(10) unsigned DEFAULT NULL,
  `StartRecoveryCategory` int(10) unsigned DEFAULT NULL,
  `ChargesCategory` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_class_options` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `SpellFamilyFlags1` int(10) unsigned DEFAULT NULL,
  `SpellFamilyFlags2` int(10) unsigned DEFAULT NULL,
  `SpellFamilyFlags3` int(10) unsigned DEFAULT NULL,
  `SpellFamilyFlags4` int(10) unsigned DEFAULT NULL,
  `SpellFamilyName` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_cooldowns` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `CategoryRecoveryTime` int(10) unsigned DEFAULT NULL,
  `RecoveryTime` int(10) unsigned DEFAULT NULL,
  `StartRecoveryTime` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_equipped_items` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `EquippedItemClass` int(11) DEFAULT NULL,
  `EquippedItemInventoryTypeMask` int(11) DEFAULT NULL,
  `EquippedItemSubClassMask` int(11) DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_interrupts` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `AuraInterruptFlags` int(10) unsigned DEFAULT NULL,
  `ChannelInterruptFlags` int(10) unsigned DEFAULT NULL,
  `InterruptFlags` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_levels` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `BaseLevel` int(10) unsigned DEFAULT NULL,
  `MaxLevel` int(10) unsigned DEFAULT NULL,
  `SpellLevel` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_scaling` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `CastTimeMin` int(11) DEFAULT NULL,
  `CastTimeMax` int(11) DEFAULT NULL,
  `CastTimeMaxLevel` int(11) DEFAULT NULL,
  `ScalingClass` int(11) DEFAULT NULL,
  `CoefBase` float DEFAULT NULL,
  `CoefLevelBase` int(11) DEFAULT NULL,
  `MaxLevel` int(10) unsigned DEFAULT NULL,
  `ItemLevel` int(11) DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_shapeshift` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `StancesNot` int(10) unsigned DEFAULT NULL,
  `Stances` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_target_restrictions` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `ConeAngle` float DEFAULT NULL,
  `Width` float DEFAULT NULL,
  `MaxAffectedTargets` int(10) unsigned DEFAULT NULL,
  `TargetCreatureType` int(10) unsigned DEFAULT NULL,
  `Targets` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_totems` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `TotemCategory1` int(10) unsigned DEFAULT NULL,
  `TotemCategory2` int(10) unsigned DEFAULT NULL,
  `Totem1` int(10) unsigned DEFAULT NULL,
  `Totem2` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_power` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `SpellId` int(10) unsigned DEFAULT NULL,
  `PowerType` int(10) unsigned DEFAULT NULL,
  `ManaCost` int(10) unsigned DEFAULT NULL,
  `ManaCostPerLevel` int(10) unsigned DEFAULT NULL,
  `ManaPerSecond` int(10) unsigned DEFAULT NULL,
  `ManaPerSecondPerLevel` int(10) unsigned DEFAULT NULL,
  `ManaCostPercentage` float DEFAULT NULL,
  `ChannelCostPercentage` float DEFAULT NULL,
  `ShapeShiftSpellID` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_cast_times` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `CastTime` int(11) DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_duration` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `Duration1` int(11) DEFAULT NULL,
  `Duration2` int(11) DEFAULT NULL,
  `Duration3` int(11) DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_radius` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `RadiusMin` float DEFAULT NULL,
  `RadiusPerLevel` float DEFAULT NULL,
  `RadiusMax` float DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_range` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `MinRangeHostile` float DEFAULT NULL,
  `MinRangeFriend` float DEFAULT NULL,
  `MaxRangeHostile` float DEFAULT NULL,
  `MaxRangeFriend` float DEFAULT NULL,
  `RangeType` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_rune_cost` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `RuneCost1` int(10) unsigned DEFAULT NULL,
  `RuneCost2` int(10) unsigned DEFAULT NULL,
  `RuneCost3` int(10) unsigned DEFAULT NULL,
  `RuneCost4` int(10) unsigned DEFAULT NULL,
  `RunePowerGain` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `hotfix_spell_effect_scaling` (
  `Id` int(10) unsigned NOT NULL,
  `TemplateId` int(10) unsigned DEFAULT NULL,
  `Multiplier` float DEFAULT NULL,
  `RandomPointsMultiplier` float DEFAULT NULL,
  `OtherMultiplier` float DEFAULT NULL,
  `SpellEffectId` int(10) unsigned DEFAULT NULL,
  `Comment` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
