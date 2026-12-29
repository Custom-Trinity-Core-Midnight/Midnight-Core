-- Кампания 276 «Остров Сирен» — спавнлист существ (world.creature)
-- Строк: 2. Источник: лист «Координаты» (world.creature, все участники кампании)
-- position_z = «Z итог» (проверка по рельефу .map; TerrainZ/ΔZ/Статус/Код — в xlsx)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `creature` WHERE `guid` IN (10005737,10005732);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`PhaseId`,`PhaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`ScriptName`,`StringId`) VALUES
(10005737,230235,2552,14771,14771,'0',25056,0,3212.51,-3072.26,343.931,0.037,120,0,'','0'),
(10005732,232132,2552,14771,15044,'0',0,0,2933.68,-2412.34,266.636,2.361,120,0,'','0');
