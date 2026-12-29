-- Кампания 324 «Проклятие Ула''тек» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- smart_scripts (SmartAI, source_type=0): 5 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (236704);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(236704,0,0,1,NULL,62,0,100,0,40378,0,0,0,0,NULL,33,236704,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 40378 selected - Gossip player: Give kill credit Orweyna (236704)'),
(236704,0,1,2,NULL,61,0,100,0,0,0,0,0,0,NULL,143,28444,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 40378 selected - Gossip player: Start conversation (28444) Actors<> (first line 78289)'),
(236704,0,2,0,NULL,61,0,100,0,0,0,0,0,0,NULL,72,0,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 40378 selected - Gossip player: Close gossip'),
(236704,0,3,0,NULL,34,0,100,0,2,7,0,0,0,NULL,80,23670400,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On movement of type WAYPOINT_MOTION_TYPE inform, point 7 - Self: Start timed action list id #Orweyna #0 (23670400) (update out of combat)'),
(236704,0,4,0,NULL,34,0,100,0,2,8,0,0,0,NULL,41,0,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On movement of type WAYPOINT_MOTION_TYPE inform, point 8 - Self: Despawn instantly');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=236704;
