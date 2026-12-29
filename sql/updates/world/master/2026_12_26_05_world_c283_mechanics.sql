-- Кампания 283 «Экологическая сукцессия» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- smart_scripts (SmartAI, source_type=0): 9 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (231820,231919,232648,233346,238209);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(231820,0,0,0,NULL,19,0,100,0,87339,0,0,0,0,NULL,143,28311,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest Ongoing Activities (87339) - Player who accepted quest: Start conversation (28311) Actors<> (first line 77832)'),
(231820,0,1,0,NULL,19,0,100,0,87340,0,0,0,0,NULL,143,28316,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest Junk Mail (87340) - Player who accepted quest: Start conversation (28316) Actors<> (first line 77849)'),
(231820,0,2,0,NULL,19,0,100,0,85075,0,0,0,0,NULL,143,27023,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest To Stormsong (85075) - Player who accepted quest: Start conversation 27023'),
(231919,0,0,0,NULL,19,0,100,0,85076,0,0,0,0,NULL,143,27025,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest Don''t Bee Crazy (85076) - Player who accepted quest: Start conversation 27025'),
(231919,0,1,0,NULL,19,0,100,0,85077,0,0,0,0,NULL,143,27025,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest Sticky Fingers (85077) - Player who accepted quest: Start conversation 27025'),
(232648,0,0,0,NULL,62,0,100,0,36878,1,0,0,0,NULL,33,232648,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 1 from menu 36878 selected - Gossip player: Give kill credit Slateback Alpha (232648)'),
(233346,0,0,1,NULL,62,0,100,0,37141,2,0,0,0,NULL,80,23334600,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On gossip action 2 from menu 37141 selected - Self: Start timed action list id #Thorntail Matriarch #0 (23334600) (update out of combat)'),
(233346,0,1,0,NULL,61,0,100,0,0,0,0,0,0,NULL,72,0,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 2 from menu 37141 selected - Gossip player: Close gossip'),
(238209,0,0,0,NULL,19,0,100,0,87337,0,0,0,0,NULL,143,28310,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest Custodian Duties (87337) - Player who accepted quest: Start conversation 28310');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=186359;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=186362;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=231820;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=231919;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=232648;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=233346;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=238209;
