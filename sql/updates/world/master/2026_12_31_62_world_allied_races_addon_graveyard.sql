-- Allied races: missing quest_template_addon row for 90957 (Initiation Day)
-- and graveyard_zone bindings for allied race start maps.
SET NAMES utf8mb4;

INSERT INTO `quest_template_addon` (`ID`, `ScriptName`)
VALUES (90957, 'quest_haranir_chain')
ON DUPLICATE KEY UPDATE `ScriptName` = 'quest_haranir_chain';

-- Void Elf start: Telogrus Rift (map 1865, zone 9415)
INSERT IGNORE INTO `graveyard_zone` (`ID`, `GhostZone`, `Comment`) VALUES
(6428, 9415, 'Telogrus - Void Elf start GY'),
(6439, 9415, 'Telogrus Corpse - Void Elf start GY');

-- Lightforged start: Vindicaar (map 1860, zone 9359)
INSERT IGNORE INTO `graveyard_zone` (`ID`, `GhostZone`, `Comment`) VALUES
(6430, 9359, 'Vindicaar - Lightforged start GY');
