-- Restore Battle Pet Trainer racial starter pet spells into npc_trainer.
-- The 5.4.8 trainers teach the faction's racial companion spells; the core
-- filters the list by the player's race and adds purchased pets to the journal.
-- spellcost = 5000 copper (50 silver), reqskill 778 = Companion Pets.
SET NAMES utf8mb4;

INSERT INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`) VALUES
-- Alliance
(63014, 10676, 5000, 778, 0, 5),   -- Marcus Jensen: Orange Tabby Cat
(63014, 10707, 5000, 778, 0, 5),   -- Marcus Jensen: Great Horned Owl
(63014, 10711, 5000, 778, 0, 5),   -- Marcus Jensen: Snowshoe Rabbit
(63014, 35907, 5000, 778, 0, 5),   -- Marcus Jensen: Blue Moth
(63014, 123214, 5000, 778, 0, 5),  -- Marcus Jensen: Gilnean Raven
(63014, 127816, 5000, 778, 0, 5),  -- Marcus Jensen: Jade Crane Chick
(63075, 10676, 5000, 778, 0, 5),   -- Grady Bannson: Orange Tabby Cat
(63075, 10711, 5000, 778, 0, 5),   -- Grady Bannson: Snowshoe Rabbit
(63075, 127816, 5000, 778, 0, 5),  -- Grady Bannson: Jade Crane Chick
(63077, 35907, 5000, 778, 0, 5),   -- Lehna: Blue Moth
(63083, 10676, 5000, 778, 0, 5),   -- Will Larsons: Orange Tabby Cat
(63083, 10707, 5000, 778, 0, 5),   -- Will Larsons: Great Horned Owl
(63083, 10711, 5000, 778, 0, 5),   -- Will Larsons: Snowshoe Rabbit
(63083, 35907, 5000, 778, 0, 5),   -- Will Larsons: Blue Moth
(63083, 123214, 5000, 778, 0, 5),  -- Will Larsons: Gilnean Raven
(63083, 127816, 5000, 778, 0, 5),  -- Will Larsons: Jade Crane Chick
(63596, 10676, 5000, 778, 0, 5),   -- Audrey Burnhep: Orange Tabby Cat
(63596, 10707, 5000, 778, 0, 5),   -- Audrey Burnhep: Great Horned Owl
(63596, 10711, 5000, 778, 0, 5),   -- Audrey Burnhep: Snowshoe Rabbit
(63596, 35907, 5000, 778, 0, 5),   -- Audrey Burnhep: Blue Moth
(63596, 123214, 5000, 778, 0, 5),  -- Audrey Burnhep: Gilnean Raven
(63596, 127816, 5000, 778, 0, 5),  -- Audrey Burnhep: Jade Crane Chick
(63070, 10707, 5000, 778, 0, 5),   -- Valeena: Great Horned Owl
(63070, 123214, 5000, 778, 0, 5),  -- Valeena: Gilnean Raven
-- Horde
(63061, 10709, 5000, 778, 0, 5),   -- Narzak: Brown Prairie Dog
(63061, 10714, 5000, 778, 0, 5),   -- Narzak: Black Kingsnake
(63061, 36027, 5000, 778, 0, 5),   -- Narzak: Golden Dragonhawk Hatchling
(63061, 123212, 5000, 778, 0, 5),  -- Narzak: Shore Crawler
(63061, 127816, 5000, 778, 0, 5),  -- Narzak: Jade Crane Chick
(63067, 10709, 5000, 778, 0, 5),   -- Naleen: Brown Prairie Dog
(63073, 10688, 5000, 778, 0, 5),   -- Ansel Fincap: Undercity Cockroach
(63073, 10714, 5000, 778, 0, 5),   -- Ansel Fincap: Black Kingsnake
(63073, 36027, 5000, 778, 0, 5),   -- Ansel Fincap: Golden Dragonhawk Hatchling
(63080, 36027, 5000, 778, 0, 5),   -- Jarson Everlong: Golden Dragonhawk Hatchling
(63086, 10688, 5000, 778, 0, 5),   -- Matty: Undercity Cockroach
(63086, 10709, 5000, 778, 0, 5),   -- Matty: Brown Prairie Dog
(63086, 10714, 5000, 778, 0, 5),   -- Matty: Black Kingsnake
(63086, 36027, 5000, 778, 0, 5),   -- Matty: Golden Dragonhawk Hatchling
(63086, 123212, 5000, 778, 0, 5),  -- Matty: Shore Crawler
(63086, 127816, 5000, 778, 0, 5),  -- Matty: Jade Crane Chick
(63626, 10688, 5000, 778, 0, 5),   -- Varzok: Undercity Cockroach
(63626, 10709, 5000, 778, 0, 5),   -- Varzok: Brown Prairie Dog
(63626, 10714, 5000, 778, 0, 5),   -- Varzok: Black Kingsnake
(63626, 36027, 5000, 778, 0, 5),   -- Varzok: Golden Dragonhawk Hatchling
(63626, 123212, 5000, 778, 0, 5),  -- Varzok: Shore Crawler
(63626, 127816, 5000, 778, 0, 5)   -- Varzok: Jade Crane Chick
ON DUPLICATE KEY UPDATE
  `spellcost` = VALUES(`spellcost`),
  `reqskill` = VALUES(`reqskill`),
  `reqskillvalue` = VALUES(`reqskillvalue`),
  `reqlevel` = VALUES(`reqlevel`);
