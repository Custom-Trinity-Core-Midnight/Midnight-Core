-- Exile's Reach (NPE) — привязка новых скриптов (cocoons / totems / repair / murlocs) к данным Zworld
-- Сверка 2026-12-31: спавны S1 (1432) и ауры S1B (73) уже совпадают с Zworld; у новых скриптов не было привязок в БД.
-- Источники привязок:
--   exiles_reach_cocoons.cpp: quest 55639 (PitCocoonAlliance), cocoon 339568, spell 313324
--   exiles_reach_totems.cpp: quest 55881 (Purge the Totems, Alliance), totem 327146
--   exiles_reach_repair.cpp: quests 85678/85679 (Repair Yourself), spell 470045
--   zone_exiles_reach.cpp:150228/150229 (Murloc Spearhunter / Murloc Watershaper)

-- 1) QuestScript -> quest_template_addon.ScriptName
--    55639: строка addon есть — обновляем; 55881, 85678, 85679: строки addon нет — вставляем
UPDATE `quest_template_addon` SET `ScriptName`='quest_pit_cocoon_tracking' WHERE `ID`=55639;
INSERT INTO `quest_template_addon` (`ID`,`ScriptName`) VALUES (55881,'quest_alliance_totem_tracking')
    ON DUPLICATE KEY UPDATE `ScriptName`='quest_alliance_totem_tracking';
INSERT INTO `quest_template_addon` (`ID`,`ScriptName`) VALUES (85678,'quest_repair_yourself')
    ON DUPLICATE KEY UPDATE `ScriptName`='quest_repair_yourself';
INSERT INTO `quest_template_addon` (`ID`,`ScriptName`) VALUES (85679,'quest_repair_yourself')
    ON DUPLICATE KEY UPDATE `ScriptName`='quest_repair_yourself';

-- 2) GameObjectAI -> gameobject_template.ScriptName (только Alliance-версии: проверки в коде идут по entry 339568 / 327146)
UPDATE `gameobject_template` SET `ScriptName`='go_pit_once_per_attempt_cocoon' WHERE `entry`=339568;
UPDATE `gameobject_template` SET `ScriptName`='go_harpy_totem_once_per_attempt' WHERE `entry`=327146;

-- 3) SpellScript -> spell_script_names
DELETE FROM `spell_script_names` WHERE (`spell_id`=313324 AND `ScriptName`='spell_pit_freed_member_destination')
    OR (`spell_id`=470045 AND `ScriptName`='spell_repair_yourself_periodic');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(313324,'spell_pit_freed_member_destination'),
(470045,'spell_repair_yourself_periodic');

-- 4) CreatureAI -> creature_template.ScriptName (подъём мурлоков на возвышенность при агро)
UPDATE `creature_template` SET `ScriptName`='npc_murloc_spearhunter_watershaper_higher_ground' WHERE `entry` IN (150228,150229);
