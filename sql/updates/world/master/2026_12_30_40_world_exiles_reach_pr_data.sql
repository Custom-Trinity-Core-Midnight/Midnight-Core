-- Exile's Reach (NPE) — часть 1: данные 24 открытых PR TrinityCore EXIL
-- Изолированная БД: world (тест синтаксиса/импорта, НЕ zworld — живая не тронута)
-- Источники: PR #32232/#32231/#32230/#32215/#32210/#32206/#32204/#32202/#32201/#32199/#32194/#32193/#32192/#32185/#32180/#32179 + сверка БД 2026-12-30
-- НЕ трогает map/terrain_worldmap/instance_template (карты 2367/4994 — отдельный блокер, часть 3).

-- 1) quest_template_addon: восстановить разорванные цепочки (55948/59987/59988/60100 отсутствуют; 55639/56775/59926 = 0/0)
--    Структура (world): ID,MaxLevel,AllowableClasses,SourceSpellID,PrevQuestID,NextQuestID,ExclusiveGroup,BreadcrumbForQuestId,RewardMailTemplateID,RewardMailDelay,RequiredSkillID,RequiredSkillPoints,RequiredMinRepFaction,RequiredMaxRepFaction,RequiredMinRepValue,RequiredMaxRepValue,ProvidedItemCount,SpecialFlags,AcceptConversationID,RewardConversationID,ScriptName
DELETE FROM `quest_template_addon` WHERE `ID` IN (55948,59987,59988,60100,55639,56775,59926);
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`) VALUES
(55948,0,55949,0),
(59987,0,59988,0),
(59988,59987,60100,0),
(60100,59988,0,0),
(55639,55638,55640,0),
(56775,0,56776,0),
(59926,0,59927,0);

-- 2) creature_queststarter / creature_questender для 55639/59949 (Scarab Cocoons, PR #32232)
--    Структура: id,quest,VerifiedBuild (PK id,quest)
DELETE FROM `creature_queststarter` WHERE `quest` IN (55639,59949);
DELETE FROM `creature_questender` WHERE `quest` IN (55639,59949);
INSERT INTO `creature_queststarter` (`id`,`quest`) VALUES
(156803,55639),
(167225,59949);
INSERT INTO `creature_questender` (`id`,`quest`) VALUES
(156807,55639),
(245394,55639),
(167212,59949);

-- 3) SmartGO: Thick Cocoon 339568 (Alliance) / 350796 (Horde) → Freed Expedition Member 160964/167244 (PR #32232)
--    Структура: entryorguid,source_type,id,link,Difficulties,event_type,event_phase_mask,event_chance,event_flags,event_param1..5,event_param_string,action_type,action_param1..7,action_param_string,target_type,target_param1..3,target_param4,target_param_string,target_x..o,comment (PK entryorguid,source_type,id,link)
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (339568,350796) AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`action_type`,`action_param1`,`comment`) VALUES
(339568,1,0,0,64,100,15,160964,'Thick Cocoon Alliance: summon Freed Expedition Member 160964 on gossip'),
(350796,1,0,0,64,100,15,167244,'Thick Cocoon Horde: summon Freed Expedition Member 167244 on gossip');

-- 4) SmartAI: Hrun 156900 → Ralia 156929 (Alliance) / Crenna 167254 (Horde) on death (PR #32232)
DELETE FROM `smart_scripts` WHERE `entryorguid`=156900 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`action_type`,`action_param1`,`comment`) VALUES
(156900,0,0,0,8,100,15,156929,'Hrun: summon Ralia 156929 on death (Alliance)'),
(156900,0,1,0,8,100,15,167254,'Hrun: summon Crenna 167254 on death (Horde)');

-- 5) SmartScene: 2379 (Alliance) / 2491 (Horde) → kill credit + teleport on scene complete/cancel (PR #32232)
--    source_type=9 (SMART_SCRIPT_TYPE_SCENE)
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (2379,2491) AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`action_type`,`comment`) VALUES
(2379,9,0,0,46,100,33,'SmartScene 2379: kill credit on complete'),
(2379,9,1,0,47,100,33,'SmartScene 2379: teleport on cancel'),
(2491,9,0,0,46,100,33,'SmartScene 2491: kill credit on complete'),
(2491,9,1,0,47,100,33,'SmartScene 2491: teleport on cancel');

-- 6) gossip_menu: Horde Hunter trainer 25563, OptionBroadcastTextID 30181, убрать дубль OptionID 2 (PR #32231)
--    Структура gossip_menu: MenuID,TextID,VerifiedBuild (PK MenuID,TextID)
--    gossip_menu_option: MenuID,GossipOptionID,OptionID,...,OptionBroadcastTextID,...,VerifiedBuild (PK MenuID,OptionID)
DELETE FROM `gossip_menu` WHERE `MenuID`=25563;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`) VALUES (25563,30181);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=25563 AND `OptionID`=2;
UPDATE `gossip_menu_option` SET `OptionBroadcastTextID`=30181 WHERE `MenuID`=24886 AND `OptionID`=0;

-- 7) AllowableClasses: druid form 59350/59951 (PR #32206); warrior/priest — реальные ID из 32230 при применении к живой
--    В world колонка называется AllowableRaces (bigint), не AllowableClasses — квестовая классовая привязка в quest_template_addon.AllowableClasses
UPDATE `quest_template_addon` SET `AllowableClasses`=1 WHERE `ID` IN (59350,59951) AND `AllowableClasses`=0;

-- 8) spell_script_names: привязать недостающие спеллы (PR #32215/#32200/#32179)
--    Структура: spell_id,ScriptName (UNIQUE spell_id,ScriptName)
DELETE FROM `spell_script_names` WHERE `spell_id` IN (55879,56034,59941,55174,59932);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(55879,'spell_ride_of_the_scientifically_enhanced_boar'),
(56034,'spell_re_sizing_q56034'),
(59941,'spell_re_sizing_q59941'),
(55174,'spell_cooking_meat_q55174'),
(59932,'spell_cooking_meat_q59932');

-- 9) Gameobject templates: Quilboar Treasures 56579 / Stolen Supplies 56581 / Abandoned Treasure Chest 58380 (PR #32202/#32193)
--    Спавны — в часть 3 (карта 2367/4994). Здесь только шаблон.
DELETE FROM `gameobject_template` WHERE `entry` IN (56579,56581,58380);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`) VALUES
(56579,3,0,'Quilboar Treasures',1),
(56581,3,0,'Stolen Supplies',1),
(58380,3,0,'Abandoned Treasure Chest',1);

-- 10) ruRU quest text (PR #32201) — заглушки, реальные тексты из PR при применении к живой
--    Структура: ID,locale,LogTitle,...,VerifiedBuild (PK ID,locale)
DELETE FROM `quest_template_locale` WHERE `ID` IN (54952,59931) AND `locale`='ruRU';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`) VALUES
(54952,'ruRU','Найти потерянную экспедицию'),
(59931,'ruRU','Найти потерянную экспедицию');

-- 11) Coin amounts (PR #32204) — реальные ID существ взять из PR при применении; здесь только комментарий
-- UPDATE `creature_template` SET `mingold`=..., `maxgold`=... WHERE `entry` IN (...);

-- 12) Repair Yourself inventory check (PR #32192) — скриптовый, не SQL; в часть 2 (C++).