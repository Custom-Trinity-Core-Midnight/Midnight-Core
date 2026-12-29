-- Кампания 283 «Экологическая сукцессия» — спавнлист объектов (world.gameobject)
-- Строк: 2. Источник: лист «Координаты_объектов»
-- rotation0..3 / state / animprogress — значения по умолчанию (в источнике не заполнены)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `gameobject` WHERE `guid` IN (395740,5000059);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`ScriptName`,`StringId`) VALUES
(395740,235370,974,5861,5870,-4253.21,6311.09,13.117,1.906,120,'','0'),
(5000059,233010,1182,6912,6912,1737.89,2765.78,35.057,0.82,86400,'','0');
