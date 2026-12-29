-- Кампания 283 «Экологическая сукцессия» — шаблоны объектов (world DB): gameobject_template, gameobject_template_locale, gameobject_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- gameobject_template: 8 строк
DELETE FROM `gameobject_template` WHERE `entry` IN (233010,235370,236416,237021,237572,237601,237604,237757);
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(233010,10,17923,'Auchindoun Window 2','','','',1,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,269,0,'','',NULL,61609),
(235370,5,31,'Medium Crate','','','',0.75,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,66192),
(236416,8,14510,'Cooking Fire','','','',0.87,4,10,215916,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,60568),
(237021,2,19882,'Wanted: Kliaa''s Stinger','','','',1,0,18832,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,27547),
(237572,8,14709,'Bonfire','','','',0.44,4,10,2066,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,36949),
(237601,8,15342,'Forge','','','',1,3,10,0,0,0,0,0,0,103829,0,30092,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,63305),
(237604,7,15419,'Stool','','','',1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,20182),
(237757,8,14709,'Campfire','','','',0.46,4,10,2061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,35284);

-- gameobject_template_addon: 8 строк
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (233010,235370,236416,237021,237572,237601,237604,237757);
INSERT INTO `gameobject_template_addon` (`entry`, `faction`, `flags`, `mingold`, `maxgold`, `artkit0`, `artkit1`, `artkit2`, `artkit3`, `artkit4`, `WorldEffectID`, `AIAnimKitID`) VALUES
(233010,0,48,0,0,0,0,0,0,0,0,0),
(235370,94,0,0,0,0,0,0,0,0,0,0),
(236416,0,0,0,0,0,0,0,0,0,0,0),
(237021,0,4,0,0,0,0,0,0,0,0,0),
(237572,0,0,0,0,0,0,0,0,0,0,0),
(237601,0,0,0,0,0,0,0,0,0,0,0),
(237604,0,0,0,0,0,0,0,0,0,0,0),
(237757,0,0,0,0,0,0,0,0,0,0,0);
