-- Кампания 280 «Штормхейм» — спавнлист существ (world.creature)
-- Строк: 1. Источник: лист «Координаты» (world.creature, все участники кампании)
-- position_z = «Z итог» (проверка по рельефу .map; TerrainZ/ΔZ/Статус/Код — в xlsx)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `creature` WHERE `guid` IN (650259);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`PhaseId`,`PhaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`ScriptName`,`StringId`) VALUES
(650259,95676,1477,7672,8374,'1,2,8,23',0,0,2345.16,528.76,770.299,6.267,7200,0,'','0');
