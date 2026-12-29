-- Кампания 293 «Оплот охотников» — спавнлист существ (world.creature)
-- Строк: 3. Источник: лист «Координаты» (world.creature, все участники кампании)
-- position_z = «Z итог» (проверка по рельефу .map; TerrainZ/ΔZ/Статус/Код — в xlsx)
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `creature` WHERE `guid` IN (6002670,6003595,6005170);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`PhaseId`,`PhaseGroup`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`ScriptName`,`StringId`) VALUES
(6002670,99192,1466,7673,8097,'1,2,8,23,24',0,0,2693.17,1288.7,128.452,2.121,7200,0,'','0'),
(6003595,102478,1220,7502,7581,'0',6084,0,-876.66,4379.09,739.224,0.681,120,0,'','0'),
(6005170,104381,1220,7502,7506,'0',6360,0,-861.12,4285.74,746.369,2.935,120,0,'','0');
