-- Кампания 215 «Battle for Azeroth» — шаблоны объектов (world DB): gameobject_template, gameobject_template_locale, gameobject_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- gameobject_template: 5 строк
DELETE FROM `gameobject_template` WHERE `entry` IN (272179,272422,278585,278669,278675);
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(272179,2,46084,'Mayor''s Bulletin','','','',1.5,0,21641,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,187,20,'SmartGameObjectAI','',NULL,63660),
(272422,2,18306,'Gentle''s Spellbook','','','',1,0,21235,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,187,20,'','',NULL,63660),
(278585,2,44870,'Cursed Effigy','','','',1,0,21640,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,187,0,'','',NULL,59888),
(278669,2,8345,'Fallhaven Ledger','','','',1.5,0,21642,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,187,20,'','',NULL,63660),
(278675,2,46064,'Cursed Effigy','','','',1,0,21644,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,187,0,'','',NULL,60037);

-- gameobject_template_addon: 4 строк
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (272179,272422,278585,278669);
INSERT INTO `gameobject_template_addon` (`entry`, `faction`, `flags`, `mingold`, `maxgold`, `artkit0`, `artkit1`, `artkit2`, `artkit3`, `artkit4`, `WorldEffectID`, `AIAnimKitID`) VALUES
(272179,0,4,0,0,0,0,0,0,0,0,0),
(272422,0,4,0,0,0,0,0,0,0,0,0),
(278585,0,4,0,0,0,0,0,0,0,0,0),
(278669,0,4,0,0,0,0,0,0,0,0,0);
