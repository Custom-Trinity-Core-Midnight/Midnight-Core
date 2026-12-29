-- Кампания 275 «Азсуна» — спавнлист объектов (world.gameobject)
-- Строк: 2. Источник: лист «Координаты_объектов»
-- rotation0..3 / state / animprogress — значения по умолчанию (в источнике не заполнены)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `gameobject` WHERE `guid` IN (400487,400522);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`ScriptName`,`StringId`) VALUES
(400487,239328,1220,7334,7345,-694.99,5502.92,-10.45,1.121,120,'','0'),
(400522,239120,1220,7334,7348,-482.06,6677,-2.054,3.469,120,'','0');
