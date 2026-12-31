-- CustomTransmogrification auxiliary tables (characters database)
CREATE TABLE IF NOT EXISTS `custom_transmogrification` (
  `GUID` int(10) unsigned NOT NULL,
  `FakeEntry` int(10) unsigned NOT NULL,
  `Owner` int(10) unsigned NOT NULL,
  PRIMARY KEY (`GUID`),
  KEY `idx_owner` (`Owner`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

CREATE TABLE IF NOT EXISTS `custom_transmogrification_sets` (
  `Owner` int(10) unsigned NOT NULL,
  `PresetID` tinyint(3) unsigned NOT NULL,
  `SetName` varchar(255) NOT NULL,
  `SetData` text NOT NULL,
  PRIMARY KEY (`Owner`, `PresetID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
