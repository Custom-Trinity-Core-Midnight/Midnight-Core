-- Кампания 215 «Battle for Azeroth» — спавнлист объектов (world.gameobject)
-- Строк: 4. Источник: лист «Координаты_объектов»
-- rotation0..3 / state / animprogress — значения по умолчанию (в источнике не заполнены)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `gameobject` WHERE `guid` IN (7000372,7000373,7000374,7000379);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`ScriptName`,`StringId`) VALUES
(7000372,278585,1643,8721,9032,-76.77,2100.52,46.763,4.663,120,'','0'),
(7000373,272179,1643,8721,9032,-86.07,2083.27,48.973,1.537,120,'','0'),
(7000374,278669,1643,8721,9032,-102.71,2111.63,47.384,5.694,120,'','0'),
(7000379,272422,1643,8721,9032,61.22,1828.43,48.018,5.595,120,'','0');
