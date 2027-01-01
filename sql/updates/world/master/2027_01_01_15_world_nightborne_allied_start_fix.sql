-- Nightborne allied race intro chain (race 27): 49933 "For the Horde" -> 50303 "Stranger in a Strange Land".
-- Zworld was missing quest_template_addon rows, quest giver/turn-in links and the 131328 turn-in spawn.
SET NAMES utf8mb4;

INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`, `ScriptName`)
VALUES
(49933, 0, 50303, 'quest_nightborne_chain'),
(50303, 49933, 0, 'quest_nightborne_chain')
ON DUPLICATE KEY UPDATE
    `PrevQuestID` = VALUES(`PrevQuestID`),
    `NextQuestID` = VALUES(`NextQuestID`),
    `ScriptName` = VALUES(`ScriptName`);

-- 97140 is the custom Thalyssra spawn at the Nightborne start point; 131326 is the retail starter.
INSERT IGNORE INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(97140, 49933, 0),
(131326, 49933, 0),
(133407, 50303, 0);

INSERT IGNORE INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(133407, 49933, 0),
(131328, 50303, 0);

-- Melitier Vahlouran (Nightborne Emissary) must be a quest giver for 50303 turn-in.
UPDATE `creature_template` SET `npcflag` = `npcflag` | 2 WHERE `entry` = 131328;

-- Spawn Melitier Vahlouran in Orgrimmar Embassy: default phase and allied-race intro phase 8658.
SET @g := (SELECT COALESCE(MAX(`guid`), 0) + 1 FROM `creature`);
INSERT INTO `creature`
(`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,
 `modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`MovementType`,
 `npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT @g, 131328, 1, 1637, 5332, '0', 0, 0, 0, -1, 0, 0, 1567.5, -4190.5, 53.68, 3.14159, 120, 0, 0,
       NULL, NULL, NULL, NULL, '', NULL, 69497
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id` = 131328 AND `map` = 1 AND `PhaseId` = 0);

SET @g := (SELECT COALESCE(MAX(`guid`), 0) + 1 FROM `creature`);
INSERT INTO `creature`
(`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,
 `modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`MovementType`,
 `npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT @g, 131328, 1, 1637, 5170, '0', 0, 8658, 0, -1, 0, 0, 1561.5, -4190.8, 53.7627, 3.14159, 120, 0, 0,
       NULL, NULL, NULL, NULL, '', NULL, 58867
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id` = 131328 AND `map` = 1 AND `PhaseId` = 8658);
