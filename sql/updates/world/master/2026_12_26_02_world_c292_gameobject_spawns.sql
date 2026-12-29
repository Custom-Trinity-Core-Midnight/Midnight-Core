-- Кампания 292 «Оплот паладинов» — спавнлист объектов (world.gameobject)
-- Строк: 4. Источник: лист «Координаты_объектов»
-- rotation0..3 / state / animprogress — значения по умолчанию (в источнике не заполнены)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `gameobject` WHERE `guid` IN (16700,207562,216249,216819);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`ScriptName`,`StringId`) VALUES
(16700,147768,530,0,0,449.85,2793.57,52.521,-0.239,181,'','0'),
(207562,147768,1,0,0,2462.81,-2462.26,109.472,1.358,120,'','0'),
(216249,147768,0,0,0,-11217.5,-3485.89,8.386,0.04,120,'','0'),
(216819,147768,1,0,0,1339.35,-3447.24,93.541,2.405,120,'','0');
