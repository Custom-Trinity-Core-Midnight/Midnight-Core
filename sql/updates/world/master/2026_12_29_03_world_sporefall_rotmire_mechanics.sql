-- Sporefall (map 1592) — Rotmire (JournalEncounter 2711 / DungeonEncounter 3159)
-- Спавны, привязка скриптов/инстанса, content tuning, способности и зона воскрешения
SET NAMES utf8mb4;

-- InstanceScript
DELETE FROM `instance_template` WHERE `map` = 1592;
INSERT INTO `instance_template` (`map`, `parent`, `script`) VALUES (1592, 0, 'instance_sporefall');

-- Скрипты существ
UPDATE `creature_template` SET `ScriptName` = 'boss_rotmire' WHERE `entry` = 254176;
UPDATE `creature_template` SET `ScriptName` = 'npc_sporefall_shroomling' WHERE `entry` = 238696;
UPDATE `creature_template` SET `ScriptName` = 'npc_sporefall_sporecap' WHERE `entry` = 238699;
UPDATE `creature_template` SET `ScriptName` = 'npc_sporefall_fungling' WHERE `entry` = 239020;
UPDATE `creature_template` SET `ScriptName` = 'npc_sporefall_bursting_shroom' WHERE `entry` = 238853;
UPDATE `creature_template` SET `ScriptName` = 'npc_sporefall_doom_shroom' WHERE `entry` = 239057;

-- Content tuning (обычный режим: ContentTuningID 6116)
UPDATE `creature_template_difficulty` SET `ContentTuningID` = 6116
WHERE `Entry` IN (254176, 238696, 238699, 239020, 238853, 239057, 239095) AND `DifficultyID` = 0;

-- Способности существ
DELETE FROM `creature_template_spell` WHERE `CreatureID` IN (254176, 238699, 238853, 239057);
INSERT INTO `creature_template_spell` (`CreatureID`, `Index`, `Spell`, `VerifiedBuild`) VALUES
(254176, 0, 1221781, 69497),
(254176, 1, 1221622, 69497),
(254176, 2, 1221637, 69497),
(254176, 3, 1222088, 69497),
(254176, 4, 1221787, 69497),
(254176, 5, 1222684, 69497),
(238699, 0, 1221714, 69497),
(238699, 1, 1221717, 69497),
(238853, 0, 1221965, 69497),
(239057, 0, 1222495, 69497);

-- Спавн босса в Споропаде (Wowhead 72.4/74.4 → X 4053.475, Y -8685.083; Z 41.36 по тайлу 1592_24_48.map)
DELETE FROM `creature` WHERE `guid` = 11001000;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(11001000, 254176, 1592, 16297, 16297, '14,15,17,233', 0, 0, 0, -1, 0, 0, 4053.475, -8685.083, 41.36, 0.0, 604800, 0, 0, NULL, 0, NULL, NULL, NULL, NULL, '', NULL, 69497);

-- Зона воскрешения для карты Sporefall
DELETE FROM `graveyard_zone` WHERE `ID` = 100212;
DELETE FROM `world_safe_locs` WHERE `ID` = 100212;
INSERT INTO `world_safe_locs` (`ID`, `MapID`, `LocX`, `LocY`, `LocZ`, `Facing`, `TransportSpawnId`, `Comment`) VALUES
(100212, 1592, 4053.475, -8685.083, 41.36, 0.0, NULL, 'Sporefall');
INSERT INTO `graveyard_zone` (`ID`, `GhostZone`, `Comment`) VALUES
(100212, 16297, 'Sporefall');
