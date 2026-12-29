-- Кампания 274 «Экскурс в историю Эльфы» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- smart_scripts (SmartAI, source_type=0): 4 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (130919);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(130919,0,0,0,NULL,34,0,100,0,8,1,0,0,0,NULL,66,0,0,0,0,0,0,0,NULL,8,0,0,0,0,NULL,0,0,0,2.2222,'On movement of type POINT_MOTION_TYPE inform, point 1 - Self: Set orientation to 2.22216'),
(130919,0,1,2,NULL,34,0,100,0,8,2,0,0,0,NULL,66,0,0,0,0,0,0,0,NULL,8,0,0,0,0,NULL,0,0,0,2.0738,'On movement of type POINT_MOTION_TYPE inform, point 2 - Self: Set orientation to 2.073804'),
(130919,0,2,3,NULL,61,0,100,0,0,0,0,0,0,NULL,85,262272,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On movement of type POINT_MOTION_TYPE inform, point 2 - Self: Cast spell 262272 on self'),
(130919,0,3,0,NULL,61,0,100,0,0,0,0,0,0,NULL,85,82238,0,0,0,0,0,0,NULL,23,0,0,0,0,NULL,0,0,0,0,'On movement of type POINT_MOTION_TYPE inform, point 2 - Owner/Summoner: Cast spell 82238 on self');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=130919;
