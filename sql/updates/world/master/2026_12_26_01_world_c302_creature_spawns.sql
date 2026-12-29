-- Кампания 302 «Оплот рыцарей смерти» — спавнлист существ (world.creature)
-- Строк: 3. Источник: лист «Координаты» (world.creature, все участники кампании)
-- position_z = «Z итог» (проверка по рельефу .map; TerrainZ/ΔZ/Статус/Код — в xlsx)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `creature` WHERE `guid` IN (102610,130967,370700);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`PhaseId`,`PhaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`ScriptName`,`StringId`) VALUES
(102610,26443,571,0,0,'0',0,0,3549.37,379.35,52.34,1.92,300,0,'','0'),
(130967,27938,571,0,0,'0',0,0,3523.38,244.64,47.4,1.012,300,0,'','0'),
(370700,27938,967,0,0,'3,4,5,6,7',0,0,-1805.28,-2421.17,47.371,0.977,300,0,'','0');
