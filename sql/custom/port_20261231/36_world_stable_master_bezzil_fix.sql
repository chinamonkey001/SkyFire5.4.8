-- Restore Bezzil (entry 45789) as a working stable master for quest 31586
-- ("On The Mend" in Orgrimmar/Goblin, offered by Matty 63086).
-- His template still had the pre-MoP vendor-only flags (129) and old gossip
-- menu 12106 (OptionType 0, no battle-pet healing). The 5.4.8 reference dump
-- has npcflag 4194433 (gossip + vendor + stable master); point him at the
-- shared stable-master menu 9821 which carries the fixed healing option.
SET NAMES utf8mb4;

UPDATE `creature_template`
SET `npcflag` = 4194433,
    `gossip_menu_id` = 9821
WHERE `entry` = 45789;
