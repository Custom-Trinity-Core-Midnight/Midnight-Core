-- Кампания 268 «Экскурс в историю Эфириалы» — шаблоны объектов (world DB): gameobject_template, gameobject_template_locale, gameobject_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- gameobject_template: 2 строк
DELETE FROM `gameobject_template` WHERE `entry` IN (185966,186182);
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(185966,5,3972,'Illidan Music Controller','','','',1,0,0,1,1,0,0,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,-18019),
(186182,8,6972,'Campfire','','','',2.35,4,10,2061,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,51313);

-- gameobject_template_locale: 16 строк
DELETE FROM `gameobject_template_locale` WHERE `entry` IN (185966,186182);
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `unk1`, `VerifiedBuild`) VALUES
(185966,'deDE','Musikregler für Illidan','',NULL,18019),
(185966,'esES','Controlador de música de Illidan','',NULL,18019),
(185966,'esMX','Controlador de música de Illidan','',NULL,18019),
(185966,'frFR','Contrôleur de musique d''Illidan','',NULL,18019),
(185966,'koKR','일리단 음악 제어기','',NULL,18019),
(185966,'ruRU','Музыкальный пульт Иллидана','',NULL,18019),
(185966,'zhCN','Illidan Music Controller','',NULL,18019),
(185966,'zhTW','伊利丹音樂控制器','',NULL,18019),
(186182,'deDE','Lagerfeuer','',NULL,18019),
(186182,'esES','Hoguera','',NULL,18019),
(186182,'esMX','Hoguera','',NULL,18019),
(186182,'frFR','Feu de camp','',NULL,18019),
(186182,'koKR','모닥불','',NULL,18019),
(186182,'ruRU','Костер','',NULL,18019),
(186182,'zhCN','篝火','',NULL,18019),
(186182,'zhTW','篝火','',NULL,18019);

-- gameobject_template_addon: 2 строк
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (185966,186182);
INSERT INTO `gameobject_template_addon` (`entry`, `faction`, `flags`, `mingold`, `maxgold`, `artkit0`, `artkit1`, `artkit2`, `artkit3`, `artkit4`, `WorldEffectID`, `AIAnimKitID`) VALUES
(185966,0,0,0,0,0,0,0,0,0,0,0),
(186182,0,0,0,0,0,0,0,0,0,0,0);
