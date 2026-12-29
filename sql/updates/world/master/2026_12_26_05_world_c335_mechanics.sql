-- Кампания 335 «Пропуск вступления дополнения Midnight» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- smart_scripts (SmartAI, source_type=0): 2 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (241677);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(241677,0,0,0,NULL,62,0,100,0,39008,7,0,0,0,NULL,85,1231650,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 7 from menu 39008 selected - Gossip player: Cast spell 1231650 on self'),
(241677,0,1,0,NULL,62,0,100,0,39008,8,0,0,0,NULL,85,1278767,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 8 from menu 39008 selected - Gossip player: Cast spell 1278767 on self');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `ScriptName`='npc_lady_liadrin_sunwell' WHERE `entry`=241068;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=241677;
UPDATE `creature_template` SET `ScriptName`='boss_imperatus' WHERE `entry`=244088;
UPDATE `creature_template` SET `ScriptName`='npc_suns_ember' WHERE `entry`=252627;
