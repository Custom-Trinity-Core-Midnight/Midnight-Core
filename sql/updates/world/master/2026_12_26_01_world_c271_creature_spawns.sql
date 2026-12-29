-- Кампания 271 «Острие клинка» — спавнлист существ (world.creature)
-- Строк: 2. Источник: лист «Координаты» (world.creature, все участники кампании)
-- position_z = «Z итог» (проверка по рельефу .map; TerrainZ/ΔZ/Статус/Код — в xlsx)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `creature` WHERE `guid` IN (10006795,10006617);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`PhaseId`,`PhaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`ScriptName`,`StringId`) VALUES
(10006795,231820,2738,15336,15792,'0',25631,0,1329.87,-1041.6,-97.038,2.25,120,0,'','0'),
(10006617,233603,2552,14771,15044,'0',24888,0,2923.19,-2418.09,266.328,4.768,120,0,'','0');
