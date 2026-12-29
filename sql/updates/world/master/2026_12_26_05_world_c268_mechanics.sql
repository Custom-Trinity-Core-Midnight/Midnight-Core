-- Кампания 268 «Экскурс в историю Эфириалы» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- smart_scripts (SmartAI, source_type=0): 3 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (178908);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(178908,0,0,0,NULL,10,0,100,0,1,10,20000,20000,0,NULL,143,17009,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Al´dalil - On OOC LOS (10y) - Start Conversation 17009 - To Invoker'),
(178908,0,1,0,NULL,20,0,100,0,63976,0,0,0,0,NULL,143,17011,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Al´dalil - On Quest reward 63976 - Start Conversation 17011 - To Invoker'),
(178908,0,2,0,NULL,19,0,100,0,63980,0,0,0,0,NULL,143,17010,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Al´dalil - On Quest accept 63990 - Start Conversation 17010 - To Invoker');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=178908;
