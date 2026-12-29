-- Кампания 276 «Остров Сирен» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- smart_scripts (SmartAI, source_type=0): 5 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (230235,232132);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(230235,0,0,1,NULL,62,0,100,0,36398,0,0,0,0,NULL,72,0,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 36398 selected - Gossip player: Close gossip'),
(230235,0,1,2,NULL,61,0,100,0,0,0,0,0,0,NULL,33,230235,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 36398 selected - Gossip player: Give kill credit Skaggit (230235)'),
(230235,0,2,0,NULL,61,0,100,0,0,0,0,0,0,NULL,85,470916,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 36398 selected - Gossip player: Cast spell 470916 on self'),
(232132,0,0,0,NULL,19,0,100,0,84719,0,0,0,0,NULL,143,27051,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest The Expedition Awaits (84719) - Player who accepted quest: Start conversation (27051) Actors<> (first line 73939)'),
(232132,0,1,0,NULL,60,0,100,0,5000,5000,5000,5000,0,NULL,5,1,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Every 5 seconds - Self: Play emote 1');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=230235;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=232132;
