-- Кампания 293 «Оплот охотников» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- smart_scripts (SmartAI, source_type=0): 5 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (100786,102478);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(100786,0,0,0,NULL,54,0,100,0,0,0,0,0,0,NULL,80,10078600,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On just summoned - Self: Start timed action list id #Snowfeather #0 (10078600) (update out of combat)'),
(100786,0,1,0,NULL,19,0,100,0,40384,0,0,0,0,NULL,80,10078601,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On player accepted quest Needs of the Hunters (40384) - Self: Start timed action list id #Snowfeather #1 (10078601) (update out of combat)'),
(102478,0,0,0,NULL,62,0,100,0,19115,0,0,0,0,NULL,85,198430,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 19115 selected - Gossip player: Cast spell 198430 on self'),
(102478,0,1,0,NULL,19,0,100,0,40618,0,0,0,0,NULL,85,198430,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest Weapons of Legend (40618) - Player who accepted quest: Cast spell 198430 on self'),
(102478,0,2,0,NULL,19,0,100,0,41541,0,0,0,0,NULL,1,0,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest A Beastly Expedition (41541) - Player who accepted quest: Talk 0 to invoker');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `ScriptName`='boss_shade_of_xavius' WHERE `entry`=99192;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=100786;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=102478;
