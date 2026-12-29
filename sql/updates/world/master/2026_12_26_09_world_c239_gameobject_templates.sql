-- Кампания 239 «Аз-Кахет» — шаблоны объектов (world DB): gameobject_template, gameobject_template_locale, gameobject_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- gameobject_template: 5 строк
DELETE FROM `gameobject_template` WHERE `entry` IN (211774,211775,211783,212528,217165);
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(211774,15,11593,'Raft','','','',1,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,-18019),
(211775,0,2230,'Jade Mines Rubble Hao Mann (Invs 1)','','','',0.3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,44730),
(211783,5,11596,'Curious Text','','','',1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,27377),
(212528,10,11587,'Fish Tales','','Reading','',0.35,93,0,0,3000,0,0,0,0,0,0,126383,0,0,0,24589,0,0,0,0,0,0,0,16604,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,22522),
(217165,5,12718,'Perimeter Ward, Mogu Lamppost','','','',0.5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,44730);

-- gameobject_template_addon: 5 строк
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (211774,211775,211783,212528,217165);
INSERT INTO `gameobject_template_addon` (`entry`, `faction`, `flags`, `mingold`, `maxgold`, `artkit0`, `artkit1`, `artkit2`, `artkit3`, `artkit4`, `WorldEffectID`, `AIAnimKitID`) VALUES
(211774,0,1048576,0,0,0,0,0,0,0,0,0),
(211775,0,0,0,0,0,0,0,0,0,0,0),
(211783,0,0,0,0,0,0,0,0,0,0,0),
(212528,0,0,0,0,0,0,0,0,0,0,0),
(217165,0,0,0,0,0,0,0,0,0,0,0);
