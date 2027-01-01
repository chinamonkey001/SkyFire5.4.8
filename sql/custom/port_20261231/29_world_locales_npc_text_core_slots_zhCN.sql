-- Fix 15 core-used `locales_npc_text` rows whose zhCN text was stored in the opposite
-- Text0_0 / Text0_1 column (or where the base has identical text0_0/text0_1).
-- SkyFire's PlayerQuestState.cpp and QueryHandler.cpp use Text0_0_loc4 when
-- npc_text.text0_0 is non-empty, otherwise Text0_1_loc4. These rows are referenced by
-- gossip_menu and were still falling back to English.
-- Writes only to `locales_npc_text`; does NOT modify `npc_text`.
SET NAMES utf8mb4;

UPDATE `locales_npc_text` l
JOIN `npc_text` b ON b.`ID` = l.`ID`
SET l.`Text0_0_loc4` = l.`Text0_1_loc4`
WHERE COALESCE(b.`text0_0`, '') <> ''
  AND COALESCE(l.`Text0_0_loc4`, '') = ''
  AND COALESCE(l.`Text0_1_loc4`, '') <> '';

UPDATE `locales_npc_text` l
JOIN `npc_text` b ON b.`ID` = l.`ID`
SET l.`Text0_1_loc4` = l.`Text0_0_loc4`
WHERE COALESCE(b.`text0_1`, '') <> ''
  AND COALESCE(l.`Text0_1_loc4`, '') = ''
  AND COALESCE(l.`Text0_0_loc4`, '') <> '';
