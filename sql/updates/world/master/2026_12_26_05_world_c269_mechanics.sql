-- Кампания 269 «Образ затемненного солнца» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- smart_scripts (SmartAI, source_type=0): 10 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (231039,233252,233312,233314,233329,250839);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(231039,0,0,0,NULL,58,0,100,0,2,23103900,0,0,0,NULL,41,0,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On waypoint 2 of path 23103900 ended - Self: Despawn instantly'),
(233252,0,0,1,NULL,62,0,100,0,37118,0,0,0,0,NULL,85,1214534,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 37118 selected - Gossip player: Cast spell 1214534 on self'),
(233252,0,1,0,NULL,61,0,100,0,0,0,0,0,0,NULL,72,0,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 37118 selected - Gossip player: Close gossip'),
(233312,0,0,0,NULL,19,0,100,0,85001,0,0,0,0,NULL,143,28287,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest 85001 - Player who accepted quest: Start conversation (28287) Actors<> (first line 77763)'),
(233314,0,0,0,NULL,19,0,100,0,84998,0,0,0,0,NULL,143,28287,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest Bringer of the Void (84998) - Player who accepted quest: Start conversation (28287) Actors<> (first line 77763)'),
(233329,0,0,0,NULL,54,0,100,0,0,0,0,0,0,NULL,85,470456,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On just summoned - Self: Cast spell 470456 on self'),
(250839,0,0,1,NULL,19,0,100,0,92405,0,0,0,0,NULL,80,25083900,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On player accepted quest Meet Arator (92405) - Self: Start timed action list id #Silver Hand Squire #0 (25083900) (update out of combat)'),
(250839,0,1,0,NULL,61,0,100,0,0,0,0,0,0,NULL,143,27487,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest Meet Arator (92405) - Player who accepted quest: Start conversation (27487) Actors<Arator (102972)> (first line 75363)'),
(250839,0,2,0,NULL,58,0,100,0,5,25083900,0,0,0,NULL,53,0,25083901,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On waypoint 5 of path 25083900 ended - Self: Start path #25083901, walk, do not repeat, Passive'),
(250839,0,3,0,NULL,40,0,100,0,4,25083901,0,0,0,NULL,41,1000,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On wapoint 4 of path 25083901 reached - Self: Despawn in 1 s');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=231039;
UPDATE `creature_template` SET `ScriptName`='npc_vereesa_windrunner_oztan_isle' WHERE `entry`=231042;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=233252;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=233312;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=233314;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=233329;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=250839;
