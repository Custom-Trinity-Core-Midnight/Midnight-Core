-- Кампания 235 «Видения Азерот» — спавнлист существ (world.creature)
-- Строк: 1. Источник: лист «Координаты» (world.creature, все участники кампании)
-- position_z = «Z итог» (проверка по рельефу .map; TerrainZ/ΔZ/Статус/Код — в xlsx)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `creature` WHERE `guid` IN (10001964);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`PhaseId`,`PhaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`ScriptName`,`StringId`) VALUES
(10001964,227038,2552,14771,14771,'0',0,0,2686.87,-2546.71,221.868,5.574,120,0,'','0');
