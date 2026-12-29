-- Кампания 349 «Обещание завтрашнего дня» — шаблоны существ (world DB): creature_template, creature_template_locale, creature_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_template: 11 строк
DELETE FROM `creature_template` WHERE `entry` IN (16802,248567,264183,265173,273571,274915,274919,274925,276206,276207,277031);
INSERT INTO `creature_template` (`entry`, `KillCredit1`, `KillCredit2`, `name`, `femaleName`, `subname`, `TitleAlt`, `IconName`, `RequiredExpansion`, `VignetteID`, `faction`, `npcflag`, `speed_walk`, `speed_run`, `scale`, `Classification`, `dmgschool`, `BaseAttackTime`, `RangeAttackTime`, `BaseVariance`, `RangeVariance`, `unit_class`, `unit_flags`, `unit_flags2`, `unit_flags3`, `family`, `trainer_class`, `type`, `VehicleId`, `AIName`, `MovementType`, `ExperienceModifier`, `RacialLeader`, `movementId`, `WidgetSetID`, `WidgetSetUnitConditionID`, `RegenHealth`, `CreatureImmunitiesId`, `flags_extra`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(16802,0,0,'Lor''themar Theron','','Regent Lord of Quel''Thalas',NULL,NULL,0,0,1602,3,1,1.1429,1,1,0,2000,2000,1,1,2,64,2048,0,0,0,7,0,'',0,1,1,0,0,0,1,-187,0,'npc_midnight_lorthemar',NULL,69497),
(248567,0,0,'Valeera Sanguinar',NULL,NULL,NULL,NULL,0,7135,35,2,1,1.1429,1,0,0,0,0,1,1,4,0,0,0,0,0,7,0,'SmartAI',0,1,0,115,1739,0,1,0,0,'npc_labyrinth_of_kindojan_quest',NULL,69497),
(264183,0,0,'Jun''ala',NULL,'The Vile Necromancer',NULL,NULL,0,0,1890,0,1,1.1429,1,1,0,0,0,1,1,2,0,0,0,0,0,7,0,'SmartAI',0,1,0,0,0,0,1,0,0,'npc_labyrinth_of_kindojan_boss',NULL,69497),
(265173,0,0,'Kul''amara the Fierce',NULL,'Witherbark Tribe',NULL,NULL,0,0,35,2,1,1.1429,1,0,0,0,0,1,1,1,0,0,0,0,0,7,0,'',0,1,0,0,0,0,1,0,0,'npc_labyrinth_of_kindojan_quest',NULL,69497),
(273571,0,0,'Киндуру',NULL,'Вестник лоа',NULL,NULL,0,0,1890,0,1,1.1429,1,1,0,0,0,1,1,1,0,0,0,0,0,4,0,'',0,1,0,0,0,0,1,0,0,'npc_labyrinth_of_kindojan_quest',NULL,69497),
(274915,0,0,'Valira Sanguinar',NULL,'',NULL,NULL,0,0,1890,2,1,1.1429,1,0,0,0,0,1,1,1,0,0,0,0,0,7,0,'',0,1,0,0,0,0,1,0,0,'npc_labyrinth_of_kindojan_quest',NULL,69497),
(274919,0,0,'[DNT] Credit: Labyrinth Entered',NULL,'',NULL,NULL,0,0,1890,0,1,1.1429,1,0,0,0,0,1,1,1,0,0,0,0,0,10,0,'',0,1,0,0,0,0,1,0,0,'',NULL,69497),
(274925,0,0,'[[DNT] Credit: Path Chosen]',NULL,'',NULL,NULL,0,0,1890,0,1,1.1429,1,0,0,0,0,1,1,1,0,0,0,0,0,10,0,'',0,1,0,0,0,0,1,0,0,'',NULL,69497),
(276206,0,0,'[[DNT] Credit: Soul Jar Scenario Complete]',NULL,'',NULL,NULL,0,0,1890,0,1,1.1429,1,0,0,0,0,1,1,1,0,0,0,0,0,10,0,'',0,1,0,0,0,0,1,0,0,'',NULL,69497),
(276207,0,0,'[[DNT] Credit: Soul Jar Boss Scenario Complete]',NULL,'',NULL,NULL,0,0,1890,0,1,1.1429,1,0,0,0,0,1,1,1,0,0,0,0,0,10,0,'',0,1,0,0,0,0,1,0,0,'',NULL,69497),
(277031,0,0,'Кул''амара Яростная',NULL,'Племя Сухокожих',NULL,NULL,0,0,1890,2,1,1.1429,1,0,0,0,0,1,1,1,0,0,0,0,0,7,0,'',0,1,0,0,0,0,1,0,0,'npc_labyrinth_of_kindojan_quest',NULL,69497);

-- creature_template_locale: 30 строк
DELETE FROM `creature_template_locale` WHERE `entry` IN (16802,248567,265173);
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `NameAlt`, `Title`, `TitleAlt`, `VerifiedBuild`) VALUES
(16802,'deDE','Lor''themar Theron','','Lordregent von Quel''Thalas',NULL,69497),
(16802,'esES','Lor''themar Theron','','Señor regente de Quel''Thalas',NULL,69497),
(16802,'esMX','Lor''themar Theron','','Señor regente de Quel''Thalas',NULL,69497),
(16802,'frFR','Lor’themar Theron','','Seigneur régent de Quel''Thalas',NULL,69497),
(16802,'itIT','Lor''themar Theron',NULL,'Reggente di Quel''Thalas',NULL,69497),
(16802,'koKR','로르테마르 테론','','쿠엘탈라스의 섭정',NULL,69587),
(16802,'ptBR','Lor''themar Theron',NULL,'Lorde-regente de Quel''thalas',NULL,69497),
(16802,'ruRU','Лор''темар Терон','','Лорд-регент Кель''Таласа',NULL,69587),
(16802,'zhCN','洛瑟玛·塞隆','','奎尔萨拉斯的摄政王',NULL,69587),
(16802,'zhTW','洛索瑪‧塞隆','','奎爾薩拉斯攝政王',NULL,69587),
(248567,'deDE','Valeera Sanguinar',NULL,NULL,NULL,69497),
(248567,'esES','Valeera Sanguinar',NULL,NULL,NULL,69497),
(248567,'esMX','Valeera Sanguinar',NULL,NULL,NULL,69497),
(248567,'frFR','Valeera Sanguinar',NULL,NULL,NULL,69497),
(248567,'itIT','Valeera Sanguinar',NULL,NULL,NULL,69497),
(248567,'koKR','발리라 생귀나르',NULL,NULL,NULL,69587),
(248567,'ptBR','Valira Sanguinar',NULL,NULL,NULL,69497),
(248567,'ruRU','Валира Сангвинар',NULL,NULL,NULL,69587),
(248567,'zhCN','瓦莉拉·萨古纳尔',NULL,NULL,NULL,69587),
(248567,'zhTW','瓦麗拉‧桑古納爾',NULL,NULL,NULL,69587),
(265173,'deDE','Kul''amara die Grimmige',NULL,'Stamm der Bleichborken',NULL,69497),
(265173,'esES','Kul''amara la Fiera',NULL,'Tribu Secacorteza',NULL,69497),
(265173,'esMX','Kul''amara, la Feroz',NULL,'Tribu Secacorteza',NULL,69497),
(265173,'frFR','Kul''amara la Féroce',NULL,'Tribu fanécorce',NULL,69497),
(265173,'itIT','Kul''amara l''Implacabile',NULL,'Tribù Scorzasecca',NULL,69497),
(265173,'koKR','맹렬한 쿨라마라',NULL,'마른나무껍질 부족',NULL,69587),
(265173,'ptBR','Kul''amara, a Feroz',NULL,'Tribo Cascasseca',NULL,69497),
(265173,'ruRU','Кул''амара Яростная',NULL,'Племя Сухокожих',NULL,69587),
(265173,'zhCN','凶狠的库拉玛拉',NULL,'枯木部族',NULL,69587),
(265173,'zhTW','勇猛的庫阿瑪拉',NULL,'枯木部族',NULL,69587);

-- creature_template_addon: 1 строк
DELETE FROM `creature_template_addon` WHERE `entry` IN (16802);
INSERT INTO `creature_template_addon` (`entry`, `PathId`, `mount`, `MountCreatureID`, `StandState`, `AnimTier`, `VisFlags`, `SheathState`, `PvPFlags`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(16802,0,0,0,0,0,0,0,17,0,0,0,0,3,NULL);
