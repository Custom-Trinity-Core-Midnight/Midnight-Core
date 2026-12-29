-- Кампания 264 «Нижняя Шахта» — шаблоны объектов (world DB): gameobject_template, gameobject_template_locale, gameobject_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- gameobject_template: 6 строк
DELETE FROM `gameobject_template` WHERE `entry` IN (224797,228975,233512,233513,233656,233657);
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(224797,38,14398,'Garrison Building Barracks V1','','','',1,1248,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,45114),
(228975,5,15650,'Draenei Statue','','','',0.5,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,63305),
(233512,5,7134,'Bench','','','',0.75,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,63305),
(233513,3,7955,'Forgotten Skull Cache','','Opening','',1.5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,21400,0,0,0,681,2,0,0,0,0,0,0,0,0,0,0,54523,0,0,0,0,65,0,'','',NULL,63305),
(233656,5,14951,'Underpale Crystal','','','',0.06,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,29139),
(233657,5,15703,'Underpale Crystal','','','',0.2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,29139);

-- gameobject_template_addon: 5 строк
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (224797,228975,233513,233656,233657);
INSERT INTO `gameobject_template_addon` (`entry`, `faction`, `flags`, `mingold`, `maxgold`, `artkit0`, `artkit1`, `artkit2`, `artkit3`, `artkit4`, `WorldEffectID`, `AIAnimKitID`) VALUES
(224797,0,0,0,0,0,0,0,0,0,0,0),
(228975,0,0,0,0,0,0,0,0,0,0,0),
(233513,0,0,0,0,0,0,0,0,0,0,0),
(233656,0,0,0,0,0,0,0,0,0,0,0),
(233657,0,0,0,0,0,0,0,0,0,0,0);
