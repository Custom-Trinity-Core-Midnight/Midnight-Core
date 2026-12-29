-- Кампания 380 «Усиленный фолиант» — шаблоны существ (world DB): creature_template, creature_template_locale, creature_template_addon
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_template: 3 строк
DELETE FROM `creature_template` WHERE `entry` IN (265201,265203,265205);
INSERT INTO `creature_template` (`entry`, `KillCredit1`, `KillCredit2`, `name`, `femaleName`, `subname`, `TitleAlt`, `IconName`, `RequiredExpansion`, `VignetteID`, `faction`, `npcflag`, `speed_walk`, `speed_run`, `scale`, `Classification`, `dmgschool`, `BaseAttackTime`, `RangeAttackTime`, `BaseVariance`, `RangeVariance`, `unit_class`, `unit_flags`, `unit_flags2`, `unit_flags3`, `family`, `trainer_class`, `type`, `VehicleId`, `AIName`, `MovementType`, `ExperienceModifier`, `RacialLeader`, `movementId`, `WidgetSetID`, `WidgetSetUnitConditionID`, `RegenHealth`, `CreatureImmunitiesId`, `flags_extra`, `ScriptName`, `StringId`, `VerifiedBuild`) VALUES
(265201,0,0,'[DNT] Kill Credit: Received Omnium Folio',NULL,NULL,NULL,NULL,0,0,35,0,1,1.1429,1,0,0,0,0,1,1,1,0,0,0,0,0,10,0,'',0,1,0,0,0,0,1,0,0,'',NULL,69497),
(265203,0,0,'[DNT] Kill Credit: Empower your First Rune',NULL,NULL,NULL,NULL,0,0,35,0,1,1.1429,1,0,0,0,0,1,1,1,0,0,0,0,0,10,0,'',0,1,0,0,0,0,1,0,0,'',NULL,69497),
(265205,0,0,'[DNT] Kill Credit: Speak to Grand Magister Rommath',NULL,NULL,NULL,NULL,0,0,35,0,1,1.1429,1,0,0,0,0,1,1,1,0,0,0,0,0,10,0,'',0,1,0,0,0,0,1,0,0,'',NULL,69497);

-- creature_template_locale: 30 строк
DELETE FROM `creature_template_locale` WHERE `entry` IN (265201,265203,265205);
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `NameAlt`, `Title`, `TitleAlt`, `VerifiedBuild`) VALUES
(265201,'deDE','[DNT] Kill Credit: Received Omnium Folio',NULL,NULL,NULL,69497),
(265201,'esES','[DNT] Kill Credit: Received Omnium Folio',NULL,NULL,NULL,69497),
(265201,'esMX','[DNT] Kill Credit: Received Omnium Folio',NULL,NULL,NULL,69497),
(265201,'frFR','[DNT] Kill Credit: Received Omnium Folio',NULL,NULL,NULL,69497),
(265201,'itIT','[DNT] Kill Credit: Received Omnium Folio',NULL,NULL,NULL,69497),
(265201,'koKR','[DNT] Kill Credit: Received Omnium Folio',NULL,NULL,NULL,69587),
(265201,'ptBR','[DNT] Kill Credit: Received Omnium Folio',NULL,NULL,NULL,69497),
(265201,'ruRU','[DNT] Kill Credit: Received Omnium Folio',NULL,NULL,NULL,69587),
(265201,'zhCN','[DNT] Kill Credit: Received Omnium Folio',NULL,NULL,NULL,69587),
(265201,'zhTW','[DNT] Kill Credit: Received Omnium Folio',NULL,NULL,NULL,69587),
(265203,'deDE','[DNT] Kill Credit: Empower your First Rune',NULL,NULL,NULL,69497),
(265203,'esES','[DNT] Kill Credit: Empower your First Rune',NULL,NULL,NULL,69497),
(265203,'esMX','[DNT] Kill Credit: Empower your First Rune',NULL,NULL,NULL,69497),
(265203,'frFR','[DNT] Kill Credit: Empower your First Rune',NULL,NULL,NULL,69497),
(265203,'itIT','[DNT] Kill Credit: Empower your First Rune',NULL,NULL,NULL,69497),
(265203,'koKR','[DNT] Kill Credit: Empower your First Rune',NULL,NULL,NULL,69587),
(265203,'ptBR','[DNT] Kill Credit: Empower your First Rune',NULL,NULL,NULL,69497),
(265203,'ruRU','[DNT] Kill Credit: Empower your First Rune',NULL,NULL,NULL,69587),
(265203,'zhCN','[DNT] Kill Credit: Empower your First Rune',NULL,NULL,NULL,69587),
(265203,'zhTW','[DNT] Kill Credit: Empower your First Rune',NULL,NULL,NULL,69587),
(265205,'deDE','[DNT] Kill Credit: Speak to Grand Magister Rommath',NULL,NULL,NULL,69497),
(265205,'esES','[DNT] Kill Credit: Speak to Grand Magister Rommath',NULL,NULL,NULL,69497),
(265205,'esMX','[DNT] Kill Credit: Speak to Grand Magister Rommath',NULL,NULL,NULL,69497),
(265205,'frFR','[DNT] Kill Credit: Speak to Grand Magister Rommath',NULL,NULL,NULL,69497),
(265205,'itIT','[DNT] Kill Credit: Speak to Grand Magister Rommath',NULL,NULL,NULL,69497),
(265205,'koKR','[DNT] Kill Credit: Speak to Grand Magister Rommath',NULL,NULL,NULL,69587),
(265205,'ptBR','[DNT] Kill Credit: Speak to Grand Magister Rommath',NULL,NULL,NULL,69497),
(265205,'ruRU','[DNT] Kill Credit: Speak to Grand Magister Rommath',NULL,NULL,NULL,69587),
(265205,'zhCN','[DNT] Kill Credit: Speak to Grand Magister Rommath',NULL,NULL,NULL,69587),
(265205,'zhTW','[DNT] Kill Credit: Speak to Grand Magister Rommath',NULL,NULL,NULL,69587);
