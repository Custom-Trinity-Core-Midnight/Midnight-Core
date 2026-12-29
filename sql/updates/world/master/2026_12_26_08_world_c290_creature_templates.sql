-- Кампания 290 «Кампания Погибель Легиона» — шаблоны существ (world DB): creature_template, creature_template_locale, creature_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_template: 5 строк
DELETE FROM `creature_template` WHERE `entry` IN (120215,120317,120748,120969,120970);
INSERT INTO `creature_template` (`entry`, `KillCredit1`, `KillCredit2`, `name`, `femaleName`, `subname`, `TitleAlt`, `IconName`, `RequiredExpansion`, `VignetteID`, `faction`, `npcflag`, `speed_walk`, `speed_run`, `scale`, `Classification`, `dmgschool`, `BaseAttackTime`, `RangeAttackTime`, `BaseVariance`, `RangeVariance`, `unit_class`, `unit_flags`, `unit_flags2`, `unit_flags3`, `family`, `trainer_class`, `type`, `VehicleId`, `AIName`, `MovementType`, `ExperienceModifier`, `RacialLeader`, `movementId`, `WidgetSetID`, `WidgetSetUnitConditionID`, `RegenHealth`, `CreatureImmunitiesId`, `flags_extra`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(120215,0,0,'Archmage Khadgar','','',NULL,'',0,0,35,0,1,1.1429,1,1,0,0,2000,1,1,8,0,0,0,0,0,7,0,'',0,1,0,0,0,0,1,0,0,'',NULL,69497),
(120317,0,0,'Kill Credit','','',NULL,'',5,0,35,0,1,1.1429,1,6,0,0,2000,1,1,1,0,0,0,0,0,7,0,'',0,1,0,129,0,0,1,0,0,'',NULL,69497),
(120748,0,0,'Abhorrent Felwing','','',NULL,'',0,0,90,0,1,1.1429,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,3,0,'',0,1,0,0,0,0,1,0,0,'',NULL,69497),
(120969,0,0,'Crazed Felblade','','',NULL,'',0,0,90,0,1,1.1429,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,3,0,'',0,1,0,0,0,0,1,0,0,'',NULL,69497),
(120970,0,0,'Kill Credit','','',NULL,'',0,0,35,0,1,1.1429,1,0,0,0,2000,1,1,1,0,0,0,0,0,10,0,'',0,1,0,0,0,0,1,0,0,'',NULL,24330);

-- creature_template_locale: 40 строк
DELETE FROM `creature_template_locale` WHERE `entry` IN (120215,120317,120748,120969);
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `NameAlt`, `Title`, `TitleAlt`, `VerifiedBuild`) VALUES
(120215,'deDE','Erzmagier Khadgar',NULL,NULL,NULL,69497),
(120215,'esES','Archimago Khadgar',NULL,NULL,NULL,69497),
(120215,'esMX','Archimago Khadgar',NULL,NULL,NULL,69497),
(120215,'frFR','Archimage Khadgar',NULL,NULL,NULL,69497),
(120215,'itIT','Arcimago Khadgar',NULL,NULL,NULL,69497),
(120215,'koKR','대마법사 카드가',NULL,NULL,NULL,69587),
(120215,'ptBR','Arquimago Hadggar',NULL,NULL,NULL,69497),
(120215,'ruRU','Верховный маг Кадгар',NULL,NULL,NULL,69587),
(120215,'zhCN','大法师卡德加',NULL,NULL,NULL,69587),
(120215,'zhTW','大法師卡德加',NULL,NULL,NULL,69587),
(120317,'deDE','Kill Credit',NULL,NULL,NULL,69497),
(120317,'esES','Kill Credit',NULL,NULL,NULL,69497),
(120317,'esMX','Crédito de muerte',NULL,NULL,NULL,69497),
(120317,'frFR','Kill Credit',NULL,NULL,NULL,69497),
(120317,'itIT','Kill Credit',NULL,NULL,NULL,69497),
(120317,'koKR','처치 점수',NULL,NULL,NULL,69587),
(120317,'ptBR','Kill Credit',NULL,NULL,NULL,69497),
(120317,'ruRU','Kill Credit',NULL,NULL,NULL,69587),
(120317,'zhCN','Kill Credit',NULL,NULL,NULL,69587),
(120317,'zhTW','Kill Credit',NULL,NULL,NULL,69587),
(120748,'deDE','Abscheuliche Teufelsschwinge',NULL,NULL,NULL,69497),
(120748,'esES','Vuelovil aborrecible',NULL,NULL,NULL,69497),
(120748,'esMX','Alavil aberrante',NULL,NULL,NULL,69497),
(120748,'frFR','Grangraile odieuse',NULL,NULL,NULL,69497),
(120748,'itIT','Alavile Ripugnante',NULL,NULL,NULL,69497),
(120748,'koKR','혐오스러운 지옥날개',NULL,NULL,NULL,69587),
(120748,'ptBR','Asavil Abominável',NULL,NULL,NULL,69497),
(120748,'ruRU','Омерзительный сквернокрыл',NULL,NULL,NULL,69587),
(120748,'zhCN','讨厌的邪翼蝠',NULL,NULL,NULL,69587),
(120748,'zhTW','酸喉魔翼',NULL,NULL,NULL,69587),
(120969,'deDE','Wahnsinnige Teufelsklinge',NULL,NULL,NULL,69497),
(120969,'esES','Hoja mácula enloquecida',NULL,NULL,NULL,69497),
(120969,'esMX','Hoja mácula enloquecido',NULL,NULL,NULL,69497),
(120969,'frFR','Gangrelame dément',NULL,NULL,NULL,69497),
(120969,'itIT','Vilspada Frenetico',NULL,NULL,NULL,69497),
(120969,'koKR','광기 어린 지옥칼날',NULL,NULL,NULL,69587),
(120969,'ptBR','Lâmina Vil Enlouquecido',NULL,NULL,NULL,69497),
(120969,'ruRU','Обезумевший клинок Скверны',NULL,NULL,NULL,69587),
(120969,'zhCN','疯狂的魔刃成员',NULL,NULL,NULL,69587),
(120969,'zhTW','瘋狂的魔刃',NULL,NULL,NULL,69587);
