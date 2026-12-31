-- Temple of Sethraliss: gate between the Bazaar of Watchful Eyes and Avatar of Sethraliss.
-- Door opens only after both Eyes of Sethraliss have been energized (instance script).

DELETE FROM `gameobject` WHERE `guid`=990000000101160454;
INSERT INTO `gameobject`
(`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`,
 `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`,
 `spawntimesecs`, `animprogress`, `state`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(990000000101160454, 292399, 1877, 0, 0, '1', 0, 0, 0, -1,
 4000.10, 3571.60, 3.20, 2.4840, 0, 0, 0.94630, 0.32330,
 7200, 255, 0, '', NULL, 0);

DELETE FROM `world_state` WHERE `ID`=18770;
INSERT INTO `world_state` (`ID`, `DefaultValue`, `MapIDs`, `AreaIDs`, `ScriptName`, `Comment`) VALUES
(18770, 0, '1877', NULL, '', 'Temple of Sethraliss - Bazaar of Watchful Eyes - Eyes energized');
