-- Кампания 292 «Оплот паладинов» — шаблоны объектов (world DB): gameobject_template, gameobject_template_locale, gameobject_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- gameobject_template: 2 строк
DELETE FROM `gameobject_template` WHERE `entry` IN (147768,252232);
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(147768,8,201,'Crude Brazier','','','',1,4,10,2061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,63305),
(252232,2,25947,'Aponi''s Libram','','','',1,0,20389,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,339,10,'','',NULL,66384);

-- gameobject_template_locale: 9 строк
DELETE FROM `gameobject_template_locale` WHERE `entry` IN (147768,252232);
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `unk1`, `VerifiedBuild`) VALUES
(147768,'deDE','Kunstlose Kohlenpfanne','',NULL,63305),
(147768,'esES','Blandón de alquitrán','',NULL,18019),
(147768,'esMX','Blandón de alquitrán','',NULL,18019),
(147768,'frFR','Brasero rudimentaire','',NULL,18019),
(147768,'koKR','조잡한 화로','',NULL,18019),
(147768,'ruRU','Грубая жаровня','',NULL,18019),
(147768,'zhCN','简易火盆','',NULL,18019),
(147768,'zhTW','簡易火盆','',NULL,18019),
(252232,'deDE','Aponis Buchband','','',66384);

-- gameobject_template_addon: 2 строк
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (147768,252232);
INSERT INTO `gameobject_template_addon` (`entry`, `faction`, `flags`, `mingold`, `maxgold`, `artkit0`, `artkit1`, `artkit2`, `artkit3`, `artkit4`, `WorldEffectID`, `AIAnimKitID`) VALUES
(147768,0,0,0,0,0,0,0,0,0,0,0),
(252232,0,4,0,0,0,0,0,0,0,0,0);
