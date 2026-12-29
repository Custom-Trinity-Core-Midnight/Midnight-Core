-- Sporefall: trash packs, SmartAI and Sporomir quest giver/ender for quest 96746

-- Cleanup existing entries
DELETE FROM `creature` WHERE `guid` BETWEEN 11001001 AND 11001010;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (238792, 238795, 238839, 238984, 238993, 238999, 262257) AND `source_type` = 0;

-- Enable SmartAI for trash NPCs
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (238792, 238795, 238839, 238984, 238993, 238999, 262257);

-- Trash SmartAI abilities
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(238792, 0, 0, 0, '', 0, 0, 100, 0, 4000, 9000, 8000, 14000, 0, '', 11, 1221948, 0, 0, 0, 0, 0, 0, '', 2, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Spore Strider - Poisonous Jab'),
(238795, 0, 0, 0, '', 0, 0, 100, 0, 4000, 9000, 8000, 14000, 0, '', 11, 1222352, 0, 0, 0, 0, 0, 0, '', 2, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Fungal Warrior - Rotten Smash'),
(238839, 0, 0, 0, '', 0, 0, 100, 0, 3000, 7000, 9000, 13000, 0, '', 11, 1222718, 0, 0, 0, 0, 0, 0, '', 2, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Mucky Sporeleader - Fungal Thrashing'),
(238839, 0, 1, 0, '', 0, 0, 100, 0, 7000, 12000, 15000, 20000, 0, '', 11, 1222264, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Mucky Sporeleader - Sporadic Growth'),
(238999, 0, 0, 0, '', 0, 0, 100, 0, 4000, 8000, 10000, 16000, 0, '', 11, 1222311, 0, 0, 0, 0, 0, 0, '', 2, 0, 0, 0, 0, '', 0, 0, 0, 0, 'High Mycomancer - Fungal Ritual'),
(262257, 0, 0, 0, '', 0, 0, 100, 0, 4000, 8000, 10000, 16000, 0, '', 11, 1222734, 0, 0, 0, 0, 0, 0, '', 2, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Shroom Mage - Sporesong'),
(238984, 0, 0, 0, '', 0, 0, 100, 0, 6000, 10000, 10000, 16000, 0, '', 11, 1221948, 0, 0, 0, 0, 0, 0, '', 2, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Sporbit - Poisonous Jab'),
(238993, 0, 0, 0, '', 0, 0, 100, 0, 6000, 10000, 10000, 16000, 0, '', 11, 1221948, 0, 0, 0, 0, 0, 0, '', 2, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Sporbit - Poisonous Jab');

-- Trash spawns and Sporomir spawn on map 1592 (Sporefall)
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(11001001, 238795, 1592, 16297, 16297, '14,15,17,233', 0, 0, 4033.48, -8685.08, 38.72, 6.2832, 604800, 0, 0, 100, 0, 0, 0, 0, 0, '', NULL, 69497),
(11001002, 238795, 1592, 16297, 16297, '14,15,17,233', 0, 0, 4023.48, -8685.08, 38.26, 6.2832, 604800, 0, 0, 100, 0, 0, 0, 0, 0, '', NULL, 69497),
(11001003, 238839, 1592, 16297, 16297, '14,15,17,233', 0, 0, 4033.48, -8685.08, 38.72, 6.2832, 604800, 0, 0, 100, 0, 0, 0, 0, 0, '', NULL, 69497),
(11001004, 238999, 1592, 16297, 16297, '14,15,17,233', 0, 0, 4073.48, -8685.08, 39.39, 0.0, 604800, 0, 0, 100, 0, 0, 0, 0, 0, '', NULL, 69497),
(11001005, 238984, 1592, 16297, 16297, '14,15,17,233', 0, 0, 4083.48, -8685.08, 39.76, 0.0, 604800, 0, 0, 100, 0, 0, 0, 0, 0, '', NULL, 69497),
(11001006, 238984, 1592, 16297, 16297, '14,15,17,233', 0, 0, 4073.48, -8685.08, 39.39, 0.0, 604800, 0, 0, 100, 0, 0, 0, 0, 0, '', NULL, 69497),
(11001007, 238792, 1592, 16297, 16297, '14,15,17,233', 0, 0, 4053.48, -8665.08, 41.56, 3.1416, 604800, 0, 0, 100, 0, 0, 0, 0, 0, '', NULL, 69497),
(11001008, 238792, 1592, 16297, 16297, '14,15,17,233', 0, 0, 4053.48, -8665.08, 41.56, 3.1416, 604800, 0, 0, 100, 0, 0, 0, 0, 0, '', NULL, 69497),
(11001009, 262257, 1592, 16297, 16297, '14,15,17,233', 0, 0, 4053.48, -8665.08, 41.56, 3.1416, 604800, 0, 0, 100, 0, 0, 0, 0, 0, '', NULL, 69497),
(11001010, 266165, 1592, 16297, 16297, '14,15,17,233', 0, 0, 4053.48, -8705.08, 42.67, 0.0, 604800, 0, 0, 100, 0, 0, 0, 0, 0, '', NULL, 69497);

-- Sporomir: quest giver/ender for quest 96746
UPDATE `creature_template` SET `npcflag` = 2 WHERE `entry` = 266165;
DELETE FROM `creature_queststarter` WHERE `quest` = 96746;
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES (266165, 96746, 69497);
DELETE FROM `creature_questender` WHERE `quest` = 96746;
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES (266165, 96746, 69497);
