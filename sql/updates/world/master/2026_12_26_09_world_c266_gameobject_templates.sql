-- Кампания 266 «Экскурс в историю Ксал''атат» — шаблоны объектов (world DB): gameobject_template, gameobject_template_locale, gameobject_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- gameobject_template: 2 строк
DELETE FROM `gameobject_template` WHERE `entry` IN (164763,164911);
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(164763,7,39,'Wooden Chair','','','',1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,51313),
(164911,10,4631,'Thunderbrew Lager Keg','','','',1,99,0,0,3000,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,201,0,'SmartGameObjectAI','',NULL,63305);

-- gameobject_template_locale: 17 строк
DELETE FROM `gameobject_template_locale` WHERE `entry` IN (164763,164911,311885);
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `unk1`, `VerifiedBuild`) VALUES
(164763,'deDE','Holzstuhl','',NULL,18019),
(164763,'esES','Silla de madera','',NULL,18019),
(164763,'esMX','Silla de madera','',NULL,18019),
(164763,'frFR','Chaise en bois','',NULL,18019),
(164763,'koKR','나무 의자','',NULL,18019),
(164763,'ruRU','Деревянный стул','',NULL,18019),
(164763,'zhCN','木椅','',NULL,18019),
(164763,'zhTW','木椅','',NULL,18019),
(164911,'deDE','Fässchen mit Donnerbräu Lagerbier','',NULL,18019),
(164911,'esES','Barril de cerveza Cebatruenos','',NULL,18019),
(164911,'esMX','Barril de cerveza Cebatruenos','',NULL,18019),
(164911,'frFR','Tonneau de Tonnebière','',NULL,18019),
(164911,'koKR','썬더브루 맥주통','',NULL,18019),
(164911,'ruRU','Бочонок громоварского светлого','',NULL,18019),
(164911,'zhCN','雷霆啤酒','',NULL,18019),
(164911,'zhTW','雷霆啤酒桶','',NULL,18019),
(311885,'deDE','Xal''atath, Klinge des Schwarzen Imperiums','','',62876);

-- gameobject_template_addon: 2 строк
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (164763,164911);
INSERT INTO `gameobject_template_addon` (`entry`, `faction`, `flags`, `mingold`, `maxgold`, `artkit0`, `artkit1`, `artkit2`, `artkit3`, `artkit4`, `WorldEffectID`, `AIAnimKitID`) VALUES
(164763,0,0,0,0,0,0,0,0,0,0,0),
(164911,0,0,0,0,0,0,0,0,0,0,0);
