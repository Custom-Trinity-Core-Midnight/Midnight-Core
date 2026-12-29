-- Кампания 297 «Оплот магов» — шаблоны объектов (world DB): gameobject_template, gameobject_template_locale, gameobject_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- gameobject_template: 3 строк
DELETE FROM `gameobject_template` WHERE `entry` IN (142211,142212,248398);
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(142211,1,2007,'Gnome Face 01','','','',1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,63305),
(142212,1,2007,'Gnome Face 06','','','',1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,63305),
(248398,2,7095,'Ethereal Communication Device','','','',1,0,20000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,27843);

-- gameobject_template_locale: 16 строк
DELETE FROM `gameobject_template_locale` WHERE `entry` IN (142211,142212);
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `unk1`, `VerifiedBuild`) VALUES
(142211,'deDE','Gnomengesicht 01','',NULL,18019),
(142211,'esES','Cara de gnomo 01','',NULL,18019),
(142211,'esMX','Cara de gnomo 01','',NULL,18019),
(142211,'frFR','Visage gnome 01','',NULL,18019),
(142211,'koKR','노움 얼굴','',NULL,18019),
(142211,'ruRU','Лицо гнома 1','',NULL,18019),
(142211,'zhCN','Gnome Face 01','',NULL,18019),
(142211,'zhTW','地精面容01','',NULL,18019),
(142212,'deDE','Gnomengesicht 06','',NULL,18019),
(142212,'esES','Cara de gnomo 06','',NULL,18019),
(142212,'esMX','Cara de gnomo 06','',NULL,18019),
(142212,'frFR','Visage gnome 06','',NULL,18019),
(142212,'koKR','노움 얼굴','',NULL,18019),
(142212,'ruRU','Лицо гнома 6','',NULL,18019),
(142212,'zhCN','Gnome Face 06','',NULL,18019),
(142212,'zhTW','地精面容06','',NULL,18019);

-- gameobject_template_addon: 2 строк
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (142211,142212);
INSERT INTO `gameobject_template_addon` (`entry`, `faction`, `flags`, `mingold`, `maxgold`, `artkit0`, `artkit1`, `artkit2`, `artkit3`, `artkit4`, `WorldEffectID`, `AIAnimKitID`) VALUES
(142211,114,0,0,0,0,0,0,0,0,0,0),
(142212,114,0,0,0,0,0,0,0,0,0,0);
