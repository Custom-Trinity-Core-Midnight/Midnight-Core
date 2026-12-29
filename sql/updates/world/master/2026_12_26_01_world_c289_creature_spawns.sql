-- Кампания 289 «Восстание» — спавнлист существ (world.creature)
-- Строк: 3. Источник: лист «Координаты» (world.creature, все участники кампании)
-- position_z = «Z итог» (проверка по рельефу .map; TerrainZ/ΔZ/Статус/Код — в xlsx)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `creature` WHERE `guid` IN (3530000000004009,3530000000004011,3530000000004012);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`PhaseId`,`PhaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`ScriptName`,`StringId`) VALUES
(3530000000004009,97140,1220,0,0,'0',0,0,274.14,3336.15,148.03,0.97,300,0,'','0'),
(3530000000004011,97140,1220,0,0,'0',0,0,279.06,3361.33,145.476,5.388,300,0,'','0'),
(3530000000004012,97140,1220,0,0,'0',0,0,284.33,3355.55,145.476,0.864,300,0,'','0');
