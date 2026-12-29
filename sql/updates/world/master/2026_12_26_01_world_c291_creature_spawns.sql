-- Кампания 291 «Тени Аргуса» — спавнлист существ (world.creature)
-- Строк: 3. Источник: лист «Координаты» (world.creature, все участники кампании)
-- position_z = «Z итог» (проверка по рельефу .map; TerrainZ/ΔZ/Статус/Код — в xlsx)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `creature` WHERE `guid` IN (650074,650098,650129);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`PhaseId`,`PhaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`ScriptName`,`StringId`) VALUES
(650074,123395,1860,9359,9359,'0',10260,0,401.23,1450.11,772.738,5.917,7200,0,'','0'),
(650098,126389,1860,9359,9359,'0',0,0,410.57,1423.11,741.836,0.693,7200,0,'','0'),
(650129,126390,1860,9359,9359,'0',0,0,496.01,1475.4,742.674,4.389,7200,0,'','0');
