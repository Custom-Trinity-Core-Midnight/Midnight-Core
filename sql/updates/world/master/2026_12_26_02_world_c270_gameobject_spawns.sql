-- Кампания 270 «Midnight» — спавнлист объектов (world.gameobject)
-- Строк: 1. Источник: лист «Координаты_объектов»
-- rotation0..3 / state / animprogress — значения по умолчанию (в источнике не заполнены)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `gameobject` WHERE `guid` IN (4000000023275);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`ScriptName`,`StringId`) VALUES
(4000000023275,900001,530,3430,0,45.34,47.28,4,0,300,'','0');
