-- Кампания 286 «Оплот воинов» — спавнлист существ (world.creature)
-- Строк: 3. Источник: лист «Координаты» (world.creature, все участники кампании)
-- position_z = «Z итог» (проверка по рельефу .map; TerrainZ/ΔZ/Статус/Код — в xlsx)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `creature` WHERE `guid` IN (454894,454900,454896);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`PhaseId`,`PhaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`ScriptName`,`StringId`) VALUES
(454894,93823,1479,7813,7813,'0',5090,0,1059.61,7224.6,100.378,0.035,120,0,'','0'),
(454900,96469,1479,7813,7813,'0',5107,0,796.19,7228.98,106.75,0.017,120,0,'','0'),
(454896,96679,1479,7813,7813,'0',5997,0,1083,7229.33,98.201,3.558,120,0,'','0');
