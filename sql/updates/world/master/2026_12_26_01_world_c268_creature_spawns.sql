-- Кампания 268 «Экскурс в историю Эфириалы» — спавнлист существ (world.creature)
-- Строк: 4. Источник: лист «Координаты» (world.creature, все участники кампании)
-- position_z = «Z итог» (проверка по рельефу .map; TerrainZ/ΔZ/Статус/Код — в xlsx)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `creature` WHERE `guid` IN (1050304,1050144,10006614,10006963);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`PhaseId`,`PhaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`ScriptName`,`StringId`) VALUES
(1050304,156688,2222,10565,10565,'0',0,0,-1834.25,1157.14,5270.51,1.517,120,0,'','0'),
(1050144,178908,2222,10565,13499,'0',17339,0,-1789.65,1124.93,5271.64,5.499,120,0,'','0'),
(10006614,230246,2552,14771,15042,'0',0,0,2858.53,-2576.01,239.731,0.837,120,0,'','0'),
(10006963,230246,0,1519,5316,'0',24825,0,-8182.82,606.56,74.356,0.912,120,0,'','0');
