-- Кампания 301 «Оплот охотников на демонов» — шаблоны объектов (world DB): gameobject_template, gameobject_template_locale, gameobject_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- gameobject_template: 4 строк
DELETE FROM `gameobject_template` WHERE `entry` IN (140378,251218,251220,251221);
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(140378,7,987,'Bench','','','',1.35,2,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,63305),
(251218,2,28714,'Rollo''s Runestone','','','',0.5,0,20274,2,0,0,0,0,0,1,0,40877,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,339,10,'','',NULL,64877),
(251220,2,28714,'Ragnar''s Runestone','','','',0.5,0,20275,2,0,0,0,0,0,1,0,40877,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,339,10,'','',NULL,64877),
(251221,2,28714,'Floki''s Runestone','','','',0.5,0,20276,2,0,0,0,0,0,1,0,40877,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,339,10,'','',NULL,64877);

-- gameobject_template_locale: 8 строк
DELETE FROM `gameobject_template_locale` WHERE `entry` IN (140378);
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `unk1`, `VerifiedBuild`) VALUES
(140378,'deDE','Bank','',NULL,18019),
(140378,'esES','Banco','',NULL,18019),
(140378,'esMX','Banco','',NULL,18019),
(140378,'frFR','Banc','',NULL,18019),
(140378,'koKR','긴 의자','',NULL,18019),
(140378,'ruRU','Скамья','',NULL,18019),
(140378,'zhCN','长椅','',NULL,18019),
(140378,'zhTW','長椅','',NULL,18019);

-- gameobject_template_addon: 4 строк
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (140378,251218,251220,251221);
INSERT INTO `gameobject_template_addon` (`entry`, `faction`, `flags`, `mingold`, `maxgold`, `artkit0`, `artkit1`, `artkit2`, `artkit3`, `artkit4`, `WorldEffectID`, `AIAnimKitID`) VALUES
(140378,0,0,0,0,0,0,0,0,0,0,0),
(251218,0,4,0,0,0,0,0,0,0,0,0),
(251220,0,4,0,0,0,0,0,0,0,0,0),
(251221,0,4,0,0,0,0,0,0,0,0,0);
