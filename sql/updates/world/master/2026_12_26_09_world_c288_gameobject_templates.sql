-- Кампания 288 «Помраченные» — шаблоны объектов (world DB): gameobject_template, gameobject_template_locale, gameobject_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- gameobject_template: 6 строк
DELETE FROM `gameobject_template` WHERE `entry` IN (245328,246713,247694,250383,251032,265435);
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(245328,2,34726,'Enchanted Scroll','','','',1.5,0,19674,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,335,45,'','',NULL,63834),
(246713,2,34597,'Place Telemancy Beacon','','','',1,0,17926,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,335,45,'','',NULL,64877),
(247694,2,35102,'Kel''danath''s Knapsack','','','',1,0,19931,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,335,45,'','',NULL,64877),
(250383,2,34067,'Moonshade Relic','','','',1,0,20205,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,335,45,'','',NULL,63834),
(251032,2,34579,'Armoire','questinteract','','',1,43,20245,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,335,45,'','',NULL,64877),
(265435,2,32754,'Ancient Seed Holder','','','',1,0,9665,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,66384);

-- gameobject_template_locale: 3 строк
DELETE FROM `gameobject_template_locale` WHERE `entry` IN (245328,251032,265435);
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `unk1`, `VerifiedBuild`) VALUES
(245328,'deDE','Verzauberte Schriftrolle','','',63305),
(251032,'deDE','Schrank','','',63305),
(265435,'deDE','Uralter Saatbehälter','','',66384);

-- gameobject_template_addon: 2 строк
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (246713,265435);
INSERT INTO `gameobject_template_addon` (`entry`, `faction`, `flags`, `mingold`, `maxgold`, `artkit0`, `artkit1`, `artkit2`, `artkit3`, `artkit4`, `WorldEffectID`, `AIAnimKitID`) VALUES
(246713,0,4,0,0,0,0,0,0,0,0,0),
(265435,0,36,0,0,0,0,0,0,0,0,0);
