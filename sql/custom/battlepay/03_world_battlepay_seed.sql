-- Battle Pay - sample shop content (all item ids exist in SFDB 28.001 item_template)
-- Apply manually:  mysql -u root -p123456 world < 03_world_battlepay_seed.sql

REPLACE INTO `battle_pay_group` (`id`, `idx`, `name`, `icon`, `type`) VALUES
(1, 1, 'Featured', 939376, 1),
(2, 2, 'Mounts', 939379, 0),
(3, 3, 'Bags', 940857, 0);

DELETE FROM `battle_pay_product`;
INSERT INTO `battle_pay_product` (`id`, `title`, `description`, `icon`, `price`, `discount`, `displayId`, `type`, `choiceType`, `flags`, `flagsInfo`) VALUES
(1, 'Reins of the Winterspring Frostsaber', 'Grants the Winterspring Frostsaber mount.', 132188, 5, 0, 0, 0, 0, 0, 0),
(2, 'Reins of the Black War Tiger', 'Grants the Black War Tiger mount.', 132132, 5, 0, 0, 0, 0, 0, 0),
(3, 'Gigantique Bag', 'A 36 slot bag.', 133629, 3, 0, 0, 0, 0, 0, 0),
(4, 'Papa''s New Bag', 'A 36 slot bag.', 133633, 4, 0, 0, 0, 0, 0, 0),
(5, 'Portable Hole', 'A 36 slot enchanting bag.', 133655, 4, 0, 0, 0, 0, 0, 0);

DELETE FROM `battle_pay_product_items`;
INSERT INTO `battle_pay_product_items` (`id`, `itemId`, `count`, `productId`) VALUES
(1, 13086, 1, 1),
(2, 18242, 1, 2),
(3, 38082, 1, 3),
(4, 50317, 1, 4),
(5, 51809, 1, 5);

DELETE FROM `battle_pay_entry`;
INSERT INTO `battle_pay_entry` (`id`, `productId`, `groupId`, `idx`, `title`, `description`, `icon`, `displayId`, `banner`, `flags`) VALUES
(1, 1, 1, 0, '|cffa335eeReins of the Winterspring Frostsaber|r', 'Grants the Winterspring Frostsaber mount.', 132188, 0, 2, 0),
(2, 2, 2, 0, '|cffa335eeReins of the Black War Tiger|r', 'Grants the Black War Tiger mount.', 132132, 0, 2, 0),
(3, 3, 3, 0, '|cffa335eeGigantique Bag|r', 'A 36 slot bag.', 133629, 0, 2, 0),
(4, 4, 3, 0, '|cffa335eePapa''s New Bag|r', 'A 36 slot bag.', 133633, 0, 2, 0),
(5, 5, 3, 0, '|cff0070ddPortable Hole|r', 'A 36 slot enchanting bag.', 133655, 0, 2, 0);
