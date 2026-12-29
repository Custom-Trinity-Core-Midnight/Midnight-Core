-- Кампания 300 «Оплот друидов» — спавнлист объектов (world.gameobject)
-- Строк: 2. Источник: лист «Координаты_объектов»
-- rotation0..3 / state / animprogress — значения по умолчанию (в источнике не заполнены)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `gameobject` WHERE `guid` IN (16623,216291);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`ScriptName`,`StringId`) VALUES
(16623,147282,530,0,0,-717.02,2595.93,91.009,2.094,181,'','0'),
(216291,147282,0,0,0,-10944.5,-3461.83,66.762,3.365,120,'','0');
