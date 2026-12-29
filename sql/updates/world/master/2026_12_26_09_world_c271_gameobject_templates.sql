-- Кампания 271 «Острие клинка» — шаблоны объектов (world DB): gameobject_template, gameobject_template_locale, gameobject_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- gameobject_template: 2 строк
DELETE FROM `gameobject_template` WHERE `entry` IN (229060,235366);
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(229060,8,7544,'Hissing Geyser','','','',1.5,1831,15,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,19342),
(235366,3,20362,'An Old Key','','Collecting','',1,57,0,1,0,0,0,0,0,0,0,0,0,0,1,19676,0,0,0,681,0,16,0,0,0,0,0,81040,0,0,0,55517,0,0,0,0,0,0,'','',NULL,27602);

-- gameobject_template_addon: 2 строк
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (229060,235366);
INSERT INTO `gameobject_template_addon` (`entry`, `faction`, `flags`, `mingold`, `maxgold`, `artkit0`, `artkit1`, `artkit2`, `artkit3`, `artkit4`, `WorldEffectID`, `AIAnimKitID`) VALUES
(229060,0,0,0,0,0,0,0,0,0,0,0),
(235366,0,0,0,0,0,0,0,0,0,0,0);
