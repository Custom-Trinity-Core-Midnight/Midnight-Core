-- Exile's Reach — недостающие спавны: 4 из lw_tdb.creature + 4 POI-точки quest 55991
-- и фазы 40690 / 19844, в которых стоят спавны 156961 и 163963.
-- Источники: lw_tdb.creature (guid 468292, 3000091297, 3000091322, 3000188515),
--            lw_tdb.phase_name / phase_area / conditions (SourceTypeOrReferenceId=26),
--            Zworld.quest_poi quest 55991 (точки 140022, 140146, 154155, 168255).

-- 1) Фазы 40690 (Jaina 156961) и 19844 (Brunston Hammersmith 163963)
INSERT INTO `phase_name` (`ID`,`Name`) VALUES
(40690,'AllianceLager#6'),
(19844,'Quest -An End to Beginnings')
    ON DUPLICATE KEY UPDATE `Name`=VALUES(`Name`);
INSERT INTO `phase_area` (`AreaId`,`PhaseId`,`Comment`) VALUES
(10424,40690,'AllianceLager#6'),
(10530,19844,'Quest -An End to Beginnings')
    ON DUPLICATE KEY UPDATE `Comment`=VALUES(`Comment`);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=26 AND `SourceGroup` IN (40690,19844);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(26,19844,10530,0,0,47,0,55991,8,0,0,0,0,'','Quest -An End to Beginnings'),
(26,40690,10424,0,0,47,0,55981,66,0,0,0,0,'','Allow Phase 14027 if Quest 59774 IS complete/rewarded'),
(26,40690,10424,0,0,47,0,999999,66,0,1,0,0,'','Allow Phase 14027 if Quest 59774 IS NOT complete/rewarded');

-- 2) 4 спавна из lw_tdb.creature (в Zworld их не было; guid свободны)
DELETE FROM `creature` WHERE `guid` IN (468292,3000091297,3000091322,3000188515);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(468292,156961,2175,10424,10530,'0',0,40690,0,-1,0,1,699.477,-1872.71,186.882,0.76879,120,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,36839),
(3000091297,163963,2175,0,0,'0',0,19844,0,-1,0,1,702.246,-1856,186.508,4.77123,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(3000091322,154169,0,0,0,'0',0,0,0,-1,0,1,-9055.61,423.849,93.2963,2.99847,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(3000188515,161350,2236,0,0,'150',0,0,0,-1,0,1,808.681,-1824.59,248.621,1.59894,300,0,0,NULL,0,NULL,32768,NULL,NULL,'',NULL,61609);

-- 3) POI-точки quest 55991 как спавны (другой позиции по этим entry нет: в S1 и lw_tdb их нет)
DELETE FROM `creature` WHERE `guid` IN (468293,468294,468295,468296);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(468293,140022,0,0,0,'0',0,0,0,-1,0,0,-9053,443,93,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(468294,140146,0,0,0,'0',0,0,0,-1,0,0,-9053,443,93,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(468295,154155,2175,0,0,'0',0,0,0,-1,0,0,697,-1884,187,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(468296,168255,2175,0,0,'0',0,0,0,-1,0,0,697,-1884,187,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0);
