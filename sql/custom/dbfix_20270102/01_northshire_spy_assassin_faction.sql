-- Northshire quest kill targets:
-- 49874 Blackrock Spy (Lions for Lambs / 狮入羊口)
-- 50039 Goblin Assassin (They Sent Assassins)
-- They incorrectly use faction 7 (generic/neutral), so players cannot attack them.
-- Use faction 14 (Monster), the same as Blackrock Invader 42937.
UPDATE `creature_template`
SET `faction_A` = 14,
    `faction_H` = 14
WHERE `entry` IN (49874, 50039);
